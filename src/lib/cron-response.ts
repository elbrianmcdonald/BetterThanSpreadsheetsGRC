/**
 * Build the response for a scheduled job.
 *
 * Jobs collect per-item errors instead of throwing, so a run can finish with
 * failures. Report those as HTTP 500: schedulers (and `curl -f`) only look at
 * the status code. The counts are still included so partial progress is visible.
 */
import { NextResponse } from "next/server";

export function cronJobResponse(result: { errors: string[] }): NextResponse {
  const success = result.errors.length === 0;
  return NextResponse.json({ success, ...result }, { status: success ? 200 : 500 });
}
