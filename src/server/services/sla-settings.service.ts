import type { Prisma, PrismaClient } from "@prisma/client";
import type { Threshold } from "@/lib/matrix";
import {
  DEFAULT_SLA_SETTINGS,
  daysForSeverity,
  daysFromNow,
  slaSettingsSchema,
  type SlaSettings,
} from "@/lib/sla-settings";

type Db = PrismaClient | Prisma.TransactionClient;

const asObject = (value: unknown): Record<string, unknown> =>
  value && typeof value === "object" && !Array.isArray(value)
    ? (value as Record<string, unknown>)
    : {};

export async function getSlaSettings(db: Db, organizationId: string): Promise<SlaSettings> {
  const organization = await db.organization.findUnique({
    where: { id: organizationId },
    select: { settings: true },
  });
  const parsed = slaSettingsSchema.safeParse(asObject(organization?.settings).slas ?? {});
  if (!parsed.success) {
    console.error(`[SLA settings] Unreadable for organization ${organizationId}; using defaults`);
    return DEFAULT_SLA_SETTINGS;
  }
  return parsed.data;
}

/** Saves the settings, leaving anything else in `Organization.settings` as it is. */
export async function saveSlaSettings(
  tx: Prisma.TransactionClient,
  organizationId: string,
  slas: SlaSettings,
): Promise<void> {
  const { settings } = await tx.organization.findUniqueOrThrow({
    where: { id: organizationId },
    select: { settings: true },
  });
  await tx.organization.update({
    where: { id: organizationId },
    data: { settings: { ...asObject(settings), slas } as Prisma.InputJsonObject },
  });
}

const FALLBACK_TREATMENT_DAYS: Record<string, number> = {
  critical: 7,
  high: 14,
  medium: 30,
  low: 90,
  "very low": 180,
};

/** The company setting first, then the matrix, then a built-in value. */
export function treatmentDaysFor(
  settings: SlaSettings,
  label: string | null | undefined,
  thresholds: Threshold[] = [],
): number {
  const key = label?.trim().toLowerCase();
  return (
    daysForSeverity(settings.treatmentDays, label) ??
    thresholds.find((t) => t.label.trim().toLowerCase() === key)?.slaDays ??
    FALLBACK_TREATMENT_DAYS[key ?? ""] ??
    30
  );
}

/** Published thresholds of the company's active matrices, the default matrix first. */
export async function getActiveThresholds(db: Db, organizationId: string) {
  const templates = await db.riskMatrixTemplate.findMany({
    where: { organizationId, isActive: true, currentVersionId: { not: null } },
    orderBy: [{ isDefault: "desc" }, { updatedAt: "desc" }],
    select: { id: true, currentVersion: { select: { thresholds: true } } },
  });
  return templates.map((t) => ({
    templateId: t.id,
    thresholds: (t.currentVersion?.thresholds as unknown as Threshold[] | null) ?? [],
  }));
}

/** Severity and days to treat a risk, as they apply today. */
export async function getTreatmentSla(
  db: Db,
  organizationId: string,
  risk: {
    severity: string;
    matrixVersionId: string | null;
    inherentScoreLabel: string | null;
    effectiveScoreLabel: string | null;
  },
): Promise<{ severity: string; days: number }> {
  const severity = risk.effectiveScoreLabel ?? risk.inherentScoreLabel ?? risk.severity;
  const [settings, active, locked] = await Promise.all([
    getSlaSettings(db, organizationId),
    getActiveThresholds(db, organizationId),
    risk.matrixVersionId
      ? db.riskMatrixVersion.findUnique({
          where: { id: risk.matrixVersionId },
          select: { templateId: true, thresholds: true },
        })
      : null,
  ]);
  // The risk's own matrix in its current version, then the version the risk was
  // scored with, then the default matrix.
  const thresholds = [
    ...(active.find((t) => t.templateId === locked?.templateId)?.thresholds ?? []),
    ...((locked?.thresholds as unknown as Threshold[] | undefined) ?? []),
    ...(active[0]?.thresholds ?? []),
  ];
  return { severity, days: treatmentDaysFor(settings, severity, thresholds) };
}

/** Due date for a finding that enters the register now, if its severity has an SLA. */
export function findingDueDate(
  settings: SlaSettings,
  finding: { severity: string; severityLabel?: string | null },
): Date | null {
  const days = daysForSeverity(settings.findingDays, finding.severityLabel ?? finding.severity);
  return days ? daysFromNow(days) : null;
}
