# BetterThanSpreadsheetsGRC — Self-Hosted Installation Guide

## Prerequisites

- Docker Engine 20.10+ and Docker Compose v2
- At least 2 GB RAM (4 GB recommended with ClamAV)
- Port 80 available (and 443 for HTTPS)

---

## Quick Start

```bash
git clone https://github.com/elbrianmcdonald/BetterThanSpreadsheetsGRC.git
cd BetterThanSpreadsheetsGRC
./start.sh
```

That's it. The script automatically:
- Generates secure random `POSTGRES_PASSWORD`, `AUTH_SECRET`, and `CRON_SECRET` and creates `.env`
- Builds and starts all services
- Runs database migrations and seeds frameworks + demo data
- Prints the login credentials when ready

Open **http://localhost** and sign in.

> **Windows:** Run from Git Bash or WSL.
>
> **Subsequent starts:** Just use `docker compose up -d`
---

## Manual Setup

If you prefer to configure things yourself instead of using the start script:

1. Generate the required secrets and create `.env` in one step:
   ```bash
   # Linux / macOS / Git Bash on Windows
   ./scripts/setup-env.sh

   # PowerShell on Windows
   .\scripts\setup-env.ps1
   ```
   This copies `.env.example` → `.env` (if missing) and fills in `POSTGRES_PASSWORD`,
   `AUTH_SECRET`, and `CRON_SECRET` with cryptographically random values. It is
   idempotent — already-set values are preserved.

2. Set the remaining values in `.env`:
   ```env
   SEED_ON_STARTUP=true                  # Remove after first run
   ```

3. Start the application:
   ```bash
   docker compose up -d --build
   ```
   > The first build takes 3–5 minutes. Seeding adds another 1–2 minutes on first run.
   >
   > Docker Compose refuses to start if `CRON_SECRET` is unset — if you skipped
   > step 1, the error message will tell you exactly what to do.

4. Open `http://<server-ip>`

5. After the first successful start, remove `SEED_ON_STARTUP=true` from `.env` so restarts don't re-seed.

6. Configure your scheduler to call the three cron endpoints with the
   `CRON_SECRET` bearer token — see **[Scheduling cron jobs](#scheduling-cron-jobs)** below.

---

## Production with Domain + HTTPS

Uses [Caddy](https://caddyserver.com/) for automatic HTTPS via Let's Encrypt.

1. Point your DNS A record to the server's IP address.

2. Generate secrets and configure `.env`:
   ```bash
   ./scripts/setup-env.sh    # populates POSTGRES_PASSWORD, AUTH_SECRET, CRON_SECRET
   ```
   Then edit `.env` to add the production-only values:
   ```env
   NEXTAUTH_URL=https://grc.example.com
   DOMAIN=grc.example.com
   APP_PORT=                              # Empty — Caddy handles external traffic
   SEED_ON_STARTUP=true                   # Remove after first run
   ```

3. Ensure ports 80 and 443 are open on your firewall.

4. Start with the production profile:
   ```bash
   docker compose --profile production up -d --build
   ```
   > The first build takes 3–5 minutes. Seeding adds another 1–2 minutes on first run.

5. Access the application at `https://grc.example.com`

6. After the first successful start, remove `SEED_ON_STARTUP=true` from `.env` so restarts don't re-seed.

Caddy automatically provisions and renews TLS certificates from Let's Encrypt.

> **Subsequent starts:** `docker compose --profile production up -d`

7. Configure your scheduler to call the three cron endpoints — see **[Scheduling cron jobs](#scheduling-cron-jobs)** below.

---

## Behind an Existing Reverse Proxy

If you already run nginx, Traefik, or another reverse proxy:

1. Configure `.env`:
   ```env
   APP_PORT=3000                          # Or any internal port
   NEXTAUTH_URL=https://grc.example.com   # Your public URL
   ```

2. Start the application:
   ```bash
   docker compose up -d --build
   ```

3. Configure your reverse proxy to forward traffic to `localhost:3000`.

4. Ensure your proxy sets `X-Forwarded-Proto` and `X-Forwarded-Host` headers.

---

## Using an Existing PostgreSQL Server (Alternate)

If you already run PostgreSQL on the host (or on another reachable server), you can point the app at it and skip the bundled Postgres container.

> **Note:** The containerized flow (`./start.sh`) is the primary and recommended path. Use this only if you have a specific reason — an existing managed Postgres, consolidated backups/monitoring, or a required data directory location. Setup is harder, not easier.

### Prerequisites

- PostgreSQL 13+ reachable from the Docker host (the bundled image uses 15).
- Docker Engine 20.10+ and Docker Compose v2.20+ (for `host-gateway` and `depends_on.required`).
- Ability to edit `postgresql.conf` and `pg_hba.conf` on your Postgres server.

### Step 1 — Prepare a dedicated database

**Do not reuse a database that contains data you can't afford to lose.** The app creates and changes tables in it on start.

```sql
CREATE DATABASE btsgrc;
CREATE USER btsgrc_app WITH ENCRYPTED PASSWORD 'CHANGE-ME';
GRANT ALL PRIVILEGES ON DATABASE btsgrc TO btsgrc_app;
\c btsgrc
GRANT ALL ON SCHEMA public TO btsgrc_app;
```

### Step 2 — Allow connections from Docker

Docker bridge networks use the `172.16.0.0/12` range by default.

In `postgresql.conf`:
```
listen_addresses = '*'
```

In `pg_hba.conf`:
```
host  btsgrc  btsgrc_app  172.16.0.0/12  scram-sha-256
```

Reload or restart PostgreSQL.

### Step 3 — Edit `docker-compose.yml`

Four changes — three in the `app` service, one in `postgres`.

**a.** Replace the `DATABASE_URL` line in the `app` service `environment` block:
```yaml
    environment:
      - DATABASE_URL=${DATABASE_URL:?required}
      # ... leave all other environment entries unchanged ...
```

**b.** Add an `extra_hosts` entry to the `app` service (no-op on Docker Desktop, required on Linux):
```yaml
    extra_hosts:
      - "host.docker.internal:host-gateway"
```

**c.** Make the postgres dependency non-fatal in the `app` service:
```yaml
    depends_on:
      postgres:
        condition: service_healthy
        required: false
```

**d.** Gate the bundled `postgres` service behind a profile so it never starts:
```yaml
  postgres:
    # ... existing fields unchanged ...
    profiles: ["bundled-db"]
```

### Step 4 — Configure `.env`

```env
DATABASE_URL=postgresql://btsgrc_app:CHANGE-ME@host.docker.internal:5432/btsgrc
AUTH_SECRET=                   # Generate with: openssl rand -base64 32
CRON_SECRET=                   # Generate with: openssl rand -hex 32
NEXTAUTH_URL=http://localhost
SEED_ON_STARTUP=true           # First run only; remove after the app is up
```

Use `host.docker.internal` when Postgres runs on the same host as Docker. Use the actual hostname or IP for a remote Postgres. Do **not** set `POSTGRES_PASSWORD` or `POSTGRES_DB` — they only applied to the bundled container.

### Step 5 — Start the app

```bash
docker compose up -d --build app
```

> `./start.sh` is **not** supported on this path — it expects the bundled Postgres. Use plain `docker compose` commands instead.

### Step 6 — Verify

```bash
curl http://localhost/api/health
# {"status":"healthy","timestamp":"..."}
```

Log in at `http://localhost` with `admin@acme-corp.com` / `Admin123!@#`. After the first successful start, remove `SEED_ON_STARTUP=true` from `.env` so restarts don't re-seed.

### Updating

```bash
git pull
docker compose up -d --build app
```

Pending database migrations are applied to your external DB on every start. Keep this DB dedicated to the app, and back it up before updating.

### Backup & restore

The `docker exec betterthanspreadsheetsGRC-postgres pg_dump …` examples elsewhere in this guide do not apply. Use your native tooling against the external DB:

```bash
pg_dump -h localhost -U btsgrc_app btsgrc > backup-$(date +%Y%m%d).sql
psql    -h localhost -U btsgrc_app btsgrc < backup.sql
```

### Reverting to the bundled Postgres

1. Remove the `profiles: ["bundled-db"]` line from the `postgres` service.
2. Restore the original `DATABASE_URL` entry in the `app` service `environment` block.
3. Unset `DATABASE_URL` in `.env`, set `POSTGRES_PASSWORD` to a value.
4. `docker compose down` and then `./start.sh` (or `docker compose up -d --build`).

Your external DB is untouched; the containerized DB starts fresh.

### Gotchas

- **Firewalls** — host-based firewalls (UFW, firewalld, Windows Defender) often block the Docker bridge range. Whitelist the Postgres port for `172.16.0.0/12`.
- **`host-gateway`** requires Docker Engine 20.10+ on Linux. Older engines need the literal host IP in `extra_hosts`.
- **Schema drift** — migrations expect the tables exactly as the app left them. Don't share the DB with other apps or change its schema by hand.
- **Prisma client engine compatibility** — PostgreSQL 13–16 all work. Versions outside that range are untested.

---

## Deploying to a managed container platform

> **On Azure Container Apps?** See **[AZURE.md](AZURE.md)** for a full `az`-based runbook —
> secrets, ingress, scaling, image rebuilds, cron jobs, and troubleshooting.

Azure Container Apps, AWS ECS/Fargate, Google Cloud Run, and Kubernetes all run the image
directly — there is no `.env` file and no Docker Compose to fill in defaults. **Every variable
the app needs must be set explicitly on the platform.** This is the single most common way to
get a container that builds fine and then refuses to start.

The image is built with `SKIP_ENV_VALIDATION=true`, so a missing variable never fails the
build — it fails at boot, on the running container.

### Required

`NODE_ENV=production` is baked into the image, and in production these three are mandatory:

| Variable | Notes |
|---|---|
| `DATABASE_URL` | Full Postgres connection string, e.g. `postgresql://user:pass@host:5432/db`. Must be a parseable URL — a bare `host:port` is rejected. |
| `AUTH_SECRET` | Session encryption secret. `openssl rand -base64 32`. |
| `CRON_SECRET` | Bearer token for `/api/cron/*`. **Must be at least 32 characters.** `openssl rand -hex 32`. |

> **An empty string counts as missing.** The app treats `FOO=""` exactly like an unset `FOO`. A
> secret reference that points at a nonexistent secret resolves to an empty string, so it fails
> the same way — check that your secret names actually match.

### Networking

The container listens on **port 3000**. The image sets `HOSTNAME=0.0.0.0` and `PORT=3000`, so
the server binds all interfaces and health probes can reach it; override `PORT` if your platform
requires a different one. Point ingress at 3000 and use `/api/health` as the probe path.

### Optional

| Variable | Default | Purpose |
|---|---|---|
| `AUTH_URL` | — | Public base URL, e.g. `https://grc.example.com`. Set this if auth callbacks land on the wrong host. |
| `SEED_ON_STARTUP` | `false` | Seed frameworks + demo data. The app also self-seeds when the DB has no users. |
| `EMAIL_PROVIDER` | `console` | `sendgrid`, `ses`, or `console` (no email is sent). |
| `EMAIL_FROM_ADDRESS`, `EMAIL_FROM_NAME` | — | Sender identity when a real provider is configured. |
| `SENDGRID_API_KEY` | — | Required when `EMAIL_PROVIDER=sendgrid`. |
| `AWS_SES_REGION`, `AWS_SES_ACCESS_KEY_ID`, `AWS_SES_SECRET_ACCESS_KEY` | — | Required when `EMAIL_PROVIDER=ses`. |
| `ENABLE_MALWARE_SCAN`, `CLAMAV_HOST`, `CLAMAV_PORT` | off | ClamAV evidence scanning. Needs a reachable ClamAV service. |
| `WORKER_ENABLED` | `true` | Set `false` to disable in-process background workers, including the daily SLA check and the weekly backup. |
| `BACKUP_DIR` | `/app/backups` | Where the weekly backups go. Mount persistent storage there, or they are lost when the container is replaced. |
| `WORKER_INTERVAL` | `30000` | Worker tick, in milliseconds. |

> `docker-compose.yml` sets `ENABLE_CLAMAV`, but the app reads **`ENABLE_MALWARE_SCAN`**; the Compose
> spelling is silently ignored. For `AUTH_URL`, the older name `NEXTAUTH_URL` works too.

### Azure Container Apps example

Store the three required values as secrets, then reference them:

```bash
RG=my-resource-group
APP=betterthanspreadsheetsgrc-app

az containerapp secret set -n $APP -g $RG --secrets \
  database-url="postgresql://user:pass@myserver.postgres.database.azure.com:5432/btsgrc?sslmode=require" \
  auth-secret="$(openssl rand -base64 32)" \
  cron-secret="$(openssl rand -hex 32)"

az containerapp update -n $APP -g $RG --set-env-vars \
  DATABASE_URL=secretref:database-url \
  AUTH_SECRET=secretref:auth-secret \
  CRON_SECRET=secretref:cron-secret

az containerapp ingress update -n $APP -g $RG --target-port 3000
```

Then schedule the cron endpoints — see **[Scheduling cron jobs](#scheduling-cron-jobs)**. Nothing
calls them for you on a managed platform.

### If the container won't start

Read the container's logs from the top. A missing or invalid variable is reported by name, before
anything else runs:

```
ERROR: the app cannot start — required environment variables are missing or invalid:

  CRON_SECRET   is not set. Generate one with: openssl rand -hex 32
```

If you instead see `Invalid environment variables` inside a Next.js instrumentation-hook stack
trace, you are on an image built before this check existed — the variable names are on the
`console.error` line immediately above the stack trace.

---

## Scheduling cron jobs

The app exposes three POST endpoints that perform daily background work. Each
is protected by the `CRON_SECRET` bearer token from `.env`.

The app checks SLAs itself, when it starts and every 24 hours, so only the
evidence-request reminder emails need an external scheduler. The app's own check
sends no email. The treatment endpoint emails risk owners and analysts about
treatments it is the first to mark overdue; to rely on those emails, set
`WORKER_ENABLED=false` (this also stops the email queue, vendor review alerts and
weekly backups).

Endpoints:

| Endpoint | Purpose | Suggested cadence |
|---|---|---|
| `POST /api/cron/evidence-request-reminders` | Send 3-days-before and overdue reminders | Daily |
| `POST /api/cron/finding-sla-breach` | Flip `slaBreached=true` on overdue findings | Daily |
| `POST /api/cron/treatment-sla-breach` | Flip `slaBreached=true` on overdue treatments | Daily |

Test one manually:

```bash
curl -X POST -H "Authorization: Bearer $CRON_SECRET" \
  http://localhost/api/cron/finding-sla-breach
# {"success":true,"processedCount":0,"breachedCount":0,"errors":[]}
```

If any item fails, the endpoint returns HTTP 500 with the details in `errors`
(the rest of the run still completes), so `curl -f` and your scheduler's failure
alerts will pick it up.

### Host cron (Linux self-hosted)

`crontab -e`:

```cron
CRON_SECRET=<paste the value from your .env>
URL=https://grc.example.com

0 8 * * * curl -fsS -X POST -H "Authorization: Bearer $CRON_SECRET" $URL/api/cron/evidence-request-reminders > /dev/null
5 8 * * * curl -fsS -X POST -H "Authorization: Bearer $CRON_SECRET" $URL/api/cron/finding-sla-breach > /dev/null
10 8 * * * curl -fsS -X POST -H "Authorization: Bearer $CRON_SECRET" $URL/api/cron/treatment-sla-breach > /dev/null
```

### Vercel Cron

Add to `vercel.json` and put `CRON_SECRET` in the Vercel project's
Environment Variables. Vercel injects the value into the `Authorization`
header automatically when the path matches.

### Kubernetes CronJob

```yaml
apiVersion: batch/v1
kind: CronJob
metadata:
  name: grc-finding-sla-breach
spec:
  schedule: "5 8 * * *"
  jobTemplate:
    spec:
      template:
        spec:
          restartPolicy: OnFailure
          containers:
            - name: curl
              image: curlimages/curl:latest
              env:
                - name: CRON_SECRET
                  valueFrom:
                    secretKeyRef: { name: grc-secrets, key: CRON_SECRET }
              command:
                - sh
                - -c
                - >
                  curl -fsS -X POST
                  -H "Authorization: Bearer $CRON_SECRET"
                  https://grc.example.com/api/cron/finding-sla-breach
```

### GitHub Actions (last resort)

```yaml
on:
  schedule: [{cron: "5 8 * * *"}]
jobs:
  trigger:
    runs-on: ubuntu-latest
    steps:
      - run: |
          curl -fsS -X POST \
            -H "Authorization: Bearer ${{ secrets.CRON_SECRET }}" \
            https://grc.example.com/api/cron/finding-sla-breach
```

---

## Optional Features

### ClamAV Malware Scanning

Adds antivirus scanning for uploaded files (~1 GB RAM additional):

```bash
docker compose --profile clamav up -d
```

Set in `.env`:
```env
ENABLE_CLAMAV=true
CLAMAV_HOST=clamav
```

### Email Notifications

**SendGrid:**
```env
EMAIL_PROVIDER=sendgrid
SENDGRID_API_KEY=SG.xxxxx
EMAIL_FROM_ADDRESS=noreply@example.com
```

**AWS SES:**
```env
EMAIL_PROVIDER=ses
AWS_SES_REGION=us-east-1
AWS_SES_ACCESS_KEY_ID=AKIA...
AWS_SES_SECRET_ACCESS_KEY=...
EMAIL_FROM_ADDRESS=noreply@example.com
```

> **Password reset without email.** With `EMAIL_PROVIDER=console` (the default)
> **Forgot password** tells the user to ask an administrator, who can set a new
> password under **Administration → User Management**. If the only administrator is
> locked out, use **Forgot password** and take the reset link from the server log:
> `docker compose logs app | grep "Reset link"`.

---

## Updating

```bash
git pull
docker compose up -d --build
```

Back up first (see below). The app applies any pending database migrations when it
starts. If one fails, the app does not start; the reason is in
`docker compose logs app`.

### Upgrading a database from before migrations

Older versions changed the database with `prisma db push` and kept no record of it.
The first start of a newer version recognises such a database, adds anything it is
missing, and records it as up to date. Your data stays in place.

If that would lose data, or could (for example a leftover column that still holds
values, or a new uniqueness rule), the app stops before changing anything and the log
lists what it found. Then:

1. Back up the database.
2. If it lists `User.role`, `User.isPlatformAdmin` or `OrganizationMembership.role`,
   follow `docs/runbook-role-consolidation-deploy.md`. If it is about mapping types, run
   `prisma/migrations-manual/2026-07-07-olir-mapping-types.sql`. Then start the app again.
3. Otherwise, copy out anything you want to keep. To accept the listed losses:

   ```bash
   docker compose run --rm --entrypoint prisma app \
     db push --accept-data-loss --schema prisma/baseline/schema.prisma
   docker compose up -d
   ```

---

## Backup & Restore

### From the UI (recommended)

Sign in as an organization admin and go to **Administration → Backups** (`/admin/backups`).

- **Download backup** — produces a `.tar.gz` on demand containing a plain-text
  Postgres dump (`db.sql`) plus all uploaded evidence files (`uploads/`). Saved
  directly to your browser.
- **Automatic backups** — the same archive, made every Saturday at 08:00 UTC, or when
  the app next runs if it was off. The last 4 are kept in the `app_backups` volume and
  can be downloaded here. They include all uploads, so allow disk space for 4 copies.
  They are on the same server as the app: keep a copy somewhere else too.
- **Restore from backup** — upload a previously downloaded archive. The app
  replaces the database and the uploads volume with the archive's contents, and
  upgrades a backup from an older version. If anything fails, it puts the current
  data back. While it runs, the database and uploads need room for both copies.

> **Restore is destructive.** It replaces the entire database and the uploads
> volume. Active sessions are invalidated — you'll be bounced to `/login` and
> must sign in using credentials that exist in the backup. Always download a
> fresh backup before restoring an older one if you want an escape hatch.

### From the command line

For CI or your own schedule, use `pg_dump` against the postgres container:

```bash
# Database only
docker exec betterthanspreadsheetsGRC-postgres \
  pg_dump -U postgres betterthanspreadsheetsGRC > backup-$(date +%Y%m%d).sql

# Uploads volume (optional)
docker run --rm -v betterthanspreadsheetsgrc_app_uploads:/data -v $(pwd):/out alpine \
  tar -czf /out/uploads-$(date +%Y%m%d).tar.gz -C / data
```

To restore the database:

```bash
docker exec -i betterthanspreadsheetsGRC-postgres \
  psql -U postgres betterthanspreadsheetsGRC < backup.sql
```

If the app is killed in the middle of a restore from the UI, the replaced data is still
in the database schema `btsgrc_before_restore` and in `.restore-previous` in the uploads
volume. Copy it out before starting another restore, which deletes both.

---

## Health Check

```bash
# HTTP (Quick Start / Manual Setup)
curl http://localhost/api/health

# HTTPS (Production profile)
curl https://grc.example.com/api/health

# {"status":"healthy","timestamp":"2025-01-01T00:00:00.000Z"}
```

---

## Troubleshooting

**View application logs:**
```bash
docker logs betterthanspreadsheetsGRC-app -f
```

**View all service logs:**
```bash
docker compose logs -f
```

**Restart services:**
```bash
docker compose restart
```

**Full reset (destroys data):**
```bash
docker compose down -v
./start.sh
```
