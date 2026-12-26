/**
 * Startup migrations (prisma/migrate.mjs): new databases, and databases created
 * with `prisma db push` before the app had migrations.
 */

import { spawnSync } from "node:child_process";
import { randomUUID } from "node:crypto";
import { readdirSync } from "node:fs";
import path from "node:path";
import { Client } from "pg";

const root = process.cwd();
const migrationCount = readdirSync(path.join(root, "prisma/migrations"), {
  withFileTypes: true,
}).filter((entry) => entry.isDirectory()).length;

const serverUrl = process.env.DATABASE_URL!;
const created: string[] = [];

async function query(url: string, sql: string) {
  const client = new Client({ connectionString: url });
  await client.connect();
  try {
    return (await client.query(sql)).rows as Record<string, unknown>[];
  } finally {
    await client.end();
  }
}

async function createDatabase() {
  const name = `migrate_test_${randomUUID().replaceAll("-", "")}`;
  await query(serverUrl, `CREATE DATABASE "${name}"`);
  created.push(name);
  const url = new URL(serverUrl);
  url.pathname = `/${name}`;
  return url.toString();
}

function run(url: string, command: string, args: string[]) {
  const bin = path.join(root, "node_modules/.bin");
  const result = spawnSync(command, args, {
    cwd: root,
    encoding: "utf8",
    env: { ...process.env, DATABASE_URL: url, PATH: `${bin}${path.delimiter}${process.env.PATH}` },
  });
  return { ok: result.status === 0, output: result.stdout + result.stderr };
}

const migrate = (url: string) => run(url, process.execPath, ["prisma/migrate.mjs"]);

/** A database as `prisma db push` left it: tables, but no migration history. */
async function createPushedDatabase() {
  const url = await createDatabase();
  const push = run(url, "prisma", ["db", "push", "--schema", "prisma/baseline/schema.prisma"]);
  expect(push).toMatchObject({ ok: true });
  await query(
    url,
    `INSERT INTO "Organization" (id, name, slug, "updatedAt") VALUES ('o1', 'Kept', 'kept', now())`
  );
  return url;
}

const appliedMigrations = async (url: string) =>
  (
    await query(
      url,
      `SELECT migration_name FROM "_prisma_migrations" WHERE finished_at IS NOT NULL AND rolled_back_at IS NULL`
    )
  ).length;

const organizationNames = async (url: string) =>
  (await query(url, `SELECT name FROM "Organization"`)).map((row) => row.name);

function expectSchemaInSync(url: string) {
  const diff = run(url, "prisma", [
    ...["migrate", "diff", "--from-config-datasource"],
    ...["--to-schema", "prisma/schema.prisma", "--exit-code"],
  ]);
  expect(diff).toMatchObject({ ok: true });
}

jest.setTimeout(120_000);

afterAll(async () => {
  for (const name of created) {
    await query(serverUrl, `DROP DATABASE IF EXISTS "${name}" WITH (FORCE)`);
  }
});

it("creates a new database that matches schema.prisma, and can run again", async () => {
  const url = await createDatabase();

  expect(migrate(url)).toMatchObject({ ok: true });
  expect(await appliedMigrations(url)).toBe(migrationCount);
  expectSchemaInSync(url);

  expect(migrate(url)).toMatchObject({ ok: true });
  expect(await appliedMigrations(url)).toBe(migrationCount);
});

it("adopts an existing database and keeps its data", async () => {
  const url = await createPushedDatabase();

  expect(migrate(url)).toMatchObject({ ok: true });
  expect(await appliedMigrations(url)).toBe(migrationCount);
  expect(await organizationNames(url)).toEqual(["Kept"]);
  expectSchemaInSync(url);
});

it("catches up an existing database that is only missing things", async () => {
  const url = await createPushedDatabase();
  await query(url, `ALTER TABLE "Risk" DROP COLUMN "assessmentReviewNotes"`);
  await query(url, `DROP TABLE "RiskStatusHistory"`);
  // History left by the original 2025 migration, which no longer exists.
  await query(
    url,
    `CREATE TABLE "_prisma_migrations" (id varchar(36) PRIMARY KEY, checksum varchar(64) NOT NULL,
       finished_at timestamptz, migration_name varchar(255) NOT NULL, logs text, rolled_back_at timestamptz,
       started_at timestamptz NOT NULL DEFAULT now(), applied_steps_count integer NOT NULL DEFAULT 0);
     INSERT INTO "_prisma_migrations" (id, checksum, finished_at, migration_name)
       VALUES ('1', 'x', now(), '20251219231231_init')`
  );

  expect(migrate(url)).toMatchObject({ ok: true });
  expect(await organizationNames(url)).toEqual(["Kept"]);
  expectSchemaInSync(url);
});

it("refuses to start rather than drop a column that holds data", async () => {
  const url = await createPushedDatabase();
  await query(url, `ALTER TABLE "Organization" ADD COLUMN legacy text`);
  await query(url, `UPDATE "Organization" SET legacy = 'important'`);
  await query(url, `ALTER TABLE "Risk" DROP COLUMN "assessmentReviewNotes"`);

  const result = migrate(url);
  expect(result.ok).toBe(false);
  expect(result.output).toContain("could not be brought up to the baseline schema");

  // Nothing was changed, including the harmless part.
  expect(await query(url, `SELECT legacy FROM "Organization"`)).toEqual([{ legacy: "important" }]);
  expect(
    await query(
      url,
      `SELECT 1 FROM information_schema.columns WHERE table_name = 'Risk' AND column_name = 'assessmentReviewNotes'`
    )
  ).toEqual([]);
  expect(await query(url, `SELECT to_regclass('"_prisma_migrations"') AS t`)).toEqual([{ t: null }]);
});

it("handles two containers starting at the same time", async () => {
  const url = await createPushedDatabase();
  const bin = path.join(root, "node_modules/.bin");
  const { spawn } = await import("node:child_process");
  const start = () =>
    new Promise<number | null>((resolve) => {
      spawn(process.execPath, ["prisma/migrate.mjs"], {
        cwd: root,
        stdio: "ignore",
        env: { ...process.env, DATABASE_URL: url, PATH: `${bin}${path.delimiter}${process.env.PATH}` },
      }).on("exit", resolve);
    });

  expect(await Promise.all([start(), start()])).toEqual([0, 0]);
  expect(await appliedMigrations(url)).toBe(migrationCount);
});
