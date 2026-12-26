/** Weekly automatic backups. */

import { execFileSync } from "node:child_process";
import { mkdirSync, mkdtempSync, readdirSync, rmSync, statSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import path from "node:path";
import {
  isBackupOverdue,
  lastScheduledBackup,
  listAutomaticBackups,
  runScheduledBackup,
} from "@/server/services/backup.service";

const databaseUrl = process.env.DATABASE_URL!;
const work = mkdtempSync(path.join(tmpdir(), "backup-test-"));
const dir = path.join(work, "backups");
const run = (date: string) => runScheduledBackup(databaseUrl, new Date(date), dir);
const overdue = async (date: string) => isBackupOverdue(await listAutomaticBackups(dir), new Date(date));

jest.setTimeout(120_000);
beforeEach(() => rmSync(dir, { recursive: true, force: true }));
afterAll(() => rmSync(work, { recursive: true, force: true }));

it("is due on Saturdays at 08:00 UTC", () => {
  const due = (now: string) => lastScheduledBackup(new Date(now)).toISOString();
  expect(new Date("2027-01-02").getUTCDay()).toBe(6);
  expect(due("2027-01-02T07:59:59Z")).toBe("2026-12-26T08:00:00.000Z");
  expect(due("2027-01-02T08:00:00Z")).toBe("2027-01-02T08:00:00.000Z");
  expect(due("2027-01-08T23:00:00Z")).toBe("2027-01-02T08:00:00.000Z");
});

it("makes one complete backup a week", async () => {
  const name = await run("2027-01-02T08:20:00Z");
  expect(name).toBe("btsgrc-auto-2027-01-02T08-20-00Z.tar.gz");
  const file = path.join(dir, name!);
  expect(statSync(file).mode & 0o777).toBe(0o600);
  const sql = execFileSync("tar", ["-xzOf", file, "./db.sql"], { encoding: "utf8", maxBuffer: 1e9 });
  expect(sql).toContain("PostgreSQL database dump complete");

  expect(await run("2027-01-02T09:20:00Z")).toBeNull();
  expect(await run("2027-01-09T07:00:00Z")).toBeNull();
  expect(readdirSync(dir)).toEqual([name]);
});

it("catches up when the app was off on Saturday", async () => {
  await run("2027-01-02T08:20:00Z");
  expect(await run("2027-01-11T10:00:00Z")).toBe("btsgrc-auto-2027-01-11T10-00-00Z.tar.gz");
  expect(await run("2027-01-16T08:00:00Z")).not.toBeNull();
});

it("keeps the 4 newest and leaves other files alone", async () => {
  mkdirSync(dir);
  const old = ["01", "08", "15", "22"].map((day) => `btsgrc-auto-2026-08-${day}T08-00-00Z.tar.gz`);
  for (const name of [...old, "my-own-backup.tar.gz"]) writeFileSync(path.join(dir, name), "");
  const name = await run("2027-01-02T08:00:00Z");
  expect(readdirSync(dir).sort()).toEqual([...old.slice(1), name, "my-own-backup.tar.gz"].sort());
});

it("leaves nothing behind when it fails, and reports the missing backup after a day", async () => {
  await run("2027-01-02T08:20:00Z");
  await expect(
    runScheduledBackup("postgresql://nobody@127.0.0.1:1/none", new Date("2027-01-09T08:20:00Z"), dir)
  ).rejects.toThrow("pg_dump failed");
  expect(readdirSync(dir)).toHaveLength(1);
  expect(await overdue("2027-01-09T20:00:00Z")).toBe(false);
  expect(await overdue("2027-01-10T09:00:00Z")).toBe(true);
});
