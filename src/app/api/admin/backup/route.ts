/**
 * GET /api/admin/backup
 *
 * Downloads a new backup of the whole application, or with `?file=<name>` one
 * of the automatic backups kept on the server. Administrators only.
 */

import { createReadStream } from "fs";
import { mkdtemp, rm, stat } from "fs/promises";
import { tmpdir } from "os";
import { join } from "path";
import { Readable } from "stream";
import { NextResponse, type NextRequest } from "next/server";
import { auth } from "@/server/auth";
import {
  createBackupArchive,
  getBackupDir,
  listAutomaticBackups,
} from "@/server/services/backup.service";

export const dynamic = "force-dynamic";
export const runtime = "nodejs";

async function sendFile(path: string, filename: string, onClose?: () => void) {
  const { size } = await stat(path);
  const stream = createReadStream(path);
  if (onClose) stream.on("close", onClose);
  return new NextResponse(Readable.toWeb(stream) as ReadableStream, {
    headers: {
      "Content-Type": "application/gzip",
      "Content-Disposition": `attachment; filename="${filename}"`,
      "Content-Length": String(size),
      "Cache-Control": "no-store",
    },
  });
}

export async function GET(req: NextRequest) {
  const session = await auth();
  if (!session?.user) {
    return NextResponse.json({ error: "Not authenticated" }, { status: 401 });
  }
  if (session.user.role !== "ADMINISTRATOR") {
    return NextResponse.json(
      { error: "Only organization admins can download backups" },
      { status: 403 }
    );
  }

  const file = req.nextUrl.searchParams.get("file");
  if (file !== null) {
    // Only names from the list, so the parameter cannot reach other files.
    const backup = (await listAutomaticBackups()).find(({ name }) => name === file);
    if (!backup) return NextResponse.json({ error: "Backup not found" }, { status: 404 });
    return sendFile(join(getBackupDir(), backup.name), backup.name);
  }

  const databaseUrl = process.env.DATABASE_URL;
  if (!databaseUrl) {
    return NextResponse.json(
      { error: "DATABASE_URL is not configured" },
      { status: 500 }
    );
  }

  const dir = await mkdtemp(join(tmpdir(), "btsgrc-download-"));
  const cleanUp = () => void rm(dir, { recursive: true, force: true }).catch(() => undefined);
  try {
    const path = join(dir, "backup.tar.gz");
    await createBackupArchive(path, databaseUrl);
    const stamp = new Date().toISOString().replace(/[:.]/g, "-");
    return await sendFile(path, `btsgrc-backup-${stamp}.tar.gz`, cleanUp);
  } catch (err) {
    cleanUp();
    const message = err instanceof Error ? err.message : "backup failed";
    return NextResponse.json({ error: message }, { status: 500 });
  }
}
