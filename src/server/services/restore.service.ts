/**
 * Restores a backup archive (`db.sql` + `uploads/`) made by /api/admin/backup.
 *
 * The current data is set aside, not deleted, until the backup has been loaded,
 * upgraded to this version's schema and its files are in place. Any failure
 * before that puts everything back.
 */

import { spawn } from "child_process";
import { cp, mkdir, mkdtemp, readFile, readdir, rename, rm, stat, writeFile } from "fs/promises";
import { tmpdir } from "os";
import { join } from "path";

/** Holds the replaced data while a restore runs. */
export const PREVIOUS_SCHEMA = "btsgrc_before_restore";

// Inside the uploads directory, so that swapping is a rename: in Docker the
// directory is a volume of its own, which also cannot be replaced itself.
const INCOMING_DIR = ".restore-incoming";
const PREVIOUS_DIR = ".restore-previous";

// Lines that newer pg_dump versions emit and older servers or clients reject.
// Harmless to strip — these are session-tuning, not schema/data.
const INCOMPATIBLE_LINES = [
  /^SET\s+transaction_timeout\b/i,
  /^\\restrict\b/i,
  /^\\unrestrict\b/i,
];

let restoring = false;

async function run(command: string, args: string[], env?: Record<string, string>) {
  const { code, output } = await new Promise<{ code: number | null; output: string }>(
    (resolve, reject) => {
      const child = spawn(command, args, { env: { ...process.env, ...env } });
      let output = "";
      const keep = (chunk: Buffer) => (output = (output + chunk.toString()).slice(-4000));
      child.stdout.on("data", keep);
      child.stderr.on("data", keep);
      child.on("error", reject);
      child.on("close", (code) => resolve({ code, output }));
    },
  );
  if (code !== 0) throw new Error(output.trim() || `${command} failed`);
}

/** Runs everything in one transaction. */
const psql = (databaseUrl: string, ...args: string[]) =>
  run("psql", [databaseUrl, "-X", "-q", "-v", "ON_ERROR_STOP=1", "--single-transaction", ...args]);

async function readDump(path: string) {
  const sql = await readFile(path, "utf8").catch(() => null);
  if (sql === null) throw new Error("Archive does not contain db.sql — not a valid backup");
  // psql accepts a dump that was cut short without an error.
  if (!sql.slice(-1000).includes("PostgreSQL database dump complete")) {
    throw new Error("The database dump in this backup is incomplete");
  }
  return sql
    .split("\n")
    .filter((line) => !INCOMPATIBLE_LINES.some((pattern) => pattern.test(line)))
    .join("\n");
}

/** Replaces the files in `uploadDir`; returns a function that puts them back. */
async function swapUploads(uploadDir: string) {
  const incoming = join(uploadDir, INCOMING_DIR);
  const previous = join(uploadDir, PREVIOUS_DIR);
  const undo: Array<() => Promise<void>> = [];
  const move = async (name: string, from: string, to: string) => {
    await rename(join(from, name), join(to, name));
    undo.unshift(() => rename(join(to, name), join(from, name)));
  };
  const rollback = async () => {
    for (const step of undo) await step();
  };

  try {
    await mkdir(previous);
    for (const name of await readdir(uploadDir)) {
      if (name !== INCOMING_DIR && name !== PREVIOUS_DIR) await move(name, uploadDir, previous);
    }
    for (const name of await readdir(incoming)) await move(name, incoming, uploadDir);
  } catch (error) {
    await rollback();
    throw error;
  }
  return rollback;
}

export async function restoreBackup(options: {
  archive: Buffer;
  databaseUrl: string;
  uploadDir: string;
}): Promise<void> {
  if (restoring) throw new Error("Another restore is already running");
  restoring = true;

  const { databaseUrl, uploadDir } = options;
  const stageDir = await mkdtemp(join(tmpdir(), "btsgrc-restore-"));
  let keepTemporaryUploads = false;
  const removeTemporaryUploads = async () => {
    for (const name of [INCOMING_DIR, PREVIOUS_DIR]) {
      await rm(join(uploadDir, name), { recursive: true, force: true });
    }
  };

  try {
    const archivePath = join(stageDir, "upload.tar.gz");
    const contents = join(stageDir, "contents");
    await writeFile(archivePath, options.archive);
    await mkdir(contents);
    await run("tar", ["-xzf", archivePath, "-C", contents]);

    const sqlPath = join(stageDir, "db.sql");
    await writeFile(sqlPath, await readDump(join(contents, "db.sql")));

    // Older backups may have no uploads; those leave the current files alone.
    const newUploads = join(contents, "uploads");
    const hasUploads = (await stat(newUploads).catch(() => null))?.isDirectory() ?? false;
    if (hasUploads) {
      await mkdir(uploadDir, { recursive: true });
      await removeTemporaryUploads();
      await cp(newUploads, join(uploadDir, INCOMING_DIR), { recursive: true });
    }

    await psql(
      databaseUrl,
      "-c",
      `DROP SCHEMA IF EXISTS ${PREVIOUS_SCHEMA} CASCADE;
       ALTER SCHEMA public RENAME TO ${PREVIOUS_SCHEMA};
       CREATE SCHEMA public;`,
      "-f",
      sqlPath,
      "-c",
      `DO $$ BEGIN
         IF NOT EXISTS (SELECT FROM public."User") THEN
           RAISE EXCEPTION 'The backup contains no users';
         END IF;
       END $$;`,
    );

    let restoreUploads = async () => {};
    try {
      // The backup may come from an older version of the app.
      await run(process.execPath, ["prisma/migrate.mjs"], { DATABASE_URL: databaseUrl });
      if (hasUploads) restoreUploads = await swapUploads(uploadDir);
      await psql(databaseUrl, "-c", `DROP SCHEMA ${PREVIOUS_SCHEMA} CASCADE`);
    } catch (error) {
      try {
        await psql(
          databaseUrl,
          "-c",
          `DROP SCHEMA public CASCADE; ALTER SCHEMA ${PREVIOUS_SCHEMA} RENAME TO public;`,
        );
        await restoreUploads();
      } catch (undoError) {
        keepTemporaryUploads = true;
        console.error("[Restore] Could not put the previous data back:", undoError);
        throw new Error(
          `${(error as Error).message}\nPutting the previous data back also failed. It is still in ` +
            `the database schema ${PREVIOUS_SCHEMA} and in ${join(uploadDir, PREVIOUS_DIR)}.`,
        );
      }
      throw error;
    }
  } finally {
    if (!keepTemporaryUploads) {
      await removeTemporaryUploads().catch((error) =>
        console.error("[Restore] Could not remove temporary files:", error),
      );
    }
    await rm(stageDir, { recursive: true, force: true }).catch(() => undefined);
    restoring = false;
  }
}
