---
title: "FieldGrid Offline Work-Order Sync and Regional Dispatch"
template: prd
label: "Initiative PRD"
version: 1.5.0
description: "Outcomes, guardrails, and epic map for offline field work-order sync and regional dispatch."
status: approved
created: "2026-11-02"
updated: "2026-11-04"
---

# FieldGrid Offline Work-Order Sync and Regional Dispatch

## Table of Contents

- [Problem and users](#problem-and-users)
- [OKRs](#okrs)
- [Scope and non-goals](#scope-and-non-goals)
- [Invariants](#invariants)
- [Shared nouns and seams](#shared-nouns-and-seams)
- [Journeys](#journeys)
- [Capabilities Matrix](#capabilities-matrix)
- [Epic map](#epic-map)
- [Deferred decisions and risks](#deferred-decisions-and-risks)

## Problem and users

Readers: product engineering, architecture, and operations leads implementing FieldGrid v2. Inputs: Q3 technician ride-along notes and dispatch SLA postmortems.

Commercial HVAC technicians spend 35% of billable hours in basements, rooftop penthouses, and shielded mechanical rooms with zero cellular reception. Today, the mobile app drops unsaved job notes and parts logs when a request times out, forcing technicians to re-enter tickets at end of shift. Meanwhile, regional dispatchers lack live visibility into stalled jobs and discover four-hour SLA breaches only after customers phone the call center.

Primary users:
- **Field Technician:** Captures diagnostic notes, status changes, and equipment photos on site with intermittent connectivity.
- **Regional Dispatcher:** Monitors active work orders across 15 to 40 technicians, reassigns blocked jobs, and responds to SLA warnings.
- **Non-users:** Accounts receivable clerks and end customers; billing and customer portals stay outside this initiative.

## OKRs

Objective: Eliminate dropped field updates in dead zones and give dispatchers enough lead time to prevent commercial SLA breaches.

| ID | Measure | Baseline | Passable | Good | Excellent | How Measured | Owning Epics |
| --- | --- | --- | --- | --- | --- | --- | --- |
| OKR-1 | Offline-to-server work-order sync completion within 60 s of reconnect | 71% (manual retry) | >= 95% | >= 99% | >= 99.8% | `sync.batch.completed` telemetry latency histogram, 7-day rolling window | E01 |
| OKR-2 | Work-order field updates lost or overwritten silently during reconnect or reassignment | 4.2% of jobs | 0% | 0% | 0% | Daily reconciliation comparing client `sync_receipt` journal against server audit log | E01, E02 |
| OKR-3 | High-priority SLA jobs acknowledged by a dispatcher before breach window expires | 68% | >= 85% | >= 93% | >= 98% | `sla.alert.acknowledged` event timestamp minus job `sla_due_at`, weekly ops report | E02 |

Counter-metrics:
- **Mobile battery drain per 8-hour shift** (keeps `OKR-1` honest): background sync retries must not exceed 8% shift battery budget.
- **Dispatcher false-alarm alert rate** (keeps `OKR-3` honest): fewer than 5% of SLA alerts dismissed as already completed on site.

## Scope and non-goals

In now:
- Local mobile work-order mutation queue with durable persistence across app restarts.
- Server-side idempotent sync, version conflict capture, and signed client sync receipts.
- Chunked job photo upload with resumable retries after reconnect.
- Regional dispatch board showing real-time job state, last sync timestamp, and safe reassignment.
- Threshold-based SLA warning and escalation alerts with dispatcher acknowledgment.

Later (brought in after 30 days of Good-band `OKR-1` and `OKR-3` performance):
- Predictive technician ETA scoring based on historical site repair duration.
- Automated bulk reassignment recommendations during severe weather spikes.

Never:
- Turn-by-turn fleet routing or vehicle telematics hardware integration.
- Customer invoicing, parts procurement, or ERP ledger synchronization.

## Invariants

- **INV-1 — Single-tenant regional isolation:** The backend API shall scope every work-order read and mutation to the authenticated technician's or dispatcher's `tenant_id`.
- **INV-2 — Zero silent field-data loss:** IF a client mutation conflicts with a newer server revision, THEN the sync engine shall preserve both versions for explicit resolution.
- **INV-3 — Monotonic SLA clock:** The dispatch service shall compute SLA deadlines from server-assigned UTC `created_at` timestamps rather than mobile device clocks.

## Shared nouns and seams

| Noun | Definition | Major States | System of Record |
| --- | --- | --- | --- |
| WorkOrder | Scheduled or emergency commercial service job | `assigned`, `en_route`, `on_site`, `completed`, `cancelled` | FieldGrid Core DB |
| SyncMutation | Client-generated field edit tagged with `mutation_id` and `base_revision` | `queued`, `uploading`, `committed`, `conflicted` | Mobile SQLite (until `committed`), then Core DB |
| SyncReceipt | Server confirmation binding `mutation_id` to committed `server_revision` | `issued`, `acknowledged` | FieldGrid Core DB |
| Attachment | Equipment photo linked to a `WorkOrder` | `pending_upload`, `uploaded`, `failed` | Object Storage + Core DB metadata |
| SlaAlert | Escalation notice for a `WorkOrder` nearing `sla_due_at` | `open`, `acknowledged`, `resolved` | Dispatch Service |

```mermaid
erDiagram
    WorkOrder ||--o{ SyncMutation : "receives"
    SyncMutation ||--o| SyncReceipt : "produces"
    WorkOrder ||--o{ Attachment : "includes"
    WorkOrder ||--o{ SlaAlert : "triggers"
```

External seams:
- **Corporate OIDC IdP:** Supplies JWT access tokens carrying `tenant_id`, `user_id`, and `role` (`technician`, `dispatcher`). Owned by Platform Identity.
- **Notification Gateway:** Delivers push and SMS alerts for `SlaAlert` escalations. Owned by Platform Messaging.

```mermaid
flowchart LR
    Mobile["Mobile Client (Offline Queue)"] -->|"Idempotent Sync Batch"| Core["FieldGrid Sync API"]
    Core -->|"Presigned URL"| Obj["Object Storage"]
    Core -->|"Committed Events"| Dispatch["Dispatch & SLA Service"]
    Dispatch -->|"Push / SMS"| Notify["Notification Gateway"]
    IdP["OIDC IdP"] -->|"Tenant-Scoped JWT"| Core
    IdP -->|"Tenant-Scoped JWT"| Dispatch
```

## Journeys

- **UJ-1 — Basement repair and reconnect (Field Technician):** Technician opens an assigned `WorkOrder` before entering a basement plant room, logs diagnostics, marks the job `completed`, and captures two compressor photos offline (`E01`). Upon exiting the building, the app uploads the queued mutations, receives a `SyncReceipt`, and uploads the queued photos (`E01`).
- **UJ-2 — Stalled job rescue before SLA breach (Regional Dispatcher):** Dispatcher views the regional board showing `WorkOrder` states and last sync times (`E02`). An `SlaAlert` fires 45 minutes before `sla_due_at` on a high-priority chiller outage (`E02`). The dispatcher acknowledges the alert and reassigns the job to an available nearby technician without overwriting any synced field notes (`E02`, relying on `E01` revision guards).

## Capabilities Matrix

| ID | Capability | Owning Epics | OKRs Moved |
| --- | --- | --- | --- |
| CAP-1 | Durable offline work-order capture and attachment queue | E01 | OKR-1 |
| CAP-2 | Deterministic sync reconciliation and verifiable client receipts | E01 | OKR-2 |
| CAP-3 | Live regional dispatch board and automated SLA breach escalation | E02 | OKR-2, OKR-3 |

## Epic map

### E01: Offline Work-Order Sync

- Owns: `CAP-1`, `CAP-2`.
- Delivers durable offline mutation queuing, conflict-preserving sync, verifiable client receipts, and resumable photo uploads for Field Technicians.
- Check when done: A technician completes a job with two photos in airplane mode, reconnects, and observes server commit receipts with zero lost notes even when a concurrent dispatch update occurred.
- Moves: `OKR-1`, `OKR-2`.
- Needs: None (first epic; establishes work-order revision semantics and sync events).
- Saved for this epic:
  - Enforce 50 MB local attachment cache ceiling before warning the technician.
  - Keep client mutation deduplication keyed on client-generated UUIDv7 `mutation_id`.

### E02: Dispatch Board and SLA Alerts

- Owns: `CAP-3`.
- Delivers a live regional dispatch board with conflict-safe reassignment and automated SLA breach warning alerts for Regional Dispatchers.
- Check when done: A dispatcher observes a newly synced job transition on the board within 5 seconds, receives an SLA warning 45 minutes pre-breach, and reassigns the job while preserving prior technician notes.
- Moves: `OKR-2`, `OKR-3`.
- Needs: `E01` committed work-order state transitions and sync timestamps.
- Saved for this epic:
  - Fall back to SMS when a dispatcher's web push channel fails delivery.
  - Default SLA warning threshold to 45 minutes before `sla_due_at` for Priority-1 jobs.

Take `E01` first because `E02` depends on authoritative revision numbers and committed sync timestamps.

## Deferred decisions and risks

| ID | Deferred Decision / Question | Owner | Needed By |
| --- | --- | --- | --- |
| OQ-1 | Exact retention window for archived conflict snapshots beyond 90 days | Compliance Lead | Before `E01` production rollout |
| OQ-2 | Regional escalation fallback chain when primary dispatcher ignores alert for 15 minutes | Ops Manager | During `E02` story 2 refinement |

Risks:
- **Clock skew on field tablets:** Mitigated by `INV-3` using server UTC timestamps for all SLA math and conflict ordering.
- **Large photo bursts saturating rural LTE:** Mitigated by committing structured work-order mutations ahead of binary photo uploads.
