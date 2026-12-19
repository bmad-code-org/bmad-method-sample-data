---
id: 2
type: story
title: "Commission tier calculation"
parent: epic-deal-registration-and-payouts
covers:
  - E02-REQ-04
okrs:
  - OKR-2
invariants:
  - INV-1
context:
  - ../../arch-partner-portal/arch-partner-portal.md
after:
  - 1
refined: true
hitl: false
risk: medium
---

# Commission tier calculation

## Description

When Salesforce marks a registered partner deal `closed_won`, the payout service calculates commission amounts according to the partner's active Bronze, Silver, or Gold tier.

## Requirements

- **E02-REQ-04 — Tiered commission calculation:** WHEN Salesforce marks a registered deal `closed_won`, the payout service shall accrue commission using the partner's Bronze, Silver, or Gold rate.

## Invariants & Boundaries

- Binding invariants: `INV-1` (Partner tenant isolation).
- Must not change: Stripe Connect payout batch scheduling cadence.

## Verification

| Case / ID | Input / Condition | Expected Observable Output | Check Method |
| --- | --- | --- | --- |
| E02-REQ-04 | Silver partner (15% rate) closes $40,000 ARR registered deal | Payout service accrues $6,000 commission row tied to `deal_id` | Commission calculation unit test |

Verify: Transition a registered deal to `closed_won` in Salesforce staging and verify a Silver partner accrues 15% commission.

## References

- parent — ../epic-deal-registration-and-payouts.md, section Requirements
- architecture — ../../arch-partner-portal/arch-partner-portal.md (AD-3)
