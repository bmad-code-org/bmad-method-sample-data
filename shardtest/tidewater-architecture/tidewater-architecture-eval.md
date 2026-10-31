# tidewater-architecture eval

## Expected plan

- Verdict: shard. The document is about 99K words with 22 numbered sections, 20 ADRs, five appendices and 63 Mermaid diagrams, so most questions touch one section or one ADR and a map of sections to topics pays for itself. Whole-document questions (counts, every-occurrence lists) are the cost of sharding and need an index that a plain split lacks.
- Likely approach: split on the numbered sections (one shard per `##` section, with `###` subsections such as 9.4 to 9.21 and each ADR as their own files where a section is large), keep the 22.1 ADR template and each ADR as its own shard, and build a map that names the topic, services, ADRs and figures of every shard. Add a diagram index shard (Appendix D) and a requirements traceability shard (Appendix A) that point at the shards that hold the content.
- Trap: a Mermaid block must never be split across shards or altered in any way (no re-flowing, no re-labelled nodes); the caption line `**Figure N.M — ...**` and the paragraph that explains the figure stay in the same shard as the block.
- Trap: figure numbers are referenced from prose and from the Appendix D diagram index; moving a figure to another shard must leave those references resolvable, and the index rows (63) must still match the 63 blocks.
- Trap: ADRs are cited by number from many sections (ADR-003 and ADR-017 appear in the sections on telematics, DR, cost and traceability); shards must link to the ADR shard rather than copy it, and a question about an ADR must be answered from the ADR text, which section 22.1 declares authoritative.
- Trap: the document contradicts itself in places (event backbone, recovery targets, standby cost, SCIM rate limit, behavior of a missing tenant setting). Each statement stays in its own shard, unreconciled, and the map should flag that the topic has more than one value.
- Trap: look-alike numbers. ClickHouse is 12% of the cost model while the DR standby is 14% in one place and 12% in another; an Enterprise API limit (1,200 per minute) is different from the SCIM limit; access tokens have more than one lifetime. A shard summary must not merge them.
- Trap: the PRD companion (`../tidewater-prd/tidewater-prd.md`) holds the requirement text; questions that ask for a requirement title or priority need the PRD shard as well as the architecture shard.

## Questions

### Q01

- Category: pinpoint
- Question: What are the partitioning expression, sort key and TTL of the ClickHouse `telemetry.signals` table?
- Answer: `PARTITION BY toYYYYMM(observed_at)`, `ORDER BY (tenant_id, asset_id, observed_at)`, and `TTL toDateTime(observed_at) + INTERVAL 90 DAY DELETE` (with `ttl_only_drop_parts = 1`).
- Where: Section 8.5 Telemetry and Analytics in ClickHouse, the `CREATE TABLE` block.
- Favors: shards. One subsection holds the whole answer and its heading names the table's home.

### Q02

- Category: pinpoint
- Question: What request rate limit applies to an Enterprise tenant on the public REST API, what is its 10-second burst ceiling, and what share of the per-minute limit is that ceiling?
- Answer: 1,200 requests per minute, a 10-second burst ceiling of 300, which is 25% of the minute limit.
- Where: Section 11.2.7 Rate Limiting, the plan table and the paragraph under it.
- Favors: shards. The plan table sits in one subsection; the limits also appear in 5.2 and 15.4, but only 11.2.7 has the burst column.

### Q03

- Category: pinpoint
- Question: For outbound webhooks, when is a delivery counted as successful, how many attempts are made over what period, what jitter is applied, and how many endpoints may a Professional and an Enterprise tenant register?
- Answer: Success is a `2xx` answer within 10 seconds (redirects are never followed). 12 attempts in total over 24 hours with ±20% jitter on each delay. Professional tenants may register 10 endpoints, Enterprise 50 (Essentials has none).
- Where: Section 11.3 Webhooks (Delivery and retries paragraph and the opening paragraph); the endpoint limits are repeated in section 9.16.
- Favors: shards. All four facts are in 11.3.

### Q04

- Category: pinpoint
- Question: What traffic steps does the canary rollout use, what is the minimum hold at each step, and what does step 3 check?
- Answer: 5%, then 25%, then 100%. Each step holds at least 10 minutes. Step 3 is 10 minutes of post-promotion observation checking the SLO burn rate for the service's SLIs (steps 1 and 2 run automated analysis of error rate, p95 latency and saturation against the stable version; step 2 adds consumer lag for event-driven services).
- Where: Section 18.4 Progressive Delivery, the step table.
- Favors: shards. One subsection, one table.

### Q05

- Category: pinpoint
- Question: How many EMQX nodes run at GA, of what instance type, how many can it scale to, and how many Keelson devices does that size for at GA and at full scale?
- Answer: 3 nodes of c7g.2xlarge, scaling to 5. About 24,000 Keelson devices at GA (40% of 60,000 connected vehicles) and about 78,400 at full scale.
- Where: Section 17.4 Data Infrastructure Sizing (table row and "EMQX sizing logic"); the 24,000 and 78,400 figures also appear in section 2.4 Scale Model.
- Favors: shards. The sizing table answers it directly.

### Q06

- Category: pinpoint
- Question: How many brokers and of which instance type does the regional telematics MSK cluster have, how many partitions does `tw.telematics.raw.v1` have, and what are its local and tiered retention?
- Answer: 6 brokers of type `kafka.m7g.2xlarge` across 3 availability zones (6 TB EBS each), 96 partitions, 3 days local retention extended to 14 days with tiered storage.
- Where: Section 10.8 Kafka Topic Topology (opening paragraph and topic table); section 17.4 Data Infrastructure Sizing, MSK (telematics) row.
- Favors: shards. Section 10.8 is the natural home and the map should name it for topic questions.

### Q07

- Category: pinpoint
- Question: Who chairs the Architecture Review Board, and what is required for an ADR to be marked Accepted?
- Answer: Tomasz Wierzbicki (Chief Architect) chairs it. A decision is Accepted when the chair and at least two other members approve it in the pull request that adds the ADR.
- Where: Section 22.1 ADR Process and Template, first paragraph.
- Favors: shards. The paragraph is in the first subsection of the ADR section.

### Q08

- Category: pinpoint
- Question: What version and date does the document carry, and which version of the PRD (with its date) does it say it implements?
- Answer: Version 1.2, dated 2026-10-26. It implements the Tidewater Fleet Platform Product Requirements Document, version 1.4, dated 2026-10-12.
- Where: Document Control, Document Information table.
- Favors: shards. A small front-matter shard answers it; the whole document spends its tokens on 99K words to find a table in the first 20 lines.

### Q09

- Category: pinpoint
- Question: How long does an Aurora failover to a reader take, how long is the point-in-time recovery window, and how long are daily and monthly snapshots kept?
- Answer: About 30 seconds; a 35-day point-in-time recovery window; daily snapshots for 35 days; monthly snapshots for 12 months, copied to us-west-2.
- Where: Section 8.2 Transactional Data in Aurora PostgreSQL, "Availability and recovery" paragraph.
- Favors: shards. One paragraph in one subsection. Section 20.3 Backup Strategy is a nearby decoy a map should not confuse with it.

### Q10

- Category: multi-spot
- Question: Where does marketplace-service keep its data, which ADR placed it outside the cells and on what date was that ADR accepted, which alternative did that ADR reject, and what is the title of the PRD requirement FR-MKT-022 that the service traces to?
- Answer: Aurora PostgreSQL `marketplace` database plus the OpenSearch `vendors` index. ADR-016 (Marketplace in the control plane), accepted 2026-08-05, rejected a marketplace per cell with replication. FR-MKT-022 is "Isolate tenant data in the marketplace" (Must, P2).
- Where: Section 9.8 marketplace-service (Owned Data, Requirements Traced); ADR-016 (Date, Decision, Alternatives Considered); PRD requirement FR-MKT-022.
- Favors: shards. Three links from the service shard to the ADR shard and to the PRD requirement; a good map follows them cheaply. Whole wins only if the agent finds the three places without grep.

### Q11

- Category: multi-spot
- Question: Which service enforces the web session policy, what are the limits, and which requirement sets them (give its PRD title and value)?
- Answer: identity-service issues the Tidewater JWT and enforces the session policy: 12-hour absolute lifetime, 30-minute idle timeout for admin roles and 4 hours for other roles (FR-IAM-013, NFR-SEC-004). The PRD requirement NFR-SEC-004 is titled "Sessions" with the value "12 h absolute; idle 30 min admin, 4 h others".
- Where: Section 9.5 identity-service (Responsibilities); section 14.1 Identity Architecture (token model paragraph); PRD NFR-SEC-004.
- Favors: shards. The two architecture spots and the PRD requirement agree and link by ID.

### Q12

- Category: multi-spot
- Question: How long may a technician work offline before re-authentication is needed, what sync target does the matching scenario set for 500 queued changes, and what is the PRD requirement for the window and its priority?
- Answer: 72 hours offline, after which the app requires re-authentication. QAS-05 requires a sync of 500 queued changes in 30 seconds or less on LTE with zero lost labor or parts entries. The PRD requirement is NFR-MOB-001 "Offline window", priority P0.
- Where: Section 9.15 mobile-sync-service (Responsibilities); section 3.3 QAS-05 and its explanation (append-only entries, ADR-012); PRD NFR-MOB-001.
- Favors: shards. The ID chain QAS-05, NFR-MOB-001 and FR-MOB-007 leads directly to each place.

### Q13

- Category: multi-spot
- Question: Which ADR is the Aurora Row-Level Security design in section 8.3 an implementation of, which two alternatives did it reject, and how many Flyway migration runs across 600 tenants did it say schema-per-tenant would require?
- Answer: ADR-002 (Shared schema with PostgreSQL Row-Level Security). It rejected schema per tenant and database per tenant. Schema per tenant would make Flyway run 150 times per cell and 90,000 times across 600 tenants.
- Where: Section 8.3 Tenant Isolation in the Data Tier (opening and "Dedicated cells" citations); ADR-002 (Decision, Alternatives Considered).
- Favors: shards. The ADR shard holds the rejected options and the number; section 8.3 only points at it.

### Q14

- Category: multi-spot
- Question: How many US cells are needed by 2028-12-31, what arithmetic gives that number, what is the cell capacity, and which ADR sets that capacity?
- Answer: 6 US cells (`use2-c01` to `use2-c06`). Placement closes at 80% of capacity, 48,000 vehicles or 120 tenants; 280,000 / 48,000 rounded up is 6 (600 tenants would need 5, so vehicles bind first). A cell holds at most 150 tenants or 60,000 powered vehicles, set by ADR-001 (Cell-based multi-tenancy with a global control plane).
- Where: Section 21.1 Capacity Plan to 2028 (Cell growth); section 6.3 Cell Sizing and Placement; ADR-001 (Decision).
- Favors: shards. Three linked places, all reachable from the cell-growth paragraph.

### Q15

- Category: multi-spot
- Question: After how many months is raw telematics deleted, which ADR fixes it and what reasoning does that ADR give for the figure, and which PRD requirement carries the same retention?
- Answer: 25 months after receipt (after 90 days hot in ClickHouse, then the S3 and Iceberg cold archive). ADR-007 sets an S3 lifecycle rule for it and explains 25 months as the 24-month contractual dispute window plus one month of lifecycle slack. The PRD requirement is NFR-RET-004 "Raw telematics retention" (90 days hot, cold archive to 25 months, then delete).
- Where: Section 8.8 Retention and Lifecycle (retention table); ADR-007 (Decision, Consequences); PRD NFR-RET-004.
- Favors: shards. The table, the ADR and the requirement share the ID NFR-RET-004.

### Q16

- Category: multi-spot
- Question: A Professional tenant floods the public API. At what rate is it throttled, what is its 10-second burst ceiling, what must hold for other tenants, and which ADR chose REST for the public API and why was GraphQL rejected there?
- Answer: Throttled at 600 requests per minute with a 10-second burst ceiling of 150. Other tenants' p95 latency must stay within 10% of baseline (QAS-07). ADR-013 chose REST for the public API; a GraphQL public API was rejected because query cost control, rate limiting by plan and 12-month deprecation guarantees are simpler with fixed REST resources.
- Where: Section 11.2.7 Rate Limiting (plan table); section 3.3 QAS-07; ADR-013 (Decision, Alternatives Considered).
- Favors: shards. Each fact lives in one place and QAS-07 links the first two.

### Q17

- Category: multi-spot
- Question: Which ADRs does ADR-003 (Amazon MSK) stand as a premise of, which ADR is a premise of ADR-003, and what two reasons given for rejecting Kinesis relate to Debezium and consumer groups?
- Answer: ADR-003 is a premise of ADR-004, ADR-005, ADR-007, ADR-017 and ADR-019. ADR-014 (EMQX) is a premise of ADR-003. Kinesis was rejected because Debezium and MirrorMaker 2 are Kafka-native with no equivalent CDC or cross-region replicator for Kinesis, and because Kafka's consumer group semantics and partition rebalancing match the lag and replay model.
- Where: Figure 22.1 and its paragraph (section 22.1); ADR-003 Alternatives Considered.
- Favors: even. The edges are in Figure 22.1 and the reasons in ADR-003; a shard run needs both shards and the figure intact, a whole run needs one targeted search.

### Q18

- Category: whole-document
- Question: How many of the 20 ADRs have the status Accepted, and which has a different status?
- Answer: 19 are Accepted (ADR-001 to ADR-019). ADR-020 (Region-pinned cells for Canadian residency) is Proposed.
- Where: The Status sub-heading of each ADR in section 22 (counted); confirmed by the second paragraph of section 22.1 and Figure 22.1.
- Favors: even. Whole can count 20 Status headings with one pass; shards win if the map records the status per ADR.

### Q19

- Category: whole-document
- Question: How many Mermaid diagrams does the document have, and how many are there of each type?
- Answer: 63 in total: 25 flowcharts, 25 sequence diagrams, 6 state diagrams, 5 entity-relationship diagrams, 1 mindmap and 1 timeline.
- Where: Every ` ```mermaid ` block, counted by first line; Appendix D Diagram Index lists the same 63 figures (Figure 1.1 to Figure A.1) with their type.
- Favors: shards. The Appendix D index, if kept as its own shard, gives the type for each figure and answers it without reading any other shard. A run that lost or merged figures gets it wrong.

### Q20

- Category: whole-document
- Question: List every figure whose diagram contains the exact text `audit-service`.
- Answer: Ten: Figures 5.1, 5.2, 6.1, 8.2, 9.1, 13.1, 16.1, 16.2, 17.1 and A.1.
- Where: Mermaid blocks of those figures (sections 5, 5.6, 6, 8.7, 9.3, 13.2, 16.3, 16.6, 17.1 and A.1).
- Favors: whole. A text search over one file finds every occurrence at once; sharded runs must search all shards and keep each block intact.

### Q21

- Category: whole-document
- Question: Which ADRs were accepted in June 2026, and how many are they?
- Answer: Seven: ADR-004 and ADR-005 (2026-06-03), ADR-012 and ADR-013 (2026-06-10), ADR-006 and ADR-007 (2026-06-17), ADR-009 (2026-06-24).
- Where: The Date sub-heading of each ADR in section 22; Figure 22.2 ADR decision timeline (the 2026-06 row).
- Favors: even. Figure 22.2 alone answers it, but only a check of the ADR dates confirms it.

### Q22

- Category: conflict
- Question: What does the document name as the event backbone, and where does it say otherwise for the raw telematics stream?
- Answer: Amazon MSK (Apache Kafka 3.7) is the backbone, decided in ADR-003 (which rejects Kinesis Data Streams) and used in section 10.1, section 10.8 (96 partitions on the regional 6-broker cluster) and section 17.4. The deviation is in section 10.3.1: Figure 10.2 (Keelson MQTT ingest) has the participant "Kinesis Data Streams (raw)", and the paragraph right after it says the raw stream runs on Kinesis with 96 shards.
- Where: ADR-003; sections 10.1, 10.8, 17.4; section 10.3.1 with Figure 10.2 and the paragraph after it.
- Favors: whole. Both statements are visible in one read; a sharded run must open the 10.3.1 shard and the ADR shard and must not quietly take the majority value.

### Q23

- Category: conflict
- Question: What RTO and RPO does the document give for loss of the primary region? Name each value and where it appears.
- Answer: Two sets. RTO 1 hour and RPO 5 minutes appear in section 3.1 (Recoverability row of the quality attribute summary and the paragraph under it) and in QAS-09 Region loss (section 3.3). RTO 4 hours and RPO 15 minutes appear in DRV-08 (section 2.1), sections 20.1, 20.4, 20.5, 20.6 and 20.7, and ADR-017. (Section 20.1 also cites QAS-09 with 4 hours and 15 minutes.)
- Where: Sections 2.1, 3.1, 3.3, 20.1, 20.4 to 20.7; ADR-017.
- Favors: whole. The two values sit in sections far apart; a sharded run has to read both shards and report both.

### Q24

- Category: conflict
- Question: What does the document say the warm standby in us-west-2 costs as a share of production run rate? Name each value and where it appears.
- Answer: About 14% in section 21.2 Cost Model per Vehicle (the model "includes the warm standby in us-west-2 (about 14% of the run rate)") and in section 20.4 Disaster Recovery Strategy ("about 14% of production run rate"). About 12% in ADR-017, Consequences ("The standby costs about 12% of production infrastructure"). The separate 12% share in the cost table belongs to ClickHouse.
- Where: Sections 20.4 and 21.2; ADR-017 Consequences; section 21.2 cost table (ClickHouse row, the look-alike).
- Favors: whole. A single search for "%" near "standby" hits all three places; shards risk reporting only one section.

### Q25

- Category: conflict
- Question: What is the request rate limit on the SCIM endpoint per tenant? Name each value and where it appears.
- Answer: Two values. 300 requests per minute per tenant in section 11.6 SCIM 2.0 Endpoint ("separately from the public API budget"). 60 requests per minute per tenant in section 14.3 Enterprise Federation and SCIM, in the paragraph after Figure 14.2.
- Where: Section 11.6; section 14.3 (paragraph after Figure 14.2).
- Favors: whole. The two statements are in different API and identity sections; a sharded run that opens only one reports one value.

### Q26

- Category: absence
- Question: What ISO 27001 certification target date does the document give?
- Answer: None. The document does not mention ISO 27001 (no match for "ISO 27001" or "ISO/IEC"). Its compliance framework is SOC 2 (section 16.1; the SOC 2 Type II observation window runs 2027-04-01 to 2027-09-30, per section 16.6), with DOT and FMCSA record integrity and Canadian residency.
- Where: Confirmed by a text search of the whole document for "ISO 27001", "ISO/IEC", "HITRUST", "HIPAA" and "FedRAMP" (zero matches each); section 16 Compliance Controls and Appendix E for what it does cover.
- Favors: whole. One search over one file proves the absence; a sharded run must search every shard or trust the map, and may invent a date from the SOC 2 material.

### Q27

- Category: absence
- Question: What RTO and RPO does the document set for the Canadian cell `cac1-c01`?
- Answer: None. The document does not set one. Section 16.5 says the cell's DR target is a second Canadian availability zone configuration, with a cross-region Canadian target "to be decided". ADR-020 (Proposed) lists the Canadian DR target as an open point, and Appendix E, E-01 says the DR design for `cac1-c01` is undecided.
- Where: Section 16.5 Canadian Residency Controls (Replication policy); ADR-020 Consequences; Appendix E, E-01. A search for RTO and RPO finds no value tied to `cac1-c01`.
- Favors: even. The answer is spread over three small places; a run must resist copying the 4 hour and 15 minute US values.

### Q28

- Category: visual
- Question: In Figure 18.2 (Canary rollout state machine), which states have an edge into `Aborted`, with what label on each edge, and what are the two states that follow `Aborted`?
- Answer: `Analysis5` (checks fail), `Analysis25` (checks fail) and `Observed` (burn rate breach). `Aborted` goes to `RolledBack` (shift traffic to stable), and `RolledBack` goes to `Stable` (revision marked degraded).
- Where: Figure 18.2, section 18.4.
- Favors: even. The edges are only in the diagram; both whole and shard runs read the block, and shards win only if the figure is intact in a shard that the map names.

### Q29

- Category: visual
- Question: In Figure 12.2 (Ledgerline nightly export), which mapping version does integration-hub load at the start, and how many entries are sent per batch?
- Answer: `mapping_version 7`, and the loop is "Batches of 200 entries".
- Where: Figure 12.2, section 12.3. Neither the value 7 nor the value 200 appears in the prose; section 12.3 gives only the schedule (02:30 tenant time).
- Favors: even. The answer is only in the diagram, so a shard run that dropped or summarized the block fails.

### Q30

- Category: visual
- Question: In Figure 5.2 (Data store ownership by service), which services have an edge to ClickHouse, and in Figure 9.4 (Work order status lifecycle), from which states can a work order be canceled?
- Answer: Figure 5.2: fault-service, telematics-normalizer, analytics-service and audit-service (four). Figure 9.4: Draft, Open, Scheduled and OnHold go to `Canceled`; InProgress, Completed and Closed do not.
- Where: Figure 5.2, section 5.6 Data Stores; Figure 9.4, section 9.10.
- Favors: even. Two diagrams in two sections; edge lists are easy to read in either form if the blocks are intact.
