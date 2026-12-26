/** Deadlines an administrator can change, and the places that use them. */

import { randomUUID } from "crypto";
import { AuditAction, type Prisma, type UserRole } from "@prisma/client";
import { DEFAULT_SLA_SETTINGS } from "@/lib/sla-settings";
import { appRouter } from "@/server/api/root";
import { db, rawPrisma } from "@/server/db";

const orgA = randomUUID();
const orgB = randomUUID();
const users: Record<string, { id: string; email: string; role: UserRole; organizationId: string }> = {};
const DAY = 86_400_000;
const daysUntil = (date: Date | null | undefined) =>
  date ? Math.round((date.getTime() - Date.now()) / DAY) : null;

const as = (name: string) => {
  const user = users[name]!;
  return appRouter.createCaller({
    db,
    session: {
      user: { ...user, name, image: null, assignedFrameworks: [] },
      expires: new Date(Date.now() + DAY).toISOString(),
    },
    organizationId: user.organizationId,
    headers: new Headers(),
  });
};
const save = (changes: Partial<typeof DEFAULT_SLA_SETTINGS>) =>
  as("admin").slaSettings.update({ ...DEFAULT_SLA_SETTINGS, ...changes });

const thresholds = [
  { label: "Low", slaDays: 80 },
  { label: "High", slaDays: 20 },
  { label: "Severe", slaDays: 5 },
].map((t, i) => ({ ...t, minValue: i * 8, maxValue: (i + 1) * 8, color: "#EF4444", sortOrder: i }));

const risk = (data: Partial<Prisma.RiskUncheckedCreateInput> = {}) =>
  rawPrisma.risk.create({
    data: {
      id: randomUUID(),
      title: "Risk",
      description: "Risk",
      severity: "HIGH",
      status: "OPEN",
      organizationId: orgA,
      createdById: users.analyst!.id,
      updatedAt: new Date(),
      ...data,
    } as Prisma.RiskUncheckedCreateInput,
  });
const treat = (riskId: string, extra: { slaDays?: number; treatmentType?: "ACCEPT" } = {}) =>
  as("manager").risk.createTreatment({
    riskId,
    treatmentType: "REMEDIATE",
    justification: "Fix it",
    ...extra,
  });
const finding = (severity: "HIGH" | "LOW") =>
  as("analyst").finding.create({
    title: "A finding with a title",
    description: "A finding with a long enough description",
    source: "MANUAL",
    severity,
  } as never);

beforeAll(async () => {
  for (const id of [orgA, orgB]) {
    await rawPrisma.organization.create({
      data: { id, name: id, slug: id, updatedAt: new Date(), settings: { other: "kept" } },
    });
  }
  for (const [name, role, organizationId] of [
    ["admin", "ADMINISTRATOR", orgA],
    ["analyst", "ANALYST", orgA],
    ["manager", "MANAGER", orgA],
    ["outsider", "ANALYST", orgB],
  ] as const) {
    const id = randomUUID();
    const email = `${name}-${id}@sla.test`;
    await rawPrisma.user.create({
      data: { id, email, platformRole: role, organizationId, updatedAt: new Date() },
    });
    users[name] = { id, email, role, organizationId };
  }
  const template = await rawPrisma.riskMatrixTemplate.create({
    data: {
      organizationId: orgA,
      name: "Default",
      isDefault: true,
      dimensionCount: 2,
      gridSize: 3,
      outputScaleMax: 24,
    } as Prisma.RiskMatrixTemplateUncheckedCreateInput,
  });
  const version = await rawPrisma.riskMatrixVersion.create({
    data: {
      templateId: template.id,
      versionNumber: 1,
      scales: {},
      thresholds,
      isActive: true,
      publishedAt: new Date(),
    },
  });
  await rawPrisma.riskMatrixTemplate.update({
    where: { id: template.id },
    data: { currentVersionId: version.id },
  });
});

beforeEach(() => save({}));

it("only lets administrators change them, and keeps an audit entry", async () => {
  await expect(as("manager").slaSettings.update(DEFAULT_SLA_SETTINGS)).rejects.toMatchObject({
    code: "FORBIDDEN",
  });
  await expect(save({ returnedRiskDays: 0 })).rejects.toMatchObject({ code: "BAD_REQUEST" });

  await save({ returnedRiskDays: 12 });
  expect((await as("analyst").slaSettings.get()).returnedRiskDays).toBe(12);
  expect(await as("outsider").slaSettings.get()).toEqual(DEFAULT_SLA_SETTINGS);
  const { settings } = await rawPrisma.organization.findUniqueOrThrow({ where: { id: orgA } });
  expect(settings).toMatchObject({ other: "kept", slas: { returnedRiskDays: 12 } });
  const entry = await rawPrisma.auditLog.findFirst({
    where: { organizationId: orgA, action: AuditAction.SYSTEM_CONFIGURATION_CHANGED },
    orderBy: { timestamp: "desc" },
  });
  expect(entry?.changes).toMatchObject({
    before: { returnedRiskDays: 7 },
    after: { returnedRiskDays: 12 },
  });
});

it("lists the severities of the company's matrix, most severe first", async () => {
  expect(await as("admin").slaSettings.severities()).toEqual([
    { label: "Severe", matrixDays: 5 },
    { label: "High", matrixDays: 20 },
    { label: "Low", matrixDays: 80 },
  ]);
});

describe("treatments", () => {
  it("use the matrix days until the company sets its own", async () => {
    const unscored = await risk(); // only the coarse severity, HIGH
    const scored = await risk({ inherentScoreLabel: "High", effectiveScoreLabel: "Severe" });
    expect((await treat(unscored.id)).slaDays).toBe(20);
    expect(daysUntil((await treat(scored.id)).dueDate)).toBe(5);

    await save({ treatmentDays: { SEVERE: 9 } });
    expect(await as("analyst").risk.getTreatmentSla({ riskId: scored.id })).toEqual({
      severity: "Severe",
      days: 9,
    });
    expect(daysUntil((await treat(scored.id)).dueDate)).toBe(9);
    expect((await treat(unscored.id)).slaDays).toBe(20);
  });

  it("keep a date the user picked, and give accepted risks none", async () => {
    const { id } = await risk();
    expect((await treat(id, { slaDays: 3 })).slaDays).toBe(3);
    expect((await treat(id, { treatmentType: "ACCEPT" })).dueDate).toBeNull();
  });

  it("do not show another company's risk", async () => {
    const { id } = await risk();
    await expect(as("outsider").risk.getTreatmentSla({ riskId: id })).rejects.toMatchObject({
      code: "NOT_FOUND",
    });
  });
});

it("gives a finding a due date only when its severity has an SLA", async () => {
  expect((await finding("HIGH")).dueDate).toBeNull();
  await save({ findingDays: { high: 10 } });
  expect(daysUntil((await finding("HIGH")).dueDate)).toBe(10);
  expect((await finding("LOW")).dueDate).toBeNull();
});

it("starts a finding's clock when its assessment is approved, and sets the reassessment", async () => {
  await save({
    findingDays: { high: 10 },
    reassessmentMonths: { HIGH: 3, MEDIUM: 18, LOW: 24 },
  });
  const project = await rawPrisma.riskAssessmentProject.create({
    data: {
      organizationId: orgA,
      subject: "Assessment",
      dueDate: new Date(),
      createdById: users.analyst!.id,
      assigneeId: users.analyst!.id,
      status: "IN_PROGRESS",
    } as Prisma.RiskAssessmentProjectUncheckedCreateInput,
  });
  await risk({ discoveryProjectId: project.id, discoveryStatus: "PENDING" });
  const pending = await as("analyst").finding.create({
    title: "Found in the assessment",
    description: "A finding with a long enough description",
    source: "MANUAL",
    severity: "HIGH",
    discoveryProjectId: project.id,
  } as never);
  expect(pending.dueDate).toBeNull();

  await as("admin").riskAssessmentProject.approve({ id: project.id });
  const published = await rawPrisma.finding.findUniqueOrThrow({ where: { id: pending.id } });
  expect(daysUntil(published.dueDate)).toBe(10);
  const approved = await rawPrisma.riskAssessmentProject.findUniqueOrThrow({
    where: { id: project.id },
  });
  const days = daysUntil(approved.reassessmentDueDate)!;
  expect(days).toBeGreaterThan(85);
  expect(days).toBeLessThan(95);
});

it("uses the company's early-warning windows under the bell", async () => {
  const { id } = await risk({ title: "Due in 8 days" });
  await treat(id, { slaDays: 8 });
  const shown = async () =>
    (await as("manager").notification.list()).items.some((i) => i.title === "Due in 8 days");
  expect(await shown()).toBe(false);
  await save({ atRiskDays: 9 });
  expect(await shown()).toBe(true);
});
