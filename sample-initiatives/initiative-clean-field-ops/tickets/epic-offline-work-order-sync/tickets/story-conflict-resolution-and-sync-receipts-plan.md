---
title: "Conflict resolution and sync receipts"
type: feature
ticket: 2
created: "2026-11-07"
status: ready-for-dev
baseline_revision: ""
route: full
route_source: auto
risk: high
review: ""
review_source: ""
lenses_ran: []
review_loop_iteration: 0
context:
  - ../../arch-field-ops/arch-field-ops.md
---

<frozen-after-approval reason="human-owned intent — do not modify unless human renegotiates">

## Intent

**Traces:** E01-REQ-04, E01-REQ-05, E01-REQ-06, INV-1, INV-2, OKR-2

**Problem:** Without optimistic revision checks and verifiable receipts, reconnecting technicians can silently overwrite dispatcher updates or lose visibility into whether retried mutations actually committed.

**Approach:** Enforce `(tenant_id, mutation_id)` idempotency with HMAC-signed `SyncReceipt` responses on clean commits, quarantine stale `base_revision` payloads in `work_order_conflicts` with HTTP 409, and record receipts in a local mobile reconciliation journal.

## Boundaries & Constraints

**Always:** `INV-1` (scope all reads, writes, receipts, and conflict rows by RLS `app.current_tenant`); `INV-2` (quarantine conflicting incoming payloads without mutating the live `WorkOrder` row).

**Never:** Do not auto-merge conflicting diagnostic text fields on the server, and do not delete queued client mutations until the corresponding `SyncReceipt` is durably written to the mobile journal.

## I/O & Edge-Case Matrix

| ID | Scenario | Input / State | Expected Output / Behavior | Error Handling |
| --- | --- | --- | --- | --- |
| E01-REQ-04 | Clean commit + retry | Same `mutation_id` submitted twice at matching `base_revision` | First call increments `server_revision` and persists `SyncReceipt`; retry returns original receipt | Unique index `(tenant_id, mutation_id)` prevents double-apply |
| E01-REQ-05 | Stale `base_revision` | Client sends `base_revision: 3`, DB has `server_revision: 4` | Row saved in `work_order_conflicts`; API returns HTTP 409 with both revisions | Live `WorkOrder` remains unchanged |
| E01-REQ-06 | Receipt persistence | Client receives signed `SyncReceipt` | Mobile appends `(mutation_id, server_revision)` to journal before deleting queue item | Retain queue item on local write failure |
| INV-1 | Cross-tenant conflict read | `tenant_a` requests `conflict_id` belonging to `tenant_b` | HTTP 403 Problem Details; zero rows exposed | PostgreSQL RLS denies access |

</frozen-after-approval>

## Code Map

- `src/modules/sync/revision-guard.ts` -- Optimistic revision compare-and-swap and `work_order_conflicts` writer
- `src/modules/sync/receipt-signer.ts` -- Deterministic `SyncReceipt` issuance and idempotency replay lookup
- `src/modules/sync/batch-route.ts` -- Wire `409` conflict envelope and `SyncReceipt` payload into `POST /v1/sync/batches`
- `src/mobile/offline-queue/receipt-journal.ts` -- Persist `SyncReceipt` entries and trigger conflict review UI state

## Tasks & Acceptance

**Execution:**
- [ ] `src/modules/sync/revision-guard.ts` -- Implement `base_revision` CAS check and `work_order_conflicts` quarantine table write -- enforces `E01-REQ-05` and `INV-2`
- [ ] `src/modules/sync/receipt-signer.ts` -- Implement idempotent `(tenant_id, mutation_id)` lookup and signed `SyncReceipt` creation -- satisfies `E01-REQ-04`
- [ ] `src/modules/sync/batch-route.ts` -- Return per-mutation receipts and RFC 9457 HTTP 409 conflict envelopes under tenant RLS -- enforces `INV-1`
- [ ] `src/mobile/offline-queue/receipt-journal.ts` -- Persist received receipts to local reconciliation journal before purging queue rows -- satisfies `E01-REQ-06` (`OKR-2`)
- [ ] `tests/sync/conflict-and-receipts.test.ts` -- Add automated unit and integration tests covering every row in the I/O matrix -- verifies contract

**Acceptance Criteria:**
- E01-REQ-04: WHEN the sync API commits a `SyncMutation`, the sync API shall return a signed `SyncReceipt` with the new `server_revision`.
- E01-REQ-05: IF `base_revision` differs from current `server_revision`, THEN the sync API shall quarantine the payload and return HTTP 409.
- E01-REQ-06: WHEN the mobile client stores a `SyncReceipt`, the client shall log `mutation_id` and `server_revision` to the reconciliation journal.

## Implementation Notes

## Plan Change Log

## Review Triage Log

## Verification

**Commands:**
- `npm test -- tests/sync/conflict-and-receipts.test.ts` -- expected: all idempotency, 409 conflict quarantine, journal, and RLS negative tests pass
