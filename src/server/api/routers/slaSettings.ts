import { AuditAction } from "@prisma/client";
import { createTRPCRouter, organizationProcedure, requireRole } from "@/server/api/trpc";
import { ADMIN_ROLES } from "@/lib/auth/roles";
import { DEFAULT_SLA_SETTINGS, slaSettingsSchema } from "@/lib/sla-settings";
import {
  getActiveThresholds,
  getSlaSettings,
  saveSlaSettings,
  treatmentDaysFor,
} from "@/server/services/sla-settings.service";

export const slaSettingsRouter = createTRPCRouter({
  get: organizationProcedure.query(({ ctx }) => getSlaSettings(ctx.db, ctx.organizationId!)),

  /** Every severity in the company's matrices, most severe first. */
  severities: organizationProcedure.use(requireRole([...ADMIN_ROLES])).query(async ({ ctx }) => {
    const matrices = await getActiveThresholds(ctx.db, ctx.organizationId!);
    const byLabel = new Map<string, { label: string; matrixDays: number; rank: number }>();
    for (const { thresholds } of matrices) {
      for (const threshold of thresholds) {
        const key = threshold.label.trim().toLowerCase();
        if (byLabel.has(key)) continue;
        byLabel.set(key, {
          label: threshold.label.trim(),
          matrixDays: treatmentDaysFor(DEFAULT_SLA_SETTINGS, threshold.label, [threshold]),
          rank: threshold.minValue / Math.max(...thresholds.map((t) => t.maxValue)),
        });
      }
    }
    if (byLabel.size === 0) {
      ["High", "Medium", "Low"].forEach((label, i) =>
        byLabel.set(label.toLowerCase(), {
          label,
          matrixDays: treatmentDaysFor(DEFAULT_SLA_SETTINGS, label),
          rank: -i,
        }),
      );
    }
    return [...byLabel.values()]
      .sort((a, b) => b.rank - a.rank)
      .map(({ label, matrixDays }) => ({ label, matrixDays }));
  }),

  update: organizationProcedure
    .use(requireRole([...ADMIN_ROLES]))
    .input(slaSettingsSchema)
    .mutation(async ({ ctx, input }) => {
      const before = await getSlaSettings(ctx.db, ctx.organizationId!);
      await ctx.db.$transaction(async (tx) => {
        await saveSlaSettings(tx, ctx.organizationId!, input);
        await tx.auditLog.create({
          data: {
            id: crypto.randomUUID(),
            organizationId: ctx.organizationId!,
            userId: ctx.session!.user.id,
            action: AuditAction.SYSTEM_CONFIGURATION_CHANGED,
            entityType: "SlaSettings",
            entityId: ctx.organizationId!,
            changes: { before, after: input },
            actorName: ctx.session!.user.name,
            actorRole: ctx.session!.user.role,
          },
        });
      });
      return input;
    }),
});
