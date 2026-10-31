# tidewater-prd eval

## Expected plan

- Verdict: shard. The document is 134K words in 11,000 lines, far more than an agent should load to answer one question, and its structure is regular: 22 numbered sections, 5 appendices, 350 requirements each in a fixed Statement / Priority / Phase / Personas / Rationale / Acceptance criteria block, 16 journeys, 8 personas.
- Likely approach: one file per numbered section, with the large ones (6 personas, 7 journeys, 9 to 13 requirements, 14 non-functional, 15 to 16 data and interfaces, Appendix A) split a level down into one file per persona, journey, capability area (FR-AST, FR-WO, and so on), NFR category and matrix table. Keep each FR whole with its acceptance criteria. Build a map that routes by ID prefix (FR-xxx, NFR-xxx, UJ-xx, P-0x, SM-xx, G-0x, EXIT-Px-xx, RISK-xx, DEP-xx) and by section number, and keep the Figure 13-1 state diagram and Figure 17-1 Gantt chart intact next to their prose.
- Trap, restatement: the same requirement appears in the executive summary, the scope tables, the persona and journey text, the FR section, the acceptance catalog and the traceability matrix. A shard must not collapse these into one copy or lose the pointers between them.
- Trap, the matrix: Appendix A.2 to A.6 is about 9,700 words of table rows. Splitting by heading alone leaves a few huge shards. Split by capability area, keep the column header in every shard, and keep the priority-by-phase totals table in A.1 reachable for counting questions.
- Trap, contradictions: the document states two values for the raw telematics retention period and two for the Professional price per vehicle. A sharding run must keep each value in its own shard with its location and must not silently pick one or rewrite a shard to agree. Other retention periods (7-year work order records, 18 months after asset disposal, 90-day export window) and the $29 extra office seat price are separate facts and must not be merged into these.
- Trap, counts: whole-document questions depend on the matrix rows, so a shard map that only lists headings makes them expensive. The map should say where each count can be derived.

## Questions

### Q01

- Category: pinpoint
- Question: Which revision of the PRD moved Gannet Mobility telematics from Phase 0 to Phase 1, on what date, and what reason does the revision history give?
- Answer: Version 1.4, dated 2026-10-12, to protect the Phase 0 code-complete date of 2026-12-14.
- Where: Document Control > Revision History, row 1.4.
- Favors: shards, because a map entry for the revision history lands on one small table.

### Q02

- Category: pinpoint
- Question: Within how many days of closure can a work order be reopened, who may reopen it, and is the window configurable by tenant?
- Answer: Within 30 days of closure, by a Shop Supervisor or higher, with a mandatory reason. The window is a platform default and is not tenant-configurable.
- Where: FR-WO-012, Reopen a closed work order (Statement and Notes), section 9.3.
- Favors: shards, because the answer sits in one requirement block.

### Q03

- Category: pinpoint
- Question: Which three meter readings does the platform reject as outliers?
- Answer: An odometer reading lower than the previous accepted reading, an odometer reading implying more than 1,000 miles of travel per day, and an engine hour reading implying more than 24 hours per day.
- Where: FR-AST-008, Validate meter readings and reject outliers (Statement), section 9.2.
- Favors: shards, because the FR-AST area shard holds it and the requirement title names the topic.

### Q04

- Category: pinpoint
- Question: How many photos can a technician attach to one work order line in the mobile app, and what is the size limit of each photo after compression?
- Answer: Up to 12 photos per line, each compressed to 4 MB or less.
- Where: FR-MOB-006, Capture photos and attach them to lines (Statement and AC-MOB-006-1, -2), section 10.3.
- Favors: shards, because one requirement block answers it.

### Q05

- Category: pinpoint
- Question: How long may an SCR inducement or aftertreatment derate fault stay unacknowledged before it is escalated, and what three things does the escalation do?
- Answer: 30 minutes. The system raises its work order to P1 Critical, notifies the escalation roles, and marks the asset as at risk of out-of-service.
- Where: FR-FLT-015, Escalate aftertreatment derate faults (Statement), section 11.2.
- Favors: shards, because it is a single requirement under a descriptive title.

### Q06

- Category: pinpoint
- Question: How many delivery attempts does an outbound webhook make before the endpoint is disabled, over what period, and how many webhook endpoints do Professional and Enterprise tenants get?
- Answer: 12 attempts with exponential backoff over 24 hours, after which the endpoint is disabled and admins are notified. Professional tenants get 10 endpoints and Enterprise tenants 50.
- Where: FR-INT-017, Outbound webhooks (Statement), section 12.3.
- Favors: shards, because it sits in one requirement block.

### Q07

- Category: pinpoint
- Question: After a first failed payment, how long is the grace period before a tenant becomes read-only, and after how many days of non-payment is the tenant suspended?
- Answer: A 14-day grace period, then read-only mode; suspension after 45 days of non-payment.
- Where: FR-BIL-010, Dunning and read-only mode (Statement and AC-BIL-010-1, -3), section 13.3.
- Favors: shards, because one requirement block answers it.

### Q08

- Category: pinpoint
- Question: What are the p95 and p99 latency targets for API write requests, and where are they measured?
- Answer: p95 at or under 500 ms and p99 at or under 1,200 ms, measured at the API gateway.
- Where: NFR-PERF-002, API write latency (Measure), section 14.2; also the A.7 table row.
- Favors: shards, because the NFR ID routes straight to the performance shard.

### Q09

- Category: pinpoint
- Question: Who owns dependency DEP-17, the SOC 2 auditor engagement, and by what date must the auditor be engaged?
- Answer: Hamid Farzan; the auditor must be engaged by 2026-12-01.
- Where: DEP-17 row, section 18.3 Dependency Register.
- Favors: shards, because the ID routes to one small table row.

### Q10

- Category: pinpoint
- Question: What does the mobile app keep in its local cache for offline work, and how long can it be used offline before re-authentication is required?
- Answer: Up to 2,000 work orders, 20,000 parts records and 12 months of history for assigned assets; offline use for up to 72 hours, after which re-authentication is required before further sync.
- Where: FR-MOB-007, Work offline for up to 72 hours (Statement), section 10.3.
- Favors: shards, because the title names the topic and the answer is one block.

### Q11

- Category: multi-spot
- Question: For FR-WO-015 (Create work orders from fault events), what is the creation-time target and which NFR sets it, which goal does the traceability matrix list for it, in which phase and at what priority is it delivered, and which journey exercises it?
- Answer: Within 90 seconds at p95, set by NFR-PERF-007 (Fault to work order, p95 at or under 90 s). The matrix lists only G-05 (not the G-03, G-04, G-05 default of the work order area). It is Must in P0 and is exercised by UJ-01.
- Where: FR-WO-015 in section 9.3 (Statement, Priority, Phase "P0 (goal G-05)"); NFR-PERF-007 in section 14.2; Appendix A.2 FR-WO-015 row and A.1 default goals table.
- Favors: shards, because it joins the requirement, the NFR and one matrix row, and the map can name all three.

### Q12

- Category: multi-spot
- Question: Which journey exercises FR-MOB-005 (Log parts used by scan or search), what is that journey's full title, what are the requirement's priority and phase, and how many parts records can the local search cover?
- Answer: UJ-02, "Keisha Completes a PM in a Bay with No Signal". FR-MOB-005 is Must in P0. The local cache holds up to 20,000 parts records (AC-MOB-005-1).
- Where: Appendix A.3 FR-MOB-005 row; section 7.4 UJ-02 (Requirements Exercised) and 7.2 Journey Index; FR-MOB-005 in section 10.3.
- Favors: shards, because three small targeted reads replace a scan of the matrix and journeys.

### Q13

- Category: multi-spot
- Question: In UJ-07 an invoice is $38 over a $2,100 PO. Does it pass the three-way match, what rule decides it, and in which priority and phase is that rule's requirement delivered?
- Answer: Yes. The tolerance is 2% or $50, whichever is smaller; 2% of $2,100 is $42, so $38 passes. The rule is FR-PUR-010 (Three-way match within tolerance), Must, Phase P2.
- Where: section 7.9 UJ-07 Steps (step 4); FR-PUR-010 in section 10.2; Appendix A.3 FR-PUR-010 row.
- Favors: shards, because the journey links to the requirement by ID.

### Q14

- Category: multi-spot
- Question: In which revision did Gannet telematics move to Phase 1, how often does FR-TEL-004 poll a Gannet account, and what p95 freshness target applies to Gannet data and under which NFR?
- Answer: Revision 1.4. Gannet is polled every 120 seconds. The p95 freshness target is 180 seconds (NFR-PERF-006, which sets 60 seconds for push vendors).
- Where: Revision History row 1.4; FR-TEL-004 in section 11.1 (Statement and Rationale); section 11.1.1 Overview; NFR-PERF-006 in section 14.2.
- Favors: shards, because the answer joins a small table, one requirement and one NFR.

### Q15

- Category: multi-spot
- Question: Phase 3 exit criterion EXIT-P3-08 requires automated warranty claims. Which requirement covers the Corvane Engines claim, what are its priority and phase, and which other requirement does the criterion cite for the Northline Trucks claim?
- Answer: FR-INT-013 (Submit warranty claims to Corvane Engines), Should priority, Phase P3. The criterion also cites FR-INT-012 for Northline Trucks.
- Where: section 17.6 P3 Expansion (EXIT-P3-08); FR-INT-013 in section 12.3; Appendix A.5 FR-INT-013 row.
- Favors: shards, because it follows one ID from the exit criteria into the requirement.

### Q16

- Category: multi-spot
- Question: A tenant with 2,400 powered vehicles wants a dedicated cell in Phase 3. Is it eligible, what does the add-on cost per month, which plan carries it, and which volume discount applies to its vehicle rate?
- Answer: Yes; the minimum is 2,000 vehicles. The add-on is $6,000 per month and is on the Enterprise plan only. The 10% volume discount applies (above 1,000 vehicles; the 20% tier starts above 2,500).
- Where: section 5.3 Plans and Packaging (plan table row "Dedicated cell (P3)" and the volume discount sentence); FR-BIL-013 in section 13.3.
- Favors: shards, because the plan table and one requirement answer it, but a map that omits section 5.3 loses it.

### Q17

- Category: multi-spot
- Question: What are the Classic baseline and the target for success metric SM-06, which service measures it, and what interim threshold does Phase 0 exit criterion EXIT-P0-03 set and by when?
- Answer: Baseline 22% of labor hours logged in the mobile app on Classic; target at least 80% at go-live plus 90 days; measured by workorder-service. EXIT-P0-03 requires at least 60% by 2027-03-08.
- Where: section 4.3 Success Metrics (SM-06 row); section 17.3 P0 Private Alpha (EXIT-P0-03).
- Favors: shards, because it joins two small tables.

### Q18

- Category: multi-spot
- Question: In which phase does UJ-14 (Cardinal Freight migrates from Classic) sit, what go-live time target applies to a tenant of Cardinal's size band, and what is the Classic baseline for that metric?
- Answer: Phase P1. The target is 75 days or fewer for L and XL tenants (SM-10), against a Classic baseline of 64 days.
- Where: section 7.2 Journey Index (UJ-14 row); section 7.16 UJ-14 (Success Signals); section 4.3 SM-10 row.
- Favors: shards, because three small places answer it.

### Q19

- Category: whole-document
- Question: Per the traceability matrix, how many functional requirements are Must priority in phase P1, which capability area contributes the most of them and how many, and which area has none?
- Answer: 81 requirements. FR-BIL contributes the most, with 12. FR-MKT has none.
- Where: Appendix A.2 to A.6 (count rows with Pri Must and Phase P1 by area); A.1 priority-by-phase totals table confirms the 81.
- Favors: whole, because the count needs every matrix row; shards win only if the totals table in A.1 is reachable and the per-area split is derived from the area shards.

### Q20

- Category: whole-document
- Question: How many of the 350 functional requirements in the matrix list no named user journey (a dash in the Journeys column)?
- Answer: 239.
- Where: Appendix A.2 to A.6, Journeys column.
- Favors: whole, because it counts a column across all five area tables.

### Q21

- Category: whole-document
- Question: List every functional requirement that is Must priority in phase P3.
- Answer: Eight: FR-MOB-021, FR-TEL-005, FR-TEL-006, FR-CMP-025, FR-MKT-016, FR-MKT-017, FR-TEN-014 and FR-BIL-014.
- Where: Appendix A.2 to A.6 (Pri Must, Phase P3); A.1 totals table gives 8.
- Favors: whole, because the rows are spread across all area tables.

### Q22

- Category: whole-document
- Question: Per the matrix Journeys column, which two journeys are exercised by the most functional requirements, and how many does each have?
- Answer: UJ-02 with 12 requirements and UJ-14 with 11.
- Where: Appendix A.2 to A.6, Journeys column.
- Favors: whole, because it tallies one column across the whole matrix.

### Q23

- Category: whole-document
- Question: Which matrix rows carry a success metric in parentheses in the Goals column, marking the requirement as that metric's measuring instrument?
- Answer: Two: FR-FLT-013 (Measure time from fault to action), Goals "G-05 (SM-05)", and FR-TEN-003 (Onboarding checklist), Goals "G-01, G-02 (SM-10)".
- Where: Appendix A.4 (FR-FLT-013) and A.6 (FR-TEN-003); convention explained in A.1.
- Favors: whole, because it needs a scan of every row; a grep-capable agent does well on either.

### Q24

- Category: conflict
- Question: What retention period does the PRD give for raw telematics messages, and where?
- Answer: The PRD gives two values. 18 months in total (90 days hot, then cold archive until 18 months after receipt) in section 11.1.1 Overview and in FR-TEL-021 (Statement and AC-TEL-021-2). 25 months in total (90 days hot in ClickHouse, then S3 cold archive until 25 months after receipt) in NFR-RET-004 (section 14.13), the section 15.5 retention schedule, the A.7 NFR-RET-004 row and the Signal entity in Appendix C.2. The two are not reconciled.
- Where: 11.1.1 Overview; FR-TEL-021; 14.13 NFR-RET-004; 15.5; A.7; C.2.
- Favors: whole, because finding every occurrence is easy when the whole text is in view; shards win only if the map links the retention topic across sections.

### Q25

- Category: conflict
- Question: What is the Professional plan price per vehicle per month, and where does the PRD state it?
- Answer: The PRD gives two values. $27 in section 1.5 Commercial Summary, section 3.8 Competitive Landscape, section 5.3 Plans and Packaging, UJ-15 step 6 (section 7.17), section 17.4 and section 22.4. $29 in the plan comparison table inside FR-BIL-001 (section 13.3). The $29 extra office seat price is a separate fact.
- Where: 1.5; 3.8; 5.3; 7.17 Steps; 17.4; 22.4; FR-BIL-001.
- Favors: whole, because the deviating value is in one requirement and the rest of the document disagrees with it.

### Q26

- Category: conflict
- Question: What monthly subscription line should a quote show for a tenant with 120 Professional vehicles on an annual contract?
- Answer: AC-BIL-001-2 in FR-BIL-001 says $3,480.00 (120 x $29). The list price of $27 stated in sections 1.5, 5.3 and 22.4 gives $3,240.00 (120 x $27). The two differ by $240 and the document does not reconcile them.
- Where: FR-BIL-001 (plan table and AC-BIL-001-2), section 13.3; sections 1.5, 5.3 and 22.4.
- Favors: even, because a shard that holds only FR-BIL-001 gives the $29 answer with no sign of the conflict unless the map flags it.

### Q27

- Category: absence
- Question: What refund or credit does a customer receive if it cancels an annual contract partway through the term?
- Answer: The PRD does not say. It defines proration only for mid-term upgrades (FR-BIL-005), downgrades at renewal or month boundary, and SLA service credits (FR-BIL-016). No refund, early termination or cancellation fee policy for annual contracts is stated.
- Where: grep for refund (only the parts core charge), termination fee and cancellation fee finds nothing; billing requirements FR-BIL-001 to FR-BIL-016 in section 13.3.
- Favors: whole, because proving absence is easier when the full text is searchable; shards must not invent an answer from the nearest billing shard.

### Q28

- Category: absence
- Question: What customer acquisition cost target or CAC payback period does the PRD set?
- Answer: The PRD does not say. Its commercial metrics are tenant count, ARR, net revenue retention, logo churn, time to go-live and gross margin; none sets an acquisition cost or payback target.
- Where: section 4.3 Success Metrics and section 4.1 Business Goals; grep for CAC, acquisition and payback finds nothing.
- Favors: whole, because a search over the full text settles it in one pass; shards need the map to point at 4.1 and 4.3.

### Q29

- Category: visual
- Question: In Figure 13-1 (tenant status lifecycle), from which statuses can a tenant move into `offboarding`, and what transition leads from `offboarding` back to `active`?
- Answer: From `suspended` (cancellation or termination), `active` (contract ended or cancelled) and `read_only` (contract ended). `offboarding` returns to `active` when the tenant is reinstated within the export window.
- Where: section 13.1.2 Tenant Status Lifecycle, Mermaid state diagram (Figure 13-1).
- Favors: shards, because the figure sits in one small section; a run that drops diagram code during sharding loses the answer.

### Q30

- Category: visual
- Question: In Figure 17-1, what are the start and end dates of the pre-GA penetration test bar, which two release phase bars are running during it, and which migration wave?
- Answer: The penetration test runs 2027-05-03 to 2027-05-28. Two release phase bars span it: P1 Limited Availability (2027-04-05 to 2027-07-12) and P2 build to code complete (2027-04-05 to 2027-06-14). The migration wave is Wave 1 (25 customers, 2027-04-05 to 2027-06-30).
- Where: section 17.2 Phase Overview and Timeline, Mermaid gantt (Figure 17-1); the text of section 14.6 gives only 2027-05 for the test.
- Favors: shards, because the figure is in one section, but only if the diagram code is kept in the shard.
