---
type: initiative
title: "PartnerHub Channel Portal and Deal Registration"
okrs:
  - OKR-1
  - OKR-2
  - OKR-3
sources:
  - prd-partner-portal/prd-partner-portal.md
companions:
  - arch-partner-portal/arch-partner-portal.md
status: in-progress
risk: high
---

# PartnerHub Channel Portal and Deal Registration

## Description

PartnerHub will become a best-in-class, next-generation B2B reseller ecosystem that seamlessly empowers channel partners across North America and EMEA to onboard fast, register pipeline opportunities in a React and Tailwind portal backed by Stripe Connect Express, and access co-marketing collateral without emailing Channel Ops spreadsheets. Source contract: [prd-partner-portal.md](prd-partner-portal/prd-partner-portal.md).

## Outcome

Channel resellers self-serve partner onboarding, protect their sourced deals from direct-sales conflict, track commission payouts accurately, and pull approved co-marketing assets in one portal.

## OKRs

| ID | Measure | Baseline | Passable | Good | Excellent | How Measured | Owning Children |
| --- | --- | --- | --- | --- | --- | --- | --- |
| OKR-1 | Median partner KYB onboarding turnaround time from submission to active portal access | 9.5 business days | <= 3 business days | <= 1 business day | <= 4 hours | `partner.kyb.approved` timestamp minus `partner.application.submitted`, monthly ops report | E01 |
| OKR-2 | Deal registration conflict disputes escalated to VP Sales per quarter | 28 disputes/qtr | <= 8 disputes/qtr | <= 3 disputes/qtr | 0 disputes/qtr | `deal.conflict.escalated` audit count in CRM sync report | E02 |
| OKR-3 | Monthly active partners downloading at least one co-marketing asset | 0% (email only) | >= 40% | >= 65% | >= 85% | TBD — ask marketing analytics after launch | Unassigned |

## Capabilities

| ID | Capability / Workstream | Owning Children | OKRs Moved |
| --- | --- | --- | --- |
| CAP-1 | Partner application intake, KYB document verification, and organization role provisioning | E01 | OKR-1 |
| CAP-2 | Deal registration submission, CRM domain deduplication, and 90-day conflict protection | E02 | OKR-2 |
| CAP-3 | Tiered commission calculation and immutable payout audit ledger | E02 | OKR-2 |
| CAP-4 | Partner co-marketing asset vault with branded PDF downloads and usage analytics | TBD | OKR-3 |

## Invariants

- **INV-1 — Partner tenant isolation:** The portal API shall restrict every partner read and mutation strictly to the authenticated partner's `partner_org_id`.
- **INV-2 — First-to-register deal exclusivity:** IF an active deal registration exists for the same customer domain within 90 days, THEN the deal service shall block duplicate claims and route to Channel Ops review.
- **INV-3 — Immutable payout audit ledger:** The payout service shall record all commission adjustments and clawbacks as append-only ledger entries and never overwrite committed payout rows.

## Done when

- `OKR-1` hits Passable (<= 3 business days) and partners feel happy with the fast, user-friendly onboarding experience.
- `OKR-2` holds at or below 8 escalated deal disputes per quarter with `INV-2` enforced on all submissions.
- `INV-1` and `INV-3` pass security and finance audit review before external partner launch.

## Boundaries

- Non-goal: Direct end-customer self-checkout or marketplace billing.
- Non-goal: Partner MDF (Market Development Funds) reimbursement workflows.
- Touch point: Salesforce CRM — canonical owner of existing direct-sales accounts and open opportunities; owner: Revenue Operations.

## References

- prd — prd-partner-portal/prd-partner-portal.md, section Capabilities Matrix
- companion — arch-partner-portal/arch-partner-portal.md, section Invariants and decisions

## Notes

- Open question: Should `CAP-4` (co-marketing asset vault) be cut from Q4 release or added as Epic 3 after marketing finalizes CMS ownership? Owner: VP Marketing.
- Assumption: Initial launch targets US and UK resellers only; EU VAT invoice formatting waits for Q1.
