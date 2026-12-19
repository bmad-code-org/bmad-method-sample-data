---
type: epic
title: "Partner Onboarding"
parent: initiative-messy-partner-portal
covers:
  - CAP-1
okrs:
  - OKR-1
invariants:
  - INV-1
sources:
  - ../../prd-partner-portal/prd-partner-portal.md
companions:
  - ../../arch-partner-portal/arch-partner-portal.md
status: in-progress
refined: true
risk: medium
---

# Partner Onboarding

## Description

Resellers currently apply through spreadsheets and email tax documents to Channel Ops. This epic automates partner application intake, Channel Ops KYB verification, and partner organization role provisioning for [initiative-messy-partner-portal.md](../../initiative-messy-partner-portal.md).

## Outcome

Reseller applicants submit KYB documentation online, Channel Ops approves verified organizations within three business days, and partner admins provision sales rep roles cleanly.

## OKRs

| ID | Measure | Baseline | Passable | Good | Excellent | How Measured | Owning Stories |
| --- | --- | --- | --- | --- | --- | --- | --- |
| OKR-1 | Median partner KYB onboarding turnaround time from submission to active portal access | 9.5 business days | <= 3 business days | <= 1 business day | <= 4 hours | `partner.kyb.approved` timestamp minus `partner.application.submitted`, monthly ops report | S1 |

## Invariants

- **INV-1 — Partner tenant isolation:** The portal API shall restrict every partner read and mutation strictly to the authenticated partner's `partner_org_id`.

## Requirements

- **E01-REQ-01 — Partner application submission:** WHEN a prospective partner submits company details and tax documents, the onboarding service shall create a `PartnerOrg` in `pending_kyb` status.
- **E01-REQ-02 — Pre-KYB access lock:** IF a `PartnerOrg` status is not `active`, THEN the authentication gateway shall deny portal login with HTTP 403.
- **E01-REQ-03 (OKR-1) — KYB turnaround telemetry:** WHEN Channel Ops approves a `PartnerOrg`, the onboarding service shall emit `partner.kyb.approved` with elapsed business hours since submission.
- **E01-REQ-04 — Partner role invitation:** WHEN an active `partner_admin` invites a teammate email, the user service shall issue a scoped `partner_rep` invitation for that `partner_org_id`.
- **E01-REQ-05 — Role revocation audit:** WHEN a `partner_admin` disables a `PartnerUser`, the user service shall revoke active sessions within 60 seconds and write an audit event.

## Story Coverage Matrix

| Story | Chunky Vertical Slice | Requirements Covered | Binding Invariants | OKRs Moved |
| --- | --- | --- | --- | --- |
| **S1** | Partner application intake, KYB review queue, and pre-approval access lock | E01-REQ-01, E01-REQ-02, E01-REQ-03 | INV-1 | OKR-1 |
| **S2** | Partner team invitations and role provisioning | E01-REQ-04, E01-REQ-05 | INV-1 | OKR-1 |

## Done when

- `OKR-1` median KYB turnaround reaches <= 3 business days in pilot partner cohort.
- Negative auth tests prove `INV-1` blocks cross-org invitations and `E01-REQ-02` blocks unapproved logins.

## Boundaries

- Non-goal: Automated third-party sanctions screening API (Channel Ops performs manual W-9 check in v1).

## References

- parent — ../../initiative-messy-partner-portal.md, section Capabilities
- prd — ../../prd-partner-portal/prd-partner-portal.md, section Epic map (E01)
- companion — ../../arch-partner-portal/arch-partner-portal.md, section Invariants and decisions (AD-1, AD-2)
