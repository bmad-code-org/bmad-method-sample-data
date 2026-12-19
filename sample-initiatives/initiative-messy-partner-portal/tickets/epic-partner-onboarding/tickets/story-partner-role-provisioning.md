---
id: 2
type: story
title: "Partner role provisioning"
parent: epic-partner-onboarding
covers:
  - E01-REQ-04
okrs:
  - OKR-1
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

# Partner role provisioning

## Description

As soon as a prospective partner submits the signup form, the initial Partner Admin gets immediate active sandbox login credentials so they can invite sales reps and configure team roles while KYB review happens in the background.

## Requirements

- **E01-REQ-04 — Team invitations:** Inviting teammates should be fast and user-friendly, and new partner rep accounts shall be created seamlessly with appropriate default permissions and email notifications sent right away to every invited salesperson in the partner company.
- **Sandbox pre-activation:** Immediately after submitting the application form, the applicant admin can log into the portal sandbox and invite up to 10 reps before Channel Ops finishes KYB verification.
- **Error handling:** IF an invite email fails or is already registered, the UI handles it gracefully and shows a helpful message as needed.

## Invariants & Boundaries

- Binding invariants: `INV-1` (Partner tenant isolation).

## Verification

Verify: Have a newly registered partner admin log into the sandbox right after submitting the form, invite a rep, and make sure the role screen feels intuitive.

## References

- parent — ../epic-partner-onboarding.md, section Requirements
- architecture — ../../arch-partner-portal/arch-partner-portal.md (AD-1)
