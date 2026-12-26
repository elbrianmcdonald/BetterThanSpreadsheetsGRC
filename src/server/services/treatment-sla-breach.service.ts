/**
 * Treatment SLA Breach Detection Service
 *
 * Story 15.9: Risk Treatment SLA Enforcement
 * Story 16.8: Treatment SLA Display & Alerts
 *
 * Scheduled job to detect SLA breaches on risk treatments. The app runs it daily
 * without email; treatments due soon or overdue show under the bell instead (see
 * notification.service.ts). The cron endpoint also emails the risk owners and
 * GRC Analysts (AC9, AC10).
 */

import { db } from "@/server/db";
import { groupByOrganization } from "@/lib/group-by-organization";
import { runAsSystem, runWithOrganizationContext } from "@/server/db/middleware/organization-filter";
import { AuditAction, UserRole } from "@prisma/client";
import { enqueueEmail } from "./emailQueue.service";
import { renderSlaBreachedEmail } from "@/server/email/templates";

interface TreatmentSlaBreachResult {
  processedCount: number;
  breachedCount: number;
  errors: string[];
}

/**
 * Process treatment SLA breaches for all organizations
 *
 * Story 15.9: Treatment SLA Enforcement
 * AC1: Daily job checks treatment due dates
 * AC2: Marks slaBreached = true when overdue
 * AC3: Sends notification to risk owners
 * AC4: Logs breach events for audit
 */
export async function processTreatmentSlaBreaches({ sendEmails = true } = {}): Promise<TreatmentSlaBreachResult> {
  const result: TreatmentSlaBreachResult = {
    processedCount: 0,
    breachedCount: 0,
    errors: [],
  };

  const now = new Date();

  try {
    // Find all treatments that are past due and not yet marked breached
    const overdueTreatments = await runAsSystem(() => db.riskTreatment.findMany({
      where: {
        dueDate: { lt: now },
        slaBreached: false,
        completedAt: null, // Not completed
      },
      select: {
        id: true,
        organizationId: true,
        riskId: true,
        treatmentType: true,
        dueDate: true,
        decidedById: true,
        risk: {
          select: {
            title: true,
            itOwnerId: true,
            businessOwnerId: true,
            ITOwner: { select: { email: true, name: true } },
            BusinessOwner: { select: { email: true, name: true } },
          },
        },
      },
    }));

    result.processedCount = overdueTreatments.length;

    if (overdueTreatments.length === 0) {
      console.log("[Treatment SLA] No overdue treatments found");
      return result;
    }

    // Process each organization in its own context, so one failing organization
    // does not stop the others. The flag and its audit entry commit together.
    const byOrganization = groupByOrganization(overdueTreatments);

    for (const [organizationId, treatments] of byOrganization) {
      try {
        await runWithOrganizationContext(organizationId, async () => {
          const count = await db.$transaction(async (tx) => {
            const updated = await tx.riskTreatment.updateMany({
              where: { id: { in: treatments.map((t) => t.id) } },
              data: { slaBreached: true },
            });
            await tx.auditLog.createMany({
              data: treatments.map((treatment) => ({
                id: crypto.randomUUID(),
                organizationId,
                userId: null, // system action
                action: AuditAction.RISK_TREATMENT_SLA_BREACHED,
                entityType: "RiskTreatment",
                entityId: treatment.id,
                changes: {
                  riskId: treatment.riskId,
                  riskTitle: treatment.risk.title,
                  treatmentType: treatment.treatmentType,
                  dueDate: treatment.dueDate?.toISOString(),
                  breachedAt: now.toISOString(),
                },
              })),
            });
            return updated.count;
          });
          result.breachedCount += count;

          // Story 16.8 AC9, AC10: Send breach notification to risk owners and GRC Analysts
          for (const treatment of sendEmails ? treatments : []) {
            try {
              await sendSlaBreachedNotifications(treatment, now);
            } catch (notifyError) {
              const errorMsg = `Failed to notify breach for treatment ${treatment.id}: ${notifyError instanceof Error ? notifyError.message : "Unknown error"}`;
              console.error(`[Treatment SLA] ${errorMsg}`);
              result.errors.push(errorMsg);
            }
          }
        });
      } catch (orgError) {
        const errorMsg = `Failed to mark breaches for organization ${organizationId}: ${orgError instanceof Error ? orgError.message : "Unknown error"}`;
        console.error(`[Treatment SLA] ${errorMsg}`);
        result.errors.push(errorMsg);
      }
    }

    console.log(
      `[Treatment SLA] Processed ${result.processedCount} treatments, marked ${result.breachedCount} as breached`
    );

    return result;
  } catch (error) {
    const errorMsg = `Treatment SLA breach processing failed: ${error instanceof Error ? error.message : "Unknown error"}`;
    console.error(`[Treatment SLA] ${errorMsg}`);
    result.errors.push(errorMsg);
    return result;
  }
}

/**
 * Get treatment SLA breach statistics
 */
export async function getTreatmentSlaBreachStats() {
  const now = new Date();
  const threeDaysFromNow = new Date(now.getTime() + 3 * 24 * 60 * 60 * 1000);

  const [breached, atRisk, onTrack] = await runAsSystem(() => Promise.all([
    // Breached: past due or marked breached
    db.riskTreatment.count({
      where: {
        completedAt: null,
        OR: [{ slaBreached: true }, { dueDate: { lt: now } }],
      },
    }),
    // At Risk: due within 3 days
    db.riskTreatment.count({
      where: {
        completedAt: null,
        dueDate: { gte: now, lte: threeDaysFromNow },
        slaBreached: false,
      },
    }),
    // On Track: due more than 3 days out
    db.riskTreatment.count({
      where: {
        completedAt: null,
        dueDate: { gt: threeDaysFromNow },
        slaBreached: false,
      },
    }),
  ]));

  return { breached, atRisk, onTrack };
}

/**
 * Send SLA breached notifications to risk owners and GRC analysts
 * Story 16.8 AC9, AC10
 */
async function sendSlaBreachedNotifications(
  treatment: {
    id: string;
    organizationId: string;
    riskId: string;
    treatmentType: string;
    dueDate: Date | null;
    risk: {
      title: string;
      description?: string | null;
      severity?: string | null;
      itOwnerId?: string | null;
      businessOwnerId?: string | null;
      ITOwner?: { email: string | null; name: string | null } | null;
      BusinessOwner?: { email: string | null; name: string | null } | null;
    };
  },
  now: Date
): Promise<void> {
  if (!treatment.dueDate) return;

  const daysOverdue = Math.floor(
    (now.getTime() - treatment.dueDate.getTime()) / (1000 * 60 * 60 * 24)
  );

  // Get organization name
  const org = await db.organization.findUnique({
    where: { id: treatment.organizationId },
    select: { name: true },
  });

  // Get GRC Analysts for the organization
  const grcAnalysts = await db.user.findMany({
    where: {
      organizationId: treatment.organizationId,
      platformRole: UserRole.ANALYST,
      disabledAt: null,
    },
    select: { id: true, email: true, name: true },
  });

  // Collect recipients (risk owners + GRC analysts)
  const recipients: { email: string; name: string; role: string }[] = [];

  if (treatment.risk.ITOwner?.email) {
    recipients.push({
      email: treatment.risk.ITOwner.email,
      name: treatment.risk.ITOwner.name ?? "IT Owner",
      role: "IT_OWNER",
    });
  }

  if (treatment.risk.BusinessOwner?.email) {
    recipients.push({
      email: treatment.risk.BusinessOwner.email,
      name: treatment.risk.BusinessOwner.name ?? "Business Owner",
      role: "BUSINESS_OWNER",
    });
  }

  for (const analyst of grcAnalysts) {
    if (analyst.email && !recipients.some((r) => r.email === analyst.email)) {
      recipients.push({
        email: analyst.email,
        name: analyst.name ?? "GRC Analyst",
        role: "GRC_ANALYST",
      });
    }
  }

  // Send email to each recipient
  for (const recipient of recipients) {
    try {
      const emailContent = renderSlaBreachedEmail({
        riskId: treatment.riskId,
        riskTitle: treatment.risk.title,
        severity: treatment.risk.severity ?? "Medium",
        treatmentType: treatment.treatmentType,
        dueDate: treatment.dueDate,
        daysOverdue,
        recipientName: recipient.name,
        recipientRole: recipient.role,
        description: treatment.risk.description ?? "",
        organizationName: org?.name ?? "Your Organization",
      });

      await enqueueEmail({
        to: recipient.email,
        subject: emailContent.subject,
        htmlContent: emailContent.html,
        textContent: emailContent.text,
        emailType: "SLA_BREACHED",
        relatedEntityType: "RiskTreatment",
        relatedEntityId: treatment.id,
        organizationId: treatment.organizationId,
      });

      console.log(`[Treatment SLA] Breach notification queued for ${recipient.email}`);
    } catch (error) {
      console.error(
        `[Treatment SLA] Failed to queue breach notification for ${recipient.email}:`,
        error
      );
    }
  }
}
