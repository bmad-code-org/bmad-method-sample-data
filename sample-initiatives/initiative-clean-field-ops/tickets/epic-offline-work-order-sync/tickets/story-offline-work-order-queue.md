---
id: 1
type: story
title: "Offline work-order mutation queue"
parent: epic-offline-work-order-sync
covers:
  - E01-REQ-01
  - E01-REQ-02
  - E01-REQ-03
okrs:
  - OKR-1
invariants:
  - INV-1
  - INV-2
context:
  - ../../arch-field-ops/arch-field-ops.md
after: []
refined: true
hitl: false
risk: medium
---

# Offline work-order mutation queue

## Description

Technicians persist work-order edits locally in SQLite while offline and automatically flush queued mutations in tenant-scoped batches when connectivity returns.

## Requirements

- **E01-REQ-01 — Durable offline mutation capture:** WHEN a technician saves a work-order edit offline, the mobile app shall persist a UUIDv7 `SyncMutation` in SQLite.
- **E01-REQ-02 — Local storage ceiling guard:** IF local offline storage usage exceeds 50 MB, THEN the mobile app shall warn the technician and block new photo captures.
- **E01-REQ-03 (OKR-1) — Batch sync latency metric:** WHEN an offline mutation batch completes upload, the sync service shall emit `sync.batch.completed` with elapsed reconnect latency.

## Invariants & Boundaries

- Binding invariants: `INV-1` (Single-tenant regional isolation), `INV-2` (Zero silent field-data loss).
- Must not change: Existing online work-order detail read endpoints or OIDC token refresh timing.

## Verification

| Case / ID | Input / Condition | Expected Observable Output | Check Method |
| --- | --- | --- | --- |
| E01-REQ-01 | Edit job status and notes in airplane mode, force-close app | Queued `SyncMutation` rows reload intact with original UUIDv7 IDs | Mobile SQLite persistence test |
| E01-REQ-02 | Local cache reaches 51 MB and technician taps Add Photo | Warning banner appears and photo capture is blocked while text edits stay enabled | Mobile UI + storage unit test |
| E01-REQ-03 | Device reconnects with 4 queued mutations | Sync batch commits and emits `sync.batch.completed` containing `elapsed_ms` | API integration test |
| INV-1 | Sync batch submitted with JWT `tenant_id` differing from target work order | Sync API rejects request with HTTP 403 and writes zero rows | Cross-tenant negative test |

Verify: In airplane mode, save two job edits, restart the app, reconnect, and observe both edits committed with `sync.batch.completed` logged.

## References

- parent — ../epic-offline-work-order-sync.md, section Requirements
- architecture — ../../arch-field-ops/arch-field-ops.md (AD-1, AD-3)
