# LitQueue — Embedded SQLite Job Queue & Worker Runtime

## Problem
Small-to-midsize backend services and self-hosted tools routinely pull in Redis, RabbitMQ, or cloud queues just to run a few thousand background jobs a day (transactional email, PDF/CSV exports, webhook delivery, nightly syncs). That adds an extra networked dependency to deploy, monitor, secure, and back up—even when the host already has fast local SSD storage and a single-node or modest multi-process footprint. Teams need a crash-safe, zero-broker job queue backed by a single SQLite file with real leasing, retries, cron schedules, and CLI inspection.

## Primary Users
- **Backend / Service Developer:** Embeds the library in an application process (and/or runs companion worker processes against the same SQLite DB file) to enqueue jobs and register typed handlers.
- **On-Call Engineer / Operator:** Uses the `litqueue` CLI to inspect queue depth, diagnose stuck or dead-lettered jobs, replay failed payloads, and purge completed history without hand-writing SQL.

## Core Behaviors

### 1. Enqueue, Delayed Scheduling & Deduplication
- Enqueue a job with: `queue` (default `"default"`), `job_type`, JSON `payload`, optional `run_at` UTC timestamp, `priority` (integer, higher runs first), `max_attempts` (default `5`), and optional `idempotency_key`.
- Enqueuing with an `idempotency_key` matching an active (`ready`, `scheduled`, or `running`) job returns the existing `job_id` without creating a duplicate row.
- Reject payloads exceeding a configurable size limit (default `1 MB`) at enqueue time with a clear validation error.

### 2. Atomic Leasing, Heartbeats & Fencing Tokens
- Workers claim eligible jobs (`status = 'ready'` and `run_at <= now_utc`) in `(priority DESC, run_at ASC, id ASC)` order inside a single atomic SQLite write transaction (`UPDATE ... RETURNING` / `BEGIN IMMEDIATE`).
- Claiming assigns `lease_owner`, `lease_expires_at = now + lease_ttl`, and increments `lease_epoch` (fencing token).
- While a handler runs, a background heartbeat extends `lease_expires_at` at `lease_ttl / 3` intervals.
- Any state transition (`complete`, `fail`, `heartbeat`) requires `WHERE id = ? AND lease_epoch = ?`; if a stalled worker returns after its lease expired and another worker reclaimed the job, the stale write is rejected cleanly.

### 3. Retries, Backoff & Dead-Letter Queue (DLQ)
- Record every attempt in a `job_attempts` log (`attempt_no`, `started_at`, `finished_at`, `worker_id`, `outcome`, truncated `error_text`).
- On retryable handler failure, reschedule `run_at = now + min(max_backoff, base_delay * 2^(attempt-1)) + jitter` and return status to `ready`.
- Support an explicit `NonRetryableError` exception/return signal that skips remaining attempts and moves the job straight to `dead`.
- Jobs exhausting `max_attempts` transition to `dead` with full attempt history intact.

### 4. Recurring Cron Schedules
- Register named schedules (`name`, 5-field UTC cron expression, `queue`, `job_type`, `payload_template`, `enabled`).
- A scheduler loop materializes due ticks idempotently via a unique constraint on `(schedule_name, scheduled_slot_utc)` so multiple worker processes or rapid restarts never double-enqueue the same slot.
- Support configurable misfire policy (`skip` vs. `catch_up_one`) when a host was down across multiple missed ticks.

### 5. Graceful Shutdown
- On `SIGINT` or `SIGTERM`, workers immediately stop claiming new jobs, wait up to `shutdown_grace_seconds` for in-flight handlers to finish, and explicitly release any unfinished leases back to `ready` before exiting.

### 6. CLI Inspection & Operations (`litqueue`)
- `litqueue status --db <path> [--json]` — per-queue counts (`ready`, `running`, `scheduled`, `dead`, `completed_24h`) and oldest waiting job age.
- `litqueue list --db <path> [--queue <name>] [--status <state>] [--limit 50] [--json]` — filterable job listing.
- `litqueue inspect --db <path> <job_id> [--json]` — payload, lease state, and full ordered attempt history.
- `litqueue replay --db <path> (<job_id> | --queue <name> --all-dead)` — resets dead job(s) to `ready` with refreshed attempt budget and audit timestamp.
- `litqueue purge --db <path> --completed-older-than <duration>` — deletes aged completed jobs and runs incremental `PRAGMA` maintenance.

## Hard Boundaries & Technical Constraints
- **Single-file SQLite, zero external brokers:** Initialize connections with `PRAGMA journal_mode = WAL`, `PRAGMA synchronous = NORMAL` (configurable to `FULL`), `PRAGMA foreign_keys = ON`, and `PRAGMA busy_timeout = 5000`.
- **Single clean runtime stack:** Pick either Python 3.11+ or TypeScript/Node 20+ during architecture; keep third-party runtime dependencies minimal and strictly local.
- **Lock-contention resilience:** Transient `SQLITE_BUSY` / `SQLITE_LOCKED` errors must retry with short jittered backoff rather than crashing workers or failing enqueues.
- **Bounded error storage:** Truncate stored error messages/tracebacks safely (e.g., 16 KB cap) so runaway stack traces cannot bloat the database.
- **Local SSD filesystem only:** Explicitly document and enforce that SQLite WAL files are intended for local disk, not NFS/SMB mounts.

## Non-Goals (v1)
- No multi-host / networked distributed queue protocol or replication.
- No workflow DAGs, parent-child job fan-in/fan-out, or stateful pipeline orchestration.
- No embedded web dashboard UI or HTTP Prometheus server (`--json` CLI output suffices).
- No sub-10ms ultra-high-frequency streaming SLA (targets reliable 10s–1,000s jobs/sec single-node workloads).

## Verification Signal
- **Multi-process contention:** Run 4 independent worker OS processes competing for 1,000 enqueued jobs; assert every job finishes exactly once (`0` double-executions, `0` stuck jobs, `0` unhandled `SQLITE_BUSY` crashes).
- **Crash & fencing-token test:** Send `SIGKILL` to a worker mid-job, wait past `lease_ttl`, confirm a second worker reclaims and completes it, and assert a simulated late completion using the stale `lease_epoch` is rejected.
- **Cron idempotency:** Run 3 concurrent scheduler loops across simulated clock ticks and restarts; verify each cron slot produces exactly 1 job and misfire policy behaves as configured.
- **Retry -> DLQ -> CLI replay:** Enqueue a failing job with `max_attempts=3`, verify backoff spacing and transition to `dead`, inspect via `litqueue inspect`, replay via `litqueue replay`, fix handler, and verify completion.
- **Graceful drain:** Send `SIGTERM` to a worker mid-job within the grace window; confirm it stops claiming new work, finishes the active job, releases nothing prematurely, and exits `0`.
