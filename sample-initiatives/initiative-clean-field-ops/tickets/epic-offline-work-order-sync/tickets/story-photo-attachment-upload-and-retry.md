---
id: 3
type: story
title: "Photo attachment upload and retry"
parent: epic-offline-work-order-sync
covers:
  - E01-REQ-07
  - E01-REQ-08
okrs:
  - OKR-1
invariants:
  - INV-2
context:
  - ../../arch-field-ops/arch-field-ops.md
after:
  - 2
refined: true
hitl: false
risk: medium
---

# Photo attachment upload and retry

## Description

After structured work-order mutations drain on reconnect, queued equipment photos upload directly to S3 via presigned URLs with exponential backoff and server-side size and SHA-256 verification.

## Requirements

- **E01-REQ-07 — Resumable chunked photo upload:** WHEN structured mutations finish syncing, the mobile uploader shall transfer queued photos via presigned S3 URLs with exponential backoff.
- **E01-REQ-08 — Corrupt attachment rejection:** IF a photo exceeds 10 MB or fails SHA-256 verification, THEN the upload API shall reject the file with HTTP 422.

## Invariants & Boundaries

- Binding invariants: `INV-2` (Zero silent field-data loss).
- Must not change: Structured mutation batch priority (`AD-3`); photo transfers never block text work-order commits.

## Verification

| Case / ID | Input / Condition | Expected Observable Output | Check Method |
| --- | --- | --- | --- |
| E01-REQ-07 | 3 MB photo queued behind 2 text edits; connection drops once mid-upload | Text edits commit first; photo resumes via backoff and reaches `uploaded` state | Network-fault integration test |
| E01-REQ-08 | 12 MB photo or mismatched SHA-256 digest submitted to finalize endpoint | API rejects request with HTTP 422 Problem Details and leaves attachment `failed` | API validation negative test |

Verify: Capture a 3 MB photo offline, reconnect through a simulated drop, and verify the photo finishes uploading while a 12 MB file fails with HTTP 422.

## References

- parent — ../epic-offline-work-order-sync.md, section Requirements
- architecture — ../../arch-field-ops/arch-field-ops.md (AD-3)
