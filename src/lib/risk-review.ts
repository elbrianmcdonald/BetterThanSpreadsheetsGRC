import type { RiskStatus } from "@prisma/client";

/**
 * Whether a risk is still waiting for a Manager or Administrator to sign it off.
 *
 * Until then it can't be assigned, treated or moved with "Change Status"; only
 * the submit, approve and return actions apply.
 */
export function isRiskUnreviewed(status: RiskStatus | string): boolean {
  return status === "DRAFT" || status === "PENDING_REVIEW";
}
