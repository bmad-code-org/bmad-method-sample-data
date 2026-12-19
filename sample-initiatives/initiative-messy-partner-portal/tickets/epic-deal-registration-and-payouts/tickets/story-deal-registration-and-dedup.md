---
id: 1
type: story
title: "Deal registration and CRM domain deduplication"
parent: epic-deal-registration-and-payouts
covers:
  - E02-REQ-01
  - E02-REQ-02
  - E02-REQ-03
okrs:
  - OKR-2
invariants:
  - INV-1
  - INV-2
context:
  - ../../arch-partner-portal/arch-partner-portal.md
after:
  - "1.1"
refined: true
hitl: false
risk: high
---

# Deal registration and CRM domain deduplication

## Description

Partner sales reps submit prospect domains for 90-day conflict protection. The deal service checks Salesforce CRM and active locks before approving or routing duplicates to Channel Ops.

## Requirements

- **E02-REQ-01 — Deal registration submission:** WHEN an active partner rep submits a prospect with a normalized domain, the deal service shall check Salesforce CRM and active 90-day locks.
- **E02-REQ-02 — Duplicate domain conflict guard:** IF another partner or direct rep holds an active lock on the normalized domain, THEN the deal service shall route the claim to `conflict_review`.
- **E02-REQ-03 (OKR-2) — Conflict escalation telemetry:** WHEN a duplicate deal claim enters `conflict_review`, the deal service shall emit `deal.conflict.escalated` with both claimant organization IDs.

## Invariants & Boundaries

- Binding invariants: `INV-1` (Partner tenant isolation), `INV-2` (First-to-register deal exclusivity).
- Must not change: Direct-sales opportunity ownership inside Salesforce CRM; PartnerHub reads CRM accounts without overwriting them.

## Verification

| Case / ID | Input / Condition | Expected Observable Output | Check Method |
| --- | --- | --- | --- |
| E02-REQ-01 | Active rep submits `acme.example` with no CRM owner or active lock | Deal created with `status = approved` and 90-day `expires_at` | Deal API integration test |
| E02-REQ-02 | Second partner submits `acme.example` on day 12 of active lock | Deal saved with `status = conflict_review`; original lock untouched | Conflict guard test |
| E02-REQ-03 | Duplicate submission enters `conflict_review` | `deal.conflict.escalated` emitted with `incumbent_org_id` and `challenger_org_id` | Telemetry assertion test |

Verify: Register `acme.example` as Partner A, attempt to register `acme.example` as Partner B, and verify Partner B's claim routes to `conflict_review`.

## References

- parent — ../epic-deal-registration-and-payouts.md, section Requirements
- architecture — ../../arch-partner-portal/arch-partner-portal.md (AD-2)
