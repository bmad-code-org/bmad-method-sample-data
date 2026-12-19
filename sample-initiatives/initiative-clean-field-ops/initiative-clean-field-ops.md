---
type: initiative
title: "FieldGrid Offline Work-Order Sync and Regional Dispatch"
okrs:
  - OKR-1
  - OKR-2
  - OKR-3
sources:
  - prd-field-ops/prd-field-ops.md
companions:
  - arch-field-ops/arch-field-ops.md
status: in-progress
risk: medium
---

# FieldGrid Offline Work-Order Sync and Regional Dispatch

## Description

Commercial HVAC and refrigeration technicians frequently lose cellular connectivity inside mechanical rooms and below-grade plant spaces. This initiative delivers durable offline work-order capture with deterministic conflict recovery, then layers a regional dispatch board and SLA breach alerting on top of those committed field records. Source contract: [prd-field-ops.md](prd-field-ops/prd-field-ops.md).

## Outcome

Field technicians complete and close work orders without cellular signal while regional dispatchers track live job state and intervene before commercial SLA windows expire.

## OKRs

| ID | Measure | Baseline | Passable | Good | Excellent | How Measured | Owning Children |
| --- | --- | --- | --- | --- | --- | --- | --- |
| OKR-1 | Offline-to-server work-order sync completion within 60 s of reconnect | 71% (manual retry) | >= 95% | >= 99% | >= 99.8% | `sync.batch.completed` telemetry latency histogram, 7-day rolling window | E01 |
| OKR-2 | Work-order field updates lost or overwritten silently during reconnect or reassignment | 4.2% of jobs | 0% | 0% | 0% | Daily reconciliation comparing client `sync_receipt` journal against server audit log | E01, E02 |
| OKR-3 | High-priority SLA jobs acknowledged by a dispatcher before breach window expires | 68% | >= 85% | >= 93% | >= 98% | `sla.alert.acknowledged` event timestamp minus job `sla_due_at`, weekly ops report | E02 |

## Capabilities

| ID | Capability / Workstream | Owning Children | OKRs Moved |
| --- | --- | --- | --- |
| CAP-1 | Durable offline work-order capture and attachment queue | E01 | OKR-1 |
| CAP-2 | Deterministic sync reconciliation and verifiable client receipts | E01 | OKR-2 |
| CAP-3 | Live regional dispatch board and automated SLA breach escalation | E02 | OKR-2, OKR-3 |

## Invariants

- **INV-1 — Single-tenant regional isolation:** The backend API shall scope every work-order read and mutation to the authenticated technician's or dispatcher's `tenant_id`.
- **INV-2 — Zero silent field-data loss:** IF a client mutation conflicts with a newer server revision, THEN the sync engine shall preserve both versions for explicit resolution.
- **INV-3 — Monotonic SLA clock:** The dispatch service shall compute SLA deadlines from server-assigned UTC `created_at` timestamps rather than mobile device clocks.

## Done when

- `OKR-1` holds at or above Passable (>= 95% within 60 s) across 14 consecutive days of production field traffic.
- `OKR-2` holds at 0% silent data loss across client receipt reconciliation audits with `INV-2` enforced on every conflict.
- `OKR-3` holds at or above Passable (>= 85% pre-breach acknowledgment) across all active commercial dispatch regions with `INV-3` active.
- Multi-tenant isolation checks pass automated cross-tenant regression tests proving `INV-1` on sync, dispatch, and alert endpoints.

## Boundaries

- Non-goal: Automated route optimization or turn-by-turn GPS navigation for field vans.
- Non-goal: ERP invoicing, payroll timecards, or customer billing portal changes.
- Touch point: Identity Provider (OIDC) — supplies signed `tenant_id` and role claims; owner: Platform Identity team.
- Touch point: Object Storage (S3-compatible) — stores presigned technician job photos; owner: `epic-offline-work-order-sync`.

## References

- prd — prd-field-ops/prd-field-ops.md, section Capabilities Matrix
- companion — arch-field-ops/arch-field-ops.md, section Invariants and decisions

## Notes

- Decision (2026-11-04): Ship `epic-offline-work-order-sync` before `epic-dispatch-board-and-sla-alerts` so the dispatch board reads authoritative server sync timestamps rather than polling legacy CSV exports.
