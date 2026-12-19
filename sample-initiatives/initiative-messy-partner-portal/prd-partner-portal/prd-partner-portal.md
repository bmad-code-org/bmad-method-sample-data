---
title: "PartnerHub Channel Portal and Deal Registration"
template: prd
label: "Initiative PRD"
version: 1.5.0
description: "Initiative PRD for PartnerHub onboarding, deal registration, commission payouts, and co-marketing assets."
status: draft
created: "2026-10-14"
updated: "2026-11-01"
---

# PartnerHub Channel Portal and Deal Registration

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

Readers: engineering, Channel Ops, and Finance leads. Inputs: Q3 partner advisory council notes and Salesforce conflict spreadsheets.

Channel resellers currently apply through a Google Form, email W-9 and tax certificates to a shared inbox, and submit deal registrations over Slack threads. Channel Ops spends 18 hours per week manually checking Salesforce for duplicate accounts, and 28 quarterly deal-ownership disputes escalate to VP Sales because nobody can prove who registered a prospect first. We will build a robust Next.js portal backed by Redis Streams, PostgreSQL Row-Level Security, and Stripe Connect Express webhooks so partners can manage their entire lifecycle seamlessly.

Primary users:
- **Partner Admin:** Submits company KYB documentation, manages partner sales reps, and reviews commission statements.
- **Partner Sales Rep:** Registers new prospect opportunities and checks 90-day protection windows.
- **Channel Ops Reviewer:** Approves or rejects KYB applications and arbitrates duplicate deal claims.

## OKRs

Objective: Cut partner onboarding friction and eliminate deal-ownership disputes while establishing an auditable payout trail.

| ID | Measure | Baseline | Passable | Good | Excellent | How Measured | Owning Epics |
| --- | --- | --- | --- | --- | --- | --- | --- |
| OKR-1 | Median partner KYB onboarding turnaround time from submission to active portal access | 9.5 business days | <= 3 business days | <= 1 business day | <= 4 hours | `partner.kyb.approved` timestamp minus `partner.application.submitted`, monthly ops report | E01 |
| OKR-2 | Deal registration conflict disputes escalated to VP Sales per quarter | 28 disputes/qtr | <= 8 disputes/qtr | <= 3 disputes/qtr | 0 disputes/qtr | `deal.conflict.escalated` audit count in CRM sync report | E02 |
| OKR-3 | Monthly active partners downloading at least one co-marketing asset | 0% (email only) | >= 40% | >= 65% | >= 85% | TBD — ask marketing analytics after launch | Unassigned |

## Scope and non-goals

In now:
- Self-service partner application with W-9 / tax document upload and Channel Ops KYB approval queue.
- Enterprise OIDC SSO login (Okta and Microsoft Entra ID) for all partner users with role-based permissions (`partner_admin`, `partner_rep`).
- Deal registration with real-time Salesforce CRM domain lookup and 90-day conflict lock.
- Automated Bronze/Silver/Gold tier commission calculation with Stripe Connect Express payout exports and append-only refund clawbacks.
- Co-marketing asset vault with branded slide decks and PDF case studies.
- Inline implementation details agreed in Slack:
  - **FR-1:** The backend must publish `deal.registered` events onto Redis Streams (`stream:deals:v1`) with a 14-day MAXLEN trim and retry failed Salesforce webhooks gracefully.
  - **FR-2:** All tenant tables must live inside one shared PostgreSQL database enforced by Row-Level Security (`partner_org_id`) rather than separate partner databases.

Never:
- End-customer self-service billing or marketplace storefront.
- Automated MDF budget approvals.

## Invariants

- **INV-1 — Partner tenant isolation:** The portal API shall restrict every partner read and mutation strictly to the authenticated partner's `partner_org_id` inside a shared multi-tenant PostgreSQL database using Enterprise OIDC SSO claims.
- **INV-2 — First-to-register deal exclusivity:** IF an active deal registration exists for the same customer domain within 90 days, THEN the deal service shall block duplicate claims and route to Channel Ops review.
- **INV-3 — Immutable payout audit ledger:** The payout service shall record all commission adjustments and clawbacks as append-only ledger entries and never overwrite committed payout rows.

## Shared nouns and seams

| Noun | Definition | Major States | System of Record |
| --- | --- | --- | --- |
| PartnerOrg | Enrolled reseller company | `pending_kyb`, `active`, `suspended`, `rejected` | PartnerHub Shared PostgreSQL (RLS by `partner_org_id`) |
| PartnerUser | Authenticated partner staff member via OIDC SSO | `invited`, `active`, `disabled` | Enterprise OIDC IdP + PartnerHub DB |
| DealRegistration | Protected prospect claim tied to normalized customer domain | `submitted`, `approved`, `conflict_review`, `expired`, `closed_won` | PartnerHub DB + Salesforce CRM |
| CommissionLedgerEntry | Immutable credit or clawback row tied to a closed deal | `accrued`, `scheduled`, `paid`, `clawback` | PartnerHub Payout Ledger |

External seams:
- **Enterprise OIDC IdP (Okta / Entra ID):** Supplies verified `partner_org_id` and role claims for every partner user session.
- **Salesforce CRM REST API:** Checked synchronously on deal submission to detect existing direct-sales accounts.
- **Stripe Connect Express:** Executes scheduled monthly ACH/SEPA partner payouts.

## Journeys

- **UJ-1 — Partner applies and goes live (Partner Admin + Channel Ops):** Partner Admin submits company profile and tax docs (`E01`). Channel Ops verifies KYB and approves the organization (`E01`), after which the Partner Admin signs in via OIDC SSO and invites reps (`E01`).
- **UJ-2 — Deal registration and payout (Partner Sales Rep):** Rep submits a prospect domain (`E02`). PartnerHub checks Salesforce and active 90-day locks (`E02`), approves exclusive protection, and accrues tiered commission upon closed-won sync (`E02`).

## Capabilities Matrix

| ID | Capability | Owning Epics | OKRs Moved |
| --- | --- | --- | --- |
| CAP-1 | Partner application intake, KYB document verification, and organization role provisioning | E01 | OKR-1 |
| CAP-2 | Deal registration submission, CRM domain deduplication, and 90-day conflict protection | E02 | OKR-2 |
| CAP-3 | Tiered commission calculation and immutable payout audit ledger | E02 | OKR-2 |
| CAP-4 | Partner co-marketing asset vault with branded PDF downloads and usage analytics | TBD | OKR-3 |

## Epic map

### E01: Partner Onboarding

- Owns: `CAP-1`.
- Delivers partner application submission, KYB review workflow, and organization user role provisioning.
- Moves: `OKR-1`.
- Needs: None.

### E02: Deal Registration and Payouts

- Owns: `CAP-2`, `CAP-3`.
- Delivers deal registration with CRM domain deduplication, 90-day protection locks, and tiered commission calculation with refund clawbacks.
- Moves: `OKR-2`.
- Needs: `E01` active `PartnerOrg` records and role claims.

## Deferred decisions and risks

| ID | Deferred Decision / Question | Owner | Needed By |
| --- | --- | --- | --- |
| OQ-1 | Whether co-marketing assets (`CAP-4`) ship in Q4 or move to Q1 | VP Marketing | Before Q4 sprint planning |
| OQ-2 | Grace period length before a partner loses Gold tier after quarterly revenue dip | Channel Ops Lead | Before E02 launch |
