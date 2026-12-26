/**
 * Applies database migrations. Runs on every container start, and as
 * `npm run db:migrate`.
 *
 * Databases created before the app had migrations were maintained with
 * `prisma db push`, so they have the tables but no migration history. Those are
 * brought up to the baseline schema first, without allowing data loss, and the
 * baseline is recorded as applied. After that every database takes the same
 * path: `prisma migrate deploy`.
 */

import { spawnSync } from "node:child_process";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

import "dotenv/config";
import pg from "pg";

const BASELINE = "20261226000000_baseline";

// Any fixed number; keeps two starting containers from migrating at once.
const LOCK_ID = 72_616_001;

const prismaDir = dirname(fileURLToPath(import.meta.url));

const url = process.env.DATABASE_URL;
if (!url) {
  console.error("ERROR: DATABASE_URL is not set.");
  process.exit(1);
}

// Reads the database URL from prisma.config.ts, like the client below.
function prisma(...args) {
  const { status, error } = spawnSync("prisma", args, {
    cwd: dirname(prismaDir),
    stdio: "inherit",
    shell: process.platform === "win32", // prisma.cmd
  });
  if (error) throw error;
  return status === 0;
}

async function needsBaseline(client) {
  const schema = new URL(url).searchParams.get("schema") ?? "public";
  const exists = async (table) => {
    const { rows } = await client.query("SELECT to_regclass(format('%I.%I', $1::text, $2::text)) AS t", [
      schema,
      table,
    ]);
    return rows[0].t !== null;
  };

  if (!(await exists("Organization"))) return false; // new database
  if (!(await exists("_prisma_migrations"))) return true;

  const { rowCount } = await client.query(
    `SELECT 1 FROM ${client.escapeIdentifier(schema)}."_prisma_migrations"
     WHERE migration_name = $1 AND finished_at IS NOT NULL AND rolled_back_at IS NULL`,
    [BASELINE],
  );
  return rowCount === 0;
}

function adoptBaseline() {
  console.log("Existing database without migration history: checking it against the baseline...");

  if (!prisma("db", "push", "--schema", join("prisma", "baseline", "schema.prisma"))) {
    console.error(`
ERROR: this database could not be brought up to the baseline schema.
See the message above. If it warns about data loss, the app did not make those
changes, and your data is untouched.

See "Upgrading a database from before migrations" in INSTALL.md.
`);
    return false;
  }

  return prisma("migrate", "resolve", "--applied", BASELINE);
}

const client = new pg.Client({ connectionString: url });
let ok = false;
try {
  await client.connect();
  await client.query("SELECT pg_advisory_lock($1)", [LOCK_ID]);
  ok = (!(await needsBaseline(client)) || adoptBaseline()) && prisma("migrate", "deploy");
} catch (error) {
  console.error("ERROR: could not migrate the database:", error);
} finally {
  await client.end().catch(() => undefined); // also releases the lock
}
process.exit(ok ? 0 : 1);
