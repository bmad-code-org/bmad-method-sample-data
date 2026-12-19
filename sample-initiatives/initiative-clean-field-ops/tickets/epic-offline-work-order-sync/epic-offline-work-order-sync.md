---
type: epic
title: "Offline Work-Order Sync"
parent: initiative-clean-field-ops
covers:
  - CAP-1
  - CAP-2
okrs:
  - OKR-1
  - OKR-2
invariants:
  - INV-1
  - INV-2
sources:
  - ../../prd-field-ops/prd-field-ops.md
companions:
  - ../../arch-field-ops/arch-field-ops.md
status: in-progress
refined: true
risk: medium
---

# Offline Work-Order Sync

## Description

Field technicians work in basements and mechanical rooms without cellular reception and lose job updates when requests time out. This epic adds a durable SQLite mutation queue, server-side conflict quarantine with verifiable sync receipts, and chunked photo uploads for [initiative-clean-field-ops.md](../../initiative-clean-field-ops.md).

## Outcome

Field technicians complete work orders and attach equipment photos offline, then sync all edits with verifiable receipts and zero silent data loss upon reconnect.

## OKRs

| ID | Measure | Baseline | Passable | Good | Excellent | How Measured | Owning Stories |
| --- | --- | --- | --- | --- | --- | --- | --- |
| OKR-1 | Offline-to-server work-order sync completion within 60 s of reconnect | 71% (manual retry) | >= 95% | >= 99% | >= 99.8% | `sync.batch.completed` telemetry latency histogram, 7-day rolling window | S1, S3 |
| OKR-2 | Work-order field updates lost or overwritten silently during reconnect or reassignment | 4.2% of jobs | 0% | 0% | 0% | Daily reconciliation comparing client `sync_receipt` journal against server audit log | S2 |

## Invariants

- **INV-1 — Single-tenant regional isolation:** The backend API shall scope every work-order read and mutation to the authenticated technician's or dispatcher's `tenant_id`.
- **INV-2 — Zero silent field-data loss:** IF a client mutation conflicts with a newer server revision, THEN the sync engine shall preserve both versions for explicit resolution.

## Requirements

- **E01-REQ-01 — Durable offline mutation capture:** WHEN a technician saves a work-order edit offline, the mobile app shall persist a UUIDv7 `SyncMutation` in SQLite.
- **E01-REQ-02 — Local storage ceiling guard:** IF local offline storage usage exceeds 50 MB, THEN the mobile app shall warn the technician and block new photo captures.
- **E01-REQ-03 (OKR-1) — Batch sync latency metric:** WHEN an offline mutation batch completes upload, the sync service shall emit `sync.batch.completed` with elapsed reconnect latency.
- **E01-REQ-04 — Idempotent sync and receipt issuance:** WHEN the sync API commits a `SyncMutation`, the sync API shall return a signed `SyncReceipt` with the new `server_revision`.
- **E01-REQ-05 — Stale revision conflict quarantine:** IF `base_revision` differs from current `server_revision`, THEN the sync API shall quarantine the payload and return HTTP 409.
- **E01-REQ-06 (OKR-2) — Receipt reconciliation audit:** WHEN the mobile client stores a `SyncReceipt`, the client shall log `mutation_id` and `server_revision` to the reconciliation journal.
- **E01-REQ-07 — Resumable chunked photo upload:** WHEN structured mutations finish syncing, the mobile uploader shall transfer queued photos via presigned S3 URLs with exponential backoff.
- **E01-REQ-08 — Corrupt attachment rejection:** IF a photo exceeds 10 MB or fails SHA-256 verification, THEN the upload API shall reject the file with HTTP 422.

## Story Coverage Matrix

| Story | Chunky Vertical Slice | Requirements Covered | Binding Invariants | OKRs Moved |
| --- | --- | --- | --- | --- |
| **S1** | Offline work-order mutation queue and reconnect batch uploader | E01-REQ-01, E01-REQ-02, E01-REQ-03 | INV-1, INV-2 | OKR-1 |
| **S2** | Deterministic conflict quarantine and signed sync receipts | E01-REQ-04, E01-REQ-05, E01-REQ-06 | INV-1, INV-2 | OKR-2 |
| **S3** | Resumable chunked photo attachment upload and integrity verification | E01-REQ-07, E01-REQ-08 | INV-2 | OKR-1 |

## Done when

- `OKR-1` measures >= 95% (Passable) offline batch completion within 60 s across staging and pilot field devices.
- `OKR-2` reconciliation audits show 0% silent overwrites with `INV-2` conflict records verified under concurrent edits.
- Cross-tenant API tests confirm `INV-1` rejects mismatched `tenant_id` sync batches and attachment requests with HTTP 403.
- All three stories (`S1`, `S2`, `S3`) ship with automated unit, contract, and offline-reconnect integration checks passing.

## Boundaries

- Non-goal: Live regional dispatch board UI or SLA escalation notifications (owned by `epic-dispatch-board-and-sla-alerts`).
- Non-goal: Automatic semantic field merging of free-text diagnostic notes; technicians resolve conflicts explicitly.
- Touch point: Object Storage (S3-compatible) — stores presigned photo uploads; owner: `epic-offline-work-order-sync`.

## References

- parent — ../../initiative-clean-field-ops.md, section Capabilities
- prd — ../../prd-field-ops/prd-field-ops.md, section Epic map (E01)
- companion — ../../arch-field-ops/arch-field-ops.md, section Invariants and decisions (AD-1, AD-2, AD-3)

## Notes

- Decision (2026-11-04): Keep S1 focused on durable queueing and happy-path reconnect batch drain before layering conflict quarantine UI and receipt reconciliation in S2.
