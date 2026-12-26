"use client";

/**
 * Approve / Return buttons for a risk that is pending review.
 *
 * Used on the review queue and the risk detail page. Render only for users with
 * the approve capability; the server enforces it as well.
 */

import { useState } from "react";
import { CheckCircle, Loader2, Undo2 } from "lucide-react";
import { toast } from "sonner";

import { api } from "@/trpc/react";
import { Button } from "@/components/ui/button";
import {
  Dialog,
  DialogContent,
  DialogDescription,
  DialogFooter,
  DialogHeader,
  DialogTitle,
} from "@/components/ui/dialog";
import { Label } from "@/components/ui/label";
import { Textarea } from "@/components/ui/textarea";

interface RiskReviewActionsProps {
  riskId: string;
  riskTitle: string;
  onReviewed?: () => void;
}

export function RiskReviewActions({
  riskId,
  riskTitle,
  onReviewed,
}: RiskReviewActionsProps) {
  const [decision, setDecision] = useState<"approve" | "return" | null>(null);
  const [notes, setNotes] = useState("");
  const utils = api.useUtils();

  const close = () => {
    setDecision(null);
    setNotes("");
  };

  const handleSuccess = (message: string) => {
    toast.success(message);
    close();
    void utils.risk.getReviewQueue.invalidate();
    void utils.notification.list.invalidate();
    onReviewed?.();
  };

  const approve = api.risk.approveAssessment.useMutation({
    onSuccess: () => handleSuccess("Risk approved and added to the register"),
    onError: (error) => toast.error(error.message || "Failed to approve risk"),
  });
  const returnRisk = api.risk.rejectAssessment.useMutation({
    onSuccess: () => handleSuccess("Risk returned for changes"),
    onError: (error) => toast.error(error.message || "Failed to return risk"),
  });

  const isPending = approve.isPending || returnRisk.isPending;
  const isReturn = decision === "return";
  const trimmedNotes = notes.trim();

  const submit = () => {
    if (isReturn) {
      returnRisk.mutate({ riskId, notes: trimmedNotes });
    } else {
      approve.mutate({ riskId, notes: trimmedNotes || undefined });
    }
  };

  return (
    <>
      <div className="flex justify-end gap-2">
        <Button variant="outline" size="sm" onClick={() => setDecision("return")}>
          <Undo2 className="mr-1 h-4 w-4" />
          Return
        </Button>
        <Button size="sm" onClick={() => setDecision("approve")}>
          <CheckCircle className="mr-1 h-4 w-4" />
          Approve
        </Button>
      </div>

      <Dialog
        open={decision !== null}
        onOpenChange={(open) => {
          if (!open && !isPending) close();
        }}
      >
        <DialogContent>
          <DialogHeader>
            <DialogTitle>{isReturn ? "Return for changes" : "Approve risk"}</DialogTitle>
            <DialogDescription>
              {isReturn
                ? `"${riskTitle}" goes back to draft so it can be changed and submitted again.`
                : `"${riskTitle}" becomes open and is added to the risk register.`}
            </DialogDescription>
          </DialogHeader>
          <div className="space-y-2">
            <Label htmlFor={`review-notes-${riskId}`}>
              {isReturn ? "What needs to change?" : "Notes (optional)"}
            </Label>
            <Textarea
              id={`review-notes-${riskId}`}
              value={notes}
              maxLength={2000}
              onChange={(e) => setNotes(e.target.value)}
            />
          </div>
          <DialogFooter>
            <Button variant="outline" onClick={close} disabled={isPending}>
              Cancel
            </Button>
            <Button onClick={submit} disabled={isPending || (isReturn && !trimmedNotes)}>
              {isPending && <Loader2 className="mr-2 h-4 w-4 animate-spin" />}
              {isReturn ? "Return risk" : "Approve risk"}
            </Button>
          </DialogFooter>
        </DialogContent>
      </Dialog>
    </>
  );
}
