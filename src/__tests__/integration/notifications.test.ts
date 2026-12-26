/** The bell and the Review Queue count: who sees what. */

import { randomUUID } from "crypto";
import type { Prisma, UserRole } from "@prisma/client";
import { rawPrisma, db } from "@/server/db";
import { appRouter } from "@/server/api/root";
import { processTreatmentSlaBreaches } from "@/server/services/treatment-sla-breach.service";

const orgA = randomUUID();
const orgB = randomUUID();
const users: Record<string, { id: string; email: string; role: UserRole; organizationId: string }> = {};
const inDays = (days: number) => new Date(Date.now() + days * 86_400_000);

const list = (name: string) => {
  const user = users[name]!;
  return appRouter
    .createCaller({
      db,
      session: {
        user: { ...user, name, image: null, assignedFrameworks: [] },
        expires: inDays(1).toISOString(),
      },
      organizationId: user.organizationId,
      headers: new Headers(),
    })
    .notification.list();
};
const titles = async (name: string) =>
  (await list(name)).items.filter((i) => i.kind !== "Backups").map((i) => i.title);

async function risk(title: string, data: Partial<Prisma.RiskUncheckedCreateInput> = {}) {
  const organizationId = data.organizationId ?? orgA;
  return rawPrisma.risk.create({
    data: {
      id: randomUUID(),
      title,
      description: title,
      severity: "HIGH",
      status: "OPEN",
      organizationId,
      createdById: users.analyst!.id,
      updatedAt: new Date(),
      ...data,
    } as Prisma.RiskUncheckedCreateInput,
  });
}
const treatment = (riskId: string, dueDate: Date, data: object = {}) =>
  rawPrisma.riskTreatment.create({
    data: {
      organizationId: orgA,
      riskId,
      treatmentType: "REMEDIATE",
      justification: "x",
      decidedById: users.analyst!.id,
      dueDate,
      ...data,
    },
  });

beforeAll(async () => {
  for (const id of [orgA, orgB]) {
    await rawPrisma.organization.create({ data: { id, name: id, slug: id, updatedAt: new Date() } });
  }
  for (const [name, role, organizationId] of [
    ["analyst", "ANALYST", orgA],
    ["manager", "MANAGER", orgA],
    ["business", "BUSINESS_USER", orgA],
    ["outsider", "MANAGER", orgB],
  ] as const) {
    const id = randomUUID();
    const email = `${name}-${id}@notifications.test`;
    await rawPrisma.user.create({
      data: {
        id,
        email,
        platformRole: role === "BUSINESS_USER" ? null : role,
        organizationId,
        updatedAt: new Date(),
      },
    });
    users[name] = { id, email, role, organizationId };
  }

  await risk("Waiting 1", { status: "PENDING_REVIEW" });
  await risk("Waiting 2", { status: "PENDING_REVIEW" });
  const person = await rawPrisma.person.create({
    data: { organizationId: orgA, name: "Owner", email: users.business!.email.toUpperCase() },
  });
  await treatment((await risk("Overdue")).id, inDays(-2));
  await treatment((await risk("Due soon", { itOwnerId: person.id })).id, inDays(2));
  await treatment((await risk("Due later")).id, inDays(5));
  await treatment((await risk("Done")).id, inDays(-2), { completedAt: new Date() });
  await treatment((await risk("Closed", { status: "CLOSED" })).id, inDays(-2));
  await rawPrisma.evidenceRequest.create({
    data: {
      organizationId: orgA,
      recipientUserId: users.business!.id,
      requestedById: users.analyst!.id,
      dueDate: inDays(6),
      instructions: "Send the access review",
    },
  });
});

afterAll(async () => {
  await rawPrisma.organization.deleteMany({ where: { id: { in: [orgA, orgB] } } });
});

it("tells managers how many risks wait for review, and lists treatments due within 3 days", async () => {
  expect((await list("manager")).risksToReview).toBe(2);
  expect(await titles("manager")).toEqual(["2 risks are waiting for review", "Overdue", "Due soon"]);
});

it("does not count waiting risks for people who cannot approve them", async () => {
  expect((await list("analyst")).risksToReview).toBe(0);
  expect(await titles("analyst")).toEqual(["Overdue", "Due soon"]);
});

it("shows a business user only what is theirs", async () => {
  expect(await titles("business")).toEqual(["Due soon", "Send the access review"]);
});

it("shows nothing from another company", async () => {
  expect((await list("outsider")).risksToReview).toBe(0);
  expect(await titles("outsider")).toEqual([]);
});

it("flags overdue treatments without email in the app's own daily check", async () => {
  const result = await processTreatmentSlaBreaches({ sendEmails: false });
  expect(result.errors).toEqual([]);
  expect(
    await rawPrisma.riskTreatment.findFirst({ where: { organizationId: orgA, risk: { title: "Overdue" } } })
  ).toMatchObject({ slaBreached: true });
  expect(await rawPrisma.emailQueue.count({ where: { organizationId: orgA } })).toBe(0);
});
