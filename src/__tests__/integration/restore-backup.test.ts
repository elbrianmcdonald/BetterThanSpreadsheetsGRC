/**
 * Backup restore: the current data survives anything that goes wrong.
 */

import { execFileSync } from "node:child_process";
import { randomUUID } from "node:crypto";
import { mkdirSync, mkdtempSync, readFileSync, readdirSync, rmSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import path from "node:path";
import { Client } from "pg";
import { PREVIOUS_SCHEMA, restoreBackup } from "@/server/services/restore.service";

const serverUrl = process.env.DATABASE_URL!;
const name = `restore_test_${randomUUID().replaceAll("-", "")}`;
const databaseUrl = Object.assign(new URL(serverUrl), { pathname: `/${name}` }).toString();
const work = mkdtempSync(path.join(tmpdir(), "restore-test-"));
const uploadDir = path.join(work, "uploads");
const originalPath = process.env.PATH;

async function query(url: string, sql: string) {
  const client = new Client({ connectionString: url });
  await client.connect();
  try {
    return (await client.query(sql)).rows as Record<string, unknown>[];
  } finally {
    await client.end();
  }
}

const oldName = `${name}_old`;
const oldDatabaseUrl = Object.assign(new URL(serverUrl), { pathname: `/${oldName}` }).toString();

const dump = (url = databaseUrl) =>
  execFileSync("pg_dump", ["--no-owner", "--no-privileges", url], { encoding: "utf8" });

function archive(sql: string | null, uploads?: Record<string, string>) {
  const dir = mkdtempSync(path.join(work, "archive-"));
  if (sql !== null) writeFileSync(path.join(dir, "db.sql"), sql);
  if (uploads) {
    mkdirSync(path.join(dir, "uploads"));
    for (const [file, text] of Object.entries(uploads)) {
      writeFileSync(path.join(dir, "uploads", file), text);
    }
  }
  return execFileSync("tar", ["-czf", "-", "-C", dir, "."], { maxBuffer: 1e9 });
}

const restore = (data: Buffer) => restoreBackup({ archive: data, databaseUrl, uploadDir });
const userNames = async () =>
  (await query(databaseUrl, `SELECT name FROM public."User"`)).map((row) => row.name);

async function expectCurrentDataUntouched() {
  expect(await userNames()).toEqual(["current"]);
  expect(readdirSync(uploadDir)).toEqual(["current.txt"]);
  expect(
    await query(databaseUrl, `SELECT 1 FROM pg_namespace WHERE nspname = '${PREVIOUS_SCHEMA}'`)
  ).toEqual([]);
}

let backupSql: string;

jest.setTimeout(120_000);

beforeAll(async () => {
  process.env.PATH = `${path.resolve("node_modules/.bin")}${path.delimiter}${originalPath}`;
  await query(serverUrl, `CREATE DATABASE "${name}"`);
  execFileSync(process.execPath, ["prisma/migrate.mjs"], {
    env: { ...process.env, DATABASE_URL: databaseUrl },
  });
  // From before the app had migrations
  await query(serverUrl, `CREATE DATABASE "${oldName}"`);
  execFileSync("prisma", ["db", "push", "--schema", "prisma/baseline/schema.prisma"], {
    env: { ...process.env, DATABASE_URL: oldDatabaseUrl },
  });
  for (const url of [databaseUrl, oldDatabaseUrl]) {
    await query(
      url,
      `INSERT INTO "Organization" (id, name, slug, "updatedAt") VALUES ('o', 'Org', 'org', now());
       INSERT INTO "User" (id, name, "organizationId", "updatedAt") VALUES ('u', 'from backup', 'o', now())`
    );
  }
  backupSql = dump();
});

beforeEach(async () => {
  await query(databaseUrl, `UPDATE public."User" SET name = 'current'`);
  rmSync(uploadDir, { recursive: true, force: true });
  mkdirSync(uploadDir);
  writeFileSync(path.join(uploadDir, "current.txt"), "current");
});

afterAll(async () => {
  process.env.PATH = originalPath;
  for (const database of [name, oldName]) {
    await query(serverUrl, `DROP DATABASE IF EXISTS "${database}" WITH (FORCE)`);
  }
  rmSync(work, { recursive: true, force: true });
});

it("replaces the database and the uploaded files, and can restore its own backup again", async () => {
  await restore(archive(backupSql, { "evidence.txt": "restored" }));
  expect(await userNames()).toEqual(["from backup"]);
  expect(readdirSync(uploadDir)).toEqual(["evidence.txt"]);
  expect(readFileSync(path.join(uploadDir, "evidence.txt"), "utf8")).toBe("restored");

  // A dump of a restored database differs slightly from one of a new database
  await restore(archive(dump()));
  expect(await userNames()).toEqual(["from backup"]);
  expect(readdirSync(uploadDir)).toEqual(["evidence.txt"]); // no uploads in this one
});

it("upgrades a backup from an older version", async () => {
  await restore(archive(dump(oldDatabaseUrl)));
  expect(await query(databaseUrl, `SELECT name, "disabledAt" FROM "User"`)).toEqual([
    { name: "from backup", disabledAt: null },
  ]);
});

it.each([
  ["is not an archive", () => Buffer.from("nope")],
  ["has no database dump", () => archive(null, { "x.txt": "x" })],
  ["was cut short", () => archive(backupSql.slice(0, -2000))],
  ["contains invalid SQL", () => archive(backupSql.replace("COPY ", "BROKEN;\nCOPY "), { "x.txt": "x" })],
  ["is an empty database", () => archive("-- PostgreSQL database dump complete\n", { "x.txt": "x" })],
])("changes nothing when the backup %s", async (_, makeArchive) => {
  await expect(restore(makeArchive())).rejects.toThrow();
  await expectCurrentDataUntouched();
});

it("puts the database and files back when the very last step fails", async () => {
  await query(
    databaseUrl,
    `CREATE SCHEMA guard;
     CREATE FUNCTION guard.fail() RETURNS event_trigger LANGUAGE plpgsql AS $$ BEGIN
       IF EXISTS (SELECT FROM pg_event_trigger_dropped_objects() WHERE object_identity = '${PREVIOUS_SCHEMA}')
       THEN RAISE EXCEPTION 'guarded'; END IF; END $$;
     CREATE EVENT TRIGGER guard ON sql_drop EXECUTE FUNCTION guard.fail()`
  );
  try {
    await expect(restore(archive(backupSql, { "x.txt": "x" }))).rejects.toThrow("guarded");
    await expectCurrentDataUntouched();
  } finally {
    await query(databaseUrl, `DROP EVENT TRIGGER guard; DROP SCHEMA guard CASCADE`);
  }
});

it("puts everything back when the backup cannot be upgraded", async () => {
  // Older than the baseline, with a column that would be lost
  const sql = dump(oldDatabaseUrl).replace(
    "-- PostgreSQL database dump complete",
    `ALTER TABLE public."User" ADD legacy text; UPDATE public."User" SET legacy = 'x';\n$&`
  );
  await expect(restore(archive(sql, { "x.txt": "x" }))).rejects.toThrow("baseline schema");
  await expectCurrentDataUntouched();
});
