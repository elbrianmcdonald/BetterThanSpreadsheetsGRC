/**
 * Risk review workflow: a risk raised by an analyst needs a Manager's or
 * Administrator's approval before it opens and enters the risk register.
 */

import { randomUUID } from "crypto";
import { Severity, type UserRole } from "@prisma/client";

import { db, rawPrisma } from "@/server/db";
import { runWithOrganizationContext } from "@/server/db/middleware/organization-filter";
import { appRouter } from "@/server/api/root";

const SCALES = {
  likelihood: [1, 2, 3, 4, 5].map((v) => ({ value: v, label: String(v) })),
  impact: [1, 2, 3, 4, 5].map((v) => ({ value: v, label: String(v) })),
};
const THRESHOLDS = [
  { minValue: 0, maxValue: 6, label: "Low", color: "#22C55E", sortOrder: 0, slaDays: 90 },
  { minValue: 6, maxValue: 12, label: "Medium", color: "#EAB308", sortOrder: 1, slaDays: 30 },
  { minValue: 12, maxValue: 20, label: "High", color: "#F97316", sortOrder: 2, slaDays: 14 },
  { minValue: 20, maxValue: 25.1, label: "Critical", color: "#EF4444", sortOrder: 3, slaDays: 7 },
];

let org: { id: string };
let otherOrg: { id: string };
let versionId: string;
let analyst: TestUser;
let otherAnalyst: TestUser;
let manager: TestUser;
let admin: TestUser;
let businessUser: TestUser;
let outsideManager: TestUser;

interface TestUser {
  id: string;
  email: string;
  name: string;
  role: UserRole;
  organizationId: string;
}

const as = (user: TestUser) =>
  appRouter.createCaller({
    db,
    session: {
      user: { ...user, image: null, assignedFrameworks: [] },
      expires: new Date(Date.now() + 86400000).toISOString(),
    },
    organizationId: user.organizationId,
    headers: new Headers(),
  });

async function createOrg() {
  const id = randomUUID();
  return db.organization.create({
    data: { id, name: `Review ${id}`, slug: `review-${id}`, updatedAt: new Date() },
  });
}

async function createUser(role: UserRole, organizationId: string): Promise<TestUser> {
  const id = randomUUID();
  const email = `${id}@review.test`;
  const name = `Review ${role}`;
  await db.user.create({
    data: {
      id,
      email,
      name,
      platformRole: role === "BUSINESS_USER" ? null : role,
      organizationId,
      updatedAt: new Date(),
    },
  });
  return { id, email, name, role, organizationId };
}

/** Raise a risk through the endpoint behind the New Risk form. */
async function raise(user: TestUser) {
  const risk = await as(user).risk.createAggregateRisk({
    title: "Unencrypted backups",
    description: "Database backups are stored without encryption.",
    matrixVersionId: versionId,
    manualLikelihood: 4,
    manualImpact: 4,
  });
  return risk!.id;
}

const getRisk = (id: string) => rawPrisma.risk.findUniqueOrThrow({ where: { id } });
const getEntry = (riskId: string) =>
  rawPrisma.riskRegisterEntry.findUnique({ where: { riskId } });

beforeAll(async () => {
  org = await createOrg();
  otherOrg = await createOrg();
  analyst = await createUser("ANALYST", org.id);
  otherAnalyst = await createUser("ANALYST", org.id);
  manager = await createUser("MANAGER", org.id);
  admin = await createUser("ADMINISTRATOR", org.id);
  businessUser = await createUser("BUSINESS_USER", org.id);
  outsideManager = await createUser("MANAGER", otherOrg.id);

  const templateId = randomUUID();
  versionId = randomUUID();
  await runWithOrganizationContext(org.id, async () => {
    await db.riskMatrixTemplate.create({
      data: {
        id: templateId,
        organizationId: org.id,
        name: "Review 5×5",
        dimensionCount: 2,
        gridSize: 5,
        outputScaleMax: 25,
        isActive: true,
        isDefault: true,
        updatedAt: new Date(),
      },
    });
    await db.riskMatrixVersion.create({
      data: {
        id: versionId,
        templateId,
        versionNumber: 1,
        scales: SCALES as never,
        thresholds: THRESHOLDS as never,
        isActive: true,
        publishedAt: new Date(),
      },
    });
    await db.riskMatrixTemplate.update({
      where: { id: templateId },
      data: { currentVersionId: versionId },
    });
  });
});

afterAll(async () => {
  // Let fire-and-forget audit entries land before removing their users.
  await new Promise((resolve) => setTimeout(resolve, 300));
  for (const { id } of [org, otherOrg]) {
    await db.$executeRaw`DELETE FROM "RiskRegisterEntry" WHERE "organizationId" = ${id}`;
    await db.$executeRaw`DELETE FROM "Risk" WHERE "organizationId" = ${id}`;
    await db.$executeRaw`UPDATE "RiskMatrixTemplate" SET "currentVersionId" = NULL WHERE "organizationId" = ${id}`;
    await db.$executeRaw`DELETE FROM "RiskMatrixVersion" WHERE "templateId" IN (SELECT id FROM "RiskMatrixTemplate" WHERE "organizationId" = ${id})`;
    await db.$executeRaw`DELETE FROM "RiskMatrixTemplate" WHERE "organizationId" = ${id}`;
    await db.$executeRaw`DELETE FROM "AuditLog" WHERE "organizationId" = ${id}`;
    await db.$executeRaw`DELETE FROM "Person" WHERE "organizationId" = ${id}`;
    await db.$executeRaw`DELETE FROM "User" WHERE "organizationId" = ${id}`;
    await db.$executeRaw`DELETE FROM "Organization" WHERE id = ${id}`;
  }
});

describe("raising a risk", () => {
  it("sends an analyst's risk to review and keeps it out of the register", async () => {
    const id = await raise(analyst);

    const risk = await getRisk(id);
    expect(risk.status).toBe("PENDING_REVIEW");
    expect(risk.assessmentSubmittedAt).not.toBeNull();
    expect(await getEntry(id)).toBeNull();
  });

  it.each(["manager", "admin"])("opens a risk raised by a %s and registers it", async (who) => {
    const user = who === "manager" ? manager : admin;
    const id = await raise(user);

    expect((await getRisk(id)).status).toBe("OPEN");
    expect((await getEntry(id))?.ownerId).toBe(user.id);
  });

  it("applies the same rule to CSV imports", async () => {
    const title = `Imported ${randomUUID()}`;
    const result = await as(analyst).risk.importRisks({
      rows: [{ title, description: "Imported risk", severity: Severity.LOW }],
    });

    expect(result).toMatchObject({ created: 1, pendingReview: true });
    const risk = await rawPrisma.risk.findFirstOrThrow({ where: { title } });
    expect(risk.status).toBe("PENDING_REVIEW");
    expect(risk.assessmentSubmittedAt).not.toBeNull();
  });
});

describe("reviewing a risk", () => {
  it("lists pending risks for managers and administrators only", async () => {
    const id = await raise(analyst);

    for (const user of [manager, admin]) {
      const queue = await as(user).risk.getReviewQueue({ pageSize: 100 });
      expect(queue.risks.find((r) => r.id === id)?.CreatedBy?.id).toBe(analyst.id);
    }
    for (const user of [analyst, businessUser]) {
      await expect(as(user).risk.getReviewQueue({})).rejects.toMatchObject({ code: "FORBIDDEN" });
    }
    const outside = await as(outsideManager).risk.getReviewQueue({});
    expect(outside.total).toBe(0);
  });

  it("opens and registers an approved risk under the person who raised it", async () => {
    const id = await raise(analyst);
    await as(manager).risk.approveAssessment({ riskId: id });

    const risk = await getRisk(id);
    expect(risk.status).toBe("OPEN");
    expect(risk.assessmentReviewerId).toBe(manager.id);
    expect((await getEntry(id))?.ownerId).toBe(analyst.id);

    const history = await rawPrisma.riskStatusHistory.findMany({ where: { riskId: id } });
    expect(history).toHaveLength(1);
    expect(history[0]).toMatchObject({ oldStatus: "PENDING_REVIEW", newStatus: "OPEN" });
  });

  it("lets only one of two simultaneous decisions through", async () => {
    const id = await raise(analyst);
    const results = await Promise.allSettled([
      as(manager).risk.approveAssessment({ riskId: id }),
      as(admin).risk.rejectAssessment({ riskId: id, notes: "Needs detail" }),
    ]);

    expect(results.filter((r) => r.status === "fulfilled")).toHaveLength(1);
    const { status } = await getRisk(id);
    expect((await getEntry(id)) !== null).toBe(status === "OPEN");
  });

  it("returns a risk with notes, and the analyst can submit it again", async () => {
    const id = await raise(analyst);
    await as(manager).risk.rejectAssessment({ riskId: id, notes: "Add affected systems" });

    expect(await getRisk(id)).toMatchObject({
      status: "DRAFT",
      assessmentReviewNotes: "Add affected systems",
      assessmentRevisionCount: 1,
    });

    await expect(
      as(otherAnalyst).risk.submitForReview({ riskId: id })
    ).rejects.toMatchObject({ code: "FORBIDDEN" });

    await as(analyst).risk.submitForReview({ riskId: id });
    expect((await getRisk(id)).status).toBe("PENDING_REVIEW");
  });

  it("requires notes to return a risk", async () => {
    const id = await raise(analyst);
    await expect(
      as(manager).risk.rejectAssessment({ riskId: id, notes: "   " })
    ).rejects.toMatchObject({ code: "BAD_REQUEST" });
  });

  it("does not let a manager in another organization decide", async () => {
    const id = await raise(analyst);
    await expect(
      as(outsideManager).risk.approveAssessment({ riskId: id })
    ).rejects.toMatchObject({ code: "NOT_FOUND" });
    expect((await getRisk(id)).status).toBe("PENDING_REVIEW");
  });
});

describe("ways around the review", () => {
  let id: string;
  beforeAll(async () => {
    id = await raise(analyst);
  });
  afterEach(async () => {
    expect((await getRisk(id)).status).toBe("PENDING_REVIEW");
    expect(await getEntry(id)).toBeNull();
  });

  it("an analyst can't approve or return a risk", async () => {
    await expect(
      as(analyst).risk.approveAssessment({ riskId: id })
    ).rejects.toMatchObject({ code: "FORBIDDEN" });
    await expect(
      as(analyst).risk.rejectAssessment({ riskId: id, notes: "x" })
    ).rejects.toMatchObject({ code: "FORBIDDEN" });
  });

  it("Change Status can't open it", async () => {
    for (const user of [analyst, manager]) {
      await expect(
        as(user).risk.updateRiskStatus({ riskId: id, newStatus: "OPEN" })
      ).rejects.toMatchObject({ code: "BAD_REQUEST" });
      const { transitions } = await as(user).risk.getAvailableTransitions({ riskId: id });
      expect(transitions).toEqual([]);
    }
  });

  it("assigning an owner can't move it on", async () => {
    const person = await runWithOrganizationContext(org.id, () =>
      db.person.create({ data: { organizationId: org.id, name: "Owner" } })
    );
    await expect(
      as(analyst).risk.assignRisk({ riskId: id, itOwnerId: person.id })
    ).rejects.toMatchObject({ code: "BAD_REQUEST" });
  });

  it("treatment can't start", async () => {
    await expect(
      as(otherAnalyst).risk.createTreatment({
        riskId: id,
        treatmentType: "ACCEPT",
        justification: "Accepting early",
      })
    ).rejects.toMatchObject({ code: "BAD_REQUEST" });
  });
});
