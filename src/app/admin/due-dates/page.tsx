import { UserRole } from "@prisma/client";
import { requireRole } from "@/lib/auth/route-protection";
import { auth } from "@/server/auth";
import { DueDatesClient } from "./client";

export const dynamic = "force-dynamic";

export const metadata = {
  title: "SLAs & Due Dates | BetterThanSpreadsheetsGRC",
  description: "Deadlines used for new risks, findings, assessments and requests",
};

export default async function DueDatesPage() {
  const session = await auth();
  requireRole(session, [UserRole.ADMINISTRATOR], "/admin/due-dates");
  return <DueDatesClient />;
}
