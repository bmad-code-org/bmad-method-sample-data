---
id: 1
type: story
title: "Partner application and KYB review"
parent: epic-partner-onboarding
covers:
  - E01-REQ-01
  - E01-REQ-02
  - E01-REQ-03
okrs:
  - OKR-1
invariants:
  - INV-1
context:
  - ../../arch-partner-portal/arch-partner-portal.md
after: []
refined: true
hitl: false
risk: medium
---

# Partner application and KYB review

## Description

Prospective resellers submit company profiles and W-9 documents into a `pending_kyb` hold state with zero active portal access until Channel Ops completes manual KYB approval.

## Requirements

- **E01-REQ-01 — Partner application submission:** WHEN a prospective partner submits company details and tax documents, the onboarding service shall create a `PartnerOrg` in `pending_kyb` status.
- **E01-REQ-02 — Pre-KYB access lock:** IF a `PartnerOrg` status is not `active`, THEN the authentication gateway shall deny portal login with HTTP 403.
- **E01-REQ-03 (OKR-1) — KYB turnaround telemetry:** WHEN Channel Ops approves a `PartnerOrg`, the onboarding service shall emit `partner.kyb.approved` with elapsed business hours since submission.

## Invariants & Boundaries

- Binding invariants: `INV-1` (Partner tenant isolation).
- Must not change: No applicant user may authenticate or enter a sandbox workspace prior to Channel Ops KYB approval (`E01-REQ-02`).

## Verification

| Case / ID | Input / Condition | Expected Observable Output | Check Method |
| --- | --- | --- | --- |
| E01-REQ-01 | Submit valid company profile + PDF W-9 | `PartnerOrg` persisted with `status = pending_kyb` and `partner.application.submitted` event | Onboarding API test |
| E01-REQ-02 | Applicant attempts portal login while `pending_kyb` | Auth gateway returns HTTP 403; no session token issued | Auth negative test |
| E01-REQ-03 | Channel Ops clicks Approve on pending application | Status transitions to `active` and `partner.kyb.approved` emits elapsed business hours | Ops approval integration test |

Verify: Submit a partner application, confirm login is rejected with HTTP 403 while `pending_kyb`, approve as Channel Ops, and observe `partner.kyb.approved` emitted.

## References

- parent — ../epic-partner-onboarding.md, section Requirements
- architecture — ../../arch-partner-portal/arch-partner-portal.md (AD-1, AD-2)
