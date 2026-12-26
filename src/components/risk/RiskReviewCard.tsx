"use client";

/**
 * Review status and next step for a risk that has not been approved yet.
 *
 * - Pending review: approvers get Approve / Return, everyone else sees who it waits for.
 * - Draft: shows the reviewer's notes and lets the raiser submit it.
 */

import { Clock, Loader2, Send } from "lucide-react";
import type { UserRole } from "@prisma/client";
import { toast } from "sonner";

import { api } from "@/trpc/react";
import { APPROVE_ROLES } from "@/lib/auth/roles";
import { isRiskUnreviewed } from "@/lib/risk-review";
import { Button } from "@/components/ui/button";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { RiskReviewActions } from "./RiskReviewActions";

interface RiskReviewCardProps {
  risk: {
    id: string;
    title: string;
    status: string;
    createdById: string | null;
    assessorId: string | null;
    assessmentReviewNotes: string | null;
  };
  userId?: string;
  userRole?: UserRole;
  onChanged?: () => void;
}

export function RiskReviewCard({ risk, userId, userRole, onChanged }: RiskReviewCardProps) {
  const submit = api.risk.submitForReview.useMutation({
    onSuccess: () => {
      toast.success("Risk submitted for review");
      onChanged?.();
    },
    onError: (error) => toast.error(error.message || "Failed to submit risk"),
  });

  if (!userRole || !isRiskUnreviewed(risk.status)) return null;

  const canApprove = APPROVE_ROLES.includes(userRole);
  const isDraft = risk.status === "DRAFT";
  const canSubmit =
    canApprove || (!!userId && (risk.createdById === userId || risk.assessorId === userId));

  return (
    <Card>
      <CardHeader className="pb-3">
        <CardTitle className="flex items-center gap-2 text-sm font-medium">
          <Clock className="h-4 w-4" />
          Review
        </CardTitle>
      </CardHeader>
      <CardContent className="space-y-3 text-sm">
        <p className="text-muted-foreground">
          {isDraft
            ? "This risk is a draft. Submit it for review when it is ready."
            : canApprove
              ? "Approve this risk to open it and add it to the risk register."
              : "Waiting for a Manager or Administrator to approve this risk."}
        </p>
        {isDraft && risk.assessmentReviewNotes && (
          <div>
            <p className="font-medium">Changes requested</p>
            <p className="whitespace-pre-wrap break-words">{risk.assessmentReviewNotes}</p>
          </div>
        )}
        {isDraft && canSubmit && (
          <Button
            size="sm"
            disabled={submit.isPending}
            onClick={() => submit.mutate({ riskId: risk.id })}
          >
            {submit.isPending ? (
              <Loader2 className="mr-1 h-4 w-4 animate-spin" />
            ) : (
              <Send className="mr-1 h-4 w-4" />
            )}
            Submit for review
          </Button>
        )}
        {!isDraft && canApprove && (
          <RiskReviewActions riskId={risk.id} riskTitle={risk.title} onReviewed={onChanged} />
        )}
      </CardContent>
    </Card>
  );
}
