---
title: "Offline work-order mutation queue"
type: feature
ticket: 1
created: "2026-11-05"
status: done
baseline_revision: "a4f82c1"
route: full
route_source: auto
risk: medium
review: thorough
review_source: auto
lenses_ran:
  - edge-case-hunter
  - verification-gap
review_loop_iteration: 1
context:
  - ../../arch-field-ops/arch-field-ops.md
---

<frozen-after-approval reason="human-owned intent — do not modify unless human renegotiates">

## Intent

**Traces:** E01-REQ-01, E01-REQ-02, E01-REQ-03, INV-1, INV-2, OKR-1

**Problem:** Technicians lose unsaved work-order edits whenever cellular signal drops in mechanical rooms because requests fail directly without local persistence.

**Approach:** Add a SQLite WAL-backed offline mutation queue on mobile with a 50 MB cache ceiling and a tenant-scoped batch sync endpoint emitting `sync.batch.completed` latency telemetry.

## Boundaries & Constraints

**Always:** `INV-1` (enforce PostgreSQL RLS `app.current_tenant` from verified JWT on every sync transaction); `INV-2` (never drop queued client mutations on network error or restart).

**Never:** Do not bundle binary photo uploads inside the structured mutation JSON batch (`AD-3`), and do not auto-resolve revision conflicts in this story (deferred to story 2).

## I/O & Edge-Case Matrix

| ID | Scenario | Input / State | Expected Output / Behavior | Error Handling |
| --- | --- | --- | --- | --- |
| E01-REQ-01 | Offline edit + app restart | 2 edits saved offline, process killed | Both `SyncMutation` rows reload in FIFO order with UUIDv7 IDs | WAL fsync ensures crash durability |
| E01-REQ-02 | Cache ceiling exceeded | Offline storage at 50.4 MB, Add Photo tapped | Photo capture blocked with warning; text mutation still queued | Surface actionable clear-cache prompt |
| E01-REQ-03 | Reconnect batch flush | Network restored with 4 queued mutations | Batch commits and emits `sync.batch.completed` with `elapsed_ms` | Retry with backoff on 5xx without dropping queue |
| INV-1 | Cross-tenant batch injection | JWT `tenant_a` references `tenant_b` `work_order_id` | HTTP 403 Problem Details response, zero DB mutations | Transaction rolled back via RLS |

</frozen-after-approval>

## Code Map

- `src/mobile/offline-queue/store.ts` -- SQLite WAL queue schema, UUIDv7 generator, and 50 MB quota check
- `src/mobile/offline-queue/flusher.ts` -- Reconnect listener and FIFO structured batch uploader
- `src/modules/sync/batch-route.ts` -- Fastify `POST /v1/sync/batches` handler with RLS transaction wrapper
- `src/shared/telemetry/sync-metrics.ts` -- Emits `sync.batch.completed` histogram for `OKR-1`

## Tasks & Acceptance

**Execution:**
- [x] `src/mobile/offline-queue/store.ts` -- Implement SQLite WAL mutation queue and 50 MB quota guard -- satisfies `E01-REQ-01` and `E01-REQ-02`
- [x] `src/mobile/offline-queue/flusher.ts` -- Drain structured mutations on reconnect without discarding unacknowledged items -- preserves `INV-2`
- [x] `src/modules/sync/batch-route.ts` -- Add tenant-scoped RLS batch ingestion endpoint -- enforces `INV-1`
- [x] `src/shared/telemetry/sync-metrics.ts` -- Record `sync.batch.completed` latency histogram -- instruments `E01-REQ-03` (`OKR-1`)
- [x] `tests/sync/offline-queue.test.ts` -- Cover all I/O matrix scenarios including cross-tenant 403 negative test -- verifies contract

**Acceptance Criteria:**
- E01-REQ-01: WHEN a technician saves a work-order edit offline, the mobile app shall persist a UUIDv7 `SyncMutation` in SQLite.
- E01-REQ-02: IF local offline storage usage exceeds 50 MB, THEN the mobile app shall warn the technician and block new photo captures.
- E01-REQ-03: WHEN an offline mutation batch completes upload, the sync service shall emit `sync.batch.completed` with elapsed reconnect latency.

## Implementation Notes

- Enabled SQLite `PRAGMA journal_mode = WAL` and `synchronous = FULL` on queue open so force-kills never truncate queued JSON payloads.
- Kept batch size capped at 25 mutations per request to prevent mobile radio timeouts on 3G links.

## Plan Change Log

(No plan amendments required.)

## Review Triage Log

- Pass 1 (2026-11-06): 0 high, 1 medium (fixed), 0 low. Medium finding (`edge-case-hunter`): quota check counted only photo bytes and missed SQLite WAL file growth; patched `store.ts` to include DB + WAL + attachment directory size.

## Verification

**Commands:**
- `npm test -- tests/sync/offline-queue.test.ts` -- expected: 14 passed, 0 failed

## Code Review

### 2026-11-06 — Thorough Review
- **Verdict:** Approved after patching storage quota calculation to include SQLite WAL bytes.
- **Deferred:** None.
