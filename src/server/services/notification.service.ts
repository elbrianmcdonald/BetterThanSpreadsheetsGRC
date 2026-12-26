/**
 * What the bell in the top bar shows a user in the current company. Worked out
 * from the records themselves on each request, so an entry disappears once the
 * work is done and nothing is stored or emailed.
 */

import {
  AssessmentTaskStatus,
  EvidenceRequestStatus,
  FindingStatus,
  RiskStatus,
  UserRole,
  type PrismaClient,
} from "@prisma/client";
import { env } from "@/env";
import { can } from "@/lib/auth/roles";
import { daysFromNow } from "@/lib/sla-settings";
import { isBackupOverdue, listAutomaticBackups } from "@/server/services/backup.service";
import { PUBLISHED_FINDINGS_AND } from "@/server/services/findingVisibility";
import { getSlaSettings } from "@/server/services/sla-settings.service";

const MAX_PER_KIND = 50;

export interface NotificationItem {
  id: string;
  kind: string;
  title: string;
  href: string;
  dueDate: Date | null;
}

export async function getNotifications(
  db: PrismaClient,
  user: { id: string; email?: string | null; role: UserRole; organizationId: string },
  now = new Date(),
): Promise<{ risksToReview: number; items: NotificationItem[] }> {
  const { organizationId } = user;
  const { atRiskDays, assignmentWarningDays } = await getSlaSettings(db, organizationId);
  const within = (days: number) => ({ lte: daysFromNow(days, now) });
  const soonestFirst = { orderBy: { dueDate: "asc" as const }, take: MAX_PER_KIND };
  const mine = { email: { equals: user.email ?? "", mode: "insensitive" as const }, isActive: true };

  const [risksToReview, treatments, findings, tasks, maturity, compliance, evidenceRequests, backupOverdue] =
    await Promise.all([
      can(user.role, "approve")
        ? db.risk.count({ where: { organizationId, status: RiskStatus.PENDING_REVIEW } })
        : 0,
      // Staff see every treatment in the company, others the ones they own.
      db.riskTreatment.findMany({
        where: {
          organizationId,
          completedAt: null,
          dueDate: within(atRiskDays),
          risk: { status: { not: RiskStatus.CLOSED } },
          ...(can(user.role, "write")
            ? {}
            : {
                OR: [
                  { assignedTo: mine },
                  { risk: { ITOwner: mine } },
                  { risk: { BusinessOwner: mine } },
                ],
              }),
        },
        select: { id: true, riskId: true, dueDate: true, risk: { select: { title: true } } },
        ...soonestFirst,
      }),
      db.finding.findMany({
        where: {
          organizationId,
          assigneeId: user.id,
          status: { in: [FindingStatus.NEW, FindingStatus.TRIAGED, FindingStatus.NEEDS_INFO] },
          dueDate: within(assignmentWarningDays),
          ...PUBLISHED_FINDINGS_AND,
        },
        select: { id: true, title: true, dueDate: true },
        ...soonestFirst,
      }),
      db.assessmentTask.findMany({
        where: {
          organizationId,
          assignedToId: user.id,
          status: { in: [AssessmentTaskStatus.PENDING, AssessmentTaskStatus.IN_PROGRESS] },
          dueDate: within(assignmentWarningDays),
        },
        select: { id: true, title: true, dueDate: true },
        ...soonestFirst,
      }),
      db.assessorAssignment.findMany({
        where: {
          userId: user.id,
          status: { in: ["PENDING", "IN_PROGRESS"] },
          assessment: { organizationId, targetDate: within(assignmentWarningDays) },
        },
        select: { id: true, assessment: { select: { id: true, name: true, targetDate: true } } },
        take: MAX_PER_KIND,
      }),
      db.complianceAssessment.findMany({
        where: {
          organizationId,
          assessorId: user.id,
          status: { in: ["DRAFT", "IN_PROGRESS"] },
          dueDate: within(assignmentWarningDays),
        },
        select: { id: true, name: true, dueDate: true },
        ...soonestFirst,
      }),
      db.evidenceRequest.findMany({
        where: {
          organizationId,
          recipientUserId: user.id,
          status: EvidenceRequestStatus.PENDING,
          deletedAt: null,
          dueDate: within(assignmentWarningDays),
        },
        select: { id: true, instructions: true, dueDate: true },
        ...soonestFirst,
      }),
      can(user.role, "administer") && env.WORKER_ENABLED
        ? listAutomaticBackups().then(
            (backups) => isBackupOverdue(backups, now),
            () => true, // the folder cannot be read
          )
        : false,
    ]);

  const items: NotificationItem[] = [
    ...treatments.map((t) => ({
      id: `treatment-${t.id}`,
      kind: "Risk treatment",
      title: t.risk.title,
      href: `/risks/${t.riskId}/treatment`,
      dueDate: t.dueDate,
    })),
    ...findings.map((f) => ({
      id: `finding-${f.id}`,
      kind: "Finding",
      title: f.title,
      href: `/findings/${f.id}`,
      dueDate: f.dueDate,
    })),
    ...tasks.map((t) => ({
      id: `task-${t.id}`,
      kind: "Assessment task",
      title: t.title,
      href: "/assignments/my-assignments",
      dueDate: t.dueDate,
    })),
    ...maturity.map(({ id, assessment }) => ({
      id: `maturity-${id}`,
      kind: "Maturity assessment",
      title: assessment.name,
      href: `/maturity/${assessment.id}`,
      dueDate: assessment.targetDate,
    })),
    ...compliance.map((a) => ({
      id: `compliance-${a.id}`,
      kind: "Compliance assessment",
      title: a.name,
      href: `/compliance/assessments/${a.id}`,
      dueDate: a.dueDate,
    })),
    ...evidenceRequests.map((r) => ({
      id: `evidence-${r.id}`,
      kind: "Evidence request",
      title: r.instructions,
      href: `/evidence-requests/${r.id}`,
      dueDate: r.dueDate,
    })),
  ].sort((a, b) => (a.dueDate?.getTime() ?? 0) - (b.dueDate?.getTime() ?? 0));

  if (risksToReview > 0) {
    items.unshift({
      id: "review-queue",
      kind: "Review Queue",
      title: risksToReview === 1 ? "1 risk is waiting for review" : `${risksToReview} risks are waiting for review`,
      href: "/risks/review-queue",
      dueDate: null,
    });
  }
  if (backupOverdue) {
    items.unshift({
      id: "backup",
      kind: "Backups",
      title: "The weekly backup did not run",
      href: "/admin/backups",
      dueDate: null,
    });
  }
  return { risksToReview, items };
}
