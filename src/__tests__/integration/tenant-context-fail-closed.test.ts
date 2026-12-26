/**
 * Tenant isolation must fail closed, and scheduled jobs must work under it.
 * Runs against a real database: mocks would hide exactly these failures.
 */
import { afterAll, beforeAll, describe, expect, it } from "@jest/globals";
import { randomUUID } from "crypto";
import { NextRequest } from "next/server";

import { db, rawPrisma } from "@/server/db";
import {
  runAsSystem,
  runWithOrganizationContext,
} from "@/server/db/middleware/organization-filter";
import { createAuditLog } from "@/server/services/audit-log.service";
import { cronJobResponse } from "@/lib/cron-response";
import { env } from "@/env";
import { GET as findingStats, POST as findingCron } from "@/app/api/cron/finding-sla-breach/route";
import { GET as treatmentStats, POST as treatmentCron } from "@/app/api/cron/treatment-sla-breach/route";

const orgA = `ctx-a-${randomUUID()}`;
const orgB = `ctx-b-${randomUUID()}`;
const orgs = [orgA, orgB];
const YESTERDAY = new Date(Date.now() - 24 * 60 * 60 * 1000);
const TOMORROW = new Date(Date.now() + 24 * 60 * 60 * 1000);

beforeAll(async () => {
  for (const org of orgs) {
    const user = `user-${org}`;
    await rawPrisma.organization.create({
      data: { id: org, name: org, slug: org, updatedAt: new Date() },
    });
    await rawPrisma.user.create({
      data: { id: user, email: `${org}@example.com`, organizationId: org, updatedAt: new Date() },
    });
    for (const [identifier, dueDate] of [
      ["OVERDUE", YESTERDAY],
      ["ON-TIME", TOMORROW],
    ] as const) {
      await rawPrisma.finding.create({
        data: {
          organizationId: org,
          identifier,
          title: "original",
          description: "d",
          source: "MANUAL",
          severity: "HIGH",
          createdBy: user,
          dueDate,
        },
      });
    }
    const risk = await rawPrisma.risk.create({
      data: { organizationId: org, title: "r", description: "d", severity: "HIGH" },
    });
    await rawPrisma.riskTreatment.create({
      data: {
        organizationId: org,
        riskId: risk.id,
        treatmentType: "REMEDIATE",
        justification: "j",
        decidedById: user,
        dueDate: YESTERDAY,
      },
    });
  }
});

afterAll(async () => {
  const where = { organizationId: { in: orgs } };
  await rawPrisma.auditLog.deleteMany({ where });
  await rawPrisma.riskTreatment.deleteMany({ where });
  await rawPrisma.risk.deleteMany({ where });
  await rawPrisma.finding.deleteMany({ where });
  await rawPrisma.user.deleteMany({ where });
  await rawPrisma.organization.deleteMany({ where: { id: { in: orgs } } });
  await db.$disconnect();
  await rawPrisma.$disconnect();
});

describe("organization filter fails closed", () => {
  it("rejects reads without a context", async () => {
    await expect(db.finding.findMany()).rejects.toThrow(/context required for reading Finding/);
    await expect(db.finding.count()).rejects.toThrow(/context required/);
  });

  it("filters the OrThrow variants", async () => {
    const foreign = await rawPrisma.finding.findFirstOrThrow({ where: { organizationId: orgB } });
    await runWithOrganizationContext(orgA, async () => {
      await expect(
        db.finding.findFirstOrThrow({ where: { id: foreign.id } })
      ).rejects.toMatchObject({ code: "P2025" });
      await expect(
        db.finding.findUniqueOrThrow({ where: { id: foreign.id } })
      ).rejects.toMatchObject({ code: "P2025" });
    });
  });

  it("filters the AndReturn variants", async () => {
    const updated = await runWithOrganizationContext(orgA, () =>
      db.finding.updateManyAndReturn({ data: { title: "changed" } })
    );
    expect(updated.map((f) => f.organizationId)).toEqual([orgA, orgA]);
    expect(
      await rawPrisma.finding.count({ where: { organizationId: orgB, title: "original" } })
    ).toBe(2);

    const [log] = await runWithOrganizationContext(orgA, () =>
      db.auditLog.createManyAndReturn({
        data: [
          {
            id: randomUUID(),
            organizationId: orgB, // must be overridden by the context
            action: "CREATE_RISK",
            entityType: "Test",
            entityId: "createManyAndReturn",
          },
        ],
      })
    );
    expect(log?.organizationId).toBe(orgA);
  });

  it("keeps the context for a query returned without being awaited", async () => {
    // Prisma queries are lazy, so without special handling this one would only
    // start after the context has ended.
    const rows = await runWithOrganizationContext(orgA, () => db.finding.findMany());
    expect(new Set(rows.map((f) => f.organizationId))).toEqual(new Set([orgA]));
  });

  it("runAsSystem allows cross-organization reads but not writes", async () => {
    const rows = await runAsSystem(() =>
      db.finding.findMany({ where: { organizationId: { in: orgs } } })
    );
    expect(new Set(rows.map((f) => f.organizationId))).toEqual(new Set(orgs));
    await expect(
      runAsSystem(() => db.finding.updateMany({ data: { title: "nope" } }))
    ).rejects.toThrow(/context required for updating Finding/);
  });

  it("createAuditLog records entries for callers without a context", async () => {
    await createAuditLog({
      organizationId: orgA,
      userId: null,
      action: "SEND_EVIDENCE_REQUEST_REMINDER",
      entityType: "Test",
      entityId: "no-context",
    });
    expect(
      await rawPrisma.auditLog.count({ where: { organizationId: orgA, entityId: "no-context" } })
    ).toBe(1);
  });
});

describe("SLA breach jobs", () => {
  const request = () => new NextRequest("http://localhost/api/cron", { method: "POST" });

  it("marks overdue findings in every organization and audits them", async () => {
    const response = await findingCron(request());
    expect(await response.json()).toMatchObject({ success: true, errors: [] });
    expect(response.status).toBe(200);

    for (const organizationId of orgs) {
      const breached = await rawPrisma.finding.findMany({
        where: { organizationId, slaBreached: true },
      });
      expect(breached.map((f) => f.identifier)).toEqual(["OVERDUE"]);
      const logs = await rawPrisma.auditLog.findMany({
        where: { organizationId, action: "FINDING_SLA_BREACHED" },
      });
      expect(logs.map((l) => [l.entityId, l.userId])).toEqual([[breached[0]!.id, null]]);
    }
  });

  it("marks overdue treatments in every organization and audits them", async () => {
    const response = await treatmentCron(request());
    expect(await response.json()).toMatchObject({ success: true, errors: [] });

    for (const organizationId of orgs) {
      expect(
        await rawPrisma.riskTreatment.count({ where: { organizationId, slaBreached: true } })
      ).toBe(1);
      expect(
        await rawPrisma.auditLog.count({
          where: { organizationId, action: "RISK_TREATMENT_SLA_BREACHED" },
        })
      ).toBe(1);
    }
  });

  it.each([
    ["finding", findingStats],
    ["treatment", treatmentStats],
  ])("requires the cron secret to read %s SLA statistics", async (_, getStats) => {
    const testEnv = env as { CRON_SECRET?: string };
    testEnv.CRON_SECRET = "s".repeat(32);
    try {
      expect((await getStats(request())).status).toBe(401);
      const authorized = request();
      authorized.headers.set("authorization", `Bearer ${testEnv.CRON_SECRET}`);
      const response = await getStats(authorized);
      expect(response.status).toBe(200);
      expect(await response.json()).toHaveProperty("stats");
    } finally {
      delete testEnv.CRON_SECRET;
    }
  });

  it("reports failures with a non-2xx status", async () => {
    const response = cronJobResponse({ errors: ["boom"] });
    expect(response.status).toBe(500);
    expect(await response.json()).toEqual({ success: false, errors: ["boom"] });
  });
});
