/**
 * Jobs that run on their own, without an outside scheduler. Each runs when the
 * app starts and then on its interval, and is safe to run again after a restart.
 */

import { runScheduledBackup } from "@/server/services/backup.service";
import { processFindingSlaBreaches } from "@/server/services/finding-sla-breach.service";
import { processTreatmentSlaBreaches } from "@/server/services/treatment-sla-breach.service";

const HOUR_MS = 60 * 60 * 1000;

const JOBS = [
  {
    name: "SLA check",
    interval: 24 * HOUR_MS,
    run: async () => {
      await processFindingSlaBreaches();
      await processTreatmentSlaBreaches({ sendEmails: false });
    },
  },
  {
    // Checks every hour whether this Saturday's backup exists, which also
    // retries a failed one and catches up after the server was off.
    name: "Backup",
    interval: HOUR_MS,
    run: async () => {
      const name = await runScheduledBackup(process.env.DATABASE_URL!);
      if (name) console.log(`[Backup] Saved ${name}`);
    },
  },
];

let timers: NodeJS.Timeout[] = [];

export function startPeriodicJobs(): void {
  if (timers.length > 0) return;
  timers = JOBS.map(({ name, interval, run }) => {
    let running = false;
    const tick = async () => {
      if (running) return;
      running = true;
      try {
        await run();
      } catch (error) {
        console.error(`[Scheduler] ${name} failed:`, error);
      } finally {
        running = false;
      }
    };
    void tick();
    return setInterval(() => void tick(), interval);
  });
}

export function stopPeriodicJobs(): void {
  timers.forEach(clearInterval);
  timers = [];
}
