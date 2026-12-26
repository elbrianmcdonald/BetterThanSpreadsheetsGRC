/**
 * POST /api/admin/restore
 *
 * Multipart upload of a backup archive produced by /api/admin/backup. Replaces
 * the database and the uploaded files; if that fails, nothing changes. See
 * restore.service.ts.
 *
 * Administrators only. After a successful restore the caller is signed out if
 * the backup does not contain their account.
 */

import { NextResponse, type NextRequest } from "next/server";
import { resolve } from "path";
import { auth } from "@/server/auth";
import { UPLOAD_DIR } from "@/server/services/file-storage";
import { restoreBackup } from "@/server/services/restore.service";

export const dynamic = "force-dynamic";
export const runtime = "nodejs";
// Restore archives can be large; allow extra time.
export const maxDuration = 300;

export async function POST(req: NextRequest) {
  const session = await auth();
  if (!session?.user) {
    return NextResponse.json({ error: "Not authenticated" }, { status: 401 });
  }
  if (session.user.role !== "ADMINISTRATOR") {
    return NextResponse.json(
      { error: "Only organization admins can restore backups" },
      { status: 403 }
    );
  }

  const databaseUrl = process.env.DATABASE_URL;
  if (!databaseUrl) {
    return NextResponse.json(
      { error: "DATABASE_URL is not configured" },
      { status: 500 }
    );
  }

  const form = await req.formData().catch(() => null);
  const file = form?.get("backup");
  if (!file || typeof file === "string") {
    return NextResponse.json(
      { error: "No backup file uploaded (expected field 'backup')" },
      { status: 400 }
    );
  }

  try {
    await restoreBackup({
      archive: Buffer.from(await file.arrayBuffer()),
      databaseUrl,
      uploadDir: resolve(UPLOAD_DIR),
    });
    return NextResponse.json({ success: true, message: "Restore complete" });
  } catch (error) {
    console.error("[Restore] Failed:", error);
    const reason = error instanceof Error ? error.message : "Unknown error";
    return NextResponse.json({ error: `Restore failed: ${reason}` }, { status: 500 });
  }
}
