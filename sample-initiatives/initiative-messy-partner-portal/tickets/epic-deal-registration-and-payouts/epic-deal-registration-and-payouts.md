---
type: epic
title: "Deal Registration and Payouts"
parent: initiative-messy-partner-portal
covers:
  - CAP-2
  - CAP-3
okrs:
  - OKR-2
invariants:
  - INV-1
  - INV-2
  - INV-3
sources:
  - ../../prd-partner-portal/prd-partner-portal.md
companions:
  - ../../arch-partner-portal/arch-partner-portal.md
status: in-progress
refined: true
risk: high
---

# Deal Registration and Payouts

## Description

Partner reps currently register prospect opportunities in Slack threads, causing frequent ownership disputes with direct sales and manual commission spreadsheet errors. This epic implements CRM-checked deal registration, 90-day conflict protection, tiered commission calculation, and immutable refund clawbacks for [initiative-messy-partner-portal.md](../../initiative-messy-partner-portal.md).

## Outcome

Partner sales reps lock eligible prospects against duplicate claims for 90 days and receive accurate, auditable tiered commission statements backed by an append-only payout ledger.

## OKRs

| ID | Measure | Baseline | Passable | Good | Excellent | How Measured | Owning Stories |
| --- | --- | --- | --- | --- | --- | --- | --- |
| OKR-2 | Deal registration conflict disputes escalated to VP Sales per quarter | 28 disputes/qtr | <= 8 disputes/qtr | <= 3 disputes/qtr | 0 disputes/qtr | `deal.conflict.escalated` audit count in CRM sync report | S1 |

## Invariants

- **INV-1 — Partner tenant isolation:** The portal API shall restrict every partner read and mutation strictly to the authenticated partner's `partner_org_id`.
- **INV-2 — First-to-register deal exclusivity:** IF an active deal registration exists for the same customer domain within 90 days, THEN the deal service shall block duplicate claims and route to Channel Ops review.
- **INV-3 — Immutable payout audit ledger:** The payout service shall record all commission adjustments and clawbacks as append-only ledger entries and never overwrite committed payout rows.

## Requirements

- **E02-REQ-01 — Deal registration submission:** WHEN an active partner rep submits a prospect with a normalized domain, the deal service shall check Salesforce CRM and active 90-day locks.
- **E02-REQ-02 — Duplicate domain conflict guard:** IF another partner or direct rep holds an active lock on the normalized domain, THEN the deal service shall route the claim to `conflict_review`.
- **E02-REQ-03 (OKR-2) — Conflict escalation telemetry:** WHEN a duplicate deal claim enters `conflict_review`, the deal service shall emit `deal.conflict.escalated` with both claimant organization IDs.
- **E02-REQ-04 — Tiered commission calculation:** WHEN Salesforce marks a registered deal `closed_won`, the payout service shall accrue commission using the partner's Bronze, Silver, or Gold rate.
- **E02-REQ-05 — Append-only refund clawback:** IF a paid deal receives a customer refund within 60 days, THEN the payout service shall insert a negative `clawback` ledger entry without mutating prior rows.

## Story Coverage Matrix

| Story | Chunky Vertical Slice | Requirements Covered | Binding Invariants | OKRs Moved |
| --- | --- | --- | --- | --- |
| **S1** | Deal registration submission, CRM domain deduplication, and 90-day conflict locks | E02-REQ-01, E02-REQ-02, E02-REQ-03 | INV-1, INV-2 | OKR-2 |
| **S2** | Bronze/Silver/Gold commission tier calculation on closed-won deals | E02-REQ-04 | INV-1 | OKR-2 |

## Done when

- `OKR-2` quarterly escalated deal disputes drop to <= 8 with `INV-2` blocking duplicate domain claims.
- Finance reconciliation confirms `INV-3` immutable ledger entries for both accruals and refund clawbacks.

## Boundaries

- Non-goal: Partner co-marketing asset library (`CAP-4`).

## References

- parent — ../../initiative-messy-partner-portal.md, section Capabilities
- prd — ../../prd-partner-portal/prd-partner-portal.md, section Epic map (E02)
- companion — ../../arch-partner-portal/arch-partner-portal.md, section Invariants and decisions (AD-2, AD-3)
