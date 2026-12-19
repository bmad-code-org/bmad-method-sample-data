---
id: 2
type: story
title: "Conflict resolution and sync receipts"
parent: epic-offline-work-order-sync
covers:
  - E01-REQ-04
  - E01-REQ-05
  - E01-REQ-06
okrs:
  - OKR-2
invariants:
  - INV-1
  - INV-2
context:
  - ../../arch-field-ops/arch-field-ops.md
after:
  - 1
refined: true
hitl: false
risk: high
---

# Conflict resolution and sync receipts

## Description

When queued technician mutations reach the server, the sync API guarantees idempotent commits with signed `SyncReceipt` records and quarantines stale-revision conflicts so no field note is ever overwritten silently.

## Requirements

- **E01-REQ-04 — Idempotent sync and receipt issuance:** WHEN the sync API commits a `SyncMutation`, the sync API shall return a signed `SyncReceipt` with the new `server_revision`.
- **E01-REQ-05 — Stale revision conflict quarantine:** IF `base_revision` differs from current `server_revision`, THEN the sync API shall quarantine the payload and return HTTP 409.
- **E01-REQ-06 (OKR-2) — Receipt reconciliation audit:** WHEN the mobile client stores a `SyncReceipt`, the client shall log `mutation_id` and `server_revision` to the reconciliation journal.

## Invariants & Boundaries

- Binding invariants: `INV-1` (Single-tenant regional isolation), `INV-2` (Zero silent field-data loss).
- Must not change: Offline SQLite queue storage format from story 1 or attachment upload sequencing in story 3.

## Verification

| Case / ID | Input / Condition | Expected Observable Output | Check Method |
| --- | --- | --- | --- |
| E01-REQ-04 | Submit valid `mutation_id` twice with matching `base_revision` | First commit increments `server_revision`; duplicate replays identical `SyncReceipt` | Idempotency contract test |
| E01-REQ-05 | Submit mutation with `base_revision: 3` while server is at `server_revision: 4` | HTTP 409 returns server + client versions; incoming payload stored in `work_order_conflicts` | Conflict quarantine integration test |
| E01-REQ-06 | Mobile receives 200 `SyncReceipt` | Local reconciliation journal appends `(mutation_id, server_revision, received_at)` | Mobile journal unit test |
| INV-1 | Technician from `tenant_a` fetches conflict record owned by `tenant_b` | HTTP 403 returned; RLS hides cross-tenant rows | Cross-tenant negative test |

Verify: Submit a stale `base_revision` mutation after a dispatch edit and verify both versions remain preserved with a 409 conflict prompt.

## References

- parent — ../epic-offline-work-order-sync.md, section Requirements
- architecture — ../../arch-field-ops/arch-field-ops.md (AD-1, AD-2)
