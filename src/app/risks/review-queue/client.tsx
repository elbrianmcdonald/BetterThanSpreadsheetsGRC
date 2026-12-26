"use client";

/**
 * Risk review queue: risks raised by analysts that wait for a Manager or
 * Administrator to approve them, oldest submission first.
 */

import { useEffect, useState } from "react";
import Link from "next/link";
import { format } from "date-fns";
import { Loader2 } from "lucide-react";

import { api } from "@/trpc/react";
import { AppLayout } from "@/components/layout";
import { RiskReviewActions } from "@/components/risk/RiskReviewActions";
import { SeverityBadge } from "@/components/risk/SeverityBadge";
import { Button } from "@/components/ui/button";
import { Card, CardContent } from "@/components/ui/card";
import {
  Table,
  TableBody,
  TableCell,
  TableHead,
  TableHeader,
  TableRow,
} from "@/components/ui/table";

const PAGE_SIZE = 20;

export function RiskReviewQueueClient() {
  const [page, setPage] = useState(1);
  const { data, isLoading, error } = api.risk.getReviewQueue.useQuery(
    { page, pageSize: PAGE_SIZE },
    { retry: false }
  );

  // Reviewing the last risk on the last page would otherwise leave it empty.
  const totalPages = Math.max(1, data?.totalPages ?? 1);
  useEffect(() => {
    if (data && page > totalPages) setPage(totalPages);
  }, [data, page, totalPages]);

  return (
    <AppLayout breadcrumbs={[{ label: "Risks", href: "/risks" }, { label: "Review Queue" }]}>
      <div className="space-y-6">
        <div>
          <h1 className="text-2xl font-bold tracking-tight">Review Queue</h1>
          <p className="mt-1 text-muted-foreground">
            Risks raised by analysts. Approving one opens it and adds it to the risk register.
          </p>
        </div>

        <Card>
          <CardContent className="pt-6">
            {isLoading ? (
              <div className="flex justify-center py-12">
                <Loader2 className="h-6 w-6 animate-spin text-muted-foreground" />
              </div>
            ) : error ? (
              <p className="py-12 text-center text-sm text-muted-foreground">
                {error.data?.code === "FORBIDDEN"
                  ? "Only Managers and Administrators can review risks."
                  : error.message}
              </p>
            ) : !data || data.risks.length === 0 ? (
              <p className="py-12 text-center text-sm text-muted-foreground">
                No risks are waiting for review.
              </p>
            ) : (
              <>
                <Table>
                  <TableHeader>
                    <TableRow>
                      <TableHead>Risk</TableHead>
                      <TableHead>Severity</TableHead>
                      <TableHead>Raised by</TableHead>
                      <TableHead>Submitted</TableHead>
                      <TableHead className="text-right">Decision</TableHead>
                    </TableRow>
                  </TableHeader>
                  <TableBody>
                    {data.risks.map((risk) => (
                      <TableRow key={risk.id}>
                        <TableCell className="max-w-md">
                          <Link
                            href={`/risks/${risk.id}`}
                            className="font-medium text-foreground hover:underline"
                          >
                            {risk.title}
                          </Link>
                          <p className="line-clamp-1 text-xs text-muted-foreground">
                            {risk.identifier}
                          </p>
                        </TableCell>
                        <TableCell>
                          <SeverityBadge severity={risk.severity} />
                        </TableCell>
                        <TableCell>
                          {risk.CreatedBy?.name ?? risk.CreatedBy?.email ?? "Unknown"}
                        </TableCell>
                        <TableCell className="whitespace-nowrap">
                          {format(
                            new Date(risk.assessmentSubmittedAt ?? risk.createdAt),
                            "MMM d, yyyy"
                          )}
                        </TableCell>
                        <TableCell>
                          <RiskReviewActions riskId={risk.id} riskTitle={risk.title} />
                        </TableCell>
                      </TableRow>
                    ))}
                  </TableBody>
                </Table>
                {totalPages > 1 && (
                  <div className="flex items-center justify-between pt-4 text-sm">
                    <span className="text-muted-foreground">
                      Page {page} of {totalPages} ({data.total} risks)
                    </span>
                    <div className="flex gap-2">
                      <Button
                        variant="outline"
                        size="sm"
                        disabled={page <= 1}
                        onClick={() => setPage(page - 1)}
                      >
                        Previous
                      </Button>
                      <Button
                        variant="outline"
                        size="sm"
                        disabled={page >= totalPages}
                        onClick={() => setPage(page + 1)}
                      >
                        Next
                      </Button>
                    </div>
                  </div>
                )}
              </>
            )}
          </CardContent>
        </Card>
      </div>
    </AppLayout>
  );
}
