/**
 * Deadlines an administrator can change for their company (Administration →
 * SLAs & Due Dates). Stored in `Organization.settings.slas`; anything missing
 * uses the default here. Changing one affects new due dates only.
 */

import { z } from "zod";

const DAY_MS = 24 * 60 * 60 * 1000;

const days = (fallback: number) => z.number().int().min(1).max(365).default(fallback);
const months = (fallback: number) => z.number().int().min(1).max(60).default(fallback);
/** Severity label in lower case → days. */
const daysBySeverity = z
  .record(z.string().trim().toLowerCase().min(1).max(100), z.number().int().min(1).max(365))
  .default({});

export const slaSettingsSchema = z.object({
  /** A severity left out uses the days set on the risk matrix. */
  treatmentDays: daysBySeverity,
  /** A severity left out gives findings no due date. */
  findingDays: daysBySeverity,

  riskAssessmentDays: days(14),
  returnedRiskDays: days(7),
  evidenceRequestDays: days(7),
  planEvidenceRequestDays: days(30),

  /** By the highest severity found in the assessment. */
  reassessmentMonths: z
    .object({ HIGH: months(12), MEDIUM: months(18), LOW: months(24) })
    .default({}),
  vendorReviewMonths: z
    .object({ CRITICAL: months(6), HIGH: months(12), MEDIUM: months(18), LOW: months(24) })
    .default({}),

  /** Treatments and findings count as "At Risk" this many days before they are due. */
  atRiskDays: days(3),
  /** Assignments appear under the bell this many days before they are due. */
  assignmentWarningDays: days(7),
});

export type SlaSettings = z.infer<typeof slaSettingsSchema>;

export const DEFAULT_SLA_SETTINGS: SlaSettings = slaSettingsSchema.parse({});

/** Days for a severity label ("High", "HIGH"), or null if none are set. */
export function daysForSeverity(
  bySeverity: Record<string, number>,
  label: string | null | undefined,
): number | null {
  return bySeverity[label?.trim().toLowerCase() ?? ""] ?? null;
}

export const daysFromNow = (count: number, from = new Date()) =>
  new Date(from.getTime() + count * DAY_MS);

export function monthsFromNow(count: number, from = new Date()): Date {
  const date = new Date(from);
  date.setMonth(date.getMonth() + count);
  return date;
}
