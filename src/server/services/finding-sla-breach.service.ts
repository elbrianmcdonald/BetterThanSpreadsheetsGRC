/**
 * Finding SLA Breach Detection Service
 *
 * Story 14.8: SLA Breach Detection Job
 *
 * Scheduled job to detect SLA breaches on findings and send notifications.
 */

import { db } from "@/server/db";
import { groupByOrganization } from "@/lib/group-by-organization";
import { runAsSystem, runWithOrganizationContext } from "@/server/db/middleware/organization-filter";
import { FindingStatus, AuditAction } from "@prisma/client";
import { PUBLISHED_FINDINGS_AND } from "@/server/services/findingVisibility";

interface SlaBreachResult {
  processedCount: number;
  breachedCount: number;
  errors: string[];
}

/**
 * Process SLA breaches for all organizations
 *
 * Story 14.8: SLA Breach Detection
 * AC1: Scheduled job runs daily (called by cron)
 * AC2: Queries findings with dueDate < today, slaBreached = false
 * AC3: Updates slaBreached = true for matching findings
 * AC4: Logs breach events for audit
 */
export async function processFindingSlaBreaches(): Promise<SlaBreachResult> {
  const result: SlaBreachResult = {
    processedCount: 0,
    breachedCount: 0,
    errors: [],
  };

  const now = new Date();

  try {
    // Find all open findings that are past due and not yet marked breached.
    // Unpublished assessment findings don't accrue register SLA breaches
    // (2026-07-06) — their clock starts when the assessment is approved.
    const overdueFindings = await runAsSystem(() => db.finding.findMany({
      where: {
        status: {
          in: [
            FindingStatus.NEW,
            FindingStatus.TRIAGED,
            FindingStatus.NEEDS_INFO,
          ],
        },
        dueDate: { lt: now },
        slaBreached: false,
        ...PUBLISHED_FINDINGS_AND,
      },
      select: {
        id: true,
        identifier: true,
        organizationId: true,
        title: true,
        dueDate: true,
        assigneeId: true,
        createdBy: true,
        assignee: { select: { email: true, name: true } },
        creator: { select: { email: true, name: true } },
      },
    }));

    result.processedCount = overdueFindings.length;

    if (overdueFindings.length === 0) {
      console.log("[SLA Breach] No overdue findings found");
      return result;
    }

    // Process each organization in its own context, so one failing organization
    // does not stop the others. The flag and its audit entry commit together.
    const byOrganization = groupByOrganization(overdueFindings);

    for (const [organizationId, findings] of byOrganization) {
      try {
        const count = await runWithOrganizationContext(organizationId, () =>
          db.$transaction(async (tx) => {
            const updated = await tx.finding.updateMany({
              where: { id: { in: findings.map((f) => f.id) } },
              data: { slaBreached: true },
            });
            await tx.auditLog.createMany({
              data: findings.map((finding) => ({
                id: crypto.randomUUID(),
                organizationId,
                userId: null, // system action
                action: AuditAction.FINDING_SLA_BREACHED,
                entityType: "Finding",
                entityId: finding.id,
                changes: {
                  identifier: finding.identifier,
                  title: finding.title,
                  dueDate: finding.dueDate?.toISOString(),
                  breachedAt: now.toISOString(),
                },
              })),
            });
            return updated.count;
          })
        );
        result.breachedCount += count;

        // TODO: Story 14.8 AC4 - Send notification to assignee and creator
        // This can be implemented by adding to the email queue
      } catch (orgError) {
        const errorMsg = `Failed to mark breaches for organization ${organizationId}: ${orgError instanceof Error ? orgError.message : "Unknown error"}`;
        console.error(`[SLA Breach] ${errorMsg}`);
        result.errors.push(errorMsg);
      }
    }

    console.log(
      `[SLA Breach] Processed ${result.processedCount} findings, marked ${result.breachedCount} as breached`
    );

    return result;
  } catch (error) {
    const errorMsg = `SLA breach processing failed: ${error instanceof Error ? error.message : "Unknown error"}`;
    console.error(`[SLA Breach] ${errorMsg}`);
    result.errors.push(errorMsg);
    return result;
  }
}

/**
 * Get SLA breach statistics
 */
export async function getSlaBreachStats() {
  const now = new Date();
  const threeDaysFromNow = new Date(now.getTime() + 3 * 24 * 60 * 60 * 1000);

  const [breached, atRisk, onTrack] = await runAsSystem(() => Promise.all([
    // Breached: past due or marked breached
    db.finding.count({
      where: {
        status: {
          in: [FindingStatus.NEW, FindingStatus.TRIAGED, FindingStatus.NEEDS_INFO],
        },
        OR: [{ slaBreached: true }, { dueDate: { lt: now } }],
        ...PUBLISHED_FINDINGS_AND,
      },
    }),
    // At Risk: due within 3 days
    db.finding.count({
      where: {
        status: {
          in: [FindingStatus.NEW, FindingStatus.TRIAGED, FindingStatus.NEEDS_INFO],
        },
        dueDate: { gte: now, lte: threeDaysFromNow },
        slaBreached: false,
        ...PUBLISHED_FINDINGS_AND,
      },
    }),
    // On Track: due more than 3 days out
    db.finding.count({
      where: {
        status: {
          in: [FindingStatus.NEW, FindingStatus.TRIAGED, FindingStatus.NEEDS_INFO],
        },
        dueDate: { gt: threeDaysFromNow },
        slaBreached: false,
        ...PUBLISHED_FINDINGS_AND,
      },
    }),
  ]));

  return { breached, atRisk, onTrack };
}
