---
title: "Deal registration and CRM domain deduplication"
type: feature
ticket: 1
created: "2026-10-18"
status: in-progress
baseline_revision: "9c1e402"
route: full
route_source: auto
risk: high
review: ""
review_source: ""
lenses_ran: []
review_loop_iteration: 0
context: []
---

<frozen-after-approval reason="human-owned intent — do not modify unless human renegotiates">

## Intent

**Traces:** E02-REQ-01, E02-REQ-03, E02-REQ-09, INV-1, INV-2

**Problem:** Partner reps submit deals over Slack and Channel Ops manually reconciles CSV uploads from Salesforce every Friday.

**Approach:** Implement deal registration form submission (`E02-REQ-01`) plus a weekly Salesforce CSV bulk import endpoint (`E02-REQ-09`) so Channel Ops can flag conflicting customer domains in batch.

## Boundaries & Constraints

**Always:** `INV-1` (scope partner queries to `partner_org_id`); `INV-2` (prevent duplicate approved claims).

**Never:** Do not mutate Salesforce opportunity owners from the CSV importer.

## I/O & Edge-Case Matrix

| ID | Scenario | Input / State | Expected Output / Behavior | Error Handling |
| --- | --- | --- | --- | --- |
| E02-REQ-01 | Basic deal submit | Valid prospect domain | Deal saved as `submitted` | 400 on invalid domain |
| E02-REQ-09 | Weekly Salesforce CSV upload | 500-row CSV from RevOps | Import marks matching domains as taken | Skip malformed rows |

</frozen-after-approval>

## Code Map

- `src/modules/deals/submit-route.ts` -- `POST /v1/deals` handler
- `src/modules/deals/csv-importer.ts` -- Legacy weekly Salesforce CSV parser (superseded by live CRM check)

## Tasks & Acceptance

**Execution:**
- [x] `src/modules/deals/submit-route.ts` -- Add deal registration intake route -- covers `E02-REQ-01`
- [ ] `src/modules/deals/csv-importer.ts` -- Parse weekly Salesforce CSV snapshot -- covers retired `E02-REQ-09`

**Acceptance Criteria:**
- E02-REQ-01: WHEN a partner submits a deal, the deal service shall store the registration.
- E02-REQ-09: WHEN RevOps uploads a Salesforce CSV, the importer shall flag matching domains.

## Implementation Notes

- 2026-10-19: Implemented `submit-route.ts` against the CSV import design (`E02-REQ-09`). Paused mid-sprint when RevOps asked to replace CSV uploads with live Salesforce CRM lookups; plan was never updated or re-approved.

## Plan Change Log

## Review Triage Log

## Verification

**Commands:**
- `npm test -- tests/deals/submit.test.ts` -- expected: basic submission test passes (CSV importer incomplete)
