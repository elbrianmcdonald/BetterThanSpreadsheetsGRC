/**
 * Full-application backups: a gzip tar archive with `db.sql` (a plain-text dump
 * of the whole database) and `uploads/`. Restored by restore.service.ts.
 *
 * Automatic backups run once a week. The files themselves are the only record of
 * when the last one ran, so a restart or a missed Saturday needs no bookkeeping.
 */

import { spawn } from "child_process";
import { chmod, mkdir, mkdtemp, readdir, rename, rm, stat, symlink } from "fs/promises";
import { tmpdir } from "os";
import { join, resolve } from "path";
import { UPLOAD_DIR } from "@/server/services/file-storage";
import { PREVIOUS_SCHEMA } from "@/server/services/restore.service";

const DAY_MS = 24 * 60 * 60 * 1000;
const WEEK_MS = 7 * DAY_MS;
/** A Saturday, 08:00 UTC: Saturday everywhere from the US west coast to Japan. */
const FIRST_RUN = Date.UTC(2026, 0, 3, 8);
const KEEP = 4;
const AUTOMATIC_NAME = /^btsgrc-auto-(\d{4}-\d{2}-\d{2})T(\d{2})-(\d{2})-(\d{2})Z\.tar\.gz$/;

export const getBackupDir = () =>
  resolve(process.env.BACKUP_DIR || (process.env.NODE_ENV === "production" ? "/app/backups" : "./backups"));

export interface AutomaticBackup {
  name: string;
  size: number;
  createdAt: Date;
}

function run(command: string, args: string[]) {
  return new Promise<void>((resolve, reject) => {
    const child = spawn(command, args, { stdio: ["ignore", "ignore", "pipe"] });
    let stderr = "";
    child.stderr.on("data", (chunk: Buffer) => (stderr = (stderr + chunk.toString()).slice(-4000)));
    child.on("error", reject);
    child.on("close", (code) =>
      code === 0 ? resolve() : reject(new Error(`${command} failed: ${stderr.trim() || "unknown error"}`)),
    );
  });
}

/** Writes a backup to `path`. */
export async function createBackupArchive(path: string, databaseUrl: string): Promise<void> {
  const stageDir = await mkdtemp(join(tmpdir(), "btsgrc-backup-"));
  try {
    await run("pg_dump", [
      "--no-owner",
      "--no-privileges",
      `--exclude-schema=${PREVIOUS_SCHEMA}`,
      `--file=${join(stageDir, "db.sql")}`,
      databaseUrl,
    ]);

    // BusyBox's tar (Alpine) doesn't support multiple -C flags, so the uploads are
    // linked into the staging directory and -h archives what the link points to.
    const uploadDir = resolve(UPLOAD_DIR);
    if ((await stat(uploadDir).catch(() => null))?.isDirectory()) {
      await symlink(uploadDir, join(stageDir, "uploads"));
    }
    await run("tar", ["-czhf", path, "-C", stageDir, "."]);
  } finally {
    await rm(stageDir, { recursive: true, force: true }).catch(() => undefined);
  }
}

/** Newest first. */
export async function listAutomaticBackups(dir = getBackupDir()): Promise<AutomaticBackup[]> {
  const names = await readdir(dir).catch((error: NodeJS.ErrnoException) => {
    if (error.code === "ENOENT") return [];
    throw error;
  });
  const backups: AutomaticBackup[] = [];
  for (const name of names) {
    const match = AUTOMATIC_NAME.exec(name);
    if (!match) continue;
    const [, day, hour, minute, second] = match;
    backups.push({
      name,
      size: (await stat(join(dir, name))).size,
      createdAt: new Date(`${day}T${hour}:${minute}:${second}Z`),
    });
  }
  return backups.sort((a, b) => b.createdAt.getTime() - a.createdAt.getTime());
}

/** The most recent Saturday 08:00 UTC. */
export const lastScheduledBackup = (now: Date) =>
  new Date(FIRST_RUN + Math.floor((now.getTime() - FIRST_RUN) / WEEK_MS) * WEEK_MS);

/** True when a scheduled backup should have finished a day ago or more, but has not. */
export function isBackupOverdue(backups: AutomaticBackup[], now = new Date()): boolean {
  const due = lastScheduledBackup(new Date(now.getTime() - DAY_MS));
  return !backups[0] || backups[0].createdAt < due;
}

/** Makes this week's backup if there is none yet. Returns its name, or null. */
export async function runScheduledBackup(
  databaseUrl: string,
  now = new Date(),
  dir = getBackupDir(),
): Promise<string | null> {
  const [newest] = await listAutomaticBackups(dir);
  if (newest && newest.createdAt >= lastScheduledBackup(now)) return null;

  // The archive holds everything in the app, including password hashes.
  await mkdir(dir, { recursive: true, mode: 0o700 });
  const name = `btsgrc-auto-${now.toISOString().slice(0, 19).replaceAll(":", "-")}Z.tar.gz`;
  const partial = join(dir, "in-progress.partial"); // one name, so a crash leaves at most one
  try {
    await createBackupArchive(partial, databaseUrl);
    await chmod(partial, 0o600);
    await rename(partial, join(dir, name));
  } catch (error) {
    await rm(partial, { force: true });
    throw error;
  }

  for (const old of (await listAutomaticBackups(dir)).slice(KEEP)) {
    await rm(join(dir, old.name), { force: true });
  }
  return name;
}
