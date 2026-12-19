---
title: "FieldGrid Architecture Spine"
template: arch-spine
label: "Architecture Spine"
version: 1.0.0
category: delivery
description: "Initiative architecture spine for FieldGrid offline work-order sync and regional dispatch."
status: approved
created: "2026-11-04"
updated: "2026-11-04"
---

# FieldGrid Architecture Spine

## Table of Contents

- [Context and inherited invariants](#context-and-inherited-invariants)
- [Coupling radar](#coupling-radar)
- [Design paradigm and boundaries](#design-paradigm-and-boundaries)
- [Invariants and decisions](#invariants-and-decisions)
- [Consistency conventions](#consistency-conventions)
- [Stack](#stack)
- [Structural seed and operations](#structural-seed-and-operations)
- [Contract index](#contract-index)
- [Capability map](#capability-map)
- [Explicitly deferred decisions](#explicitly-deferred-decisions)

## Context and inherited invariants

This spine governs [initiative-clean-field-ops.md](../initiative-clean-field-ops.md) and [prd-field-ops.md](../prd-field-ops/prd-field-ops.md).

- Targets: `OKR-1` (Passable >= 95%, Good >= 99% sync within 60 s), `OKR-2` (0% silent data loss), `OKR-3` (Passable >= 85%, Good >= 93% pre-breach acknowledgment).
- Inherited invariants: `INV-1` (Single-tenant regional isolation), `INV-2` (Zero silent field-data loss), `INV-3` (Monotonic SLA clock).
- Shared nouns: `WorkOrder`, `SyncMutation`, `SyncReceipt`, `Attachment`, `SlaAlert`.

## Coupling radar

Cross-epic signals extracted from PRD `Saved for this epic` notes:
- **Optimistic revision lock on `WorkOrder`:** Both offline technician sync (`E01`) and dispatcher reassignment (`E02`) mutate `WorkOrder` rows; both must increment and verify monotonic `server_revision`.
- **Transactional outbox events:** `E01` commits work-order transitions; `E02` consumes committed events for live dispatch board updates and SLA timer scheduling without polling core tables.
- **Tenant-scoped auth context:** All REST, WebSocket, and presigned attachment calls extract `tenant_id` solely from verified OIDC JWT claims.

## Design paradigm and boundaries

Modular monolith backend (`fieldgrid-api`) with a transactional PostgreSQL outbox feeding an internal event dispatcher, paired with an offline-first mobile client storing queued mutations in SQLite.

```mermaid
flowchart TD
    Mobile["Mobile App (SQLite Queue)"] -->|"HTTPS JSON + JWT"| SyncMod["Sync Module (E01)"]
    Web["Dispatch Console (Web)"] -->|"HTTPS + SSE + JWT"| DispatchMod["Dispatch & SLA Module (E02)"]
    SyncMod -->|"Read/Write + Outbox"| PG[("PostgreSQL (RLS by tenant_id)")]
    DispatchMod -->|"Read/Write + Outbox"| PG
    SyncMod -->|"Presigned PUT"| S3[("S3 Object Storage")]
    DispatchMod -->|"Web Push / SMS"| Notify["Notification Gateway"]
```

Module ownership:
- `sync`: Owns `SyncMutation`, `SyncReceipt`, `Attachment`, conflict records, and `WorkOrder` revision commits (`E01`).
- `dispatch`: Owns regional board read models, reassignment commands, and `SlaAlert` evaluation and notification routing (`E02`).
- `telemetry`: Emits structured OpenTelemetry events (`sync.batch.completed`, `sla.alert.acknowledged`) proving `OKR-1`, `OKR-2`, and `OKR-3`.

## Invariants and decisions

### AD-1 — PostgreSQL Row-Level Security for Tenant Isolation [ADOPTED]

- **Binds:** `all`
- **Prevents:** Cross-tenant data leaks when a query omits a manual `WHERE tenant_id = ?` predicate (`INV-1`).
- **Rule:** Every database transaction shall set `app.current_tenant` from the verified JWT `tenant_id` claim before executing queries, and every domain table shall enforce PostgreSQL RLS policies.
- **Why:** Structural enforcement in PostgreSQL keeps `INV-1` intact across both `E01` and `E02` handlers without per-query boilerplate.

### AD-2 — Monotonic Server Revision and Conflict Quarantine [ADOPTED]

- **Binds:** `E01`, `E02`
- **Prevents:** Last-write-wins overwrites between reconnecting technicians and live dispatcher reassignments (`INV-2`, `OKR-2`).
- **Rule:** Every `WorkOrder` mutation shall present `base_revision` and a client `mutation_id`; if `base_revision` differs from current `server_revision`, the sync engine shall store the incoming payload in `work_order_conflicts` and return HTTP `409` with both revisions.
- **Why:** Guarantees 0% silent overwrites (`OKR-2`) while preserving idempotency on network retries via unique `(tenant_id, mutation_id)` keys.

### AD-3 — Separate Structured Sync from Binary Photo Uploads [ADOPTED]

- **Binds:** `E01`
- **Prevents:** Multi-megabyte compressor photos starving small text work-order mutations on weak LTE connections (`OKR-1`).
- **Rule:** The mobile client shall drain structured `SyncMutation` batches to completion before uploading binary `Attachment` chunks via direct-to-S3 presigned URLs.
- **Why:** Keeps structured sync latency well under the 60 s `OKR-1` threshold even on 3G links.

### AD-4 — Server-UTC SLA Evaluator with Dual-Channel Fallback [ADOPTED]

- **Binds:** `E02`
- **Prevents:** Drifted tablet clocks miscalculating breach times (`INV-3`) or silent push failures hiding urgent breaches (`OKR-3`).
- **Rule:** The SLA worker shall evaluate `sla_due_at` solely against PostgreSQL `NOW() AT TIME ZONE 'UTC'` and shall fall back from web push to SMS within 30 s on delivery failure.
- **Why:** Meets `INV-3` deterministically and protects `OKR-3` pre-breach acknowledgment targets.

## Consistency conventions

| Concern | Convention |
| --- | --- |
| Primary IDs | UUIDv7 strings (`wo_...`, `mut_...`, `rcpt_...`, `sla_...`) |
| Timestamps | ISO-8601 UTC (`2026-11-04T14:22:00Z`), stored as PostgreSQL `timestamptz` |
| Error envelopes | RFC 9457 Problem Details JSON (`type`, `title`, `status`, `detail`, `trace_id`) |
| Idempotency | `mutation_id` unique index per `tenant_id`; duplicate submissions replay original `SyncReceipt` |
| Telemetry | Structured JSON logs + OpenTelemetry spans tagged with `tenant_id`, `work_order_id`, and `okr_id` |

## Stack

| Name | Version |
| --- | --- |
| TypeScript / Node.js | 22 LTS |
| Fastify | 5.x |
| PostgreSQL | 16.x |
| React Native + SQLite (`expo-sqlite`) | RN 0.76 / SQLite 3.45 |
| React (Dispatch Console) | 19.x |

## Structural seed and operations

- Environments: `dev`, `staging`, `prod` deployed as containerized API + background worker replicas behind an HTTPS load balancer.
- Operational envelope: Point-in-time PostgreSQL recovery (RPO <= 5 min, RTO <= 30 min); SMS notification gateway capped at tenant daily spend alarm; pre-ship contract tests verifying `INV-1`, `INV-2`, and `INV-3`.

```text
src/
├── modules/
│   ├── sync/          # E01: mutation ingestion, conflict store, receipts, presigned uploads
│   └── dispatch/      # E02: SSE board stream, reassignment commands, SLA worker
├── shared/
│   ├── auth/          # OIDC JWT verifier and tenant RLS transaction wrapper
│   └── telemetry/     # OKR-1/2/3 metric emitters
└── mobile/
    └── offline-queue/ # SQLite WAL queue, retry scheduler, photo chunker
```

```mermaid
erDiagram
    TENANT ||--o{ WORK_ORDER : "owns"
    WORK_ORDER ||--o{ SYNC_MUTATION : "logs"
    WORK_ORDER ||--o{ WORK_ORDER_CONFLICT : "quarantines"
    WORK_ORDER ||--o{ ATTACHMENT : "attaches"
    WORK_ORDER ||--o{ SLA_ALERT : "escalates"
```

## Contract index

| Contract | Status | Owning epic | Canonical path |
| --- | --- | --- | --- |
| WorkOrder Revision & Sync Event Contract | Adopted in spine (`AD-2`) | E01 | `arch-field-ops/arch-field-ops.md` |
| Dispatch SSE & SLA Alert Contract | Deferred to `E02` epic design | E02 | Pending `arch-epic-dispatch` |

## Capability map

| Epic / Capability | Code Location | Governing ADs |
| --- | --- | --- |
| `E01` (`CAP-1`, `CAP-2`) | `src/modules/sync/`, `src/mobile/offline-queue/` | `AD-1`, `AD-2`, `AD-3` |
| `E02` (`CAP-3`) | `src/modules/dispatch/` | `AD-1`, `AD-2`, `AD-4` |

## Explicitly deferred decisions

- Exact SQLite schema migration runner on mobile: owned by `E01`, settled during story implementation.
- Dispatch board pagination and regional filter query indices: owned by `E02`, settled during `E02` story refinement.
- Multi-tier escalation matrix beyond 15-minute unacknowledged alerts: owned by `E02`, revisit after `OQ-2` closes.
