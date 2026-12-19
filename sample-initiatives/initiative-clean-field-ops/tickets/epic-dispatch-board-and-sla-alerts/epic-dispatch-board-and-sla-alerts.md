---
type: epic
title: "Dispatch Board and SLA Alerts"
parent: initiative-clean-field-ops
covers:
  - CAP-3
okrs:
  - OKR-2
  - OKR-3
invariants:
  - INV-1
  - INV-3
sources:
  - ../../prd-field-ops/prd-field-ops.md
companions:
  - ../../arch-field-ops/arch-field-ops.md
after: []
refined: true
risk: medium
---

# Dispatch Board and SLA Alerts

## Description

Regional dispatchers currently discover stalled jobs only after commercial SLA windows expire. This epic delivers a live tenant-scoped dispatch board with revision-safe reassignment and automated SLA breach alerts built on committed sync events from [initiative-clean-field-ops.md](../../initiative-clean-field-ops.md).

## Outcome

Regional dispatchers view live work-order states, reassign blocked jobs without overwriting technician field notes, and acknowledge Priority-1 SLA warnings before breach windows expire.

## OKRs

| ID | Measure | Baseline | Passable | Good | Excellent | How Measured | Owning Stories |
| --- | --- | --- | --- | --- | --- | --- | --- |
| OKR-2 | Work-order field updates lost or overwritten silently during reconnect or reassignment | 4.2% of jobs | 0% | 0% | 0% | Daily reconciliation comparing client `sync_receipt` journal against server audit log | S1 |
| OKR-3 | High-priority SLA jobs acknowledged by a dispatcher before breach window expires | 68% | >= 85% | >= 93% | >= 98% | `sla.alert.acknowledged` event timestamp minus job `sla_due_at`, weekly ops report | S2 |

## Invariants

- **INV-1 — Single-tenant regional isolation:** The backend API shall scope every work-order read and mutation to the authenticated technician's or dispatcher's `tenant_id`.
- **INV-3 — Monotonic SLA clock:** The dispatch service shall compute SLA deadlines from server-assigned UTC `created_at` timestamps rather than mobile device clocks.

## Requirements

- **E02-REQ-01 — Live dispatch board feed:** WHEN a work order commits a state transition, the dispatch stream shall push the updated card within 5 seconds.
- **E02-REQ-02 — Revision-safe technician reassignment:** IF a dispatcher submits a stale `base_revision` during reassignment, THEN the dispatch API shall reject the request with HTTP 409.
- **E02-REQ-03 (OKR-2) — Reassignment audit logging:** WHEN the dispatch API reassigns a work order, the audit log shall record `previous_assignee`, `new_assignee`, and `server_revision`.
- **E02-REQ-04 — Pre-breach SLA warning alert:** WHEN a Priority-1 work order enters 45 minutes before UTC `sla_due_at`, the SLA worker shall open an `SlaAlert` and notify dispatchers.
- **E02-REQ-05 — Notification channel fallback:** IF web push delivery fails for an `SlaAlert`, THEN the SLA worker shall send an SMS fallback within 30 seconds.
- **E02-REQ-06 (OKR-3) — SLA acknowledgment telemetry:** WHEN a dispatcher acknowledges an `SlaAlert`, the dispatch service shall emit `sla.alert.acknowledged` with remaining time before `sla_due_at`.

## Story Coverage Matrix

| Story | Chunky Vertical Slice | Requirements Covered | Binding Invariants | OKRs Moved |
| --- | --- | --- | --- | --- |
| **S1** | Live regional dispatch board and revision-safe technician reassignment | E02-REQ-01, E02-REQ-02, E02-REQ-03 | INV-1, INV-3 | OKR-2 |
| **S2** | Automated SLA breach threshold alerts with SMS fallback and acknowledgment | E02-REQ-04, E02-REQ-05, E02-REQ-06 | INV-1, INV-3 | OKR-3 |

## Done when

- `OKR-3` holds at or above Passable (>= 85% pre-breach acknowledgment) across staging drills and pilot regional desks.
- `OKR-2` audit checks confirm zero overwritten field notes during concurrent dispatcher reassignments (`E02-REQ-02`, `E02-REQ-03`).
- SLA clock tests prove `INV-3` calculates breach windows exclusively from server UTC timestamps even with skewed device clocks.
- Cross-tenant SSE and alert tests verify `INV-1` blocks cross-region subscription and acknowledgment attempts with HTTP 403.

## Boundaries

- Non-goal: Offline mobile mutation storage or attachment chunking (owned by `epic-offline-work-order-sync`).
- Non-goal: Predictive route ETAs or automated bulk reassignment during weather events.
- Touch point: Notification Gateway — delivers web push and SMS fallback alerts; owner: Platform Messaging team.

## References

- parent — ../../initiative-clean-field-ops.md, section Capabilities
- prd — ../../prd-field-ops/prd-field-ops.md, section Epic map (E02)
- companion — ../../arch-field-ops/arch-field-ops.md, section Invariants and decisions (AD-1, AD-2, AD-4)

## Notes

- Decision (2026-11-04): Story 1 and Story 2 depend on `1.1` (committed work-order state transitions and sync timestamps) so dispatch development can proceed without waiting on photo chunking (`1.3`).
