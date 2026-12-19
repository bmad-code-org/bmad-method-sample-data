---
id: 1
type: story
title: "Live dispatch board and reassignment"
parent: epic-dispatch-board-and-sla-alerts
covers:
  - E02-REQ-01
  - E02-REQ-02
  - E02-REQ-03
okrs:
  - OKR-2
invariants:
  - INV-1
  - INV-3
context:
  - ../../arch-field-ops/arch-field-ops.md
after:
  - "1.1"
refined: true
hitl: false
risk: medium
---

# Live dispatch board and reassignment

## Description

Regional dispatchers watch real-time work-order transitions over a tenant-scoped SSE feed and reassign stalled jobs without clobbering concurrent technician updates.

## Requirements

- **E02-REQ-01 — Live dispatch board feed:** WHEN a work order commits a state transition, the dispatch stream shall push the updated card within 5 seconds.
- **E02-REQ-02 — Revision-safe technician reassignment:** IF a dispatcher submits a stale `base_revision` during reassignment, THEN the dispatch API shall reject the request with HTTP 409.
- **E02-REQ-03 (OKR-2) — Reassignment audit logging:** WHEN the dispatch API reassigns a work order, the audit log shall record `previous_assignee`, `new_assignee`, and `server_revision`.

## Invariants & Boundaries

- Binding invariants: `INV-1` (Single-tenant regional isolation), `INV-3` (Monotonic SLA clock).
- Must not change: Work-order revision commit rules owned by `src/modules/sync/`.

## Verification

| Case / ID | Input / Condition | Expected Observable Output | Check Method |
| --- | --- | --- | --- |
| E02-REQ-01 | Technician commits `on_site` transition via sync API | Dispatch board SSE stream delivers updated card within 5 s | SSE end-to-end test |
| E02-REQ-02 | Dispatcher reassigns job with `base_revision: 2` while server is at `3` | API returns HTTP 409 and preserves current assignee and field notes | Reassignment conflict test |
| E02-REQ-03 | Dispatcher reassigns job with matching `base_revision` | Audit log inserts row with `previous_assignee`, `new_assignee`, and new `server_revision` | Audit integration test |
| INV-1 | Dispatcher in `tenant_a` opens SSE feed or reassigns `tenant_b` job | Stream excludes `tenant_b` jobs and reassignment returns HTTP 403 | Cross-tenant negative test |

Verify: Sync a work-order update from a client, observe it on the dispatch board within 5 s, and confirm a stale reassignment fails with HTTP 409.

## References

- parent — ../epic-dispatch-board-and-sla-alerts.md, section Requirements
- architecture — ../../arch-field-ops/arch-field-ops.md (AD-1, AD-2)
