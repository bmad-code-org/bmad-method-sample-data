# Tidewater Fleet Platform — Solution Architecture

## Document Control

### Document Information

| Field | Value |
| --- | --- |
| Document title | Tidewater Fleet Platform — Solution Architecture |
| Version | 1.2 |
| Date | 2026-10-26 |
| Status | Approved for Phase 0 build; ADR-020 remains Proposed |
| Owner and primary author | Tomasz Wierzbicki, Chief Architect |
| Contributors | Lena Hartmann (data and telematics), Isaac Boateng (reliability), Kenji Arakawa (platform), Hamid Farzan (security) |
| Implements | Tidewater Fleet Platform — Product Requirements Document, version 1.4, dated 2026-10-12 |
| Audience | Engineering squads, SRE, security, product management, design partner technical contacts under NDA |
| Classification | Confidential. Internal and design partner distribution only |
| Repository | `tidewater/architecture` (Markdown source, Mermaid diagrams rendered in CI) |

This document describes the target architecture of Tidewater Fleet Platform (the Platform), the multi-tenant SaaS product on AWS that replaces Tidewater Classic. It records the drivers and constraints that shape the design, the quality attributes the design must meet, the system context, the container view, and the cell-based tenancy model. Later sections cover the domain model, data architecture, service decomposition, the telematics pipeline, APIs and integrations, security, infrastructure, reliability and the architecture decision records.

### Revision History

| Version | Date | Author | Summary of change |
| --- | --- | --- | --- |
| 0.1 | 2026-05-11 | Tomasz Wierzbicki | Skeleton, principles and the first decision (ADR-008, language split) |
| 0.2 | 2026-06-03 | Tomasz Wierzbicki | Cell model, shared schema with RLS, event backbone, outbox and schema registry decisions (ADR-001 to ADR-005) |
| 0.3 | 2026-06-24 | Lena Hartmann | Telematics pipeline, ClickHouse and cold archive (ADR-006, ADR-007), Temporal (ADR-009) |
| 0.4 | 2026-07-15 | Tomasz Wierzbicki | Quality attribute scenarios QAS-01 to QAS-20; authorization and identity decisions (ADR-010, ADR-011) |
| 0.5 | 2026-07-29 | Kenji Arakawa | Container view, mobile and API decisions, EMQX and billing (ADR-012 to ADR-015) |
| 0.9 | 2026-08-19 | Isaac Boateng | Marketplace placement and warm standby disaster recovery (ADR-016, ADR-017) |
| 1.0 | 2026-08-28 | Tomasz Wierzbicki | First complete draft, aligned to PRD v1.3; GitOps decision (ADR-018) |
| 1.1 | 2026-09-21 | Hamid Farzan | Security and compliance sections; immutable audit log (ADR-019) |
| 1.2 | 2026-10-26 | Tomasz Wierzbicki | Aligned to PRD v1.4 (Gannet moved from P0 to P1); region-pinned cells proposed (ADR-020); diagram refresh |

### Reviewers and Approvals

| Name | Role | Responsibility | Status |
| --- | --- | --- | --- |
| Tomasz Wierzbicki | Chief Architect | Document owner | Author |
| Marcus Lindqvist | Chief Technology Officer | Architecture approver | Approved 2026-10-26 |
| Kenji Arakawa | Director of Platform Engineering | Infrastructure and tenancy review | Reviewed 2026-10-22 |
| Hamid Farzan | Chief Information Security Officer | Security sections review | Reviewed 2026-10-23 |
| Lena Hartmann | Staff Engineer, Data Platform | Data and telematics review | Reviewed 2026-10-21 |
| Isaac Boateng | SRE Lead | Reliability and recovery review | Reviewed 2026-10-22 |
| Priya Ramanathan | VP Product | PRD owner, traceability review | Reviewed 2026-10-24 |

### Relationship to the PRD

The PRD states what the Platform must do and how well. This document states how the Platform does it. Every architecture driver (DRV-01 to DRV-14) traces to a PRD goal (G-01 to G-07) or a non-functional requirement; every quality attribute scenario (QAS-01 to QAS-20) restates a PRD measure as a testable stimulus and response; every architecture decision record (ADR-001 to ADR-020, section 22) lists the requirement IDs that drive it. Appendix A gives the full traceability from the 17 functional areas, the NFR categories and the scenarios to services and decisions.

Where the PRD and this document appear to disagree, the PRD governs product behavior and this document governs mechanism. Disagreements are raised as open architecture issues (Appendix E) and settled by Priya Ramanathan and Tomasz Wierzbicki jointly.

### How to Read This Document

Sections 1 to 3 give the context and the quality bar and are written for every reader. Sections 4 to 6 give the system context, the container view and the tenancy structure; engineers joining any squad should read them first. Sections 7 to 12 are the detailed design for data, services, telematics and APIs. Sections 13 to 16 cover security, identity, isolation and compliance. Sections 17 to 21 cover infrastructure, delivery, observability, reliability and cost. Section 22 holds the decision records.

Conventions used throughout:

- Requirements are cited by ID (`FR-WO-015`, `NFR-PERF-007`), drivers as `DRV-nn`, constraints as `CON-nn`, scenarios as `QAS-nn`, decisions as `ADR-nnn`.
- Every diagram has a caption `Figure <section>.<n>` and is followed by prose that explains it. Diagrams are Mermaid and render in the documentation site.
- Numbers such as capacities and latencies are repeated where they matter so that a section can be read alone.
- Service names are the canonical names in section 5 and match the repository names, the Kafka topic names (`tw.<context>.<event>.v<major>`) and the Kubernetes namespaces.

## 1. Introduction

### 1.1 Purpose and Scope

This document defines the solution architecture of Tidewater Fleet Platform. Its purposes are to give the eight engineering squads one shared picture of the system so that they can build in parallel on a fixed phase plan (DRV-11), to record the reasoning behind the decisions that are expensive to reverse, and to give security, compliance and operations reviewers the evidence they need.

In scope are the Platform's production architecture for the United States from Phase 0 (Private Alpha, 2027-01-11) through Phase 3 (Expansion, 2027-11-01), including the Canada region from Phase 3; the migration path from Tidewater Classic; and the delivery, observability and recovery practices needed to run the Platform at the 2028 target of 600 tenants and 280,000 powered vehicles.

Out of scope are the Classic internals (described only where migration depends on them, in section 12.8), the detailed UI and interaction design (owned by the PRD and the design system), the data science for any future predictive features, and capabilities the PRD lists as out of scope, including hours-of-service logging, IFTA fuel tax reporting, dispatch and routing, and payroll.

The scope is the system as seen from the engineering organization. Product behavior is specified in the PRD, which this document implements at version 1.4.

### 1.2 Business Context

Tidewater Fleet Systems, Inc. was founded in 2019 by Dana Okafor-Reyes and Marcus Lindqvist. It is headquartered in Norfolk, Virginia, with an engineering hub in Raleigh, North Carolina, and operates remote-first. At 2026-10 it has 164 employees, of whom 58 are engineers organized in eight squads: Shop Floor, Parts and Purchasing, Signals, Compliance, Marketplace, Insights, Integrations and Platform. The company closed a $48M Series B in 2026-03, led by Harrowgate Ventures, to fund the Platform.

The current product, Tidewater Classic, launched in 2020. It is single-tenant hosted maintenance software: one Windows virtual machine and one SQL Server database per customer in a leased colocation facility in Ashburn, Virginia, built on .NET Framework 4.8. At FY2026 close Classic serves 212 customers and 61,400 powered vehicles and produces $18.4M in annual recurring revenue.

The Platform serves mid-size trucking companies, municipal fleets and utility fleets that operate 50 to 5,000 powered vehicles. It connects what a vehicle reports (fault codes, odometer, engine hours, position) to what the shop does about it (work orders, preventive maintenance, parts, outside repairs) and to what regulators require (DVIRs, annual inspections, maintenance records). The business goals that shape the architecture are:

| Goal | Statement | Architectural consequence |
| --- | --- | --- |
| G-01 | Migrate at least 85% of Classic customers (180 of 212) by 2028-06-30 | Coexistence with Classic, migration tooling, per-tenant cut-over and 14-day rollback |
| G-02 | Reach 600 tenants and $56M ARR by 2028-12-31 | Cell-based horizontal growth; self-serve provisioning |
| G-03 | Raise PM on-time compliance from 71% to at least 92% within 6 months of go-live | Reliable meter ingestion and PM due recalculation in 5 minutes |
| G-04 | Cut unplanned downtime by 20% within 12 months | Fault-to-work-order automation; offline-capable mobile |
| G-05 | At least 60% of critical faults lead to a work order or recorded dismissal within 4 business hours | Telematics pipeline latency budget; event-driven fault handling |
| G-06 | Zero DOT audit findings attributable to missing platform records | Immutable, hash-chained compliance records and audit log |
| G-07 | Hosting cost at or below $1.10 per powered vehicle per month; gross margin at least 78% | Shared infrastructure, cost-aware data tiering, cell sizing |

The 2028 targets drive the scale model in section 2.4: 600 tenants, 280,000 powered vehicles, about 150,000 non-powered assets, 196,000 telematics-connected vehicles (70% of powered), and about $56M ARR at a blended realized price of about $16.70 per powered vehicle per month.

### 1.3 From Classic to Platform

Classic's architecture is a product of its era and its customer base. Each customer gets an isolated Windows VM and SQL Server database, which gives simple isolation and simple per-customer customization, and which costs $2.85 per powered vehicle per month to host (SM-13), takes 64 days to bring a tenant live (SM-10), and delivers 99.2% availability (SM-12). There is no public API, no offline mobile client, no streaming telematics, and no shared analytics. Upgrading customers happens one VM at a time.

The Platform changes four things at once. It moves from a VM per customer to shared, containerized services on Amazon EKS. It moves from a database per customer to a shared PostgreSQL schema with Row-Level Security inside isolated deployment units called cells. It adds an event backbone (Amazon MSK) and a telemetry store (ClickHouse) that Classic never had. And it replaces a web-only UI with a web app, an offline-first React Native app, a vendor portal and a public API.

Because Classic customers cannot all move at once, the two products coexist until 2028-06-30. Classic stays in the Ashburn colocation facility (CON-02); new Classic sales stop on 2027-07-12; Classic is read-only until 2028-09-30 and then decommissioned. Migration is performed per customer by migration-service, which extracts from Classic's SQL Server, maps to Platform entities, validates, loads, reconciles and cuts over, with a 14-day rollback window (FR-MIG-001 to FR-MIG-010).

**Figure 1.1 — Classic and Platform coexistence during migration**

```mermaid
flowchart LR
  subgraph Ashburn["Ashburn colocation facility"]
    CVM["Classic VM per customer<br/>.NET Framework 4.8"]
    CDB[("Classic SQL Server<br/>per customer")]
    CVM --- CDB
  end
  subgraph AWS["AWS us-east-2"]
    MIG["migration-service<br/>(regional)"]
    STG[("S3 staging")]
    TEN["tenant-service<br/>(control plane)"]
    subgraph Cells["Cells"]
      C1["use2-c01"]
      C2["use2-c02"]
      C3["use2-c03"]
    end
  end
  CUST["Customer users<br/>and drivers"]
  CDB -- "extract (read-only SQL)" --> MIG
  MIG --> STG
  MIG -- "map, validate, load" --> C1
  MIG -- "map, validate, load" --> C2
  MIG -- "map, validate, load" --> C3
  MIG -- "cut-over, rollback state" --> TEN
  TEN -- "route tenant to cell" --> Cells
  CUST -- "before cut-over" --> CVM
  CUST -- "after cut-over" --> Cells
  CVM -. "read-only after cut-over<br/>until 2028-09-30" .-> CUST
```

Figure 1.1 shows the three states of a migrating customer. Before cut-over the customer works in Classic. During migration, migration-service reads Classic's database over a read-only connection, stages extracts in S3, and loads mapped entities into the customer's assigned cell; this can be repeated as a trial migration into a sandbox (FR-MIG-006). At cut-over, tenant-service flips the tenant's routing entry, Classic is frozen and kept read-only, and for 14 days migration-service retains the information needed to roll back (FR-MIG-008). Classic's decommissioning follows the dates in section 1.3: read-only until 2028-09-30.

The coexistence design has two consequences worth stating early. First, the Platform never depends on Classic at run time except through migration-service, so a Classic outage cannot affect a migrated tenant. Second, the Platform's identifiers, numbering and history import (seven years of work orders, FR-MIG-009) must preserve each customer's visible work order and PO numbers, which is why human-facing numbers come from per-tenant sequences (section 7.7).

### 1.4 Architecture Principles

The principles below were agreed by the Platform and Architecture group in 2026-05 and are used to settle design disputes. Each has a rationale and an implication.

| # | Principle | Rationale | Implication |
| --- | --- | --- | --- |
| AP-1 | Isolate failure and data by cell, share what is global | A defect or overload in one place must not reach every tenant (DRV-06, QAS-10) | Tenants live in cells; only the control plane is global (ADR-001) |
| AP-2 | Every row has a tenant | Isolation must survive a missing application check (NFR-TEN-001) | `tenant_id` first in every primary key; RLS on every table (ADR-002) |
| AP-3 | Events are the integration contract | Squads must change services independently (DRV-11) | Domain events through MSK, Avro schemas, backward compatibility enforced in CI (ADR-003, ADR-005) |
| AP-4 | Write once, atomically | Dual writes lose events and records | Transactional outbox with Debezium (ADR-004) |
| AP-5 | The shop must keep working | Work orders, PM and DVIRs cannot stop because telematics or analytics fails (NFR-AVL-005) | Synchronous paths for core records; asynchronous, degradable paths for signals and analytics |
| AP-6 | Offline is the normal case on the shop floor | Bays have weak LTE (persona P-02) | Local-first mobile data with a 72-hour window (ADR-012) |
| AP-7 | Compliance records are evidence | An auditor needs proof, not assertion (G-06) | Hash chains and write-once storage (ADR-019) |
| AP-8 | Use few technologies, well | 58 engineers, three languages (CON-03) | Kotlin for domain services, Go for high-throughput paths, TypeScript for web (ADR-008) |
| AP-9 | Buy undifferentiated capabilities | Time to P0 is fixed (CON-07) | Auth0, Stripe, ClickHouse Cloud, managed AWS services; self-host only where cost or fit demands (EMQX, Temporal, OpenFGA) |
| AP-10 | Cost is a design input | $1.10 per vehicle per month is a hard target (G-07, CON-12) | Tiered storage, per-signal cost reviews, right-sized cells |
| AP-11 | Deliver continuously and reversibly | Zero-downtime deploys are a requirement (QAS-11) | GitOps, canary releases, feature flags (ADR-018) |
| AP-12 | Prefer boring, observable and testable | The on-call rota is 24×7 | OpenTelemetry everywhere, runbooks for every paging alert (NFR-OBS-001, NFR-MAINT-004) |

The principles are in tension at times. AP-9 (buy) conflicts with AP-10 (cost) for per-message services, which is why ADR-014 selects self-hosted EMQX over AWS IoT Core for device-direct MQTT. AP-1 (cells) conflicts with AP-9 and with the economics of small tenants, which is why the marketplace and identity are global (ADR-016). Section 3.4 returns to these tensions.

## 2. Architecture Drivers and Constraints

### 2.1 Key Drivers (DRV-01 – DRV-14)

Architecture drivers are the requirements and business facts that have the largest influence on structure. They were selected by asking which requirements, if changed by a factor of two, would force a different architecture. Each driver is traced to its source and to the section that answers it.

| ID | Driver | Source | Answered in |
| --- | --- | --- | --- |
| DRV-01 | Replace Classic with one multi-tenant platform at or below $1.10 per vehicle per month | G-01, G-07, NFR-SCAL-001 | 5, 6, 21 |
| DRV-02 | Telematics throughput of 25,000 msg/s sustained and 50,000 msg/s for 15 minutes | NFR-SCAL-002 | 10 |
| DRV-03 | Critical fault to work order in p95 ≤ 90 s | G-05, NFR-PERF-007 | 10.11, 9.10 |
| DRV-04 | Offline-first technician app with a 72-hour offline window | NFR-MOB-001, FR-MOB-007 | 9.15, ADR-012 |
| DRV-05 | Regulatory record integrity and retention | NFR-CMP-001–005, NFR-RET-001–009 | 8.8, 16.2, ADR-019 |
| DRV-06 | Strong tenant isolation | NFR-TEN-001–005 | 6, 8.3, 15 |
| DRV-07 | Availability up to 99.95% for Enterprise | NFR-AVL-001, NFR-AVL-002 | 20, ADR-001 |
| DRV-08 | Recoverability (RPO 15 minutes, RTO 4 hours) | NFR-DR-001, NFR-DR-002 | 20, ADR-017 |
| DRV-09 | SOC 2 Type II report by 2027-11-15 | NFR-SEC-009 | 16.1, 16.6 |
| DRV-10 | Canadian data residency from P3 | NFR-PRIV-005, FR-TEN-014 | 16.5, ADR-020 |
| DRV-11 | Eight squads delivering in parallel on a fixed phase plan | PRD section 17 | 9, 18, ADR-008 |
| DRV-12 | Integration breadth: 5 telematics vendors, 3 ERPs, 2 fuel cards, 2 OEMs, 1 parts supplier | FR-TEL, FR-INT | 10.3, 12 |
| DRV-13 | Operational analytics freshness ≤ 5 minutes | NFR-PERF-012 | 8.5, 9.19 |
| DRV-14 | A marketplace that spans tenants without leaking tenant data | FR-MKT-022, NFR-TEN-005 | 6.4, ADR-016 |

**DRV-01 (cost and consolidation).** The Platform must host 280,000 powered vehicles and 150,000 non-powered assets for at most $1.10 per powered vehicle per month, against $2.85 for Classic. That is a 61% cost reduction while adding telematics, streaming and analytics that Classic never carried. The driver rules out a deployment per tenant (a floor of fixed cost per customer) and pushes toward shared compute, shared databases inside cells, and tiered storage for telemetry. It is the reason ClickHouse Cloud, S3 and Iceberg hold the high-volume data rather than Aurora.

**DRV-02 and DRV-03 (telematics).** Average telematics volume is modest (about 1,500 msg/s at GA) but the design must absorb a weekday-morning peak of 3.5 times average, then survive a 15-minute backlog replay at 50,000 msg/s after a vendor outage, while still turning a critical fault into a work order in 90 seconds at p95. These two drivers justify a dedicated regional pipeline of Go services over Amazon MSK with 96-partition topics, kept separate from the domain services (section 10).

**DRV-04 (offline-first).** Technicians such as persona P-02 work in bays with no Wi-Fi and weak LTE. The mobile app must work for 72 hours without connectivity, hold up to 2,000 work orders and 20,000 parts records locally, and sync 500 queued changes in 30 seconds on LTE. This forces a local database on the device, a sync protocol with defined conflict rules and append-only labor and parts entries.

**DRV-05 and DRV-06 (records and isolation).** The DOT retention rules in 49 CFR 396 set retention floors; the product commitments set longer ones (7 years for work orders, 3 years for DVIRs). Tenants are commercial competitors in some segments and public bodies in others; a cross-tenant read is a company-ending event. Both drivers lead to defense in depth: cells, Row-Level Security, per-tenant keys, immutable storage.

**DRV-07 and DRV-08 (availability and recovery).** The Enterprise plan promises 99.95% monthly availability with service credits, and the platform-wide objective is 99.9%. The recovery targets for loss of a full region are RPO 15 minutes and RTO 4 hours. Cells, three availability zones per cell and a warm standby in us-west-2 are the structure that answers them.

**DRV-09 and DRV-10 (assurance and residency).** The SOC 2 Type II observation window runs 2027-04-01 to 2027-09-30 with the report due 2027-11-15, so controls must exist and produce evidence from the first week of Phase 1. Canadian tenants arrive in Phase 3 with data resident in ca-central-1; the design must not need a second control plane to achieve that (ADR-020).

**DRV-11 (parallel delivery).** Eight squads own 21 services between them. Independent deployability, contract-first events and a single set of platform standards are therefore architecture requirements, not engineering preferences.

**DRV-12 (integration breadth).** Five telematics vendors with four transport styles, three accounting systems, two fuel card providers, two OEM warranty systems and one parts supplier require a connector framework rather than point integrations, and require the telematics adapters to hide vendor protocols from everything downstream of `tw.telematics.raw.v1`.

**DRV-13 and DRV-14 (analytics and marketplace).** Dashboards must be no more than 5 minutes stale. The marketplace connects fleets to outside shops that serve many tenants; it must show a vendor enough to quote a repair and never expose another tenant's data. That requires the marketplace to live in the control plane with referenced, not copied, tenant data.

### 2.2 Constraints (CON-01 – CON-12)

Constraints are fixed facts. They are not negotiable inside this architecture and each one closes off options that would otherwise be reasonable.

| ID | Constraint | Effect on the design |
| --- | --- | --- |
| CON-01 | AWS only; enterprise agreement with $2.4M per year committed spend from 2027 | No multi-cloud abstractions; prefer AWS-managed services to burn the commitment productively; ClickHouse Cloud is purchased through the AWS Marketplace to count toward it |
| CON-02 | Coexist with Classic until 2028-06-30; Classic stays in the Ashburn colocation facility | Migration-service reaches into Ashburn over a site-to-site VPN; no Classic workloads move to AWS |
| CON-03 | Languages limited to Kotlin, Go and TypeScript (58 engineers) | Rules out Python or Java-only services for core paths; data jobs use SQL and Kotlin |
| CON-04 | No PCI scope; card data only in Stripe | Card entry uses Stripe-hosted elements; no card data touches Tidewater systems or logs |
| CON-05 | Telematics protocols are fixed by vendors | Adapters conform to MQTT 3.1.1, webhook JSON, REST pull and RBP v3; the Platform cannot ask vendors to change |
| CON-06 | US tenant data in US regions; Canadian tenant data in ca-central-1 from P3 | Region is a property of the cell; cross-region replication of tenant data is limited to DR in us-west-2 for US tenants |
| CON-07 | P0 date 2027-01-11 fixed by design partner contracts | Scope for P0 is protected; anything not needed by five design partners moves to P1 or later |
| CON-08 | Mobile app runs on iOS 16+ and Android 11+, including rugged devices | React Native 0.76 with a 6 GB RAM reference device for performance budgets |
| CON-09 | Auth0 contract runs through 2029 | Identity provider is fixed for the planning horizon; the architecture isolates Auth0 behind identity-service |
| CON-10 | No AGPL-licensed code in the distributed mobile app | License scanning in CI for the mobile bundle; WatermelonDB, React Native and Expo modules are permissive |
| CON-11 | Retention minimums of 49 CFR 396 | DVIRs at least 3 months, annual inspections at least 14 months, maintenance records at least 1 year and 6 months after disposal; the Platform retains longer |
| CON-12 | Infrastructure run-rate at full scale ≤ $310,000 per month (280,000 vehicles × $1.10) | The budget ceiling for sizing in section 21; 280,000 × $1.10 is $308,000 and the ceiling is rounded to $310,000 |

Three constraints deserve comment. CON-02 is the main reason that migration-service is a regional service with its own Aurora cluster and S3 staging: it is the only component that holds credentials into the Ashburn network, and keeping it separate bounds the blast radius of that connection. CON-05 is why the telematics ingest layer is a set of adapters rather than a gateway with a single schema; vendors cannot be made to speak a Tidewater dialect. CON-09 means that the Auth0 contract is not an input to future make-or-buy reviews until 2029, which is why ADR-011 is recorded as Accepted with Cognito and Keycloak rejected.

### 2.3 Assumptions

The following assumptions underlie the design. Each has an owner who revisits it at every quarterly architecture review, and each maps to a PRD assumption or to an open architecture issue in Appendix E where it could invalidate a decision.

| # | Assumption | Owner | If wrong |
| --- | --- | --- | --- |
| A-1 | Tenant size mix follows the 2028 plan: 46% S, 33% M, 16% L, 5% XL by tenant count; median tenant 210 powered vehicles | Priya Ramanathan | Cell capacity of 150 tenants or 60,000 vehicles would bind sooner; more cells earlier |
| A-2 | 70% of powered vehicles are telematics-connected by 2028-12-31 (196,000); about 60,000 at GA | Owen Tradd | Ingest sizing scales roughly linearly; a lower share reduces cost |
| A-3 | The vendor mix is Keelson 40%, Brightwater 30%, Gannet 15%, Ridgeback 10%, Northline OEM Connect 5% of the connected base | Farah Qureshi | Ridgeback's 5,200 records per vehicle per day is the cost-sensitive outlier |
| A-4 | Average normalized message size is 600 bytes | Lena Hartmann | Storage and ClickHouse cost scale with it |
| A-5 | Non-powered assets average 0.55 per powered vehicle across tenants (1.7 for trucking tenants) | Priya Ramanathan | Asset-count limits (12,000 per tenant) may need revisiting for trucking XL tenants |
| A-6 | Vendors retry failed deliveries and replay from their buffers; Keelson devices buffer 72 hours | Lena Hartmann | The raw telematics RPO of 1 hour is unachievable without vendor replay |
| A-7 | One work order lifecycle averages about 9 work orders per powered vehicle per year; 2.5M per year at 280,000 vehicles | Elena Vasquez-Moore | Write volume on workorder-service scales with it |
| A-8 | No tenant exceeds 12,000 assets, 60 locations or 2,500 user accounts (hard limits) | Kenji Arakawa | Dedicated cells are the escape valve (ADR-002, P3) |
| A-9 | Design partners accept a single AWS region plus warm standby; none requires active-active | Isaac Boateng | ADR-017 would be revisited |
| A-10 | Auth0, Stripe, ClickHouse Cloud and the telematics vendors meet their published availability | Kenji Arakawa | Third-party failure handling in section 12.9 carries the load |
| A-11 | The 58-engineer organization stays within three languages through 2028 | Marcus Lindqvist | CON-03 and ADR-008 would be reopened |
| A-12 | Canadian demand is limited to tens of tenants at launch and fits in one cell (`cac1-c01`) | Priya Ramanathan | A second Canadian cell is the same procedure as a US cell |

### 2.4 Scale Model

The scale model turns the PRD's targets into the design quantities that sizing uses. It is deliberately simple so that every squad can reproduce it.

**Tenants and vehicles.** The Platform plans for 260 tenants and 120,000 powered vehicles by 2027-12-31 and 600 tenants and 280,000 powered vehicles by 2028-12-31, with about 150,000 non-powered assets. Four size bands shape the mix: S (50–149 vehicles, average 100), M (150–499, average 300), L (500–1,999, average 1,000) and XL (2,000–5,000, average 3,200). By 2028 the S band is 46% of tenants but 10% of vehicles; XL is 5% of tenants (about 30 tenants) but 34% of vehicles (about 95,000). A small number of XL tenants therefore drive most capacity decisions. Hard per-tenant limits are 12,000 assets (powered plus non-powered), 60 locations and 2,500 user accounts, drivers included.

**Cells.** A cell holds at most 150 tenants or 60,000 powered vehicles, whichever is reached first. At GA there are three cells in us-east-2 (`use2-c01`, `use2-c02`, `use2-c03`), a total capacity of 450 tenants or 180,000 vehicles. At 600 tenants and 280,000 vehicles the vehicle limit binds before the tenant limit (280,000 / 60,000 is 4.7), so the 2028 plan needs at least five cells in total, and `cac1-c01` in ca-central-1 serves Canadian tenants from Phase 3. Placement stops filling a cell at 80% of either limit to leave headroom for tenant growth; new cells are provisioned ahead of need (QAS-17).

**Telematics volume.** The weighted average across the five vendors is about 2,180 records per connected vehicle per day. Using 60,000 connected vehicles at GA that is about 130.8M records per day, or about 1,500 messages per second on average. At 196,000 connected vehicles (70% of 280,000) it is about 427M records per day, or about 4,950 messages per second on average. The weekday-morning peak factor is 3.5, giving about 17,300 messages per second at full scale. The design capacity is 25,000 messages per second sustained and 50,000 messages per second for 15 minutes during backlog replay after a vendor outage; the 25,000 figure leaves 44% headroom over the full-scale peak. Average normalized message size is 600 bytes, so the full-scale average is about 3 MB/s of normalized signal and peak about 10 MB/s. Faults arrive at about 0.4 records per connected vehicle per day before deduplication and about 0.06 fault events per vehicle per day after.

| Vendor | Share of connected base (2028) | Records per vehicle per day | Approximate vehicles (2028) | Share of messages |
| --- | --- | --- | --- | --- |
| Keelson Telematics | 40% | about 2,800 | 78,400 | about 51% |
| Brightwater Fleet Devices | 30% | about 1,400 | 58,800 | about 19% |
| Gannet Mobility | 15% | about 700 | 29,400 | about 5% |
| Ridgeback Systems | 10% | about 5,200 | 19,600 | about 24% |
| Northline OEM Connect | 5% | about 350 | 9,800 | about 1% |

Keelson and Ridgeback together produce about three quarters of all messages from about half of the connected vehicles, which is why the capacity model and the cost reviews focus on them (section 10.2).

**Transactional volume.** At about 9 work orders per powered vehicle per year, 280,000 vehicles generate 2.5M work orders per year, or about 6,850 per calendar day, spread over weekdays and shop hours. DVIRs run at about 1.6 per CDL vehicle per operating day, which is 95M per year at full scale. These volumes are small for PostgreSQL individually; the DVIR count is the largest transactional table, at roughly 260,000 per day platform-wide, and drives the partitioning and retention design of the compliance schema (section 8.2).

**Concurrency.** At full scale the design supports 5,000 concurrent web users and 25,000 concurrent mobile sessions. Spread over five US cells that is an average of 1,000 web users and 5,000 mobile sessions per cell, with the largest XL cells at two to three times average.

**Devices and connections.** About 24,000 Keelson devices connect directly to the EMQX broker at GA (40% of 60,000 connected vehicles) and about 78,400 at full scale. This is the figure that sizes the EMQX cluster and the MQTT session state.

**Cost.** The ceiling in CON-12 is $310,000 per month at full scale. Spread over 280,000 powered vehicles that is $1.10 per vehicle per month, or $13.20 per vehicle per year against an average realized revenue of about $16.70 per vehicle per month. The 78% gross margin target in G-07 follows from hosting being about 6.6% of revenue before support and third-party costs.

## 3. Quality Attributes

### 3.1 Quality Attribute Summary

The Platform is judged on nine quality attributes. The table gives the headline target for each, the NFR categories that define it, and the quality attribute scenarios (section 3.3) that test it. Targets are those in the PRD (NFR register, section 14 of the PRD) unless the row says otherwise.

| Attribute | Target | PRD source | Tested by |
| --- | --- | --- | --- |
| Performance | API reads p95 ≤ 300 ms and p99 ≤ 800 ms; writes p95 ≤ 500 ms and p99 ≤ 1,200 ms; web LCP ≤ 2.5 s and INP ≤ 200 ms at p75; telematics signal visible p95 ≤ 60 s for push vendors and ≤ 180 s for Gannet; critical fault to work order p95 ≤ 90 s; PM due recalculated ≤ 5 min after a meter reading | NFR-PERF-001 to NFR-PERF-012 | QAS-01, QAS-03, QAS-04, QAS-14, QAS-18 |
| Scalability | 600 tenants; 280,000 powered and 150,000 non-powered assets; 25,000 msg/s sustained and 50,000 msg/s for 15 min; 5,000 web and 25,000 mobile concurrent users; cells of 150 tenants or 60,000 vehicles | NFR-SCAL-001 to NFR-SCAL-006 | QAS-02, QAS-04, QAS-07, QAS-17 |
| Availability | 99.9% monthly platform-wide; plan SLAs 99.5% (Essentials), 99.9% (Professional), 99.95% (Enterprise); zero-downtime deployment; core workflows survive telematics or analytics loss; status page updated within 15 min of an incident | NFR-AVL-001 to NFR-AVL-006 | QAS-08, QAS-10, QAS-11 |
| Recoverability | RTO 1 hour and RPO 5 minutes after loss of the primary region; AZ loss recovers automatically in ≤ 5 minutes | NFR-DR-001 to NFR-DR-004 | QAS-08, QAS-09, QAS-10 |
| Security | TLS 1.2 minimum with 1.3 preferred and mTLS between services; AES-256 at rest with per-tenant attachment keys; MFA for Owner, Admin and Finance; SOC 2 Type I 2027-03-31 and Type II 2027-11-15; revocation of a compromised API key effective everywhere in ≤ 60 s | NFR-SEC-001 to NFR-SEC-012 | QAS-15, QAS-16, QAS-20 |
| Tenant isolation | Every query tenant-scoped with RLS enforced; per-tenant keys; cross-tenant tests in CI; per-tenant rate limits; marketplace visibility only as FR-MKT-022 allows | NFR-TEN-001 to NFR-TEN-005 | QAS-06, QAS-07, QAS-10 |
| Modifiability | Add a telematics vendor in ≤ 6 engineer-weeks with no change downstream of `tw.telematics.raw.v1`; incompatible event schema changes blocked in CI; API changes backward compatible with 12 months' deprecation notice | NFR-MAINT-001, NFR-MAINT-002 | QAS-12, QAS-13 |
| Operability | Every request traced end to end; per-tenant SLO dashboards; 24×7 on-call; a runbook for every paging alert; new cell serving within one business day | NFR-OBS-001 to NFR-OBS-004, NFR-MAINT-003, NFR-MAINT-004 | QAS-11, QAS-17 |
| Cost | Hosting at or below $1.10 per powered vehicle per month at full scale; run-rate at or below $310,000 per month | G-07, SM-13, CON-12 | QAS-19 |

The recoverability row sets the architecture's recovery objectives at an RTO of 1 hour and an RPO of 5 minutes for the loss of the primary region. These objectives are what the warm standby in us-west-2, Aurora Global Database replication and MirrorMaker 2 topic mirroring are sized to meet. A 99.9% monthly objective allows about 43.8 minutes of unavailability, so a regional loss that takes a full hour to recover would by itself exceed a month's error budget. That is why the game days (section 20.7) exercise the full failover twice a year and why cell and zone failures, which are far more frequent, are designed to recover without human action.

The attributes are not equally weighted. Tenant isolation and compliance record integrity are non-negotiable: a trade-off against either is a design defect. Performance and availability targets are firm but allow engineering judgment about mechanism. Cost is a hard ceiling that is monitored monthly (QAS-19) and drives design reviews when forecasts approach it.

### 3.2 Utility Tree

The utility tree organizes the quality attributes into concrete, assessable leaves. Each leaf is a scenario at the level of the QAS register. Figure 3.1 shows the tree; the leaves carry the QAS identifiers that section 3.3 defines.

**Figure 3.1 — Quality attribute utility tree**

```mermaid
mindmap
  root((Tidewater quality))
    Performance
      API latency QAS-04
      Telematics freshness QAS-01
      Fault to work order QAS-03
      Dashboard freshness QAS-18
      Audit pack speed QAS-14
    Scalability
      Backlog replay QAS-02
      Noisy tenant QAS-07
      New cell QAS-17
    Availability
      Zone loss QAS-08
      Cell failure QAS-10
      Zero downtime deploy QAS-11
    Recoverability
      Region loss QAS-09
      Offline reconnect QAS-05
    Security and isolation
      Cross tenant request QAS-06
      Tampered record QAS-15
      Tenant offboarding QAS-16
      Key compromise QAS-20
    Modifiability
      Add vendor QAS-12
      Schema change QAS-13
    Cost
      Monthly cost review QAS-19
```

Figure 3.1 groups the 20 scenarios under seven branches. Performance has five leaves because most user-visible promises are latency promises. Security and isolation has four, reflecting the fact that tenant isolation and record integrity are the properties the company cannot lose and keep. The Recoverability branch includes QAS-05 (the offline technician who reconnects) because, from the technician's side, a 72-hour disconnection and a regional outage are both recovery events: work done while disconnected must reappear intact. Cost has a single leaf because it is measured as one number, but QAS-19 influences the design of every high-volume path, especially telematics.

The tree is used in two ways. During design reviews, an architect proposing a change must name which leaves it affects and show that none gets worse without agreement. During planning, each leaf is a candidate for an automated test or a game day item; section 3.3 names the verification for each.

### 3.3 Quality Attribute Scenarios (QAS-01 – QAS-20)

Each scenario names a stimulus, the environment in which it happens, the system's response and a measure. The table is the single source for scenario text; later sections cite scenarios by ID.

| ID | Name | Stimulus and environment | Response measure | Verification |
| --- | --- | --- | --- | --- |
| QAS-01 | Weekday-morning telematics peak | 17,300 msg/s across all vendors at full scale, 3.5 times the average | Signal visible p95 ≤ 60 s for push vendors | Load test at 20,000 msg/s on the shared staging region; production SLO |
| QAS-02 | Backlog replay after vendor outage | A vendor resumes and replays at 50,000 msg/s for 15 minutes | No message loss; consumer lag back under 60 s within 30 minutes | Quarterly replay test; Karpenter scale-out measured |
| QAS-03 | Critical fault arrives | An engine-derate fault is reported by a Keelson device | Work order created p95 ≤ 90 s | Synthetic fault injected every minute in production |
| QAS-04 | 5,000 concurrent web users | Mixed read and write traffic across the platform | API reads p95 ≤ 300 ms; writes p95 ≤ 500 ms | Pre-release load test; production SLO |
| QAS-05 | Technician offline 72 hours | Technician reconnects with 500 queued changes | Sync ≤ 30 s on LTE; zero lost labor or parts entries | Device lab test on the reference rugged Android device |
| QAS-06 | Cross-tenant request | A user requests another tenant's record by ID | 404 returned; audit event written; security alert raised | Isolation tests in CI; quarterly penetration exercise |
| QAS-07 | One tenant floods the API | A single tenant sends traffic well above its plan limit | Throttled at its plan limit; other tenants' p95 within 10% of baseline | Chaos test in staging; Kong rate-limit metrics |
| QAS-08 | Loss of one availability zone | One AZ in a cell becomes unavailable | No data loss; automated recovery ≤ 5 minutes | Game day; AZ evacuation drill |
| QAS-09 | Region loss | The primary region (us-east-2) becomes unavailable | Service restored in us-west-2 within RTO 1 hour with data loss within RPO 5 minutes | Full regional failover game day, twice a year |
| QAS-10 | Failure of one cell | A cell's database or cluster fails | Only that cell's tenants affected; control plane and other cells unaffected | Cell-level restore exercise, quarterly |
| QAS-11 | Deploying a service | A new version is released during business hours | Zero downtime; canary auto-rollback within 10 minutes on SLO breach | Every production rollout; Argo Rollouts analysis |
| QAS-12 | Adding a telematics vendor | A sixth vendor is contracted | New adapter in ≤ 6 engineer-weeks with no change downstream of `tw.telematics.raw.v1` | Architecture review of each new adapter |
| QAS-13 | Changing an event schema | A developer makes an incompatible Avro change | Incompatible change blocked in CI | Apicurio compatibility check in the pipeline |
| QAS-14 | Audit pack generation | Audit pack for 500 assets and 12 months | ≤ 10 minutes | Load test and production SLO |
| QAS-15 | Altered compliance record | A compliance record is altered outside the application | Detected by hash-chain verification within 24 hours | Daily verification job; injected tamper in game day |
| QAS-16 | Tenant offboarding | A tenant's 90-day export window ends | Purge verified within 30 days of export window end | Purge verification report per offboarded tenant |
| QAS-17 | New cell needed | Placement headroom falls below threshold | Provisioned and serving in ≤ 1 business day | Terraform and Argo CD timing from the last two builds |
| QAS-18 | Work order closed | A supervisor closes a work order | Visible in operational dashboards ≤ 5 minutes | Freshness metric on analytics marts |
| QAS-19 | Monthly cost review | The AWS cost and usage report is reviewed | Hosting cost ≤ $1.10 per powered vehicle | Monthly FinOps review (SM-13) |
| QAS-20 | API key compromised | A tenant admin revokes a key | Revocation effective everywhere ≤ 60 s | Revocation test across cells in CI |

Several scenarios deserve expansion because they shape the structure.

**QAS-01 to QAS-03 (telematics).** The latency budget for a critical fault is divided across hops: device or vendor to ingest, ingest to raw topic, normalizer, fault observation, fault-service rule evaluation, work order creation. Section 10.11 gives the per-hop budget summing to under 90 seconds at p95. QAS-02 is the sizing test for the entire pipeline: a vendor that has been down for an hour sends the whole backlog as fast as its API allows, and the pipeline must stay up, not lose a message, and drain. This is the reason ingest autoscaling is driven by consumer lag as well as CPU.

**QAS-05 (offline).** The scenario is stated for the full 72-hour window with 500 queued changes. The measure of zero lost labor or parts entries is achieved by making those entries append-only: they never conflict, so there is nothing for sync to discard (ADR-012). Status transitions are server-authoritative; free-text and coded fields use field-level last-writer-wins.

**QAS-06 and QAS-07 (isolation).** The 404 in QAS-06 is deliberate. Returning 403 would confirm that the record exists; 404 reveals nothing. The audit event and the alert are what turn a probe into something the security team sees. QAS-07 is satisfied by per-tenant limits in Kong, per-tenant quotas inside services, and cell boundaries; a flood that exhausts a tenant's quota cannot degrade neighbors by more than 10% at p95.

**QAS-08 to QAS-10 (failure domains).** The three scenarios describe three nested failure domains: availability zone, cell and region. Each has a different recovery mechanism. AZ loss is handled by Kubernetes rescheduling and Aurora failover inside the cell. Cell failure is bounded by design: the cell's tenants are affected and nobody else. Region loss is handled by promoting the warm standby in us-west-2 (ADR-017).

**QAS-15 (tamper detection).** Compliance records and audit events are stored with a hash chain; a daily verification job recomputes the chain and raises an alert on any break, so alteration outside the application is detected within 24 hours (ADR-019).

### 3.4 Trade-offs and Tensions

Some quality attributes pull against each other. These are the trade-offs the architecture makes on purpose, with the reasoning, so that a future change can reverse one knowingly.

**Isolation versus cost.** The strongest isolation is a database per tenant; the lowest cost is a single shared database. The Platform uses a shared schema with RLS inside cells (ADR-002) and cells themselves (ADR-001). This gives a cost per vehicle compatible with $1.10 and bounds the blast radius, at the price of stricter engineering discipline: every table needs a policy, every connection must set `app.tenant_id` per transaction, and noisy-neighbor controls must be explicit. Very large Enterprise tenants can buy a dedicated cell (an add-on of $6,000 per month with a minimum of 2,000 vehicles, from Phase 3).

**Freshness versus cost in analytics.** A 5-minute dashboard freshness target (NFR-PERF-012) could be met by querying the transactional database. That would couple reporting load to the shop floor. Instead operational marts are fed by change data capture into ClickHouse (section 8.7), which adds a pipeline to operate and a few minutes of lag but protects the transactional path; financial reports run nightly and finish by 02:00 tenant local time.

**Latency versus durability in telematics.** The pipeline lands each vendor delivery in the raw topic before acknowledging it, and writes the raw stream to S3 for replay. That adds tens of milliseconds to the acceptance path in exchange for the ability to replay without asking vendors. Ingest acceptance of 99.9% of vendor deliveries is the measure that matters; vendors retry, so brief outages lose nothing (NFR-AVL-004).

**Offline autonomy versus server authority.** The mobile app can create and change data while disconnected, which means the server cannot be the only judge of order. The conflict policy gives the server authority over status transitions, since work order lifecycle has legal and cost meaning, and makes labor and parts append-only so technicians never lose time they logged. Field-level last-writer-wins on free text is a compromise that can overwrite a colleague's edit; it was accepted because the alternative, manual conflict resolution in a bay with gloves on, would cost more.

**Global services versus cell isolation.** Identity, billing, the tenant registry and the marketplace are global because users, payments and vendors cross cells. A global service is a shared failure point. The control plane is therefore kept small, placed in its own cluster with its own databases, deployed with the same canary discipline, and designed so that cells keep serving already-authenticated traffic when the control plane is degraded (section 6.1).

**Self-hosting versus buying.** The Platform self-hosts EMQX, Temporal, OpenFGA and Apicurio where managed offerings are missing or uneconomic, and buys Auth0, Stripe and ClickHouse Cloud. Self-hosting adds operational load to a 58-engineer organization. The quantity that decided each case was cost at volume for EMQX (about 2,800 messages per Keelson vehicle per day makes per-message pricing prohibitive) and feature fit for the others.

**Language uniformity versus throughput.** Using Kotlin everywhere would simplify hiring and shared libraries. Go is used for ingest, normalizer, audit and authz because of lower per-message memory and CPU cost and predictable latency under backlog replay (ADR-008). CON-03 caps the languages at three, and that cap is itself a trade against engineers' preferences.

## 4. System Context

### 4.1 Users and Roles

The Platform has eight primary personas (P-01 to P-08), described in the PRD, who act through twelve built-in roles. Roles are composed from permissions held in OpenFGA and scoped to the whole tenant, to one or more locations, or to one or more asset groups (ADR-010). Professional tenants can define up to 10 custom roles and Enterprise tenants unlimited.

| Persona | Typical role | Primary client | Main interactions with the system |
| --- | --- | --- | --- |
| P-01 Ray Delgado, Fleet Maintenance Manager | Fleet Manager | Web app, mobile | Triage faults, plan PMs, approve high-value POs, review cost |
| P-02 Keisha Barnwell, Lead Diesel Technician | Technician | Mobile app (offline) | Work assigned jobs, log labor and parts, attach photos, certify defects |
| P-03 Walter Pruitt, Parts and Inventory Coordinator | Parts Clerk | Web app, mobile | Stock, transfers, counts, purchase orders, receiving |
| P-04 Anita Sorensen, Director of Safety and Compliance | Compliance Officer | Web app | DVIR review, annual inspections, audit packs |
| P-05 Luis Ortega, CDL Driver | Driver | Mobile app | Pre-trip and post-trip DVIRs, defect status |
| P-06 Margaret Chen-Holloway, VP Fleet Operations | Fleet Manager, Finance Viewer | Web app | Cost per mile, lifecycle analysis, board reports |
| P-07 Derek Fontaine, Outside Shop Owner | Vendor User | Vendor portal | Quotes, work status, invoices, payouts (P3) |
| P-08 Sanjay Iyer, Fleet Systems Administrator | Tenant Admin | Web app, API, SCIM | SSO, provisioning, ERP export, API keys, audit log |

The twelve built-in roles are Tenant Owner, Tenant Admin, Fleet Manager, Shop Supervisor, Technician, Parts Clerk, Purchasing Approver, Compliance Officer, Driver, Finance Viewer, Read-Only Auditor and Vendor User. Tidewater staff are not tenant roles: support access is granted only with customer consent, time-boxed and audited (FR-TEN-013, section 14.7).

Architecturally the roles fall into three populations with different needs. Office users (managers, clerks, compliance officers, administrators) use the web app and need rich queries and low-latency reads. Field users (technicians and drivers) use the mobile app, are unlimited under every plan, and generate most of the write volume with intermittent connectivity. External users (vendors) belong to no tenant, use a separate portal and see only service requests, quotes and invoices addressed to them. The container view in section 5 follows the same split.

### 4.2 External Systems

Twenty-one external systems or system classes interact with the Platform. Each is integrated through a specific container so that its protocol and failure behavior are contained.

| External system | Role | Direction | Protocol | Integrated by | Phase |
| --- | --- | --- | --- | --- | --- |
| Keelson Telematics (KT-400) | Telematics device vendor | Inbound | MQTT 3.1.1 over TLS to EMQX | telematics-ingest | P0 |
| Brightwater Fleet Devices (BWX-9) | Telematics vendor | Inbound | HTTPS webhook push, batches of up to 500 | telematics-ingest | P0 |
| Gannet Mobility | Telematics vendor | Pull | REST, cursor-based, every 120 s | telematics-ingest | P1 |
| Ridgeback Systems (RB-ELD Pro) | Telematics vendor | Inbound | RBP v3 over TLS TCP | telematics-ingest | P3 |
| Northline OEM Connect | OEM-embedded telematics | Inbound | HTTPS webhook JSON | telematics-ingest | P3 |
| Ledgerline ERP | Accounting export | Outbound | REST, OAuth 2.0 | integration-hub | P1 |
| Bookwright Online | Accounting export | Outbound | OAuth REST | integration-hub | P1 |
| Quarry Financials | Accounting export | Outbound | SFTP CSV | integration-hub | P2 |
| FuelPath | Fuel card transactions | Inbound | Daily SFTP file | integration-hub | P2 |
| Meridian Fleet Card | Fuel card transactions | Pull | REST, every 4 hours | integration-hub | P2 |
| Northline Trucks warranty | OEM warranty | Both | Portal API: VIN lookup (P2), claims (P3) | integration-hub | P2, P3 |
| Corvane Engines | OEM warranty | Both | Claim API | integration-hub | P3 |
| Axlewright Parts Supply | Parts punchout | Both | cXML punchout | integration-hub | P3 |
| Stripe | Billing and, from P3, Connect payouts | Both | REST and webhooks | billing-service, marketplace-service | P1, P3 |
| Auth0 | Identity provider | Both | OIDC, Management API | identity-service | P0 |
| Customer identity providers | SSO federation | Inbound | SAML 2.0, OIDC, SCIM 2.0 | Auth0, identity-service | P1, P2 |
| Amazon SES | Email | Outbound | SMTP and API | notification-service | P0 |
| Twilio | SMS | Outbound | REST | notification-service | P1 |
| FCM and APNs | Mobile push | Outbound | HTTPS | notification-service | P1 |
| VIN decoding service | Make, model and year from a VIN | Outbound | REST | asset-service | P0 |
| Classic (Ashburn) | Source of migration data | Pull | Read-only SQL over site-to-site VPN | migration-service | P1 |

The three transport styles for telematics (device-direct MQTT, vendor-cloud webhook and polling) and the proprietary TCP protocol are the reason ingest is regional and adapter-based (CON-05). Everything inbound from vendors is authenticated at the adapter: client certificates for Keelson, HMAC signatures for Brightwater, API credentials per tenant for Gannet, mutual TLS for Ridgeback.

### 4.3 Context Diagram Walkthrough

**Figure 4.1 — System context: Tidewater with personas and external systems**

```mermaid
flowchart LR
  subgraph People["People"]
    P01["P-01 Ray<br/>Fleet Maintenance Manager"]
    P02["P-02 Keisha<br/>Lead Technician"]
    P03["P-03 Walter<br/>Parts Coordinator"]
    P04["P-04 Anita<br/>Safety and Compliance"]
    P05["P-05 Luis<br/>CDL Driver"]
    P06["P-06 Margaret<br/>VP Fleet Operations"]
    P07["P-07 Derek<br/>Outside Shop Owner"]
    P08["P-08 Sanjay<br/>Fleet Systems Admin"]
  end
  TW["Tidewater Fleet Platform<br/>multi-tenant SaaS on AWS"]
  subgraph Telematics["Telematics vendors"]
    KEL["Keelson Telematics"]
    BRI["Brightwater Fleet Devices"]
    GAN["Gannet Mobility"]
    RID["Ridgeback Systems"]
    NOC["Northline OEM Connect"]
  end
  subgraph Finance["Accounting, fuel and parts"]
    LED["Ledgerline ERP"]
    BOO["Bookwright Online"]
    QUA["Quarry Financials"]
    FUP["FuelPath"]
    MER["Meridian Fleet Card"]
    AXL["Axlewright Parts Supply"]
  end
  subgraph Warranty["OEM warranty"]
    NTW["Northline Trucks warranty"]
    COR["Corvane Engines"]
  end
  subgraph Providers["Platform providers"]
    STR["Stripe"]
    AUT["Auth0"]
    IDP["Customer IdPs"]
    SES["Amazon SES"]
    TWI["Twilio"]
    PUSH["FCM and APNs"]
  end
  P01 --> TW
  P02 --> TW
  P03 --> TW
  P04 --> TW
  P05 --> TW
  P06 --> TW
  P07 --> TW
  P08 --> TW
  KEL -- "MQTT over TLS" --> TW
  BRI -- "webhook push" --> TW
  GAN -- "polled by Tidewater" --> TW
  RID -- "RBP v3 TCP" --> TW
  NOC -- "webhook push" --> TW
  TW -- "export" --> LED
  TW -- "export" --> BOO
  TW -- "SFTP export" --> QUA
  FUP -- "daily SFTP file" --> TW
  MER -- "REST pull" --> TW
  TW <-->|"cXML punchout"| AXL
  TW <-->|"lookup and claims"| NTW
  TW <-->|"claims"| COR
  TW <-->|"billing, payouts"| STR
  TW <-->|"login, tokens"| AUT
  IDP -- "SAML, OIDC, SCIM" --> AUT
  IDP -- "SCIM" --> TW
  TW --> SES
  TW --> TWI
  TW --> PUSH
```

Figure 4.1 places the Platform at the centre. On the left are the eight personas, who reach the system through the web app, the mobile app, the vendor portal and the public API, as section 5 details. Above and below the centre are the telematics vendors, which push, are polled or hold a device connection, and the accounting, fuel and parts partners, which the Platform either exports to or imports from through integration-hub. Warranty partners are two-way: a VIN coverage lookup from Phase 2, and automated claim submission with status polling from Phase 3. The platform providers on the right are conventional SaaS dependencies. Auth0 federates customer identity providers by SAML or OIDC and receives provisioning through SCIM, which the Platform serves itself so that the provisioning state lives next to the authorization tuples (ADR-011).

Three observations follow from the diagram. First, no external system calls into the Platform without a defined, authenticated adapter; the public API, outbound webhooks and the SCIM endpoint are the only general-purpose entry points and all sit behind Kong. Second, the majority of arrows are asynchronous, which supports the principle that the shop must keep working when any one dependency is down (AP-5); section 12.9 states the failure behavior for each. Third, the count of nineteen named external systems (Figure 4.1) plus the VIN decoder and Classic reflects DRV-12: five telematics vendors, three ERPs, two fuel cards, two OEMs and one parts supplier, together with the six platform providers.

## 5. Container View

The container view opens the Platform box of Figure 4.1. It shows the deployable units (the 21 services, the client applications, the edge components) and the data stores they own. Services are grouped by placement, which is the central structural idea of this architecture: **control plane** services run once per region in the global control-plane cluster; **cell** services run in every cell and hold only that cell's tenants; **regional** services run once per region and are shared by its cells.

**Figure 5.1 — Container view: clients, edge, services by placement, and data stores**

```mermaid
flowchart TB
  subgraph Clients["Client applications"]
    WEB["Web app<br/>React 18"]
    MOB["Mobile app<br/>React Native 0.76"]
    VND["Vendor portal<br/>vendors.tidewater.app"]
    API["Public API clients<br/>api.tidewater.app/v1"]
  end
  subgraph Edge["Edge and API layer"]
    CF["CloudFront and WAF"]
    KONG["Kong Gateway 3"]
    EMQX["EMQX 5 cluster<br/>Keelson MQTT"]
  end
  subgraph CP["Control plane placement"]
    TEN["tenant-service"]
    IDS["identity-service"]
    AZS["authz-service"]
    BIL["billing-service"]
    MKT["marketplace-service"]
  end
  subgraph CELL["Cell placement, one set per cell"]
    BFF["web-bff"]
    AST["asset-service"]
    WOS["workorder-service"]
    PMS["pm-service"]
    INV["inventory-service"]
    PUR["purchasing-service"]
    CMP["compliance-service"]
    MSY["mobile-sync-service"]
    FLT["fault-service"]
    NTF["notification-service"]
    INH["integration-hub"]
  end
  subgraph REG["Regional placement, shared by cells"]
    MIG["migration-service"]
    TIN["telematics-ingest"]
    TNM["telematics-normalizer"]
    ANL["analytics-service"]
    AUD["audit-service"]
  end
  subgraph DATA["Data stores and platform infrastructure"]
    AUR[("Aurora PostgreSQL<br/>control, authz, marketplace, migration, cell")]
    DDB[("DynamoDB<br/>tenant-routing")]
    MSK[["Amazon MSK"]]
    CHS[("ClickHouse Cloud")]
    OSR[("OpenSearch")]
    VAL[("ElastiCache Valkey")]
    S3[("Amazon S3")]
    TMP["Temporal"]
  end
  WEB --> CF
  MOB --> CF
  VND --> CF
  API --> CF
  CF --> KONG
  KONG --> BFF
  KONG --> MSY
  KONG --> MKT
  KONG --> IDS
  KONG -. "route lookup" .-> DDB
  BFF --> AST
  BFF --> WOS
  BFF --> INV
  BFF --> CMP
  WOS --> INV
  WOS --> PMS
  FLT --> WOS
  CELL --> AZS
  CELL --> MSK
  EMQX --> TIN
  TIN --> MSK
  MSK --> TNM
  TNM --> CHS
  MSK --> AUD
  MSK --> ANL
  CP --> AUR
  CELL --> AUR
  CELL --> OSR
  CELL --> VAL
  CELL --> S3
  REG --> S3
  MIG --> TMP
  INH --> TMP
  PMS --> TMP
```

Figure 5.1 shows the main paths. All client traffic enters through CloudFront and the AWS WAF and then Kong Gateway. Kong looks up the tenant's cell in the DynamoDB `tenant-routing` table and forwards to that cell's web-bff, mobile-sync-service or other cell entry points; control plane services such as identity-service and marketplace-service are reached directly. Device-direct MQTT from Keelson devices terminates on the EMQX cluster, which bridges into telematics-ingest. Telematics-ingest publishes to MSK, the normalizer consumes and writes ClickHouse, and the audit and analytics services consume domain topics from MSK.

The diagram intentionally draws group-level edges from the whole cell group (for example to authz-service, MSK, Aurora and OpenSearch) rather than one edge per service. In reality each cell service calls authz-service for checks, publishes through its own outbox, and owns its tables, as section 5.6 and Figure 5.2 set out. Service-to-service calls inside a cell are gRPC over Linkerd mTLS with deadlines on every call; events flow through MSK.

### 5.1 Client Applications

| Client | Technology | Users | Notes |
| --- | --- | --- | --- |
| Tenant web app | React 18, TypeScript 5.6, Vite, TanStack Query, Apollo Client; served at `{tenant-slug}.tidewater.app` | Office roles | Talks only to web-bff over GraphQL; targets LCP ≤ 2.5 s and INP ≤ 200 ms at p75; WCAG 2.2 AA |
| Mobile app | React Native 0.76, WatermelonDB (SQLite), Expo modules for camera and barcode | Technicians and drivers | One app with technician and driver modes; iOS 16+ and Android 11+; talks to mobile-sync-service and Kong REST endpoints; English and Spanish at P0 |
| Vendor portal | React, same design system; `vendors.tidewater.app` | Marketplace vendor users | Separate origin and session; talks to marketplace-service through Kong |
| Public API clients | Customer code against `api.tidewater.app/v1` | Integrators | REST, OpenAPI 3.1; OAuth 2.0 client credentials or scoped API keys |
| Status page | Hosted status service at `status.tidewater.app` | Everyone | Independent of the Platform's own infrastructure |

The decision to build one mobile app for both technicians and drivers (ADR-012) reflects that Luis (P-05) and Keisha (P-02) share devices and identity at some tenants, that the offline machinery is the same, and that two apps double store listings, releases and test matrices. The web app never calls domain services directly; GraphQL aggregation sits in web-bff (ADR-013) so that the browser needs one round trip per screen.

### 5.2 Edge and API Layer

The edge layer has five parts. **CloudFront with AWS WAF** terminates TLS for web and API hostnames, serves static assets, applies managed rule sets and blocks abusive sources. **Kong Gateway 3** on EKS authenticates requests (JWT, API key or OAuth client), derives the tenant from the host and token, enforces per-tenant and per-key rate limits (120, 600 or 1,200 requests per minute for the public API by plan), and routes by tenant to the cell. **EMQX 5** terminates device-direct MQTT from Keelson devices with client certificates. A **TCP edge** (Network Load Balancer plus telematics-ingest) terminates Ridgeback's RBP v3. The **webhook receivers** for Brightwater and Northline OEM Connect are HTTPS endpoints of telematics-ingest behind the same WAF.

Kong runs in two roles. The edge Kong deployment in the control-plane cluster handles routing to a cell and global endpoints (identity, marketplace, vendor portal, SCIM). Each cell has its own Kong ingress that applies tenant-level limits locally, so a flood in one cell exhausts only that cell's capacity (QAS-07). The public API styles and the gateway's plug-ins are detailed in section 11.

### 5.3 Control Plane Containers

| Service | Language | Responsibility | Data store |
| --- | --- | --- | --- |
| tenant-service | Kotlin | Tenant registry, cell assignment, locations, entitlements, provisioning and offboarding workflows | Aurora PostgreSQL `control`; DynamoDB global table `tenant-routing` |
| identity-service | Kotlin | Users, Auth0 integration, SAML and OIDC connections, SCIM 2.0 endpoint, API keys, sessions | Aurora `control`; Auth0 tenant |
| authz-service | Go (OpenFGA) | Roles, scopes, custom roles, check and list-objects APIs; read replicas in each cell | OpenFGA on Aurora PostgreSQL `authz` |
| billing-service | Kotlin | Plans, subscriptions, usage metering, Stripe Billing sync, dunning, entitlement checks | Aurora `control`; Stripe |
| marketplace-service | Kotlin | Vendor profiles, verification, service requests, quotes, ratings, Stripe Connect payouts (P3) | Aurora `marketplace`; OpenSearch `vendors` |

These five services hold data that crosses tenants (users and sessions across devices, a vendor serving many fleets) or must be resolved before a cell is known (routing). They are the part of the Platform that every cell depends on, so they are small, owned by the Platform squad (and Marketplace for marketplace-service), and deployed most carefully. Cells cache entitlement and authorization decisions so that already-authenticated traffic survives a control plane degradation.

### 5.4 Cell Containers

Eleven services run in every cell: asset-service, workorder-service, pm-service, inventory-service, purchasing-service, compliance-service, mobile-sync-service, fault-service, notification-service, integration-hub and web-bff. All are Kotlin and Spring Boot except web-bff, which is TypeScript on Node.js 20. Each owns its tables in the cell's Aurora PostgreSQL cluster, in separate schemas, and communicates over gRPC and events. Cell-level OpenSearch holds the `assets`, `workorders` and `parts` indexes; ElastiCache for Valkey holds notification state and web-bff response caches.

Keeping the transactional core in cells has three effects. The tenant's data lives in one place, which makes isolation and export simple. The cell is the unit of capacity and of failure (QAS-10). And the same release is deployed to every cell with canary progression, so a defective version reaches few tenants before analysis halts it (ADR-018).

### 5.5 Regional Shared Containers

| Service | Language | Why regional |
| --- | --- | --- |
| telematics-ingest | Go | Vendor connections and credentials are per vendor account, not per cell; traffic must be accepted before the cell is known |
| telematics-normalizer | Go | Decoding and device-to-asset lookup is stateless and the highest-volume path; it fans results out to cell topics |
| analytics-service | Kotlin plus SQL | Reads from ClickHouse, which is a regional service; marts are tenant-partitioned |
| audit-service | Go | Consumes all domain topics from every cell and writes one immutable log per region |
| migration-service | Kotlin | Holds the credentials and network path into the Ashburn facility; one workflow engine per region |

Regional services are multi-tenant by construction. They never hold a tenant's authoritative transactional data; they hold derived, replayable or append-only data, and they carry `tenant_id` and `cell_id` on every record. The regional layer also includes shared platform infrastructure: the Temporal cluster (one per region), Apicurio Registry, the telematics MSK cluster, EMQX and the observability stack.

### 5.6 Data Stores

Eight kinds of data store back the containers. Their selection, schemas and lifecycle are in section 8; the ownership rule is that **each store is owned by exactly one service, and other services reach the data through that service's API or its events**.

| Store | Technology | Placement | Principal use |
| --- | --- | --- | --- |
| Transactional | Aurora PostgreSQL 16 | One cluster per cell; separate clusters for `control`, `authz`, `marketplace` and `migration` | System of record for domain data, RLS |
| Routing | DynamoDB global table `tenant-routing` | Control plane, replicated to us-west-2 and ca-central-1 | Tenant slug and ID to cell |
| Event log | Amazon MSK (Kafka 3.7) with tiered storage | One per cell for domain events; one regional cluster for telematics | Events, outbox publishing via Debezium on MSK Connect |
| Telemetry and analytics | ClickHouse Cloud | One service per region | `signals`, fault history, marts, `audit` index |
| Search | Amazon OpenSearch Service 2.15 | Per cell; `vendors` in control plane | `assets`, `workorders`, `parts`, `vendors` |
| Cache | ElastiCache for Valkey 7.2 | Per cell and regional | Dedup keys (24-hour TTL), response cache, notification state |
| Object storage | Amazon S3 | Per region, per-tenant prefixes | Attachments, raw telematics landing, Iceberg archive, Object Lock compliance and audit data, staging |
| Workflow state | Temporal 1.25 on EKS | One cluster per region | PM generation, approvals, provisioning, migration, integration sync |

**Figure 5.2 — Data store ownership by service**

```mermaid
flowchart LR
  subgraph CPS["Control plane services"]
    TEN["tenant-service"]
    IDS["identity-service"]
    AZS["authz-service"]
    BIL["billing-service"]
    MKT["marketplace-service"]
  end
  subgraph CS["Cell services"]
    AST["asset-service"]
    WOS["workorder-service"]
    PMS["pm-service"]
    INV["inventory-service"]
    PUR["purchasing-service"]
    CMP["compliance-service"]
    MSY["mobile-sync-service"]
    FLT["fault-service"]
    NTF["notification-service"]
    INH["integration-hub"]
    BFF["web-bff"]
  end
  subgraph RS["Regional services"]
    MIG["migration-service"]
    TIN["telematics-ingest"]
    TNM["telematics-normalizer"]
    ANL["analytics-service"]
    AUD["audit-service"]
  end
  subgraph ST["Data stores"]
    CTL[("Aurora control")]
    RTE[("DynamoDB tenant-routing")]
    AZD[("Aurora authz")]
    MKD[("Aurora marketplace")]
    CLD[("Aurora cell cluster")]
    MGD[("Aurora migration")]
    OSS[("OpenSearch indexes")]
    VLK[("Valkey")]
    CLH[("ClickHouse")]
    S3C[("S3 compliance, Object Lock")]
    S3A[("S3 attachments and staging")]
    S3R[("S3 raw landing and Iceberg")]
    S3L[("S3 audit, Object Lock")]
    STR(("Stripe"))
    AU0(("Auth0"))
  end
  TEN --> CTL
  TEN --> RTE
  IDS --> CTL
  IDS --> AU0
  AZS --> AZD
  BIL --> CTL
  BIL --> STR
  MKT --> MKD
  MKT --> OSS
  AST --> CLD
  AST --> OSS
  WOS --> CLD
  WOS --> OSS
  PMS --> CLD
  INV --> CLD
  INV --> OSS
  PUR --> CLD
  CMP --> CLD
  CMP --> S3C
  MSY --> CLD
  MSY --> S3A
  FLT --> CLD
  FLT --> CLH
  NTF --> CLD
  NTF --> VLK
  INH --> CLD
  INH --> S3A
  BFF --> VLK
  MIG --> MGD
  MIG --> S3A
  TIN --> S3R
  TIN --> VLK
  TNM --> CLH
  TNM --> S3R
  ANL --> CLH
  ANL --> S3A
  AUD --> S3L
  AUD --> CLH
```

Figure 5.2 maps every service to the stores it owns. Three patterns are visible. The control plane services each own a Postgres database (or Stripe and Auth0 as systems of record for billing and login credentials), and tenant-service additionally owns the routing table. Cell services share one Aurora cluster per cell but never one another's tables; the single cluster is a cost decision, with schemas, roles and RLS policies providing the separation (section 8.3). Regional services own derived or append-only stores: ClickHouse, S3 with Iceberg, S3 with Object Lock.

Two services stand out. Fault-service writes both Aurora, for fault events that carry lifecycle state, and ClickHouse, for fault history that is analyzed in bulk. Compliance-service writes finished compliance documents to an S3 bucket with Object Lock, `tw-compliance-{region}`, in addition to its relational records, so that regulatory evidence has both queryable and immutable forms (ADR-019). Web-bff owns no durable data; its Valkey cache can be flushed without loss.

## 6. Control Plane and Cells

### 6.1 Why Cells

ADR-001 chooses cell-based multi-tenancy with a global control plane. A cell is an isolated deployment unit: its own EKS namespaces and node capacity, its own Aurora PostgreSQL cluster, its own MSK cluster for domain events, its own OpenSearch domain and Valkey cluster, and its own S3 prefixes. A cell hosts at most 150 tenants or 60,000 powered vehicles, whichever limit is reached first.

Two alternatives were rejected. A **single shared deployment** gives the lowest cost and the largest blast radius: one bad migration, one runaway query or one failed deploy affects 600 tenants. A **deployment per tenant**, closer to Classic, gives strong isolation but a cost floor per customer that cannot meet $1.10 per vehicle for S-band tenants of 50 to 149 vehicles (DRV-01), and it makes 600 deployments to upgrade. Cells sit between: failure and data are bounded by the cell, and cost is shared across up to 150 tenants.

Cells give five concrete benefits. **Blast radius**: a cell failure affects only its tenants (QAS-10). **Progressive delivery**: a release is applied to one cell first, then others, so a defective build reaches a minority of tenants. **Capacity management**: growth means adding a cell, a repeatable one-business-day operation (QAS-17), instead of resizing a shared system. **Residency**: a cell has one region, so Canadian tenants can live in `cac1-c01` (ADR-020). **Noisy-neighbor limits**: a tenant can only exhaust the resources of its own cell.

The cost of cells is operational. There are more clusters to patch, more dashboards, and a fleet-wide schema migration problem (section 18.5). Cross-cell concerns need a home, which is the control plane. And an operation that spans tenants, such as the marketplace, cannot be done inside one cell, which is the reason for ADR-016.

**Figure 6.1 — Control plane, regional shared services and cells**

```mermaid
flowchart TB
  subgraph REGION["us-east-2 (Ohio)"]
    subgraph CPL["Global control plane cluster"]
      TEN["tenant-service"]
      IDS["identity-service"]
      AZS["authz-service"]
      BIL["billing-service"]
      MKT["marketplace-service"]
      RT[("DynamoDB tenant-routing")]
    end
    subgraph RSH["Regional shared services"]
      TIN["telematics-ingest"]
      TNM["telematics-normalizer"]
      ANL["analytics-service"]
      AUD["audit-service"]
      MIG["migration-service"]
      TMP["Temporal and Apicurio"]
    end
    subgraph C1["Cell use2-c01"]
      C1S["11 cell services<br/>Aurora, MSK, OpenSearch, Valkey"]
    end
    subgraph C2["Cell use2-c02"]
      C2S["11 cell services<br/>Aurora, MSK, OpenSearch, Valkey"]
    end
    subgraph C3["Cell use2-c03"]
      C3S["11 cell services<br/>Aurora, MSK, OpenSearch, Valkey"]
    end
  end
  subgraph CAN["ca-central-1 (Phase 3)"]
    CAC["Cell cac1-c01<br/>11 cell services plus in-region routing and billing metadata"]
  end
  TEN --> RT
  RT -- "tenant to cell" --> C1
  RT -- "tenant to cell" --> C2
  RT -- "tenant to cell" --> C3
  RT -. "Canadian tenants" .-> CAC
  AZS -- "read replicas" --> C1
  AZS -- "read replicas" --> C2
  AZS -- "read replicas" --> C3
  C1 -- "events" --> RSH
  C2 -- "events" --> RSH
  C3 -- "events" --> RSH
  TNM -- "signals fan-out" --> C1
  TNM -- "signals fan-out" --> C2
  TNM -- "signals fan-out" --> C3
  TNM -. "signals fan-out" .-> CAC
  MKT -. "references only" .-> C1
  style CAN stroke-dasharray: 5 5
  style CAC stroke-dasharray: 5 5
```

Figure 6.1 shows the structure in us-east-2 and the planned Canadian cell. The control plane cluster holds the five global services and the routing table. Regional shared services sit beside the cells and receive their events. Three cells exist at GA; `cac1-c01` in ca-central-1 is drawn dashed because it arrives in Phase 3 and ADR-020 is still Proposed. The marketplace is drawn with a dotted reference to the cells: it holds references to tenant records (asset identifiers, vehicle descriptors the fleet chooses to share) and never a copy of the tenant's operational data. The warm standby in us-west-2 mirrors this structure at reduced scale and is described in section 20.

### 6.2 Tenant Routing

Every request is routed to the cell that holds the tenant. The mapping is held in the DynamoDB global table `tenant-routing`, owned by tenant-service, keyed by tenant slug (the host name) and by tenant ID (the JWT claim), with attributes `tenant_id`, `cell_id`, `region` and `status`. DynamoDB was chosen for the routing table because the lookup is on the critical path of every request and must be available when the control plane's Aurora cluster is not: single-digit-millisecond reads, multi-AZ by default and global replication to the standby region.

Kong caches routing entries in memory for 60 seconds, with invalidation on `tw.tenant.status-changed.v1` events. Cache entries for suspended or offboarding tenants are never served stale beyond 60 seconds, and a tenant move (FR-TEN-012) updates the entry as the last step of the move workflow, so traffic switches cleanly. The JWT carries `tenant_id` and `cell_id`; the lookup by host is used for the browser's first request, and the claim is used afterward and checked against the table for consistency.

**Figure 6.2 — Request routing from browser to service**

```mermaid
sequenceDiagram
  autonumber
  participant B as Browser
  participant K as Kong edge
  participant R as DynamoDB tenant-routing
  participant CK as Cell Kong ingress
  participant BF as web-bff in cell
  participant S as workorder-service
  B->>K: POST /graphql, Host cardinal.tidewater.app, JWT
  K->>K: Verify JWT signature and expiry
  K->>R: GetItem(slug = cardinal) unless cached 60 s
  R-->>K: tenant_id tnt_..., cell_id use2-c01, status active
  K->>CK: Forward with x-tenant-id and x-cell-id headers
  CK->>CK: Apply per-tenant rate limit
  CK->>BF: Route to web-bff
  BF->>S: gRPC WorkOrderService.ListWorkOrders with deadline
  S->>S: BEGIN, SET LOCAL app.tenant_id, SELECT under RLS
  S-->>BF: Work orders
  BF-->>B: GraphQL response
```

Figure 6.2 traces a browser request for the Cardinal Freight Lines tenant. Kong verifies the Auth0-issued JWT, resolves the slug `cardinal` through the routing table (or its 60-second cache), and forwards the request with tenant and cell headers to the cell's ingress. The cell ingress applies the tenant's rate limit before the request touches a service. Web-bff aggregates calls to cell services over gRPC, each with a deadline. The domain service starts a transaction, sets `app.tenant_id` with `SET LOCAL`, and the PostgreSQL RLS policy filters rows (ADR-002). If the tenant is not found or its status is `suspended`, Kong returns a 404 or a 403 with a problem document without reaching the cell.

If the routing table is unreachable, Kong continues to serve from cache for tenants it has already seen; new sessions for uncached tenants fail until the table recovers. This degrades gracefully, since the table is replicated and rarely changes.

### 6.3 Cell Sizing and Placement

Cell capacity is 150 tenants or 60,000 powered vehicles, whichever comes first, with placement closing at 80% of either limit (120 tenants or 48,000 vehicles). The thresholds exist because a tenant grows after placement: a tenant that adds 30% more vehicles must have room in its cell, and the Platform does not move tenants to make room except by explicit decision.

At GA the Platform runs three US cells, `use2-c01`, `use2-c02` and `use2-c03`. Each cell at GA has an EKS general pool of m7g.2xlarge nodes (12 to 40), an Aurora cluster with a db.r7g.4xlarge writer and two readers, three MSK brokers (kafka.m7g.xlarge), and three OpenSearch data nodes (r7g.large.search). Section 17.5 gives the full anatomy.

Placement is performed by tenant-service when a tenant is provisioned (FR-TEN-012). The algorithm is deterministic and has four inputs: region (from the tenant's residency choice), plan, expected vehicle count (from the sales order or a Classic customer's current count), and cell headroom. Placement rules:

1. Candidate cells are those open to new tenants in the tenant's region, below the 80% threshold after adding the tenant.
2. XL tenants (2,000 to 5,000 vehicles) are placed so that no cell holds more than two XL tenants, since XL tenants are 34% of vehicles and dominate load.
3. Within the candidates, choose the cell with the lowest vehicle utilization, breaking ties by tenant count. Design partners are spread across cells to exercise all of them in Phase 0.
4. Enterprise tenants purchasing a dedicated cell (Phase 3) bypass the algorithm and receive a new cell in which they are the only tenant.
5. Sandbox tenants (Enterprise, one included) are placed in the same cell as their production tenant, so that sandbox data comes from a consistent source.

A tenant can be moved between cells (FR-TEN-012) through a Temporal workflow that copies the tenant's rows, replays recent changes, quiesces writes during a short switch and updates the routing entry. Moves are rare and always scheduled with the tenant. Moving is the escape valve when a tenant's growth threatens a cell, but the 80% threshold is meant to make it exceptional.

### 6.4 What Lives Where

| Concern | Control plane | Regional shared | Cell |
| --- | --- | --- | --- |
| Tenant registry, plan, entitlements, locations | tenant-service (authoritative) | — | Entitlement cache |
| Routing | `tenant-routing` DynamoDB table | — | — |
| Users, sessions, API keys, SCIM | identity-service | — | JWT validation only |
| Authorization relationships | authz-service (OpenFGA on `authz`) | — | Read replicas and check cache |
| Billing, usage metering, Stripe | billing-service | — | Usage snapshots published to billing |
| Marketplace profiles, requests, quotes, ratings | marketplace-service (ADR-016) | — | References by `asset_id` and tenant ID; outside repair work orders in the tenant's cell |
| Assets, work orders, PM, inventory, purchasing, compliance, faults | — | — | Authoritative |
| Mobile sync change log | — | — | mobile-sync-service |
| Notifications and webhooks | — | — | notification-service |
| ERP, fuel card, OEM and punchout connectors | — | — | integration-hub |
| Telematics ingest and normalization | — | telematics-ingest, telematics-normalizer | Consumes `tw.telematics.signal.cell.v1` |
| Raw telemetry, signals, analytics marts | — | ClickHouse, S3 Iceberg | Receives results by events |
| Immutable audit log | — | audit-service | Publishes domain events |
| Classic migration | — | migration-service | Receives loaded data |
| Workflow state | — | Temporal (one cluster per region) | Workers run in cells and regions |

Three rules govern the placement of new capability. If a capability must see data from more than one tenant to function (a vendor serving many fleets, a user belonging to several tenants), it belongs in the control plane, and it stores references and minimal copies. If a capability processes high-volume derived data and holds no authoritative tenant record, it belongs in the regional layer. Everything else is in the cell, next to the data it modifies.

DRV-14 and FR-MKT-022 place the strictest limit on the control plane: marketplace-service may store a vendor's profile, a service request's description and the asset facts the fleet chooses to include, but it holds no work order history, no costs and no other fleet data. When a quote is accepted, the outside repair work order is created in the tenant's cell by workorder-service on receipt of `tw.marketplace.quote-accepted.v1`.


## 7. Domain Model

The domain model is the contract between the squads. Eight squads own 21 services, and each service owns the entities listed for it in the service catalog (section 9.2). This section defines the bounded contexts, the entities inside them, the relationships that cross context boundaries, and the conventions every entity follows. Section 8 then describes where the entities are stored and how they move. The model implements the data requirements DR-001 through DR-030 of the PRD and the functional areas AST, WO, PM, INV, PUR, TEL, FLT, CMP, TEN, IAM, BIL and MKT.

Two rules shape everything that follows. First, an entity has exactly one owning service, and only that service writes it (ADR-001, ADR-004). Other contexts hold the identifier and a small, deliberately chosen set of copied attributes, and they learn about changes through events on the Kafka backbone (ADR-003). Second, every tenant-owned entity carries `tenant_id` as the first column of its primary key (ADR-002), which makes isolation a property of the data model rather than a property of each query.

### 7.1 Bounded Contexts and Context Map

The platform has eleven bounded contexts. Context boundaries follow squad ownership where possible, because a boundary that cuts through a squad produces coordination cost with no isolation benefit. Where one service owns several closely related aggregates (asset-service owns assets, classes, groups, meters, devices and bindings), they share a context.

| Context | Owning squad | Services | Core aggregates | Placement |
| --- | --- | --- | --- | --- |
| Tenancy | Platform | tenant-service | Tenant, Cell, Location, entitlements | Control plane |
| Identity and Access | Platform | identity-service, authz-service | User, ApiKey, Role, RoleAssignment | Control plane |
| Billing | Platform | billing-service | Subscription, UsageRecord | Control plane |
| Marketplace | Marketplace | marketplace-service | VendorProfile, ServiceRequest, Quote, Rating | Control plane |
| Asset | Platform | asset-service | Asset, AssetClass, AssetGroup, MeterReading, Device, DeviceBinding | Cell |
| Maintenance | Shop Floor | workorder-service, pm-service, mobile-sync-service | WorkOrder, WorkOrderLine, LaborEntry, PartLine, ServiceProgram, PmSchedule, PmDueItem | Cell |
| Parts and Purchasing | Parts and Purchasing | inventory-service, purchasing-service | Part, StockLevel, InventoryTransaction, CycleCount, PurchaseOrder, Receipt, VendorInvoice | Cell |
| Compliance | Compliance | compliance-service, audit-service | Dvir, Defect, AnnualInspection, ComplianceDocument, AuditPack, AuditEvent | Cell (compliance), regional (audit) |
| Telematics | Signals | telematics-ingest, telematics-normalizer, fault-service | TelematicsConnection, Signal, FaultCode, FaultRule, FaultEvent | Regional (ingest, normalizer), cell (fault) |
| Insights | Insights | analytics-service | marts, report definitions, report runs | Regional |
| Integrations and Migration | Integrations | integration-hub, migration-service | IntegrationConnection, SyncJob, FuelTransaction, WarrantyClaim, MigrationRun | Cell (hub), regional (migration) |

Notification-service and web-bff are supporting services. Notification-service owns Notification, NotificationPreference and WebhookEndpoint and belongs to the Platform squad's shared kernel; web-bff owns no persistent entities.

The relationships between contexts fall into four patterns, using the vocabulary of domain-driven design.

**Customer-supplier.** Tenancy supplies the tenant, location and entitlement facts to every other context. Identity supplies users and role assignments to Maintenance, Compliance and Parts and Purchasing. Asset supplies assets and meter readings to Maintenance, Compliance and Telematics. In each case the downstream context negotiates the contract with the upstream squad, and the contract is an Avro schema in Apicurio Registry (ADR-005), checked for backward compatibility in CI (QAS-13).

**Published language.** Domain events named `tw.<context>.<event>.v<major>` are the published language. A downstream context never reads an upstream database. The one exception is the read-replica of the authorization store that authz-service places in each cell, which is part of authz-service's own deployment and not a shared database.

**Anticorruption layers.** Four boundaries translate foreign models into the Tidewater model and keep foreign vocabulary from leaking inward. The telematics adapters in telematics-ingest and the decoder in telematics-normalizer translate five vendor protocols into the canonical Signal (section 10.6). The connector framework in integration-hub translates between Tidewater entities and the general-ledger, vendor-bill, fuel-card and warranty models of Ledgerline, Bookwright, Quarry, FuelPath, Meridian, Northline Trucks and Corvane Engines (section 12.2). The extraction and mapping stages of migration-service translate the Classic SQL Server schema, with its per-customer tables, into target entities (section 12.8). The Stripe and Auth0 clients in billing-service and identity-service translate payment and identity-provider objects into Subscription, UsageRecord and User, and neither Stripe nor Auth0 identifiers appear in any other context except as opaque references.

**Conformist.** The Compliance context conforms to the regulatory model of 49 CFR 396. Field names and record content for DVIRs, defect certifications and annual inspections follow the regulation (DR-014, DR-015, DR-016) even where a cleaner design is possible, because auditors read the records against the rule.

**Figure 7.1 — Context map with upstream and downstream relations**

```mermaid
flowchart LR
  subgraph EXT["External models"]
    VND["Telematics vendors<br/>(5 protocols)"]
    CLS["Tidewater Classic<br/>(SQL Server per customer)"]
    ERP["ERPs and fuel cards<br/>(Ledgerline, Bookwright, Quarry,<br/>FuelPath, Meridian)"]
    OEM["OEM warranty<br/>(Northline Trucks, Corvane)"]
  end
  subgraph ACL["Anticorruption layers"]
    ADP["Vendor adapters and normalizer"]
    MIGL["Migration mapping"]
    CONN["Connector framework"]
  end
  subgraph CP["Control plane contexts"]
    TEN["Tenancy"]
    IAM["Identity and Access"]
    BIL["Billing"]
    MKT["Marketplace"]
  end
  subgraph CELL["Cell contexts"]
    AST["Asset"]
    MNT["Maintenance"]
    PRT["Parts and Purchasing"]
    CMP["Compliance"]
    FLT["Telematics: faults"]
  end
  subgraph REG["Regional contexts"]
    SIG["Telematics: signals"]
    INS["Insights"]
    AUD["Audit"]
  end
  VND --> ADP
  CLS --> MIGL
  ERP <--> CONN
  OEM <--> CONN
  ADP -->|"signals"| SIG
  SIG -->|"cell fan-out"| AST
  SIG -->|"faults"| FLT
  MIGL -->|"load"| AST
  MIGL -->|"load"| MNT
  CONN <--> MNT
  CONN <--> PRT
  TEN -->|"tenant, location, entitlements"| AST
  TEN --> MNT
  IAM -->|"users, roles"| MNT
  IAM --> CMP
  BIL -->|"entitlement checks"| TEN
  AST -->|"assets, meters"| MNT
  AST -->|"assets"| CMP
  FLT -->|"fault to work order"| MNT
  CMP -->|"defect to work order"| MNT
  MNT -->|"part needs"| PRT
  PRT -->|"issued parts"| MNT
  MKT -->|"outside-repair work orders"| MNT
  TEN -->|"tenant events"| MKT
  MNT -->|"events"| INS
  PRT -->|"events"| INS
  CMP -->|"events"| INS
  MNT -->|"all domain events"| AUD
  CMP -->|"all domain events"| AUD
  IAM -->|"all domain events"| AUD
```

The figure shows direction of dependency, not of data flow alone: an arrow points from upstream to downstream. The three anticorruption layers sit between foreign models and Tidewater contexts, and nothing foreign crosses them. The Maintenance context is the busiest downstream context because work orders are the point at which a fault, a defect, a PM due item and a marketplace request all become action. The Audit context is a terminal consumer of every domain topic and publishes nothing. Insights consumes domain events and the ClickHouse signal tables but never writes back to an operational context.

The Maintenance and Parts contexts have a two-way relationship, which would normally be a design smell. It is intentional and narrow. Workorder-service asks inventory-service to reserve and issue parts through `InventoryService.ReservePart` and `InventoryService.IssuePart` (Figure 9.6 in section 9.10), and inventory-service emits `tw.inventory.part-issued.v1` that workorder-service consumes to attach the part line. Neither context reads the other's tables, and each can be deployed, scaled and failed independently. The same pattern applies between Compliance and Maintenance for defect-to-work-order flow.

### 7.2 Asset and Telematics Model

The Asset context is the hub of the model. Almost every other aggregate references an asset by `ast_` identifier, so the asset's shape is kept small and stable, and changeable detail lives in satellite entities.

**Asset.** Fields: `tenant_id`, `unit_number`, `vin`, `asset_class_id`, `kind` (powered, non_powered, equipment), `make`, `model`, `model_year`, `gvwr_lbs`, `fuel_type`, `home_location_id`, `status` (active, in_shop, out_of_service, inactive, disposed), `in_service_date`, `disposal_date` and `asset_group_ids[]`. The unit number is unique within a tenant, enforced by a unique index on `(tenant_id, unit_number)`. The VIN is optional for equipment and non-powered assets that do not have one, and when present it is validated for length (17 characters), character set (no I, O or Q) and check digit (DR-006, FR-AST-003). The `kind` attribute drives billing, because powered assets are the billable unit and non-powered assets bill at 40% of the plan's vehicle rate (section 7.6). The `status` field is a state machine owned by asset-service; transitions to `out_of_service` are accepted from compliance-service (`tw.compliance.oos-set.v1`) and from workorder-service, and a status history table records every transition with actor and reason (DR-010).

**AssetClass and AssetGroup.** An asset class carries the VMRS equipment category, a default service program reference (an identifier into the Maintenance context) and a `dot_regulated` flag that determines whether the asset requires DVIRs and annual inspections. An asset group is either a static list or a rule (a stored filter expression over asset attributes). Groups are used for role-assignment scoping (section 14.4) and for reporting, so group membership changes emit `tw.asset.updated.v1` and trigger re-evaluation of scoped tuples in authz-service.

**MeterReading.** A reading records `meter_type` (odometer, engine_hours, pto_hours), `value`, `unit`, `source` (telematics, dvir, fuel, manual, work_order), `observed_at`, `is_rejected` and `rejection_reason`. Provenance is stored on every reading (DR-008). Validation rules (FR-AST-008, DR-009) accept a reading only when it is not lower than the highest accepted value for the same meter unless it is flagged as a meter rollback or replacement, and when the implied rate since the last reading does not exceed a class-specific ceiling (by default 1,200 miles per 24 hours for odometers and 24 hours per day for engine hours). Rejected readings are retained with the reason, because a rejection is evidence in a dispute. Telematics-derived readings arrive at a rate of up to several per minute per vehicle, so asset-service persists a telematics reading at most once every four hours per asset and meter type, plus any reading that moves an asset across a PM due-soon threshold. The full-resolution meter history remains queryable in ClickHouse (section 8.5). The table is range-partitioned by month on `observed_at`.

**Device and DeviceBinding.** A device is a vendor's hardware or account-level identity: `vendor`, `vendor_device_id`, `serial`, `firmware`. A binding associates a device with an asset over a half-open interval `[valid_from, valid_to)`. A device can be bound to only one asset at a time, and an asset can have several devices at a time (a Keelson KT-400 and a Brightwater ELD on the same tractor is common during vendor transitions). Both constraints are enforced by exclusion constraints on the binding table using `tstzrange` (section 8.2). Bindings are never updated in place: moving a device to another asset closes the old binding and opens a new one, so the history answers the question "which asset did this device report for on 2027-03-14?" (DR-021, FR-AST-010). The normalizer resolves bindings through a cached lookup keyed by `(tenant_id, vendor, vendor_device_id)` and falls back to an unmatched-device queue when no binding is valid (section 10.7).

**TelematicsConnection.** A connection is the tenant's link to a vendor account: `vendor` (keelson, brightwater, gannet, ridgeback, northline), `credentials_ref` (a Secrets Manager reference, never the credential), `status` and `last_message_at`. It is owned by telematics-ingest, which is regional, so the connection is stored in the regional control data store keyed by `tenant_id` rather than in a cell database. The tenant-to-cell mapping used for fan-out comes from the `tenant-routing` DynamoDB global table (section 6.2).

**FaultCode, FaultRule and FaultEvent.** The fault code catalog is global reference data (DR-020): `protocol` (j1939, obd2, oem), `spn`, `fmi`, `dtc`, `description`, `default_severity` (info, warning, critical) and `vmrs_system_code`. It is versioned, and a fault event stores the catalog version in force when it opened. A fault rule is tenant-owned and can override severity for a code or an asset class, set `auto_create_wo`, choose the work order priority and list roles to notify. A fault event is the deduplicated occurrence on one asset, with `status` (open, acknowledged, in_repair, cleared, dismissed), `first_seen_at`, `last_seen_at`, `occurrence_count` and a link to the work order created from it (FR-FLT, FR-WO-015). The dedup window is 24 hours and the engine-on clear rule is 72 hours, described with the lifecycle in Figure 10.7.

**Figure 7.2 — Asset and telematics entity relationships**

```mermaid
erDiagram
  AssetClass ||--o{ Asset : classifies
  Asset }o--o{ AssetGroup : "member of"
  Asset ||--o{ MeterReading : records
  Asset ||--o{ DeviceBinding : "has bindings"
  Device ||--o{ DeviceBinding : "bound through"
  TelematicsConnection ||--o{ Device : "provides"
  Asset ||--o{ FaultEvent : "reports"
  FaultCode ||--o{ FaultEvent : "identifies"
  FaultRule }o--|| FaultCode : "matches"
  FaultRule }o--o| AssetClass : "scoped to"
  Asset {
    string tenant_id PK
    string id PK
    string unit_number
    string vin
    string asset_class_id FK
    string kind
    string status
    string home_location_id
  }
  AssetClass {
    string tenant_id PK
    string id PK
    string name
    string vmrs_equipment_category
    boolean dot_regulated
  }
  AssetGroup {
    string tenant_id PK
    string id PK
    string name
    string rule
  }
  MeterReading {
    string tenant_id PK
    string id PK
    string asset_id FK
    string meter_type
    decimal value
    string source
    timestamptz observed_at
    boolean is_rejected
  }
  Device {
    string tenant_id PK
    string id PK
    string vendor
    string vendor_device_id
    string serial
    string firmware
  }
  DeviceBinding {
    string tenant_id PK
    string id PK
    string device_id FK
    string asset_id FK
    timestamptz valid_from
    timestamptz valid_to
  }
  TelematicsConnection {
    string tenant_id PK
    string id PK
    string vendor
    string credentials_ref
    string status
    timestamptz last_message_at
  }
  FaultEvent {
    string tenant_id PK
    string id PK
    string asset_id FK
    string fault_code_id FK
    string severity
    string status
    int occurrence_count
    string work_order_id
  }
  FaultCode {
    string id PK
    string protocol
    int spn
    int fmi
    string dtc
    string default_severity
  }
  FaultRule {
    string tenant_id PK
    string id PK
    string fault_code_id FK
    string severity_override
    boolean auto_create_wo
    string wo_priority
  }
```

The diagram shows why the asset is the hub: meter readings, bindings and fault events all hang from it. Two entities are not tenant-keyed in the way the others are. `FaultCode` is global reference data with no `tenant_id`, and `Device` is tenant-keyed even though a physical device never moves between tenants, because a device that is resold is re-registered under the new tenant and keeps its serial number. The relationship from `FaultRule` to `AssetClass` is optional, since a rule can match a code across the whole tenant.

The Signal itself is not an Aurora entity. It is a ClickHouse row with columns `tenant_id`, `asset_id`, `device_id`, `vendor`, `signal_type` (position, meter, engine, fault, ignition), `observed_at`, `received_at` and the payload columns `lat`, `lon`, `speed_mph`, `odometer_mi`, `engine_hours`, `coolant_temp_f`, `oil_pressure_psi`, `fuel_level_pct` and `def_level_pct` (DR-019). The design of the table is in section 8.5.

### 7.3 Maintenance Model (Work Orders and PM)

The Maintenance context holds the records that technicians, supervisors and auditors care about most, and it has the heaviest write load among the transactional entities: about 9 work orders per powered vehicle per year, which is 2.5M work orders per year at 280,000 vehicles (NFR-SCAL-004).

**WorkOrder.** Fields: `tenant_id`, `number` (the per-tenant `WO-000123` sequence), `asset_id`, `location_id`, `type` (preventive, corrective, inspection_defect, fault, campaign, outside_repair, warranty), `priority` (P1 to P4), `status`, `hold_reason`, `opened_at`, `scheduled_for`, `started_at`, `completed_at`, `closed_at`, `odometer_at_open`, `engine_hours_at_open`, `source_ref`, `vendor_id` and the three cost totals `total_labor_cents`, `total_parts_cents` and `total_outside_cents`. The `source_ref` is a typed pair (pm_due, fault, defect, service_request) plus the source identifier, which is how a work order created automatically stays traceable to the fault event, DVIR defect, PM due item or marketplace request that caused it. That traceability is the platform's answer to goal G-06, 100% traceability from DVIR defect to repair certification.

The status set is Draft, Open, Scheduled, In Progress, On Hold, Completed, Closed and Canceled. Transitions are enforced in workorder-service by a guard table, and the transition into Closed requires a supervisor-role check through authz-service. A closed work order can be reopened for 30 days by a Shop Supervisor or higher (FR-WO-012). The cost totals are denormalized roll-ups maintained in the same transaction as the line, labor and part writes, so a work order read never needs to aggregate. At close, the totals are snapshotted into an immutable cost record (DR-011) so later changes to labor rates or part costs never rewrite history.

**WorkOrderLine.** One task on a work order, carrying the five VMRS codes (`vmrs_system`, `vmrs_assembly`, `vmrs_component`, `vmrs_reason`, `vmrs_work_accomplished`), a free-text `description`, the line `status` and the three narrative fields `complaint`, `cause` and `correction` (FR-WO-008). VMRS code sets are versioned reference data (DR-007), and each line stores the code-set version it was coded against.

**LaborEntry.** One technician's time on a line: `technician_user_id`, `started_at`, `ended_at`, `hours`, `rate_cents` and `source` (mobile, web, import). Labor and parts entries are append-only. A correction is a new reversing entry plus a replacement, never an update, which is the property that lets the mobile sync protocol treat these entries as non-conflicting (section 9.15). The hourly rate is resolved when the entry is created, from the location and technician rate tables (FR-WO-029), and stored on the entry.

**PartLine.** A part issued to a line: `part_id`, `location_id`, `quantity`, `unit_cost_cents`, `core_charge_cents` and `issued_at`. The unit cost is the weighted average cost at issue time, copied from inventory-service's response. Part lines are also append-only, and returns are negative-quantity lines referencing the original.

**ServiceProgram, PmSchedule and PmDueItem.** A service program is a named set of PM schedules applied to asset classes ("Class 8 Tractor — Severe Duty"). A schedule has `interval_miles`, `interval_engine_hours`, `interval_days`, `due_soon_pct`, `tolerance_pct` and a list of task template identifiers. A schedule may set any one interval or several, and the due point is the earliest of the intervals (FR-PM-002, FR-PM-004). A due item is the computed obligation for one asset and one schedule: `due_at_date`, `due_at_meter`, `status` (upcoming, due_soon, due, overdue, completed, skipped), the linked `work_order_id` and `completed_on_time`. Defaults are a due-soon threshold of 10% of interval or 7 days and a tolerance of 5% of the meter interval or 3 calendar days (FR-PM-006). Completion resets the interval from the actual meter value at completion, not from the nominal due point (FR-PM-011), and the on-time flag is computed at that moment and never recomputed, so PM compliance (the count of on-time completions divided by the count that came due in the period, FR-PM-012) is stable under later threshold changes.

Due items are derived data, in the sense that they can be rebuilt from schedules, assignments and meter history. They are nonetheless persisted, because the PM board, the notification triggers and the compliance report all read them, and because the `completed_on_time` flag is a fact recorded at a point in time. Recalculation on a new meter reading must finish within 5 minutes (NFR-PERF-008) and is described in Figure 9.5.

**Figure 7.3 — Work order and preventive maintenance entity relationships**

```mermaid
erDiagram
  WorkOrder ||--o{ WorkOrderLine : "has lines"
  WorkOrderLine ||--o{ LaborEntry : "logs labor"
  WorkOrderLine ||--o{ PartLine : "issues parts"
  ServiceProgram ||--o{ PmSchedule : "contains"
  PmSchedule ||--o{ PmDueItem : "generates"
  PmDueItem }o--o| WorkOrder : "completed by"
  WorkOrder {
    string tenant_id PK
    string id PK
    string number
    string asset_id
    string location_id
    string type
    string priority
    string status
    string hold_reason
    string source_ref
    string vendor_id
    bigint total_labor_cents
    bigint total_parts_cents
    bigint total_outside_cents
    timestamptz opened_at
    timestamptz closed_at
  }
  WorkOrderLine {
    string tenant_id PK
    string id PK
    string work_order_id FK
    string vmrs_system
    string vmrs_component
    string vmrs_reason
    string description
    string status
    string complaint
    string cause
    string correction
  }
  LaborEntry {
    string tenant_id PK
    string id PK
    string work_order_line_id FK
    string technician_user_id
    timestamptz started_at
    timestamptz ended_at
    decimal hours
    bigint rate_cents
    string source
  }
  PartLine {
    string tenant_id PK
    string id PK
    string work_order_line_id FK
    string part_id
    string location_id
    decimal quantity
    bigint unit_cost_cents
    bigint core_charge_cents
    timestamptz issued_at
  }
  ServiceProgram {
    string tenant_id PK
    string id PK
    string name
    string asset_class_ids
  }
  PmSchedule {
    string tenant_id PK
    string id PK
    string service_program_id FK
    string name
    int interval_miles
    int interval_engine_hours
    int interval_days
    int due_soon_pct
    int tolerance_pct
  }
  PmDueItem {
    string tenant_id PK
    string id PK
    string asset_id
    string pm_schedule_id FK
    date due_at_date
    int due_at_meter
    string status
    string work_order_id FK
    boolean completed_on_time
  }
```

The diagram makes visible that cost lives at the leaves (labor and part lines) and is rolled up to the work order, while the PM chain connects to the work order only through the optional `work_order_id` on the due item. A due item can exist without a work order (it is upcoming or skipped), and a work order can exist without a due item (a corrective job), so the relationship is optional on both sides. Asset, location, part and vendor appear as plain identifiers rather than relationships because they belong to other contexts; the diagram deliberately shows no foreign key to them, and the database has none (section 8.2).

### 7.4 Parts and Purchasing Model

Parts and purchasing are separate services but one context in the model, since a purchase order line normally resolves to a part and a receipt normally creates inventory.

**Part.** Fields: `tenant_id`, `part_number`, `manufacturer`, `description`, `vmrs_component_code`, `uom`, `is_core`, `supersedes_part_id` and `cross_refs[]`. The tenant catalog is the unit of storage. A Pinecrest-sized catalog is about 9,400 active part numbers, and the largest XL tenants hold several hundred thousand, which is why the `parts` OpenSearch index exists (section 8.4). Supersession is a chain: a part may point at the part it replaces, and lookups follow the chain to the current part (FR-INV-002).

**StockLevel.** One row per part and location, with an optional bin: `on_hand`, `reserved`, `on_order`, `reorder_point`, `reorder_max` and `wac_cents`. Available quantity is derived as on hand minus reserved. The row is updated in the same transaction as the inventory transaction that changes it, with an optimistic version column, and a CHECK constraint enforces non-negative on-hand unless the tenant's negative-stock policy allows otherwise (FR-INV-024).

**InventoryTransaction.** The ledger. Types are receipt, issue, return, transfer_out, transfer_in, adjustment and count. Each row records the quantity, the unit cost at the time, a reference (`ref_type`, `ref_id`) to the work order, PO, count or transfer that caused it, and `occurred_at`. The ledger is immutable (DR-012, FR-INV-025): corrections are compensating entries. Stock levels are a materialized running total of the ledger, and a nightly job recomputes totals from the ledger and alerts on any difference. The weighted average cost is recalculated on receipts only, using the standard formula, and issues take the current average (DR-013). Enterprise tenants can select FIFO costing from Phase 3, which adds cost layers keyed to receipts (FR-INV-008).

**CycleCount.** A scheduled count for a location with lines for each part and bin. Variances above the tenant threshold require approval before the adjustment transaction posts (FR-INV-011).

**Vendor.** The model has two vendor concepts that share the `vnd_` identifier prefix but not a table. A tenant vendor lives in purchasing-service and carries `tenant_id`, `name`, `type` (outside_shop, parts_supplier, towing, mobile_repair), `tax_id_ref`, `address`, `service_radius_mi`, `insurance_expiry` and an optional `marketplace_profile_id`. A marketplace vendor profile (`vpr_`) lives in marketplace-service in the control plane and is global (section 7.6). A tenant vendor can reference a marketplace profile; when it does, the profile's verified facts (insurance, certifications) are read through the marketplace API and not copied. This is the DRV-14 pattern: cross-tenant entities are referenced, not replicated (ADR-016).

**PurchaseOrder, PoLine and Receipt.** A PO carries `number` (`PO-000045`), `vendor_id`, `location_id`, `status` (draft, submitted, approved, rejected, sent, partially_received, received, closed, canceled), `total_cents`, an `approval_chain[]` and `requested_by`. The approval chain is resolved when the PO is submitted, from the default thresholds of under $2,500 auto-approved, $2,500 to $10,000 by a Purchasing Approver, and over $10,000 by a Fleet Manager plus Finance Viewer sign-off, or from tenant-configured thresholds (FR-PUR-005). The chain is stored on the PO so that a later change of thresholds does not alter the history of an in-flight approval. A PO line references either a part or a free-text description (for services) with quantity, unit price and `received_quantity`. A receipt records what arrived, by whom and when, and creates receipt transactions in the ledger through `InventoryService.ReceiveParts`.

**VendorInvoice.** An invoice from a vendor against a PO or a work order: `invoice_number`, `amount_cents`, `status` (received, matched, exception, approved, exported, paid) and `match_variance_cents`. Three-way match compares the PO, the receipt and the invoice and accepts a variance within 2% or $50, whichever is smaller (FR-PUR-010). A match failure sets the status to exception and produces a task for the Purchasing Approver. Exported invoices are read by the Ledgerline and Bookwright connectors (section 12.3).

**Figure 7.4 — Parts, inventory and purchasing entity relationships**

```mermaid
erDiagram
  Part ||--o{ StockLevel : "stocked as"
  Part ||--o{ InventoryTransaction : "moves through"
  StockLevel ||--o{ InventoryTransaction : "changed by"
  CycleCount ||--o{ InventoryTransaction : "posts adjustments"
  Vendor ||--o{ PurchaseOrder : "receives"
  PurchaseOrder ||--|{ PoLine : "contains"
  PurchaseOrder ||--o{ Receipt : "fulfilled by"
  PoLine }o--o| Part : "orders"
  Receipt ||--o{ InventoryTransaction : "creates"
  PurchaseOrder ||--o{ VendorInvoice : "billed by"
  Vendor ||--o{ VendorInvoice : "issues"
  Part {
    string tenant_id PK
    string id PK
    string part_number
    string manufacturer
    string description
    string vmrs_component_code
    string uom
    boolean is_core
    string supersedes_part_id
  }
  StockLevel {
    string tenant_id PK
    string id PK
    string part_id FK
    string location_id
    string bin
    decimal on_hand
    decimal reserved
    decimal on_order
    decimal reorder_point
    bigint wac_cents
  }
  InventoryTransaction {
    string tenant_id PK
    string id PK
    string part_id FK
    string location_id
    string type
    decimal quantity
    bigint unit_cost_cents
    string ref_type
    string ref_id
    timestamptz occurred_at
  }
  CycleCount {
    string tenant_id PK
    string id PK
    string location_id
    string status
    date scheduled_for
  }
  Vendor {
    string tenant_id PK
    string id PK
    string name
    string type
    string marketplace_profile_id
    date insurance_expiry
  }
  PurchaseOrder {
    string tenant_id PK
    string id PK
    string number
    string vendor_id FK
    string location_id
    string status
    bigint total_cents
    string requested_by
  }
  PoLine {
    string tenant_id PK
    string id PK
    string po_id FK
    string part_id FK
    decimal quantity
    bigint unit_price_cents
    decimal received_quantity
  }
  Receipt {
    string tenant_id PK
    string id PK
    string po_id FK
    string received_by
    timestamptz received_at
  }
  VendorInvoice {
    string tenant_id PK
    string id PK
    string vendor_id FK
    string po_id FK
    string invoice_number
    bigint amount_cents
    string status
    bigint match_variance_cents
  }
```

The ledger sits at the center of the inventory half of the diagram: stock levels, receipts and cycle counts all end in `InventoryTransaction` rows. The purchasing half reads left to right from vendor to PO to receipt to invoice, with the receipt closing the loop back into the ledger. Work order part issues also write ledger rows, with `ref_type` set to work order; the diagram omits that edge because the work order is in another context and the link is by reference only.

### 7.5 Compliance Model

The Compliance context is shaped by 49 CFR 396. Its records must be tamper-evident (NFR-CMP-001), reproducible as originally submitted (NFR-CMP-003) and retained beyond the regulatory minimums (NFR-RET-002, NFR-RET-003, NFR-RET-009). Those requirements drive three modeling choices: records are append-only after submission, the content that was shown to the signer is stored with the record, and every record has a content hash that joins the audit hash chain (section 16.3).

**Dvir.** A driver vehicle inspection report: `driver_user_id`, `asset_id`, `type` (pre_trip, post_trip), `submitted_at`, `odometer`, `location` (latitude and longitude), `signature_ref`, `has_defects` and `status` (submitted, defects_open, defects_certified, reviewed). The DVIR stores the inspection form version and the rendered item list as submitted, so that a form change in 2028 does not alter how a 2027 report renders. The signature is recorded as an artefact containing the user, the server timestamp, the device timestamp, the device identifier and the location (DR-017, NFR-CMP-002). The server timestamp is authoritative and the device timestamp is retained alongside it because offline submissions can arrive up to 72 hours late (NFR-CMP-005). At full scale the platform handles about 95M DVIRs per year, at about 1.6 DVIRs per CDL vehicle per operating day; the table is range-partitioned monthly and the hash-chain batches are cut per partition.

**Defect.** A condition reported on a DVIR or found in an inspection: `inspection_item`, `severity` (minor, major, out_of_service), `notes`, `photo_refs[]`, `status` (open, in_repair, repaired, no_repair_needed), `work_order_id`, `certified_by`, `certified_at` and `driver_acknowledged_by`. The defect lifecycle implements the regulatory chain: a driver reports, a mechanic repairs or certifies that repair is unnecessary, and the next driver acknowledges (49 CFR 396.11 and 396.13). A defect with severity `out_of_service` sets the asset to out of service through `tw.compliance.oos-set.v1` and blocks dispatch until certification (FR-WO-019). The sequence is shown in Figure 9.8 in section 9.14. Certification content, which includes the mechanic's name, qualification and statement text, is defined by DR-015.

**AnnualInspection.** Fields: `asset_id`, `inspector_name`, `inspector_qualification`, `inspected_at`, `result` (pass, fail), `report_ref` and `expires_at`. The expiry is 12 months from the inspection under 49 CFR 396.17, and compliance-service emits `tw.compliance.inspection-expiring.v1` at configurable lead times (FR-CMP-014). The report document is stored in the compliance bucket and referenced by `report_ref`.

**ComplianceDocument.** A registration, insurance certificate, inspection report or permit attached to an asset or a vendor, with `doc_type`, `file_ref` and `expires_at`. It covers the vendor insurance certificate that supports the $1M general liability minimum for marketplace vendors, which is why the entity can reference either an asset or a vendor.

**AuditPack.** A request to generate a PDF-plus-CSV ZIP of compliance records: `requested_by`, `asset_ids[]`, `date_from`, `date_to`, `status`, `file_ref` and `expires_at`. The generation job reads the records and the stored rendering, verifies hash-chain membership for each record included, and writes a manifest listing the chain verification result (NFR-CMP-004, FR-CMP-016). The target for 500 assets and 12 months is 10 minutes (QAS-14).

**Figure 7.5 — Compliance entity relationships**

```mermaid
erDiagram
  Asset ||--o{ Dvir : "inspected by"
  Dvir ||--o{ Defect : "reports"
  Defect }o--o| WorkOrder : "repaired through"
  Asset ||--o{ Defect : "has"
  Asset ||--o{ AnnualInspection : "inspected annually"
  Asset ||--o{ ComplianceDocument : "documented by"
  AuditPack }o--o{ Asset : "covers"
  AuditPack }o--o{ Dvir : "includes"
  AuditPack }o--o{ AnnualInspection : "includes"
  Asset {
    string tenant_id PK
    string id PK
    string unit_number
  }
  WorkOrder {
    string tenant_id PK
    string id PK
    string number
  }
  Dvir {
    string tenant_id PK
    string id PK
    string asset_id FK
    string driver_user_id
    string type
    timestamptz submitted_at
    boolean has_defects
    string status
    string signature_ref
    string content_hash
  }
  Defect {
    string tenant_id PK
    string id PK
    string dvir_id FK
    string asset_id FK
    string inspection_item
    string severity
    string status
    string work_order_id FK
    string certified_by
    timestamptz certified_at
    string driver_acknowledged_by
  }
  AnnualInspection {
    string tenant_id PK
    string id PK
    string asset_id FK
    string inspector_name
    timestamptz inspected_at
    string result
    date expires_at
  }
  ComplianceDocument {
    string tenant_id PK
    string id PK
    string asset_id FK
    string doc_type
    string file_ref
    date expires_at
  }
  AuditPack {
    string tenant_id PK
    string id PK
    string requested_by
    date date_from
    date date_to
    string status
    string file_ref
  }
```

The figure shows `Asset` and `WorkOrder` as stubs: they are owned by other contexts, and only their identifiers are used here. The link from `Defect` to `WorkOrder` is the traceability edge that goal G-06 depends on. It is optional, since a minor defect may be dismissed with a certification of no repair needed, but a defect of severity `major` or `out_of_service` cannot reach `defects_certified` on its DVIR without either a completed work order or an explicit mechanic certification. The many-to-many relationships from `AuditPack` are stored as the pack's request parameters plus a manifest, not as join tables, so that the pack remains an accurate record of what was exported even if records are later purged under the retention rules.

### 7.6 Control Plane Model (Tenancy, Identity, Billing, Marketplace)

The control plane stores the facts that span cells. It runs once per region (ADR-001) and holds the tenant registry, user identities, plan and usage data and the marketplace. Its data is the smallest in volume and the highest in sensitivity: it decides which cell a request goes to, who may sign in, what a tenant is charged and which vendors a fleet can see.

**Tenant and Cell.** A tenant has `slug`, `legal_name`, `plan_code`, `status` (trial, active, read_only, suspended, offboarding, deleted), `cell_id`, `region`, `time_zone`, `default_currency` and `created_at`. The slug forms the host name `{tenant-slug}.tidewater.app`. A cell has a `code` (`use2-c01`), `region`, `status`, `tenant_count`, `vehicle_count`, `capacity_tenants` (150) and `capacity_vehicles` (60,000). The status lifecycle is enforced by tenant-service, with `read_only` entered after the 14-day failed-payment grace period and `suspended` after 45 days (FR-TEN-007). Placement and moves are described in section 6.3 and FR-TEN-012. The routing record that maps a tenant to a cell is written to the DynamoDB global table `tenant-routing` by tenant-service in the same workflow step that updates Aurora, and the mapping is read on every request (Figure 6.2).

**Location.** A shop, yard, service center or parts room: `type`, `address`, `time_zone`, `labor_rate_cents` and `active`. Locations are owned by tenant-service rather than by a cell service because entitlement limits apply to them (1 for Essentials, 10 for Professional, 60 for Enterprise) and because they are referenced from every context. Each cell service keeps a local read model of locations, fed by `tw.tenant.location-created.v1`.

**User.** `email`, `display_name`, `phone`, `locale`, `status`, `idp_subject`, `last_login_at` and `mfa_enrolled`. Identity-service owns the user and links it to an Auth0 subject (ADR-011). The user is tenant-scoped; a person who works for two tenants has two users, which prevents cross-tenant account correlation. Marketplace vendor users are a separate kind, the Vendor User role, scoped to a vendor profile and never to a tenant.

**Role and RoleAssignment.** A role has a `name`, `permissions[]`, `is_builtin` and a nullable `tenant_id` (null for the 12 built-in roles). An assignment links a user to a role with a `scope_type` (tenant, location, asset_group), `scope_ids[]` and an optional `expires_at`, which is how time-boxed Read-Only Auditor access works. Authz-service owns both, but their authoritative form for checks is the OpenFGA relationship tuple set. The Aurora `authz` rows are the system of record for role definitions, and tuples are derived and can be rebuilt (section 14.4).

**ApiKey.** `name`, `scopes[]`, `hashed_secret`, `expires_at` (365 days maximum) and `last_used_at`. The secret is shown once and stored only as a hash (NFR-SEC-005). Revocation is propagated to Kong within 60 seconds (QAS-20).

**Subscription and UsageRecord.** A subscription holds the `plan_code`, `billing_interval`, contract dates, the `billable_vehicle_commit`, the Stripe subscription identifier and a `status`. A usage record is written per tenant per billing period with `billable_vehicles_hwm`, `non_powered_hwm`, `sms_count` and `storage_gb`. The billable vehicle count is the high-water mark of active powered assets on any day of the period, computed from a daily asset snapshot pulled from each cell (Figure 9.3). Non-powered assets bill at 40% of the plan's vehicle rate, so they are counted separately.

**VendorProfile, ServiceRequest, Quote and Rating.** A vendor profile is the global identity of an outside shop, parts supplier, towing or mobile repair business: `legal_name`, `dba`, `services[]`, `certifications[]`, `service_area`, `rating_avg`, `rating_count`, `stripe_account_id` and `status` (pending, verified, suspended). It has no `tenant_id`. A service request is tenant-owned and carries `tenant_id`, the `asset_id`, a location, a description, VMRS codes, `needed_by`, `visibility` (invited, radius) and `status` (posted, quoting, awarded, canceled, expired). The default search radius is 50 miles (80 km). A quote belongs to a request and a vendor profile: `amount_cents`, `labor_hours`, `parts_estimate_cents`, `valid_until` and `status`. A rating links a tenant, a vendor profile and a completed work order with a score of 1 to 5.

The marketplace is where the data model must permit cross-tenant visibility without leaking tenant data (DRV-14, NFR-TEN-005, FR-MKT-022). The service request exposed to a vendor contains a projection: the asset's class, make, model and year, the description and codes, the needed-by date and a coarse location, but never the VIN, the unit number or the tenant name until the fleet accepts a quote. The projection is built at post time and stored on the request, so a vendor query never joins into tenant data.

**Figure 7.6 — Control plane entity relationships**

```mermaid
erDiagram
  Cell ||--o{ Tenant : "hosts"
  Tenant ||--o{ Location : "operates"
  Tenant ||--o{ User : "employs"
  Tenant ||--o{ Role : "defines custom"
  Tenant ||--o{ ApiKey : "issues"
  User ||--o{ RoleAssignment : "holds"
  Role ||--o{ RoleAssignment : "granted by"
  Tenant ||--o| Subscription : "subscribes"
  Tenant ||--o{ UsageRecord : "measured by"
  Tenant ||--o{ ServiceRequest : "posts"
  ServiceRequest ||--o{ Quote : "receives"
  VendorProfile ||--o{ Quote : "submits"
  VendorProfile ||--o{ Rating : "receives"
  Tenant ||--o{ Rating : "gives"
  Cell {
    string id PK
    string code
    string region
    string status
    int tenant_count
    int vehicle_count
    int capacity_tenants
    int capacity_vehicles
  }
  Tenant {
    string id PK
    string slug
    string legal_name
    string plan_code
    string status
    string cell_id FK
    string region
    string time_zone
  }
  Location {
    string tenant_id PK
    string id PK
    string name
    string type
    string time_zone
    bigint labor_rate_cents
  }
  User {
    string tenant_id PK
    string id PK
    string email
    string status
    string idp_subject
    boolean mfa_enrolled
  }
  Role {
    string tenant_id PK
    string id PK
    string name
    boolean is_builtin
  }
  RoleAssignment {
    string tenant_id PK
    string id PK
    string user_id FK
    string role_id FK
    string scope_type
    timestamptz expires_at
  }
  ApiKey {
    string tenant_id PK
    string id PK
    string name
    string hashed_secret
    timestamptz expires_at
  }
  Subscription {
    string tenant_id PK
    string id PK
    string plan_code
    int billable_vehicle_commit
    string stripe_subscription_id
    string status
  }
  UsageRecord {
    string tenant_id PK
    string id PK
    string period
    int billable_vehicles_hwm
    int non_powered_hwm
    int sms_count
    int storage_gb
  }
  VendorProfile {
    string id PK
    string legal_name
    string services
    decimal rating_avg
    int rating_count
    string stripe_account_id
    string status
  }
  ServiceRequest {
    string tenant_id PK
    string id PK
    string asset_id
    string visibility
    string status
    date needed_by
  }
  Quote {
    string id PK
    string service_request_id FK
    string vendor_profile_id FK
    bigint amount_cents
    string status
    date valid_until
  }
  Rating {
    string id PK
    string tenant_id FK
    string vendor_profile_id FK
    string work_order_id
    int score
  }
```

The diagram groups two kinds of keys. Entities that belong to a tenant carry the composite key `(tenant_id, id)`. `Cell`, `Tenant`, `VendorProfile`, `Quote` and `Rating` have single-column keys because they are either the tenancy root, a global entity or a row whose tenant is carried through its parent. A quote carries no `tenant_id` of its own, and neither does a rating's vendor side; access to quotes is mediated by the service request or by the vendor profile in marketplace-service queries, and Postgres policies on these tables use those parents (section 8.3).

### 7.7 Identifiers, Numbering, Money and Time

Four conventions apply to every entity in every service. They are specified once here so that squads do not decide them again.

**Identifiers.** Every entity identifier is a ULID prefixed with a three-letter type code and an underscore, such as `wo_01JB7Q…` (DR-001). ULIDs are lexicographically sortable by creation time, which keeps B-tree inserts mostly append-only, and the prefix makes an identifier self-describing in logs and support tickets. Identifiers are generated in the service (not the database), and a client-supplied identifier is accepted for mobile-created records so that offline entities have stable identities before sync. The primary key of every tenant-owned table is `(tenant_id, id)`, and `tenant_id` is the first column of every index that serves a tenant-scoped query. Because the identifier alone is not unique across tenants in the key, a lookup by identifier without a tenant context cannot succeed, which supports QAS-06: a request for another tenant's record by ID returns 404, writes an audit event and raises a security alert.

**Human-facing numbers.** Work orders, purchase orders and other documents that people quote aloud carry a per-tenant number such as `WO-000123` or `PO-000045` (DR-002). Numbers are allocated from per-tenant sequences stored in a `number_sequence` table with a row per `(tenant_id, sequence_name)`. Allocation uses `UPDATE … RETURNING` inside the creating transaction, which serializes allocation per tenant but not across tenants. A rolled-back transaction leaves no gap because the increment rolls back with it. Mobile clients create work orders offline with a temporary local label and receive the real number at sync, and the label is never shown on printed documents.

**Money.** Money is stored as an integer count of minor units plus an ISO 4217 currency code, in columns named `*_cents` and `currency` (DR-004). There are no floating-point money columns anywhere. Rates and unit costs that need sub-cent precision, such as fuel price per gallon, use a `numeric(12,4)` column and are rounded half-even when converted to a line total. A tenant has a default currency, USD for all US tenants and CAD for Canadian tenants from Phase 3; the platform does not convert between currencies, and a cross-currency report shows each currency separately. Prices of C$19, C$37 and C$55 in Canada are billing configuration, not stored amounts in operational tables.

**Time.** All timestamps are stored as `timestamptz` and are UTC (DR-003). Each tenant and each location has an IANA time zone, and time-of-day business rules (quiet hours of 21:00 to 06:00, the 02:00 completion of nightly financial reports, PM calendar days) are evaluated in the location's zone, falling back to the tenant's. Dates without a time, such as `due_at_date` or `expires_at` on inspections, are stored as `date` and interpreted in the owning location's zone. Device-reported times are stored in a separate column from server-received times (`observed_at` versus `received_at` for signals; the device timestamp beside the server timestamp on DVIR signatures), and server time is authoritative for ordering and compliance (NFR-CMP-005). Clock skew above five minutes between a device and the server is logged on the record and surfaced in the connection health view (FR-TEL-013).

**Units.** Distance is stored in miles, volume in US gallons, pressure in psi, temperature in degrees Fahrenheit and weight in pounds, with the unit named in the column (`odometer_mi`, `coolant_temp_f`, `gvwr_lbs`). The normalizer converts from vendor units on ingest (DR-005). For Canadian tenants the display layer converts to kilometres and litres; storage does not change.

## 8. Data Architecture

The data architecture follows from four decisions. Tenants share a schema inside a cell, isolated by Row-Level Security (ADR-002). Services own their data and publish changes through a transactional outbox (ADR-004) to a Kafka backbone on Amazon MSK (ADR-003). High-volume telemetry and analytics live in ClickHouse Cloud (ADR-006), with a cold archive on S3 and Apache Iceberg (ADR-007). Retention is enforced by lifecycle rules, not by convention. The sections below describe each tier, the movement between tiers and the controls that make the whole arrangement defensible to an auditor.

### 8.1 Data Store Selection

The platform uses six kinds of data store, each chosen for one access pattern. The aim is not minimal technology; it is that every store is the best fit for the workload it carries and that no workload needs a second store's strengths.

| Store | Product | Placement | Used for | Why this store |
| --- | --- | --- | --- | --- |
| Transactional | Aurora PostgreSQL 16 | One cluster per cell; `control`, `authz`, `marketplace` and `migration` clusters per region | Operational entities of every service | ACID transactions, RLS, rich constraints, jOOQ and Flyway tooling, point-in-time recovery |
| Routing | DynamoDB global table `tenant-routing` | Control plane, replicated to us-west-2 and (P3) ca-central-1 | Tenant-to-cell lookup | Single-digit-millisecond reads on every request, multi-region replication |
| Search | Amazon OpenSearch Service 2.15 | One domain per cell; `vendors` domain in the control plane | Free-text and faceted search on assets, work orders, parts, vendors | Relevance ranking, prefix and fuzzy match, p95 ≤ 400 ms on a tenant index of 1M documents |
| Telemetry and analytics | ClickHouse Cloud | One service per region | Signals, fault history, audit index, analytics marts | Columnar compression and scan speed for 427 million signal rows per day at full scale |
| Objects | Amazon S3 | Per region | Attachments, compliance records, raw landing, Iceberg archive, report output, staging | Durability, lifecycle rules, Object Lock |
| Cache and dedup | ElastiCache for Valkey 7.2 | Per cell and per region | Dedup keys (24-hour TTL), response cache in web-bff, notification state | Low-latency key access, TTL |

Two further stores support infrastructure rather than domain data: the Temporal 1.25 cluster, whose persistence is a dedicated Aurora PostgreSQL cluster per region, and Apicurio Registry 2.6, whose artifacts are stored in the regional `control` cluster.

The selection rules the squads apply are short. A record that a user edits or that has a legal meaning goes in Aurora. A record that arrives in volume, is never edited and is queried by time range goes in ClickHouse. A file goes in S3 and is referenced from Aurora by key. A derived, rebuildable view for fast reads goes in OpenSearch or Valkey, and is never the system of record. The alternatives to the main choices are recorded in the ADRs: schema-per-tenant and database-per-tenant were rejected in ADR-002 because the migration cost across a fleet of 600 tenants was disproportionate; TimescaleDB, Amazon Timestream and Apache Druid were rejected in ADR-006; a Glacier-only archive was rejected in ADR-007 because it cannot serve the occasional query against two years of raw telemetry.

### 8.2 Transactional Data in Aurora PostgreSQL

**Cluster layout.** Each cell has one Aurora PostgreSQL 16 cluster with a writer on `db.r7g.4xlarge` (16 vCPU, 128 GiB) and two readers of the same class in different availability zones from the writer and from each other. The control plane has the `control` cluster (tenant-service, identity-service, billing-service, the schema registry artifacts), the `authz` cluster (OpenFGA), the `marketplace` cluster and, in the regional shared tier, the `migration` cluster. Each is a three-AZ cluster in us-east-2 with a secondary cluster in us-west-2 as part of an Aurora Global Database (ADR-017). Sizing of the infrastructure is covered in section 17.4; this section states the data-side assumptions.

| Cluster | Writer | Readers | Expected size at GA | Expected size at full scale | Notes |
| --- | --- | --- | --- | --- | --- |
| Cell (`use2-c01` to `use2-c03`) | db.r7g.4xlarge | 2 x db.r7g.4xlarge | 0.8 TB | 2.5 TB | Roughly 20,000 vehicles per cell at GA, up to 60,000 at capacity |
| `control` | db.r7g.2xlarge | 1 x db.r7g.2xlarge | 60 GB | 250 GB | Low volume, high criticality |
| `authz` | db.r7g.xlarge | 2 x db.r7g.xlarge | 20 GB | 120 GB | Read replicas for authz-service in each cell |
| `marketplace` | db.r7g.xlarge | 1 x db.r7g.xlarge | 10 GB | 150 GB | |
| `migration` | db.r7g.xlarge | none | 100 GB | 100 GB | Peaks during waves, scaled down after cut-over |

Aurora storage grows automatically, so the sizes above are used for capacity planning and for backup time, not for provisioning. The cell cluster's per-table growth is dominated by DVIRs (about 80 GB a year in a full cell), meter readings, the audit-relevant history tables and the `sync_changelog` table of mobile-sync-service. A cluster is flagged for review at 4 TB, and the table-level partitioning described below keeps individual relations small enough to maintain.

**Schema ownership.** Each service owns a PostgreSQL schema in the cell cluster: `asset`, `workorder`, `pm`, `inventory`, `purchasing`, `compliance`, `sync`, `fault`, `notification`, `integration`. A service connects with its own database role that has privileges on its own schema only. There are no cross-schema foreign keys and no cross-schema joins; references between contexts are plain identifiers validated at write time through a gRPC call or an event-fed local read model. This makes it possible to move a service's schema to its own cluster without a data model change if a service outgrows the shared writer, and the sync changelog and the compliance schema are the two most likely candidates.

**Constraints and indexing.** Within a schema the model uses the full strength of PostgreSQL. Foreign keys are enforced within a service, always as composite keys `(tenant_id, parent_id)` so that a child can never reference a parent in another tenant. Check constraints enforce state sets and non-negative quantities. The binding table uses an exclusion constraint:

```sql
ALTER TABLE asset.device_binding
  ADD CONSTRAINT device_one_asset_at_a_time
  EXCLUDE USING gist (
    tenant_id WITH =,
    device_id WITH =,
    tstzrange(valid_from, valid_to) WITH &&
  );
```

Index design follows one rule: `tenant_id` first. A typical work order index is `(tenant_id, asset_id, opened_at DESC)`, and the unit-number uniqueness index is `(tenant_id, unit_number)`. Large append-heavy tables (meter readings, inventory transactions, audit-relevant history, DVIRs, sync changelog) are range-partitioned by month on their time column with `pg_partman`, and partitions older than the online window are detached to a read-only archive tablespace according to the retention rules in section 8.8.

**Transactions and the outbox.** Every state-changing operation writes its entity changes and its outbox rows in a single transaction (ADR-004). The outbox table is `outbox.event` with columns `id`, `tenant_id`, `aggregate_type`, `aggregate_id`, `event_type`, `payload` (Avro bytes), `headers` and `created_at`. Debezium on MSK Connect reads the write-ahead log, routes rows by `event_type` to the matching topic, keyed by `tenant_id` for domain topics, and a cleanup job deletes published rows after 24 hours. Section 8.7 describes the pipeline.

**Connection management.** Services use HikariCP with 20 connections per pod, and transaction pooling is not used between the service and the database, because the tenant context (section 8.3) is session-scoped within a transaction. At the sizing of three web-bff and service pods per hot service per cell, the writer sees fewer than 1,500 connections at the largest cell; Aurora's limit on the writer class is above 5,000. Read-only queries that tolerate replica lag (lists, search hydration, reports for the operational screens) use the readers through a separate pool. The reader lag budget is 1 second, and a service that reads its own write uses the writer.

**Availability and recovery.** An Aurora failover to a reader completes in about 30 seconds, and the service pools reconnect. The point-in-time recovery window is 35 days, daily snapshots are kept for 35 days, and monthly snapshots are kept for 12 months and copied to us-west-2 (NFR-DR-004). The Global Database replica in us-west-2 normally lags the primary by less than one second and carries the RPO of 15 minutes for transactional data (NFR-DR-001). The cell-level restore runs quarterly as a drill (section 20.6).

### 8.3 Tenant Isolation in the Data Tier

A cell holds up to 150 tenants in one schema, so isolation in the data tier is a set of layered controls that do not depend on any single piece of application code. The layers are Row-Level Security in Aurora, composite keys that include the tenant, tenant-aware indexes and filtered aliases in OpenSearch, tenant-partitioned ClickHouse tables with row policies, per-tenant S3 prefixes with bucket policies, and per-tenant data keys for attachments. Section 15 presents these as a single isolation model with tests; this section specifies the Aurora mechanics.

**The policy.** Every tenant-owned table has RLS enabled and forced, and a single policy comparing the row's `tenant_id` with a transaction-local setting:

```sql
ALTER TABLE workorder.work_order ENABLE ROW LEVEL SECURITY;
ALTER TABLE workorder.work_order FORCE ROW LEVEL SECURITY;

CREATE POLICY tenant_isolation ON workorder.work_order
  AS PERMISSIVE FOR ALL
  TO tw_app
  USING      (tenant_id = current_setting('app.tenant_id', true))
  WITH CHECK (tenant_id = current_setting('app.tenant_id', true));
```

The second argument `true` to `current_setting` makes a missing setting return NULL instead of raising an error. A NULL comparison is never true, so a transaction that forgets to set the tenant sees zero rows and cannot insert any, and the failure is silent but safe. Application code treats a missing tenant context as a programming error before the query reaches the database, and the service framework raises an exception, so the database policy is the second line of defense and not the first.

**Roles.** Four database roles exist in each cell cluster. `tw_owner` owns the tables and runs migrations; it is not used by services at runtime and it does not have the `BYPASSRLS` attribute, but `FORCE ROW LEVEL SECURITY` ensures it is subject to policies when it does run queries. `tw_app` is the runtime role of each service, with `NOBYPASSRLS` and privileges only on its own schema. `tw_report` is read-only with the same policy and is used for support queries through the break-glass procedure (section 14.7). `tw_ops` has `BYPASSRLS` for use by on-call engineers during incidents and requires a break-glass session, with every statement logged through `pgaudit` and shipped to the audit pipeline. No service holds credentials for `tw_ops`.

**Setting the tenant.** The tenant is established per transaction by the service framework, a shared Kotlin library, using `set_config('app.tenant_id', :tenantId, true)`. The third argument makes the setting local to the transaction, equivalent to `SET LOCAL app.tenant_id`. A transaction ending, by commit or rollback, discards it, so a pooled connection never carries one request's tenant into another's. The tenant identifier comes from the verified JWT claim `tenant_id` that Kong and the service both validate (section 15.2), never from a request parameter. Tenant-agnostic jobs, such as the nightly ledger reconciliation, iterate over tenants and open one transaction per tenant.

**Figure 8.1 — RLS tenant context for a request**

```mermaid
sequenceDiagram
  participant B as Browser
  participant K as Kong
  participant W as web-bff
  participant S as workorder-service
  participant DB as Aurora cell cluster
  B->>K: GET /graphql with Bearer JWT
  K->>K: Verify signature, expiry, claims tenant_id and cell_id
  K->>W: Forward request with validated claims
  W->>S: gRPC WorkOrderService.GetWorkOrder with metadata tenant_id
  S->>S: Verify tenant_id in metadata matches JWT claim
  S->>DB: BEGIN
  S->>DB: SELECT set_config('app.tenant_id', tenant_id, true)
  S->>DB: SELECT * FROM work_order WHERE id = $1
  DB->>DB: Apply policy tenant_isolation, row tenant_id must equal app.tenant_id
  DB-->>S: 0 or 1 rows
  S->>DB: COMMIT, setting discarded
  alt row not found or belongs to another tenant
    S-->>W: NOT_FOUND
    S->>S: Write audit event and raise security alert
    W-->>B: 404
  else row visible
    S-->>W: WorkOrder
    W-->>B: 200 with work order
  end
```

The sequence shows three independent checks on the way to a row: Kong verifies the token, the service verifies that the propagated tenant matches the token, and the database applies the policy. A request for another tenant's record returns 404 and not 403, so the response does not confirm that the record exists, and the service writes an audit event and raises a security alert (QAS-06). The query contains no `tenant_id` predicate in the application SQL beyond the policy; the composite primary key and the index prefix mean the planner still uses an index scan, and the policy predicate is pushed into the index condition.

**What RLS does not do.** Policies do not protect against a service that sets the wrong tenant, which is why the tenant source is restricted to the verified token. They also add a small planning overhead: measurements on the reference workload show a 3 to 5% increase in read latency, inside the budget for the API read target of p95 ≤ 300 ms (NFR-PERF-001). Joins to reference tables without a tenant (the fault code catalog, VMRS code sets) use plain tables without RLS, and they are granted read-only to the runtime role.

**Dedicated cells.** A large Enterprise tenant that justifies a stronger boundary can be placed in a dedicated cell from Phase 3 (the add-on is $6,000 per month with a 2,000-vehicle minimum). Inside a dedicated cell the same schema, the same policies and the same code run; the difference is that the tenant shares nothing with others, and the number of tenants in the cluster is one (ADR-002, ADR-001).

### 8.4 Search Indexes

OpenSearch serves list screens, global search and type-ahead. Each cell has an OpenSearch domain with three data nodes of `r7g.large.search` and three dedicated manager nodes, and three indexes: `assets`, `workorders` and `parts`. Marketplace vendor search uses a separate `vendors` index in the control plane, populated by marketplace-service.

Search is a derived view. Aurora is the system of record, and an index can be rebuilt from it. Indexing is event-driven: an indexer consumer group in each cell reads `tw.asset.*`, `tw.workorder.*` and `tw.inventory.*` events, fetches the current entity from the owning service where the event is a delta, and writes a document. Indexing lag is normally under 3 seconds, with an alert at 30 seconds.

**Tenant scoping.** Every document carries `tenant_id`. Indexes use custom routing on `tenant_id`, so a tenant's documents land on a small number of shards and a query touches only those shards. Services never query the index directly; they query through a per-tenant filtered alias of the form `workorders-{tenant_id}` whose filter is `term: tenant_id`. The alias is created at tenant provisioning and removed at offboarding. A tenant whose document count passes 1M in any index is moved to a dedicated index with its own shards, which is how the p95 ≤ 400 ms target is met on a tenant index of 1M documents (NFR-PERF-004).

| Index | Per-document fields (selected) | Primary shards | Expected docs per large tenant | Analyzer notes |
| --- | --- | --- | --- | --- |
| `assets` | unit_number, vin, make, model, class, status, location, group ids | 6 | 12,000 (hard limit) | Unit number and VIN use keyword plus edge n-gram for prefix match |
| `workorders` | number, asset unit number, status, type, priority, description, VMRS codes, opened_at | 12 | 1M and up over 7 years | English and Spanish analyzers by tenant locale |
| `parts` | part_number, manufacturer, description, cross-references, VMRS component | 6 | 250,000 | Part numbers normalized by stripping punctuation and case |
| `vendors` (control plane) | legal_name, dba, services, certifications, geo_shape or geo_point | 3 | 1,200 vendors by 2028 | Geo-distance filter for the 50-mile default radius |

Each index has one replica. A snapshot of each index to S3 is taken daily, but the recovery plan is to rebuild from Aurora: at full scale a cell's rebuild takes under two hours, and search is a degraded-mode feature (NFR-AVL-005), meaning work orders, PM and DVIRs keep working while search recovers.

### 8.5 Telemetry and Analytics in ClickHouse

ClickHouse Cloud on AWS carries every high-volume, append-only, time-ranged dataset: normalized signals, fault history, the audit query index and the analytics marts (ADR-006). There is one ClickHouse service per region, reached over AWS PrivateLink from the cell VPCs, and the databases `telemetry`, `analytics` and `audit` separate the workloads. The volume that justifies it is concrete: 2,180 records per connected vehicle per day on average means about 131 million rows a day at GA (60,000 connected vehicles) and about 427 million rows a day at 196,000 connected vehicles. At an average normalized message size of 600 bytes that is about 78 GB a day at GA and 256 GB a day at full scale before compression. Columnar compression of the typed signal columns brings the 90-day hot set at full scale to roughly 3 TB on disk.

**The `signals` table.** The table is partitioned by month and ordered by tenant, asset and observation time, so that the dominant query, one asset's history over a time range for one tenant, reads contiguous granules:

```sql
CREATE TABLE telemetry.signals ON CLUSTER default
(
  tenant_id     LowCardinality(String),
  asset_id      String,
  device_id     String,
  vendor        LowCardinality(String),
  signal_type   Enum8('position' = 1, 'meter' = 2, 'engine' = 3, 'fault' = 4, 'ignition' = 5),
  observed_at   DateTime64(3, 'UTC'),
  received_at   DateTime64(3, 'UTC'),
  lat           Nullable(Float64),
  lon           Nullable(Float64),
  speed_mph     Nullable(Float32),
  odometer_mi   Nullable(Float64),
  engine_hours  Nullable(Float64),
  coolant_temp_f Nullable(Float32),
  oil_pressure_psi Nullable(Float32),
  fuel_level_pct Nullable(Float32),
  def_level_pct Nullable(Float32),
  raw_ref       String
)
ENGINE = ReplicatedMergeTree
PARTITION BY toYYYYMM(observed_at)
ORDER BY (tenant_id, asset_id, observed_at)
TTL toDateTime(observed_at) + INTERVAL 90 DAY DELETE
SETTINGS ttl_only_drop_parts = 1;
```

The `raw_ref` column points to the originating raw message in the S3 landing zone, so any signal can be traced to the bytes the vendor sent. The sort key begins with `tenant_id` for the same reason Aurora indexes do: it makes a tenant's data physically contiguous and makes tenant row policies cheap. Late and out-of-order messages are accepted (FR-TEL-016) because the table is keyed by observation time and not insertion order; duplicates that escape the Valkey dedup are removed at read time by the query layer for position and meter signals and are harmless for engine snapshots. The TTL drops whole monthly parts once every row in them is past 90 days, which makes expiry a metadata operation. The archive of the same data is already in S3, as section 8.9 explains, so expiry in ClickHouse never deletes the only copy.

**Insertion path.** The telematics-normalizer writes through a batch insert interface in batches of up to 10,000 rows or one second, whichever comes first, with `async_insert` disabled so that back-pressure is visible to the consumer. Insert failures stop offset commits, which is the signal the consumer-lag alerting depends on (section 10.15). Fault signals are also routed to the `telemetry.fault_history` table, ordered by `(tenant_id, asset_id, first_seen_at)` with no TTL, which serves the 7-year fault event retention.

**Rollups.** An incremental materialized view maintains `telemetry.signal_hourly`, an `AggregatingMergeTree` keyed by `(tenant_id, asset_id, toStartOfHour(observed_at))` holding min, max, average and count states for the numeric payload columns and the last odometer and engine-hours values. The rollups have a 7-year TTL (NFR-RET-005) and serve trend charts, utilization and idle-time calculations (FR-TEL-018, FR-TEL-019) without scanning raw rows.

**Analytics marts.** Analytics-service owns the `analytics` database. Operational marts for cost per mile, PM compliance, downtime, MTTR, parts fill rate and technician utilization are built from domain events by a ClickHouse Kafka Connect sink reading the domain topics into staging tables and incremental materialized views. A work order closing is visible in operational dashboards within 5 minutes (QAS-18, NFR-PERF-012). Financial marts are different: they are rebuilt nightly from a consistent snapshot, finish by 02:00 in each tenant's local time and serve the reports that finance users reconcile with the ERP. A standard 12-month report on an L tenant must run in 10 seconds or less (NFR-PERF-005).

**Tenant row policies.** Services connect to ClickHouse with a service-specific user, and every query carries a custom setting naming the tenant. A row policy on each table enforces it:

```sql
CREATE ROW POLICY tenant_scope ON telemetry.signals
  FOR SELECT USING tenant_id = getSetting('SQL_tenant_id')
  TO tw_reader;
```

The user `tw_reader` cannot omit or override the setting; the query gateway in analytics-service and the history endpoints in fault-service set it from the verified token. The writer users used by the normalizer and the sinks have no row policy, because they never run tenant-scoped reads. Section 15.3 covers testing.

**Operations.** ClickHouse Cloud handles replication across three availability zones. Cost control at full scale is a known risk (Appendix E): the 12% share of the infrastructure budget assumes a compression ratio of at least 8 to 1 and an average of 2,180 records per vehicle per day. Backups use the managed service's snapshots, taken daily and retained 7 days, and the ultimate recovery path for telemetry is replay from the vendors and from the S3 raw landing (section 10.10). That is why raw telematics has an RPO of 1 hour (NFR-DR-003) while transactional data has 15 minutes.

### 8.6 Object Storage and Attachments

S3 holds everything that is a file or a bulk batch. Buckets are regional and named by purpose. Each is encrypted with SSE-KMS using a regional key for its purpose, has Block Public Access enabled, requires TLS, and is reachable from workloads only through gateway VPC endpoints with endpoint policies (section 13.3).

| Bucket | Content | Prefix scheme | Special controls |
| --- | --- | --- | --- |
| `tw-attachments-{region}` | Photos and files on work orders, assets, defects and DVIRs | `{tenant_id}/{entity}/{yyyy}/{mm}/{object_id}` | Per-tenant envelope encryption; virus scan; quarantine prefix with 24-hour expiry |
| `tw-compliance-{region}` | DVIR renderings, signatures, inspection reports, audit pack outputs | `{tenant_id}/{record_type}/{yyyy}/{mm}/{object_id}` | Object Lock in governance mode with retention matching the record (3 years for DVIRs and inspections) |
| `tw-audit-{region}` | Hash-chained audit batches | `{yyyy}/{mm}/{dd}/{batch_id}` | Object Lock in compliance mode, 7 years (ADR-019) |
| `tw-telematics-raw-{region}` | Raw vendor deliveries as landed | `{vendor}/{yyyy}/{mm}/{dd}/{hh}/{batch_id}` | Lifecycle into the Iceberg archive; 25-month expiry |
| `tw-archive-{region}` | Iceberg tables, Parquet files | Warehouse layout by table | Athena workgroup quotas; lifecycle delete at 25 months |
| `tw-reports-{region}` | Report outputs, scheduled report files | `{tenant_id}/reports/{run_id}` | Expiry 30 days; presigned download only |
| `tw-staging-{region}` | Integration sync files, migration extracts | `{tenant_id}/{system}/{job_id}` | Expiry 14 days after job completion |

**Attachment upload.** Photos are captured on a mobile device, compressed to 4 MB or less each and uploaded in the background. A work order line can carry up to 12 photos. The client asks mobile-sync-service or the owning service for an upload URL, and the service returns a presigned PUT URL valid for 15 minutes that is scoped to a quarantine key under the tenant's prefix, with a content-length condition and an allowed content type. After upload, an S3 event starts a virus and type scan (DR-018). A clean object is re-encrypted with the tenant's data key and moved to its final key, and the service writes the attachment metadata row, then emits an event. An infected object is deleted and a security event is recorded. Figure 9.9 shows the sync protocol around this.

**Per-tenant keys.** Attachments use envelope encryption with a data key per tenant (NFR-TEN-004). A regional KMS key encrypts the tenant data keys, which are generated with `GenerateDataKey` using an encryption context of `tenant_id` and stored wrapped in the control plane. The data key is rotated annually, and old versions are retained to decrypt old objects. Deleting a tenant's wrapped keys at offboarding makes any backup copy of its attachments unreadable, which supports the offboarding timeline in section 8.10. Section 13.4 describes the key hierarchy in Figure 13.2.

**Limits.** Attachment storage by plan is 25 GB for Essentials, 250 GB for Professional and 2 TB for Enterprise, measured by billing-service from a daily S3 inventory report and exposed as `storage_gb` on the usage record. Uploads beyond the quota are rejected with a problem response, and a warning is raised at 90%.

### 8.7 Data Movement and Change Data Capture

All data movement between services is through events, and all events originate from the transactional outbox (ADR-004). There is no dual write anywhere in the system: a service never writes to the database and Kafka separately. This eliminates the failure mode in which a work order exists without its event, or the reverse.

**Pipeline.** A service transaction inserts the entity rows and an `outbox.event` row. Debezium, deployed as a connector on MSK Connect, reads the PostgreSQL write-ahead log through logical decoding (`pgoutput`), applies the outbox event router transformation, and publishes to the topic named in the event type. Each cell has its own connector and replication slot, so a slow slot in one cell cannot hold back another. The connector writes the CloudEvents attributes into Kafka headers (`ce_id`, `ce_type`, `ce_source`, `ce_time`, `tenantid`, `cellid`, `traceparent`) and the Avro payload into the value, registered in Apicurio Registry (ADR-005). Domain topics are keyed by `tenant_id`, have 24 partitions and keep 7 days of data. Connector settings that matter: `heartbeat.interval.ms` of 10,000 so idle slots advance, `slot.drop.on.stop` false so a restart resumes where it left off, and `tombstones.on.delete` false.

Delivery is at least once. A connector restart can publish an event twice, so consumers deduplicate on the event identifier (`ce_id`), usually through a processed-events table with a unique key in their own transaction. The ordering guarantee is per tenant, not global, because the key is `tenant_id`; consumers that need per-entity ordering use the aggregate version carried in the payload. Replication slot lag is the key health metric: an alert fires at 60 seconds or 1 GB of retained WAL, and the runbook is to scale the connector task or reduce the producer burst, since a stuck slot lets WAL accumulate on the writer.

**Consumers.** Four kinds of consumer sit on the domain topics. The OpenSearch indexers in each cell maintain the search indexes (section 8.4). The ClickHouse sink writes domain events into the analytics staging tables. Audit-service consumes all domain topics and writes the immutable audit trail (section 16.3). Service-to-service consumers react to events from their upstream contexts, for example pm-service consuming `tw.asset.meter-recorded.v1`.

**Figure 8.2 — Data movement from Aurora outbox to downstream stores**

```mermaid
flowchart LR
  subgraph CELL["Cell (for example use2-c01)"]
    SVC["Domain services<br/>(asset, workorder, pm, inventory, ...)"]
    AUR[("Aurora PostgreSQL<br/>entity tables + outbox.event")]
    DBZ["Debezium on MSK Connect<br/>(pgoutput, outbox router)"]
    MSK[["MSK domain topics<br/>tw.context.event.v1<br/>24 partitions, 7 days"]]
    IDX["OpenSearch indexers"]
    OS[("OpenSearch<br/>assets, workorders, parts")]
    CONS["Consumer services<br/>(pm, notification, integration)"]
  end
  subgraph REGION["Regional"]
    SINK["ClickHouse Kafka Connect sink"]
    CH[("ClickHouse<br/>analytics marts")]
    AUD["audit-service"]
    S3A[("S3 Object Lock<br/>tw-audit")]
  end
  REG["Apicurio Registry<br/>(Avro schemas)"]
  SVC -->|"single transaction"| AUR
  AUR -->|"WAL via logical slot"| DBZ
  DBZ -->|"publish"| MSK
  DBZ -.->|"schema lookup"| REG
  MSK --> IDX
  IDX --> OS
  MSK --> CONS
  MSK -->|"MirrorMaker 2 or cell topics"| SINK
  SINK --> CH
  MSK --> AUD
  AUD --> S3A
```

The figure traces a change from the service's transaction to every store that learns about it. The single arrow into Aurora is the key property: the entity and the outbox row are one commit. Everything to the right of the connector is derived and asynchronous. A failure of an indexer, the sink or audit-service delays that consumer and does not affect the service that made the change, because Kafka retains the events for 7 days. The regional consumers read from cell topics through the cell-to-region topic forwarding configured by the platform team; in the diagram this is shown as a single edge because the mechanism is the same for every cell.

**Telemetry movement.** Telemetry does not use the outbox, because vendors, not Tidewater services, originate it. The path is telematics-ingest to the raw topic, then the normalizer to ClickHouse and to the signal topics (Figure 10.1). The fan-out from regional signal topics to cell topics carries meter and fault observations into cells where asset-service, fault-service and pm-service consume them.

### 8.8 Retention and Lifecycle

Retention is a product commitment and a regulatory obligation, so each rule has a named enforcement mechanism and a verification. The table restates the retention rules (NFR-RET-001 to NFR-RET-009) with the mechanism that implements each.

| Data | Retention | Mechanism | Requirement |
| --- | --- | --- | --- |
| Work orders and maintenance history | 7 years after work order closure | Retention date stored on closure; purge job deletes expired rows and attachments | NFR-RET-001 |
| DVIRs and defect certifications | 3 years (regulatory minimum is 3 months) | Object Lock retention on renderings; partition drop after 3 years | NFR-RET-002 |
| Annual inspection records | 3 years (regulatory minimum is 14 months) | Object Lock retention; purge job | NFR-RET-003 |
| Asset maintenance records after disposal | 18 months after the asset leaves the tenant's control, never less than the 7-year work order rule | Retention date is the later of the two; purge job honours the later | NFR-RET-009 |
| Raw telematics messages | 90 days hot in ClickHouse, then cold archive in S3 (Parquet, Iceberg tables) until 25 months after receipt, then deleted | ClickHouse TTL at 90 days; Iceberg partition expiry and S3 lifecycle at 25 months | NFR-RET-004 |
| Normalized signal hourly rollups | 7 years | ClickHouse TTL | NFR-RET-005 |
| Fault events | 7 years | `fault_history` retention; Aurora purge | NFR-RET-005 |
| Audit log | 7 years, immutable | S3 Object Lock, compliance mode | NFR-RET-006 |
| Notification delivery log | 13 months | Partition drop | NFR-RET-007 |
| Application logs | 30 days hot, 1 year archive | Loki retention and S3 lifecycle | NFR-RET-007 |
| Traces | 14 days | Tempo retention | NFR-RET-007 |
| Soft-deleted records | Recoverable for 30 days, then purged | Nightly purge job | NFR-RET-007 |
| Tenant offboarding | 90-day export window after contract end, then hard delete within 30 days; backups containing the tenant age out within 35 more days | Offboarding workflow (section 8.10) | NFR-RET-008 |
| Marketplace vendor profile after closure | 7 years (financial records) | Profile status `closed`; purge job | NFR-RET-007 |

**Lifecycle for ordinary records.** Most tenant records follow a three-state life. A record is active until a user deletes it. A deleted record is soft-deleted: a `deleted_at` column is set, RLS-aware views exclude it from normal queries, and it can be restored for 30 days (DR-022). After 30 days a nightly job purges it, along with its search document and attachments. Some records cannot be soft-deleted at all because they are legal records: closed work orders, submitted DVIRs, certifications and audit events are never deleted by a user, and only the retention schedule removes them.

**Legal holds.** A tenant admin or Tidewater staff, acting under the break-glass procedure, can place a hold on a tenant, an asset or a date range. A hold suspends the purge for covered records and the hold itself is audited. Holds do not extend the S3 lifecycle on raw telematics, because raw telematics is not a compliance record; they apply to the records listed in the table above as compliance records.

**Figure 8.3 — Record lifecycle and raw telematics lifecycle**

```mermaid
stateDiagram-v2
  state "Ordinary tenant record" as RecordLife {
    [*] --> Active
    Active --> SoftDeleted: user deletes
    SoftDeleted --> Active: restore within 30 days
    SoftDeleted --> Purged: 30 days elapsed
    Purged --> [*]
  }
  state "Raw telematics message" as RawLife {
    [*] --> Hot: received
    Hot --> ColdArchive: 90 days elapsed, ClickHouse TTL
    ColdArchive --> Deleted: 25 months after receipt
    Deleted --> [*]
  }
```

The left-hand life applies to editable records such as parts, vendors and saved views. The only exit from soft-deleted other than purge is restoration, and restoration is audited. The right-hand life has no user-visible transitions: a raw message is hot for 90 days while it is queryable in ClickHouse, sits in the Iceberg archive for the remaining months and is deleted at 25 months after receipt. The Iceberg copy exists from the moment of receipt and the transition at 90 days is the end of the ClickHouse copy; there is no window in which the message has no copy. Legal records follow neither diagram: they are kept for the period in the table and then deleted by the schedule.

### 8.9 Archival and Cold Storage

The cold archive is an Apache Iceberg warehouse on S3 (ADR-007). It exists because raw telematics is large, rarely queried and valuable for disputes: a customer who challenges a speeding event or a fault timeline 14 months later needs the original message. Keeping 25 months in ClickHouse would multiply the 12% budget line several times; a Glacier-only archive would make the occasional query unaffordable in time.

**Tables.** The main table is `telemetry.raw_messages`, partitioned by `day(received_at)` and `bucket(16, tenant_id)`. Columns are `tenant_id`, `vendor`, `vendor_device_id`, `received_at`, `batch_id`, `payload` (the vendor payload, as received) and `ingest_node`. The files are Parquet with zstd compression and a target size of 256 MB. A second table, `telemetry.signals_archive`, holds normalized signals rolled out of ClickHouse for the same horizon, partitioned the same way, for queries that need typed columns. An Iceberg sink job reads the raw topic and appends to `raw_messages` in 5-minute commits. A daily compaction job merges small files and rewrites manifests, and a weekly job expires snapshots older than 7 days.

**Queries.** Athena queries run in a workgroup per environment with a per-query scan limit of 1 TB and a result bucket with 7-day expiry. Support engineers and the tenant data export (section 8.10) use these queries. Tenant scoping is by predicate on `tenant_id`, enforced by a query service that supports staff and by Lake Formation row filters for any direct access, and every Athena query is logged to the audit trail. A typical single-asset, single-week query reads under 1 GB and returns in under 30 seconds.

**Expiry.** The deletion of raw telematics at 25 months is enforced twice. An expiry job drops Iceberg partitions whose `received_at` day is more than 25 months old and removes orphaned files. As a backstop, an S3 lifecycle rule on the archive prefix expires objects at 761 days, which is the day count of 25 months at the longest month lengths. The job and the lifecycle rule must agree, and a daily check that lists the oldest partition fails the build of the compliance dashboard if any data older than 25 months exists (QAS-16 for tenant offboarding uses a similar check).

**Transactional archive.** Large append-only Aurora tables follow a lighter version of the same scheme. Monthly partitions of the inventory ledger, meter readings and the sync changelog older than 24 months are exported to Parquet in `tw-archive-{region}` as Iceberg tables `maintenance.*_archive`, verified by row count and checksum, and then detached and dropped from Aurora. The data stays queryable for reports through Athena, and a restore into a staging table is possible if a dispute requires it. DVIRs and inspections are not archived to Athena in this way, because their authoritative copy is the Object-Lock rendering in `tw-compliance-{region}` and their database rows are small; they remain in Aurora until the 3-year retention ends.

### 8.10 Tenant Data Export and Deletion

A tenant owns its data, and the platform must be able to hand all of it back and then destroy it provably. Both capabilities are workflows in tenant-service, orchestrated by Temporal (ADR-009), and both fan out to every store described above.

**Export (FR-TEN-009, DR-023).** A Tenant Owner requests a full export from the admin console, or Tidewater staff trigger one at offboarding. The export workflow asks each cell service for its portion through a streaming gRPC export method and writes the results to `tw-exports-{region}` under the tenant's prefix. The format is JSON Lines for every entity, one file per entity type, plus CSV for the entities that people open in spreadsheets (assets, work orders, parts, purchase orders, DVIRs), plus the attachment files at their original names in a folder tree keyed by entity. ClickHouse signal history and the Iceberg raw archive are exported as Parquet on request, because their size makes JSON Lines impractical. A manifest lists every file with its size and SHA-256 checksum, and the archive is encrypted with the tenant's data key. The download links are presigned URLs valid for 24 hours and regenerated on request. For an L tenant of 1,000 vehicles the export is typically under 20 GB and finishes in under two hours.

**Offboarding (FR-TEN-010, NFR-RET-008).** Offboarding has a fixed timeline that mirrors the retention rule. At contract end the tenant moves to status `offboarding`, access becomes read-only for administrators and the 90-day export window starts. Integrations are paused and API keys are revoked. At day 90 the deletion workflow starts, and the hard delete completes within 30 days. Backups that contain the tenant's data then age out of Aurora point-in-time recovery and snapshots within 35 further days. The steps in the deletion workflow are, in order:

1. Verify the export was delivered or the window lapsed, and check for a legal hold.
2. Delete rows by tenant in every service schema in the cell, using a purge procedure that runs under a dedicated purge role in batches, table by table in dependency order, with the job recording counts.
3. Delete the tenant's OpenSearch filtered aliases and documents, and its dedicated indexes if any.
4. Delete the tenant's ClickHouse rows with a lightweight delete on `tenant_id` for signals, fault history and marts, followed by an optimize of affected parts.
5. Delete the tenant's Iceberg rows with a row-level delete on `tenant_id` and rewrite the affected data files.
6. Delete the tenant's S3 prefixes in every bucket. Objects under Object Lock governance retention are deleted using the bypass permission, which is held only by the purge role and requires two-person approval recorded in the audit trail.
7. Destroy the tenant's wrapped data keys, which makes any remaining copy of its attachments unreadable.
8. Remove the tenant's Valkey keys, its routing record and its Auth0 organization, and cancel its Stripe subscription.
9. Run the purge verification job and issue the deletion certificate.

**Verification (DR-030, QAS-16).** The verification job queries every store for the tenant identifier, expects zero rows, objects and documents, and records the result with timestamps. The certificate states what was deleted, when, and which items age out later: backups within 35 days, and Kafka topic data within its 7-day retention. A failed verification pages the Platform squad. The audit log is the one dataset that is not deleted: audit events are immutable for 7 years (ADR-019), and they hold identifiers, actions and hashes, not business content. The offboarding certificate says so.

### 8.11 Data Quality and Lineage

Data that people use to pass audits and to make buying decisions has to be correct, and correctness is monitored, not assumed. Data quality rules (DR-028) are executable assertions, owned by the squad that owns the data, run by a Temporal schedule in each cell and in the regional tier, and reported as metrics to Mimir. A failed rule opens an alert to the owning squad's on-call, and the severity depends on the dataset.

| Check | Dataset | Frequency | Failure action |
| --- | --- | --- | --- |
| Ledger equals stock: sum of `InventoryTransaction` per part and location equals `StockLevel.on_hand` | Inventory | Nightly | Page inventory on-call; block cycle-count approval for the part |
| Cost roll-up: work order totals equal the sum of its lines | Maintenance | Nightly | Ticket to Shop Floor; recompute from lines |
| Referential integrity across contexts: asset ids on work orders, defects and DVIRs exist in asset-service | Cross-context | Nightly | Ticket to owning squad |
| Meter monotonicity: accepted readings never decrease without a rollback flag | Asset | Continuous | Reading rejected at write; counted |
| Event completeness: every outbox row is published within 5 minutes | Outbox | Every minute | Page Platform if lag exceeds 5 minutes |
| Telemetry completeness: rows in ClickHouse versus messages consumed from the raw topic | Telematics | Hourly | Alert Signals if variance exceeds 0.1% |
| Telemetry freshness: age of the newest signal per active connection | Telematics | Every minute | Stale-device alert (FR-TEL-014) |
| Hash chain integrity: DVIR and audit batch hashes verify | Compliance | Daily | Page Compliance and security (QAS-15) |
| Retention conformance: no data older than its retention, no deletion before it | All | Daily | Alert owner |
| Mart reconciliation: operational dashboards agree with Aurora counts within the 5-minute freshness | Analytics | Hourly | Alert Insights |

Rules that have caught real issues in the Classic migration rehearsals are promoted to blocking checks in the migration-service validation stage (section 9.18).

**Lineage (DR-029).** Every number on a report traces to its sources. The analytics metric catalog is a versioned table of metric definitions: for each metric (cost per mile, PM compliance, MTTR and so on) it records the formula, the source tables and events, the freshness class and the owner. The report builder and the standard reports render the metric version they used, and a report run records the data-snapshot time and the metric versions. At the event level, the CloudEvents `ce_id` and `traceparent` headers connect an analytics row back to the producing event and the originating request, and the audit log can then say which user caused it. Batch jobs, including the nightly marts and the ERP exports, emit OpenLineage events to a collector so the dependency graph between datasets is queryable. A finance user who asks "where does this cost per mile come from" gets the formula, the work orders and the mileage sources in one view.

Reference data ownership (DR-025) is explicit: the fault code catalog, VMRS code sets and inspection form definitions are global and owned by the Signals, Shop Floor and Compliance squads respectively, released as versioned data, and tenants reference a version. Tenant-owned reference data, such as service programs, parts catalogs and labor rates, is never edited by Tidewater staff outside the break-glass procedure.

### 8.12 Schema Migration Practices

The platform deploys without downtime (NFR-AVL-003, QAS-11), and the data tier is the part where that promise is easiest to break. Four practices keep schema changes safe across a fleet that will grow from three cells to five and beyond.

**Expand and contract.** Every change is split into compatible steps released separately. The expand step adds the new column, table or index with a default or nullable form, and the application deployed with it writes both shapes. A backfill moves existing data. The contract step, released at least one full deployment later, removes the old shape. At every moment the previous version of the application and the next version both run correctly against the database, because canary rollouts (5%, 25%, 100%) mean two versions of a service are live together (ADR-018).

**Flyway migrations as a pre-deploy job.** Each service owns versioned Flyway scripts in its repository. A pre-sync Argo CD hook runs the migration as a Kubernetes job using the `tw_owner` role before the new pods start, in one cell at a time: the first cell in the rollout order takes the change first and acts as the canary for the schema. Migration jobs set `lock_timeout` to 3 seconds and `statement_timeout` to 15 minutes. They retry on lock timeout, create indexes `CONCURRENTLY` and add constraints as `NOT VALID` followed by a separate `VALIDATE CONSTRAINT`. Changes that would rewrite a large table, such as changing a column type, are done by adding a new column and backfilling.

**Backfills as workflows.** Data backfills are Temporal workflows that process in batches of 5,000 rows with a pause between batches sized by writer CPU, resumable from a checkpoint and run per tenant so that a backfill on a large tenant does not block the cell. Backfills never run inside a Flyway script.

**Guardrails in CI.** The CI pipeline runs migration checks on every pull request. A linter rejects statements that take an access exclusive lock on a populated table, drops of columns still referenced by released code, and any table with a `tenant_id` column that lacks the RLS enable, force and policy statements from section 8.3. A cross-tenant test suite runs the migrated schema against two seeded tenants and verifies that neither can see the other's rows (NFR-TEN-001). Event schema changes are checked against the Apicurio compatibility rule, and an incompatible change fails the build (QAS-13).

**Other stores.** ClickHouse migrations are versioned SQL files applied by a job to each region; additive column changes are allowed freely, and a change to the sort key requires a new table, a backfill by `INSERT … SELECT` in monthly slices and a view swap. OpenSearch mapping changes use a new index with an alias swap and a rebuild from Aurora. Iceberg tables use native schema evolution for adding and renaming columns, with no file rewrites. Avro schemas follow backward compatibility, which means consumers upgrade first and producers second, a rule that the platform team enforces through the order of deployments recorded in each release plan (section 10.14.2).


## 9. Service Decomposition

### 9.1 Decomposition Approach

The Platform is decomposed into 21 services. The decomposition follows bounded contexts (section 7.1) rather than technical layers, and every service is owned by exactly one of the eight squads, so that DRV-11 (eight squads delivering in parallel on a fixed phase plan) is met without cross-squad merges inside a service. Three rules decide where a service boundary falls.

1. **One owner of each write path.** An entity has exactly one owning service (bible entity ownership, section 7). Other services hold references by ID and, where they need to read, either call the owner over gRPC or maintain a read-only projection built from the owner's events. No service writes to another service's tables. The Aurora clusters of a cell are shared physically, but each service connects with its own database role and its own schema, and Flyway migrations are per service (see section 8.12).
2. **Placement follows data scope.** A service that serves one tenant's data runs in the tenant's cell (ADR-001). A service that must see many tenants at once, because vendors, identities or invoices cross tenant lines, runs in the control plane (ADR-016 for the marketplace). A service that is shared by the cells of a region because its load is better pooled than partitioned, such as telematics ingest, runs as a regional service. Section 6.4 gives the complete placement table; section 9.2 restates it per service.
3. **Language follows throughput.** Kotlin on JVM 21 with Spring Boot 3.3 is the default for domain services because the squads know it, jOOQ gives explicit SQL for RLS-aware queries, and Spring has mature support for gRPC, Flyway and Temporal (ADR-008). Go 1.23 is used where per-message cost dominates: telematics-ingest, telematics-normalizer, audit-service and authz-service (which wraps OpenFGA, itself a Go project). web-bff is TypeScript on Node.js 20 because it shares GraphQL schema tooling with the React web app (CON-03 limits the estate to these three languages).

The decomposition deliberately stops short of finer grains. Early candidate designs separated "labor" from "work orders" and "stock" from "parts catalog"; both were rejected because a work order close, a labor entry and a part issue must commit atomically with the cost roll-up (FR-WO-010), and splitting them would have forced distributed transactions inside the highest-volume write path. The cost of the chosen grain is that workorder-service and inventory-service are among the largest code bases; both are internally modular (separate Gradle modules per aggregate) so that a later split remains possible.

**Trade-offs accepted.** Twenty-one services means 21 deployment pipelines, 21 sets of dashboards and a larger on-call surface. This is mitigated by a shared service template (Spring Boot starter, Go module, Helm chart, OpenTelemetry defaults) maintained by the Platform squad, and by the rule that a service is on-call for its squad only during business hours until it has run in production for 90 days. The benefit is independent scaling of the telematics path (25,000 msg/s design capacity, DRV-02) from the interactive path (5,000 concurrent web users, QAS-04) and independent failure domains.

### 9.2 Service Catalog

The table restates the service inventory. Squad ownership follows the squad table in the company profile; "Phase" is the phase in which the service first carries production traffic.

| # | Service | Placement | Language | Squad | Datastore | Phase | Events published |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | tenant-service | control plane | Kotlin | Platform | Aurora `control`; DynamoDB global table `tenant-routing` | P0 | `tw.tenant.created.v1`, `tw.tenant.plan-changed.v1`, `tw.tenant.status-changed.v1`, `tw.tenant.location-created.v1` |
| 2 | identity-service | control plane | Kotlin | Platform | Aurora `control`; Auth0 tenant | P0 | `tw.identity.user-provisioned.v1`, `tw.identity.user-deactivated.v1`, `tw.identity.api-key-created.v1` |
| 3 | authz-service | control plane (read replicas in each cell) | Go (OpenFGA) | Platform | OpenFGA on Aurora `authz` | P0 | `tw.authz.role-assigned.v1`, `tw.authz.role-revoked.v1` |
| 4 | billing-service | control plane | Kotlin | Platform | Aurora `control`; Stripe | P1 | `tw.billing.subscription-updated.v1`, `tw.billing.invoice-paid.v1`, `tw.billing.payment-failed.v1` |
| 5 | marketplace-service | control plane | Kotlin | Marketplace | Aurora `marketplace`; OpenSearch `vendors` | P2 | `tw.marketplace.service-request-posted.v1`, `tw.marketplace.quote-submitted.v1`, `tw.marketplace.quote-accepted.v1`, `tw.marketplace.vendor-verified.v1` |
| 6 | asset-service | cell | Kotlin | Platform | Aurora (cell); OpenSearch `assets` | P0 | `tw.asset.created.v1`, `tw.asset.updated.v1`, `tw.asset.status-changed.v1`, `tw.asset.meter-recorded.v1`, `tw.asset.device-bound.v1` |
| 7 | workorder-service | cell | Kotlin | Shop Floor | Aurora (cell); OpenSearch `workorders` | P0 | `tw.workorder.created.v1`, `tw.workorder.status-changed.v1`, `tw.workorder.completed.v1`, `tw.workorder.closed.v1`, `tw.workorder.labor-logged.v1`, `tw.workorder.part-issued.v1` |
| 8 | pm-service | cell | Kotlin | Shop Floor | Aurora (cell) | P0 | `tw.pm.due-soon.v1`, `tw.pm.due.v1`, `tw.pm.overdue.v1`, `tw.pm.completed.v1` |
| 9 | inventory-service | cell | Kotlin | Parts and Purchasing | Aurora (cell); OpenSearch `parts` | P0 | `tw.inventory.part-reserved.v1`, `tw.inventory.part-issued.v1`, `tw.inventory.stock-adjusted.v1`, `tw.inventory.below-reorder-point.v1` |
| 10 | purchasing-service | cell | Kotlin | Parts and Purchasing | Aurora (cell) | P1 | `tw.purchasing.po-submitted.v1`, `tw.purchasing.po-approved.v1`, `tw.purchasing.po-received.v1`, `tw.purchasing.invoice-matched.v1` |
| 11 | compliance-service | cell | Kotlin | Compliance | Aurora (cell); S3 `tw-compliance-{region}` with Object Lock | P0 | `tw.compliance.dvir-submitted.v1`, `tw.compliance.defect-reported.v1`, `tw.compliance.defect-certified.v1`, `tw.compliance.inspection-expiring.v1`, `tw.compliance.oos-set.v1` |
| 12 | mobile-sync-service | cell | Kotlin | Shop Floor | Aurora (cell) `sync_changelog`; S3 attachments | P0 | `tw.mobile.sync-batch-applied.v1` |
| 13 | fault-service | cell | Kotlin | Signals | Aurora (cell); ClickHouse fault history | P0 | `tw.fault.opened.v1`, `tw.fault.escalated.v1`, `tw.fault.cleared.v1`, `tw.fault.dismissed.v1` |
| 14 | notification-service | cell | Kotlin | Platform | Aurora (cell); ElastiCache for Valkey | P0 | `tw.notification.sent.v1`, `tw.notification.failed.v1` |
| 15 | integration-hub | cell | Kotlin | Integrations | Aurora (cell); S3 staging | P1 | `tw.integration.sync-completed.v1`, `tw.integration.sync-failed.v1`, `tw.integration.fuel-imported.v1`, `tw.integration.warranty-claim-updated.v1` |
| 16 | migration-service | regional | Kotlin | Integrations | Aurora `migration`; S3 staging | P1 | `tw.migration.run-status-changed.v1` |
| 17 | telematics-ingest | regional | Go | Signals | S3 `tw-telematics-raw-{region}`; Valkey dedup keys (24-hour TTL) | P0 | `tw.telematics.raw.v1` |
| 18 | telematics-normalizer | regional | Go | Signals | ClickHouse `signals` (hot 90 days); S3 Iceberg archive | P0 | `tw.telematics.signal.v1`, `tw.telematics.meter-observed.v1`, `tw.telematics.fault-observed.v1` |
| 19 | analytics-service | regional | Kotlin plus SQL | Insights | ClickHouse `analytics`; S3 report output | P0 | `tw.analytics.report-ready.v1` |
| 20 | audit-service | regional | Go | Compliance | S3 Object Lock (compliance mode); ClickHouse `audit` index | P0 | none (terminal consumer) |
| 21 | web-bff | cell | TypeScript (Node.js 20) | Platform | Valkey response cache | P0 | none |

Placement totals: five control plane services (tenant, identity, authz, billing, marketplace), eleven cell services (asset, workorder, pm, inventory, purchasing, compliance, mobile-sync, fault, notification, integration-hub and web-bff) and five regional services (migration, telematics-ingest, telematics-normalizer, analytics, audit). The cell count in section 6.3 (three cells at GA) multiplies the eleven cell services by three; the P3 Canada cell `cac1-c01` adds a fourth copy (ADR-020). Telematics-ingest, telematics-normalizer, fault-service and the telematics topics are specified in full in section 10; this section carries only the cell-facing pointers (section 9.22).

Names for gRPC services follow `<Domain>Service` (for example `WorkOrderService`), REST resources are plural nouns under `/v1`, and every event topic follows `tw.<context>.<event>.v<major>`. Domain topics are keyed by `tenant_id`; telematics topics are keyed by `asset_id` (ADR-005 governs the Avro schemas).

### 9.3 Interaction Patterns

Four interaction patterns are allowed, in descending order of preference for cross-service work.

**Event notification over Kafka.** A service publishes a fact after its own transaction commits, through the transactional outbox (ADR-004): the event row is inserted in the same Aurora transaction as the state change, and Debezium on MSK Connect reads the outbox table and publishes to MSK (ADR-003). Delivery is at-least-once; consumers are idempotent and deduplicate on the CloudEvents `id`. Domain topics have 24 partitions per cell and 7-day retention. Events carry the minimum a consumer needs plus the entity ID; a consumer that needs more calls the owner.

**Synchronous gRPC.** Used when the caller cannot proceed without the answer: a work order needs to know whether a part reservation succeeded, web-bff aggregates reads for a page. Every call carries a deadline (default 2 seconds, 5 seconds maximum for aggregate reads), Linkerd retries idempotent methods once, and every service enforces a circuit breaker (Resilience4j in Kotlin, a small shared Go library). gRPC calls never cross a cell boundary; a call from a cell service to a control plane service goes through the control plane's internal endpoint with the tenant context in metadata (`x-tw-tenant-id`, `x-tw-cell-id`, `traceparent`).

**Temporal workflows.** Long-running, multi-step or human-in-the-loop work runs as Temporal workflows (ADR-009): tenant provisioning (section 9.4), PM generation (section 9.11), PO approvals (section 9.13), Classic migration (section 9.18) and integration sync (section 9.17). Activities call services over gRPC. Workflows are versioned with Temporal's `getVersion` patching, and every workflow ID embeds the tenant ID so that a workflow can be found from a support ticket.

**Read-through caches and projections.** Services that need frequent reads of another context keep a small projection: pm-service keeps an asset projection (class, meters, status), notification-service keeps a user and role projection, and web-bff uses a Valkey response cache with 15-second TTL on read-heavy queries. Projections are rebuilt from the owner's topic if lost.

The following figure shows the principal calls and events between services. Solid arrows are gRPC calls from caller to callee; dashed arrows are Kafka events from publisher to subscriber. The telematics services are drawn in their own group and detailed in section 10.

**Figure 9.1 — Service interaction map (gRPC solid, Kafka dashed)**

```mermaid
flowchart LR
  subgraph clients["Clients"]
    web["Web app"]
    mob["Mobile app"]
  end
  subgraph cell["Cell services"]
    bff["web-bff"]
    msync["mobile-sync-service"]
    asset["asset-service"]
    wo["workorder-service"]
    pm["pm-service"]
    inv["inventory-service"]
    pur["purchasing-service"]
    cmp["compliance-service"]
    flt["fault-service"]
    ntf["notification-service"]
    ih["integration-hub"]
  end
  subgraph cp["Control plane"]
    ten["tenant-service"]
    idn["identity-service"]
    az["authz-service"]
    bil["billing-service"]
    mkt["marketplace-service"]
  end
  subgraph reg["Regional services"]
    mig["migration-service"]
    ana["analytics-service"]
    aud["audit-service"]
    tel["telematics services (section 10)"]
  end
  web --> bff
  mob --> msync
  bff --> asset
  bff --> wo
  bff --> pm
  bff --> inv
  bff --> pur
  bff --> cmp
  bff --> az
  msync --> wo
  msync --> cmp
  wo --> inv
  wo --> asset
  cmp --> wo
  flt --> wo
  pm --> wo
  pm --> asset
  pur --> inv
  ten --> az
  ten --> idn
  ten --> bil
  mig --> ten
  mig --> asset
  mig --> wo
  ih --> asset
  ih --> wo
  ih --> pur
  mkt --> ten
  tel -.-> asset
  asset -.-> pm
  pm -.-> wo
  tel -.-> flt
  wo -.-> inv
  wo -.-> ana
  wo -.-> pm
  wo -.-> ntf
  cmp -.-> ntf
  flt -.-> ntf
  pur -.-> ih
  mkt -.-> wo
  ten -.-> bil
  ten -.-> ntf
  bil -.-> ten
  idn -.-> az
  mig -.-> ntf
  wo -.-> aud
  cmp -.-> aud
  ten -.-> aud
```

Figure 9.1 is deliberately selective: audit-service consumes every domain topic, so only three of its edges are drawn, and notification-service subscribes to more topics than shown. The map makes two properties visible. First, the synchronous graph is shallow: the deepest chain is web-bff to workorder-service to inventory-service, three hops, which keeps the p95 budget for API reads (300 ms, NFR-PERF-001) achievable with a 2-second per-call deadline as a ceiling rather than a target. Second, the control plane is reached synchronously only for tenant, identity and authorization lookups, and those lookups are cached in each cell, so a control plane outage does not stop work in a cell (QAS-10).

### 9.4 tenant-service

tenant-service is the registry of tenants, cells and locations and the owner of the tenant lifecycle. It is a control plane service written by the Platform squad in Kotlin.

#### Responsibilities

- Maintain the tenant record (slug, plan, status, cell, region, time zone, default currency) and the status lifecycle trial, active, read_only, suspended, offboarding, deleted (FR-TEN-007).
- Assign each new tenant to a cell by the placement rules of section 6.3 and write the tenant-to-cell mapping to the `tenant-routing` DynamoDB global table consumed by Kong (section 6.2).
- Own locations (shops, yards, service centers, parts rooms) with their time zone and labor rate.
- Own plan entitlements and enforce them through `CheckEntitlement`, including the hard per-tenant limits of 12,000 assets, 60 locations and 2,500 user accounts (NFR-SCAL-005).
- Run provisioning, sandbox creation, cell moves and offboarding as Temporal workflows (ADR-009).

#### Owned Data

Aurora PostgreSQL `control` cluster: `tenants`, `cells`, `locations`, `entitlements`, `tenant_milestones`, `provisioning_runs`. DynamoDB global table `tenant-routing` (partition key `host_slug`, attributes `tenant_id`, `cell_id`, `region`, `status`), replicated to us-west-2 and, from P3, ca-central-1 in a reduced form (ADR-020).

#### Interfaces (gRPC and REST)

gRPC `TenantService`: `GetTenant`, `ResolveTenantBySlug`, `CheckEntitlement`, `ListLocations`, `CreateLocation`, `AssignCell`, `StartOffboarding`. REST (admin console and internal tools, through Kong): `POST /internal/v1/tenants`, `PATCH /internal/v1/tenants/{id}/status`, `GET /v1/locations`, `POST /v1/locations`. Locations are also exposed on the public API (section 11.2).

#### Events Published

`tw.tenant.created.v1`, `tw.tenant.plan-changed.v1`, `tw.tenant.status-changed.v1`, `tw.tenant.location-created.v1`. Control plane topics are keyed by `tenant_id` and have 24 partitions.

#### Events Consumed

`tw.billing.subscription-updated.v1` (to apply plan and entitlement changes), `tw.billing.payment-failed.v1` (to move a tenant to read_only after the 14-day grace period and to suspended after 45 days), `tw.migration.run-status-changed.v1` (to mark Classic customers as migrated).

#### Dependencies

authz-service (seed roles), identity-service (Auth0 organization), billing-service (Stripe customer), Temporal, DynamoDB, notification-service for lifecycle emails.

#### Scaling and Capacity

Load is low: 600 tenants by 2028-12-31 and at most a few dozen mutations a minute. The service runs three replicas across three AZs. The critical read path is `tenant-routing`, which Kong reads directly from DynamoDB with a 60-second local cache, so tenant-service itself is not on the request path. The DynamoDB table is provisioned on-demand and sized for 5,000 reads per second at full scale. Provisioning is rate-limited to four concurrent workflows to protect the Auth0 and Stripe APIs.

#### Failure Modes

If tenant-service is down, existing tenants continue to work because routing is cached in Kong and entitlements are cached in each cell for 5 minutes; new signups and cell moves wait. A failed provisioning step compensates in reverse order and leaves the tenant in a `provisioning_failed` state visible to support. A stale routing entry after a cell move is prevented by a two-phase cut-over: the cell holds a write fence for the tenant while routing flips.

#### Requirements Traced

FR-TEN-001, FR-TEN-002, FR-TEN-004, FR-TEN-005, FR-TEN-007, FR-TEN-011, FR-TEN-012; NFR-SCAL-005, NFR-SCAL-006; ADR-001, ADR-009.

Provisioning is the longest-running operation the service owns. The workflow below runs in the control plane Temporal cluster; each step is an idempotent activity with a retry policy of five attempts, exponential backoff starting at 2 seconds.

**Figure 9.2 — Tenant provisioning workflow**

```mermaid
sequenceDiagram
  autonumber
  participant Op as "Sales or self-serve signup"
  participant TS as "tenant-service"
  participant TMP as "Temporal"
  participant AZ as "authz-service (OpenFGA)"
  participant ID as "identity-service (Auth0)"
  participant BL as "billing-service (Stripe)"
  participant K as "MSK"
  Op->>TS: CreateTenant(slug, plan, region)
  TS->>TMP: start ProvisionTenant workflow
  TMP->>TS: activity AssignCell (capacity check)
  TS-->>TMP: cell use2-c01
  TMP->>AZ: SeedRoles (12 built-in roles, tenant tuples)
  AZ-->>TMP: roles seeded
  TMP->>ID: CreateOrganization (Auth0 organization)
  ID-->>TMP: org id
  TMP->>BL: CreateCustomer (Stripe customer, subscription)
  BL-->>TMP: stripe ids
  TMP->>TS: write tenant-routing entry, status active
  TMP->>K: emit tw.tenant.created.v1 via outbox
  TMP-->>Op: tenant ready (slug.tidewater.app)
```

The workflow commits the routing entry only after authz, identity and billing have succeeded, so a half-provisioned tenant is never routable. The event `tw.tenant.created.v1` is emitted last; cell services consume it to create the tenant's schema partition, default reference data (asset classes, VMRS catalogs, notification templates) and OpenSearch aliases. Target time for the whole workflow is under 3 minutes, which supports the onboarding milestones behind SM-10.

### 9.5 identity-service

identity-service owns who a person is and how they prove it. It is a control plane service (Platform squad, Kotlin) that wraps Auth0 (ADR-011) and adds what Auth0 does not provide: the SCIM 2.0 endpoint, API keys and Tidewater session tokens.

#### Responsibilities

- Hold the user record (email, display name, phone, locale, status, IdP subject, MFA enrollment) and drive the invite, activation and deactivation flows (FR-IAM-009, FR-IAM-010).
- Integrate with Auth0: one Auth0 organization per tenant, database connection for password users, enterprise SAML 2.0 and OIDC connections per tenant (FR-IAM-003, FR-IAM-004), and just-in-time provisioning on first SSO login (FR-IAM-018).
- Serve the SCIM 2.0 endpoint for Enterprise tenants (FR-IAM-005, P2).
- Issue and validate API keys and OAuth 2.0 client credentials for the public API (FR-INT-016).
- Issue the Tidewater JWT carrying `tenant_id`, `cell_id`, `sub`, role summary and session expiry after Auth0 authentication, and enforce session policy: 12-hour absolute lifetime, 30-minute idle timeout for admin roles and 4 hours for others (FR-IAM-013).
- Manage driver accounts without email, using a PIN-plus-badge credential stored as a salted Argon2id hash (FR-IAM-011).

#### Owned Data

Aurora `control`: `users`, `user_identities`, `api_keys` (hashed secret, scopes, expiry no later than 365 days, last used), `oauth_clients`, `sessions`, `scim_tokens`, `idp_connections`. Auth0 holds credentials and MFA factors; Tidewater never stores passwords. Password policy is enforced in Auth0: 12 characters minimum with a breached-password check.

#### Interfaces (gRPC and REST)

gRPC `IdentityService`: `GetUser`, `ListUsers`, `DeactivateUser`, `ValidateApiKey`, `IssueSession`, `RevokeSessions`, `CreateApiKey`. REST: `/scim/v2/Users`, `/scim/v2/Groups`, `/scim/v2/ServiceProviderConfig` (bearer SCIM token), `POST /v1/auth/token` (client credentials), `POST /v1/auth/session` (Auth0 callback), `GET/POST /v1/api-keys`.

#### Events Published

`tw.identity.user-provisioned.v1`, `tw.identity.user-deactivated.v1`, `tw.identity.api-key-created.v1`.

#### Events Consumed

`tw.tenant.status-changed.v1` (revoke sessions when a tenant becomes suspended or deleted), `tw.authz.role-revoked.v1` (invalidate cached role summaries in live sessions).

#### Dependencies

Auth0 Management and Authentication APIs, authz-service (role tuples), tenant-service (limits), notification-service (invites), Aurora `control`, Valkey for the revocation list.

#### Scaling and Capacity

Peak is login traffic on weekday mornings: 5,000 concurrent web users and 25,000 concurrent mobile sessions at full scale (NFR-SCAL-003). Mobile refresh tokens last 30 days and are rotated on use, so refresh traffic is bounded to roughly 1,000 per second at the morning peak. Token validation does not call identity-service: gateways and services verify JWT signatures locally against a cached JWKS, and API keys are verified through a Valkey-cached lookup with a 60-second TTL. Revocation is pushed to Kong within 60 seconds (QAS-20). Six replicas in two regions' control plane clusters.

#### Failure Modes

An Auth0 outage blocks new interactive logins, but valid JWTs and refresh tokens continue to work. Mobile clients keep working through the 72-hour offline window on cached authorization. If the SCIM endpoint is unavailable, the customer IdP retries with its own backoff, and deprovisioning events are processed in order on recovery. API key lookups fail closed.

#### Requirements Traced

FR-IAM-001 to FR-IAM-005, FR-IAM-009 to FR-IAM-011, FR-IAM-013, FR-IAM-014, FR-IAM-015, FR-IAM-018; FR-INT-016; NFR-SEC-005; ADR-011.

### 9.6 authz-service

authz-service answers the question "may this subject do this to that object". It is a Go service (Platform squad) wrapping OpenFGA 1.6 (ADR-010) and runs in the control plane, with read replicas in each cell so that checks stay inside the cell's failure domain.

#### Responsibilities

- Own the authorization model: types for tenant, location, asset group and asset, relations for the 12 built-in roles and for custom roles composed from the same permissions (FR-IAM-006, FR-IAM-007).
- Evaluate `Check` and `ListObjects` requests with scopes of the whole tenant, one or more locations, or one or more asset groups (FR-IAM-008).
- Write relationship tuples when roles are assigned, revoked or time-boxed (FR-IAM-012), and when assets change location or group.
- Provide a single permission check used by web, mobile and API (FR-IAM-016).

#### Owned Data

OpenFGA stores on Aurora PostgreSQL `authz`: authorization model versions and relationship tuples (roughly 40 tuples per user including inherited scopes, so about 6 million tuples at full scale). Role and RoleAssignment rows (`rol_`, `ras_`) are held in the same cluster by the service wrapper.

#### Interfaces (gRPC and REST)

gRPC `AuthzService`: `Check`, `BatchCheck`, `ListObjects`, `AssignRole`, `RevokeRole`, `CreateCustomRole`, `ListRoleAssignments`. REST: `GET/POST /v1/roles`, `POST /v1/role-assignments`, `DELETE /v1/role-assignments/{id}` (Tenant Admin; custom roles require Professional or Enterprise).

#### Events Published

`tw.authz.role-assigned.v1`, `tw.authz.role-revoked.v1`.

#### Events Consumed

`tw.identity.user-provisioned.v1` (apply default role from the IdP group mapping), `tw.identity.user-deactivated.v1` (delete tuples), `tw.tenant.created.v1` (seed built-in roles), `tw.asset.updated.v1` and `tw.tenant.location-created.v1` (maintain scope tuples).

#### Dependencies

OpenFGA datastore on Aurora, Aurora read replicas in each cell, Valkey for the per-request check cache.

#### Scaling and Capacity

Checks are the most frequent internal call: a single page load in web-bff can issue 10 to 30 checks, answered by `BatchCheck`. Design load is 20,000 checks per second at full scale with p95 under 10 ms. Each cell runs four authz-service pods against a local Aurora read replica; services cache decisions for 30 seconds keyed by subject, object and relation, and carry an OpenFGA consistency token after a write so that a just-assigned role is visible immediately (Figure 14.3 in section 14.4 shows the flow).

#### Failure Modes

If the cell-local replica lags beyond 5 seconds, the service falls back to the control plane primary for checks that carry a consistency token. If authz-service is unreachable, services use the last cached decision for up to 5 minutes for reads and deny all writes: the system fails closed for mutations, open (cached) for reads of already-authorized objects.

#### Requirements Traced

FR-IAM-006, FR-IAM-007, FR-IAM-008, FR-IAM-012, FR-IAM-016, FR-IAM-017; NFR-SEC-003; NFR-TEN-001; ADR-010.

### 9.7 billing-service

billing-service converts platform usage into money. It is a control plane service (Platform squad, Kotlin) that integrates with Stripe Billing (ADR-015) and owns plans, subscriptions, usage metering and dunning.

#### Responsibilities

- Hold the plan catalog: Essentials $14, Professional $27 and Enterprise $41 per billable vehicle per month on annual contracts, Canadian prices from P3 (FR-BIL-001, FR-BIL-014), with month-to-month contracts at 15% more.
- Meter billable vehicles as the high-water mark of active powered assets on any day of the period, non-powered assets at 40% of the plan rate, SMS counts and storage (FR-BIL-002, FR-BIL-003, FR-BIL-012).
- Apply volume discounts (10% above 1,000 vehicles, 20% above 2,500, up to 30% by negotiation, FR-BIL-013) and the telematics add-on ($6 per vehicle per month for Essentials, FR-BIL-006).
- Synchronize subscriptions, invoices and payment methods with Stripe, drive dunning (14-day grace, then read-only, suspension at 45 days) and calculate SLA credits (FR-BIL-010, FR-BIL-016).

#### Owned Data

Aurora `control`: `subscriptions`, `usage_records`, `asset_snapshots`, `invoices_cache`, `dunning_state`, `price_books`. Stripe is the system of record for card data; the Platform has no PCI scope (CON-04).

#### Interfaces (gRPC and REST)

gRPC `BillingService`: `GetSubscription`, `ChangePlan`, `RecordUsage`, `GetEntitlements`, `PreviewInvoice`, `ListInvoices`. REST: `GET /v1/billing/subscription`, `POST /v1/billing/plan-changes`, `GET /v1/billing/invoices`, `POST /v1/billing/stripe-webhook` (Stripe signature verified).

#### Events Published

`tw.billing.subscription-updated.v1`, `tw.billing.invoice-paid.v1`, `tw.billing.payment-failed.v1`.

#### Events Consumed

`tw.tenant.created.v1`, `tw.tenant.plan-changed.v1`, `tw.asset.created.v1`, `tw.asset.status-changed.v1`, `tw.notification.sent.v1` (SMS counts).

#### Dependencies

Stripe API and webhooks, tenant-service, asset-service (daily snapshot), Temporal for the nightly metering workflow, S3 for storage usage reports.

#### Scaling and Capacity

Metering iterates 600 tenants nightly and finishes in under 20 minutes at full scale. Stripe API calls are rate-limited client-side to 40 per second against Stripe's 100 per second limit. Usage records are written once per tenant per day.

#### Failure Modes

Stripe unavailability queues usage records locally and retries; no vehicle count is lost because snapshots are retained in `asset_snapshots`. A failed webhook signature is rejected and alerted. Double billing is prevented by Stripe idempotency keys derived from tenant, period and record type.

#### Requirements Traced

FR-BIL-001 to FR-BIL-016; FR-TEN-011; NFR-SEC-009; G-02, G-07; ADR-015.

**Figure 9.3 — Usage metering and invoicing**

```mermaid
sequenceDiagram
  autonumber
  participant TMP as "Temporal (nightly schedule)"
  participant BS as "billing-service"
  participant AS as "asset-service (per cell)"
  participant ST as "Stripe Billing"
  participant K as "MSK"
  TMP->>BS: start MeterTenants at 00:30 UTC
  loop each tenant
    BS->>AS: GetAssetCounts(tenant_id, date)
    AS-->>BS: active powered, active non-powered
    BS->>BS: update high-water mark for period
  end
  BS->>ST: create usage record (billable vehicles, idempotency key)
  ST-->>BS: usage record id
  Note over BS,ST: Period close, monthly true-up
  ST->>BS: webhook invoice.finalized
  ST->>BS: webhook invoice.paid
  BS->>K: emit tw.billing.invoice-paid.v1 via outbox
```

The high-water mark is the highest count of active powered assets on any day of the billing period; the monthly true-up charges growth above the annual commitment and never credits a dip within the period. Because the metric is a maximum, a late-arriving snapshot can only raise the figure, which makes the loop safe to re-run.

### 9.8 marketplace-service

marketplace-service connects fleets with outside shops, parts suppliers, towing and mobile repair vendors. It is the one domain service in the control plane, because a vendor profile is shared by many tenants and a vendor's inbox spans cells (ADR-016). It is written in Kotlin by the Marketplace squad and ships in P2.

#### Responsibilities

- Vendor registration, verification of insurance (a $1M general liability certificate) and tax form, and vendor status (pending, verified, suspended) (FR-MKT-001, FR-MKT-002, FR-MKT-003, FR-MKT-019).
- Service requests posted by fleets, either to invited vendors or by radius (default 50 miles, 80 km), and the quote lifecycle: submit, revise, compare, accept, decline (FR-MKT-004 to FR-MKT-009).
- Vendor ratings, preferred vendor lists, messaging and vendor invoice submission (FR-MKT-011 to FR-MKT-015).
- Isolation of tenant data: a vendor sees only the requests addressed to it and the quotes and invoices it created; the service stores tenant references (tenant ID, request ID, asset class, location city) and never a copy of the tenant's asset or work order records (FR-MKT-022, DRV-14).
- From P3, Stripe Connect Express onboarding, payments and the 2.5% vendor fee capped at $250 per invoice (FR-MKT-016, FR-MKT-017).

#### Owned Data

Aurora PostgreSQL `marketplace`: `vendor_profiles`, `service_requests`, `quotes`, `ratings`, `request_invitations`, `vendor_users` link table. OpenSearch `vendors` index with geo-shape service areas, queried for radius matching. A service request references the tenant's asset by a hashed alias, not by VIN or unit number, until a quote is accepted.

#### Interfaces (gRPC and REST)

gRPC `MarketplaceService`: `PostServiceRequest`, `SubmitQuote`, `AcceptQuote`, `SearchVendors`, `RateVendor`, `GetVendorProfile`. REST for the vendor portal at `vendors.tidewater.app`: `/v1/vendor/service-requests`, `/v1/vendor/quotes`, `/v1/vendor/invoices`, `/v1/vendor/profile` (section 11.7). Fleets reach the same capabilities through web-bff.

#### Events Published

`tw.marketplace.service-request-posted.v1`, `tw.marketplace.quote-submitted.v1`, `tw.marketplace.quote-accepted.v1`, `tw.marketplace.vendor-verified.v1`.

#### Events Consumed

`tw.workorder.completed.v1` (for outside-repair work orders, to prompt a rating and release invoicing), `tw.tenant.status-changed.v1` (close open requests of suspended tenants), `tw.identity.user-deactivated.v1` (vendor staff).

#### Dependencies

tenant-service (entitlements: Essentials can only browse), identity-service (Vendor User role), notification-service, Stripe Connect (P3), OpenSearch.

#### Scaling and Capacity

Target of 1,200 active vendors and $30M annualized GMV by 2028-12-31 (SM-14). Volume is modest: tens of thousands of requests per year, a few quotes each. Four replicas; radius search p95 under 400 ms. Cross-region: the Aurora `marketplace` cluster has a Global Database secondary in us-west-2.

#### Failure Modes

Because marketplace-service lives outside cells, its loss does not affect work orders, but accepting a quote cannot complete; the fleet can still create an outside repair work order manually (FR-WO-020). Event delivery to a cell is retried from the outbox. A cell that is down receives the `quote-accepted` event on recovery and creates the work order then.

#### Requirements Traced

FR-MKT-001 to FR-MKT-022; FR-WO-020; FR-IAM-015; NFR-TEN-005; ADR-016.

**Figure 9.10 — Service request and quote lifecycle**

```mermaid
stateDiagram-v2
  [*] --> Posted: fleet posts request
  Posted --> Quoting: first quote submitted
  Posted --> Expired: needed-by passes with no quote
  Posted --> Canceled: fleet cancels
  Quoting --> Quoting: quote revised or added
  Quoting --> Awarded: fleet accepts a quote
  Quoting --> Canceled: fleet cancels
  Quoting --> Expired: needed-by passes
  Awarded --> [*]: outside repair work order created
  Canceled --> [*]
  Expired --> [*]
```

A quote has its own states (submitted, revised, accepted, declined, withdrawn). Accepting one quote declines the others in the same transaction and emits `tw.marketplace.quote-accepted.v1`, which the cell uses to open an Outside Repair work order for the requesting tenant. The request status values map one to one onto the posted, quoting, awarded, canceled and expired values of the ServiceRequest entity.

### 9.9 asset-service

asset-service is the registry of everything the tenant maintains and the home of meters. It is a cell service (Platform squad, Kotlin), and the first service a new tenant touches.

#### Responsibilities

- Assets, asset classes and static or rule-based groups, with unit numbers unique per tenant and VIN decoding (FR-AST-001 to FR-AST-005).
- Lifecycle status: active, in_shop, out_of_service, inactive, disposed (FR-AST-006, FR-AST-015).
- Meters and meter readings from all sources: telematics, DVIR, fuel, manual and work order. Validation rejects outliers, such as an odometer that goes backward or jumps more than 1,500 miles in a day, and keeps the rejected reading with a reason (FR-AST-007, FR-AST-008, FR-AST-009).
- Devices and device bindings with valid-from and valid-to ranges, used by the normalizer for device-to-asset lookup (FR-AST-010).
- Bulk import of up to 10,000 assets in 15 minutes (FR-AST-002), non-powered assets (FR-AST-013), and the hard cap of 12,000 assets per tenant.

#### Owned Data

Aurora (cell): `assets`, `asset_classes`, `asset_groups`, `asset_group_members`, `meter_readings`, `devices`, `device_bindings`. OpenSearch `assets` index per cell. Meter readings are the largest table: with 70% of vehicles connected, each connected vehicle yields a few accepted readings per hour after the normalizer's sampling, so the table is range-partitioned monthly by `observed_at`.

#### Interfaces (gRPC and REST)

gRPC `AssetService`: `GetAsset`, `BatchGetAssets`, `RecordMeterReading`, `GetMeterState`, `BindDevice`, `ResolveDevice`, `SearchAssets`. REST: `/v1/assets`, `/v1/assets/{id}`, `/v1/meter-readings`, `/v1/assets/import`.

#### Events Published

`tw.asset.created.v1`, `tw.asset.updated.v1`, `tw.asset.status-changed.v1`, `tw.asset.meter-recorded.v1`, `tw.asset.device-bound.v1`.

#### Events Consumed

`tw.telematics.meter-observed.v1` (via the cell fan-out topic `tw.telematics.signal.cell.v1`, 48 partitions), `tw.workorder.completed.v1` (meter at completion), `tw.compliance.dvir-submitted.v1` (odometer), `tw.integration.fuel-imported.v1` (fuel-derived readings), `tw.compliance.oos-set.v1` (status), `tw.tenant.created.v1`.

#### Dependencies

authz-service (scope checks), tenant-service (limits), OpenSearch, Aurora.

#### Scaling and Capacity

Reads dominate: asset lookups are cached by web-bff and by pm-service's projection. A cell with 60,000 vehicles and about 30,000 non-powered assets holds under 100,000 asset rows and about 40 million meter readings per year. Telematics-derived readings are the heaviest write source, about 2 accepted readings per connected vehicle per hour, roughly 35 writes per second per cell at peak; the consumer is batched in groups of 200. Pods: six per cell.

#### Failure Modes

A bad device binding would attribute telemetry to the wrong asset; bindings are time-ranged, never edited in place, and re-binding emits `tw.asset.device-bound.v1` so the normalizer cache flushes. If asset-service is down, telematics events wait in Kafka (the consumer lag budget is 60 seconds before alarm) and nothing is lost.

#### Requirements Traced

FR-AST-001 to FR-AST-018; NFR-SCAL-005; NFR-PERF-001, NFR-PERF-004; ADR-002.

### 9.10 workorder-service

workorder-service is the core of the maintenance domain and the busiest transactional service. It is a cell service (Shop Floor squad, Kotlin). At full scale the Platform records about 2.5 million work orders a year, about 9 per powered vehicle per year.

#### Responsibilities

- Create work orders manually or from PM due items, DVIR defects, fault events and marketplace awards (FR-WO-001, FR-WO-013, FR-WO-014, FR-WO-015, FR-WO-020).
- Enforce the status lifecycle (Figure 9.4), hold reasons, scheduling and reopen rules (FR-WO-003, FR-WO-004, FR-WO-012, FR-WO-017).
- VMRS-coded lines with complaint, cause and correction, labor entries, part lines, photos and signatures (FR-WO-002, FR-WO-005 to FR-WO-008, FR-WO-024).
- Cost roll-up of labor, parts and outside repairs, with labor rates by location and technician (FR-WO-010, FR-WO-029), downtime tracking (FR-WO-018) and out-of-service flags (FR-WO-019).
- Human numbers `WO-000123` from a per-tenant sequence.

#### Owned Data

Aurora (cell): `work_orders`, `work_order_lines`, `labor_entries`, `part_lines`, `wo_comments`, `wo_templates`, `wo_sequences`. OpenSearch `workorders` index (p95 400 ms on a 1M-document tenant index, NFR-PERF-004). Photos in S3 under the tenant prefix. Work orders and maintenance history are kept for 7 years after closure.

#### Interfaces (gRPC and REST)

gRPC `WorkOrderService`: `CreateWorkOrder`, `GetWorkOrder`, `TransitionStatus`, `AddLine`, `LogLabor`, `IssuePart`, `CloseWorkOrder`, `ReopenWorkOrder`. REST: `/v1/work-orders`, `/v1/work-orders/{id}`, `/v1/work-orders/{id}/lines`, `/v1/work-orders/{id}/labor`.

#### Events Published

`tw.workorder.created.v1`, `tw.workorder.status-changed.v1`, `tw.workorder.completed.v1`, `tw.workorder.closed.v1`, `tw.workorder.labor-logged.v1`, `tw.workorder.part-issued.v1`.

#### Events Consumed

`tw.pm.due.v1` (PM work orders), `tw.compliance.defect-reported.v1`, `tw.compliance.defect-certified.v1`, `tw.fault.opened.v1` and `tw.fault.escalated.v1`, `tw.marketplace.quote-accepted.v1`, `tw.inventory.part-issued.v1`, `tw.mobile.sync-batch-applied.v1`.

#### Dependencies

inventory-service (reservation and issue, Figure 9.6), asset-service (meter and status), pm-service, authz-service, Aurora, OpenSearch.

#### Scaling and Capacity

Peak write rate is modest in absolute terms, about 40 transactions per second per cell, but mobile sync bursts of 500 queued changes must apply within 30 seconds (NFR-PERF-009). Writes target p95 500 ms. Pods autoscale on CPU between 6 and 24 per cell. Closing a work order and its visibility in dashboards must complete within 5 minutes (QAS-18).

#### Failure Modes

A partial failure on part issue is handled by the saga in Figure 9.6; the work order line stays pending and is retried. Optimistic locking (`version` column) rejects concurrent edits to the same line; the mobile conflict policy decides which value wins. Reopening is allowed 30 days after closure by a Shop Supervisor or higher and writes an audit event.

#### Requirements Traced

FR-WO-001 to FR-WO-030; FR-CMP-006; FR-MOB-012; NFR-PERF-002, NFR-PERF-004; NFR-RET-001; QAS-18.

**Figure 9.4 — Work order status lifecycle**

```mermaid
stateDiagram-v2
  [*] --> Draft
  Draft --> Open: submit
  Open --> Scheduled: schedule bay and date
  Open --> InProgress: start work
  Scheduled --> InProgress: start work
  InProgress --> OnHold: hold with reason
  OnHold --> InProgress: resume
  Open --> OnHold: awaiting parts
  InProgress --> Completed: all lines done
  Completed --> Closed: supervisor review
  Closed --> Open: reopen within 30 days
  Draft --> Canceled
  Open --> Canceled
  Scheduled --> Canceled
  OnHold --> Canceled
  Closed --> [*]
  Canceled --> [*]
```

Status transitions are server-authoritative: a mobile client proposes a transition and the server accepts or rejects it, which is why status is exempt from field-level last-writer-wins. A Completed work order is not editable except by comment; a Closed work order locks cost totals and writes the closure event consumed by analytics-service, billing for outside repairs and the ERP export. Reopen returns the order to Open and records the reason, the actor and the days since closure.

### 9.11 pm-service

pm-service decides when each asset is due for service and turns due items into work. It is a cell service (Shop Floor squad, Kotlin) that uses Temporal workflows for generation.

#### Responsibilities

- Service programs, PM schedules by miles, engine hours and days, and application to asset classes and assets (FR-PM-001 to FR-PM-003).
- Due point calculation, due-soon (default 10% of interval or 7 days) and overdue states, and recalculation within 5 minutes of a new meter reading (FR-PM-004 to FR-PM-006, NFR-PERF-008).
- Automatic PM work order generation, combining PMs due together and nested A, B and C services (FR-PM-007 to FR-PM-009).
- Completion, skip or defer with reason, and PM compliance: completed on time (no later than the due point plus 5% of the meter interval or 3 calendar days) divided by PMs that came due (FR-PM-010 to FR-PM-012).
- Forecasts for 90 days and schedule history (FR-PM-013, FR-PM-021).

#### Owned Data

Aurora (cell): `service_programs`, `pm_schedules`, `pm_due_items`, `pm_task_templates`, `pm_schedule_history`, plus the asset projection `asset_meter_state` (asset ID, class, last meter values, status). No OpenSearch index.

#### Interfaces (gRPC and REST)

gRPC `PmService`: `CreateServiceProgram`, `ApplyProgram`, `ListDueItems`, `RecalculateAsset`, `SkipDueItem`, `ForecastDue`. REST: `/v1/pm-due-items`, `/v1/service-programs`, `/v1/pm-schedules`.

#### Events Published

`tw.pm.due-soon.v1`, `tw.pm.due.v1`, `tw.pm.overdue.v1`, `tw.pm.completed.v1`.

#### Events Consumed

`tw.asset.meter-recorded.v1`, `tw.asset.created.v1`, `tw.asset.updated.v1` (class changes), `tw.asset.status-changed.v1`, `tw.workorder.completed.v1` (completion and interval reset).

#### Dependencies

workorder-service (creation), asset-service (projection rebuild), Temporal, notification-service (through events).

#### Scaling and Capacity

Recalculation volume is driven by meter events: at most one recalculation per asset per minute is performed (events inside the minute coalesce). With 60,000 vehicles in a cell and about 10 schedules each, a full recalculation is 600,000 due items, computed in under 6 minutes by 12 workers; incremental recalculation is a handful of rows. A nightly Temporal schedule runs date-based items and the overdue sweep per tenant in its local time zone.

#### Failure Modes

Missed events are tolerated: the nightly sweep recomputes every due point from the asset projection, so a lost meter event delays a PM by at most one day. Duplicate work orders are prevented by a unique key on (due item, generation cycle). A paused workflow backs off to a dead-letter queue visible to support.

#### Requirements Traced

FR-PM-001 to FR-PM-022; FR-WO-013; FR-AST-007; NFR-PERF-008; G-03; QAS-18.

**Figure 9.5 — PM due recalculation**

```mermaid
sequenceDiagram
  autonumber
  participant AS as "asset-service"
  participant K as "MSK (cell topic)"
  participant PM as "pm-service"
  participant TMP as "Temporal"
  participant WO as "workorder-service"
  AS->>K: tw.asset.meter-recorded.v1 (outbox)
  K->>PM: consume event
  PM->>PM: update asset_meter_state
  PM->>PM: recompute due points for asset schedules
  alt due soon or due reached
    PM->>K: tw.pm.due-soon.v1 or tw.pm.due.v1
    K->>TMP: signal GeneratePmWorkOrder
    TMP->>WO: CreateWorkOrder (source pm_due)
    WO-->>TMP: work order id
    TMP->>PM: link due item to work order
  else not yet due
    PM->>PM: update due item only
  end
```

End-to-end budget from the meter reading being recorded to the recalculated due item is 5 minutes (NFR-PERF-008); in normal operation it is under 30 seconds, dominated by outbox polling (Debezium) and consumer batching. Work order generation is asynchronous and idempotent on the due item.

### 9.12 inventory-service

inventory-service tracks parts and stock. It is a cell service (Parts and Purchasing squad, Kotlin), with multi-location stock from P1 and single-location inventory in P0.

#### Responsibilities

- Parts catalog with cross-references, supersessions and VMRS component codes (FR-INV-001, FR-INV-002, FR-INV-022).
- Stock by location and bin, reservations, issues, returns, transfers, adjustments with reason codes and cycle counts with variance approval (FR-INV-003 to FR-INV-006, FR-INV-010 to FR-INV-012).
- Costing: weighted average cost by default, FIFO for Enterprise from P3 (FR-INV-007, FR-INV-008), core charges (FR-INV-013), kits and fluids (FR-INV-015, FR-INV-020).
- Reorder points and replenishment suggestions (FR-INV-009), valuation and slow-moving reports (FR-INV-017, FR-INV-018).
- An immutable inventory transaction ledger: every stock change is a ledger row, and `on_hand` is derived and checked (FR-INV-025).
- Negative stock policy per tenant, default block (FR-INV-024).

#### Owned Data

Aurora (cell): `parts`, `stock_levels`, `inventory_transactions` (append-only), `reservations`, `cycle_counts`, `cycle_count_lines`, `part_cross_refs`. OpenSearch `parts` index; a Pinecrest-sized tenant has about 9,400 active part numbers, and the platform target for search is p95 400 ms at 1M documents.

#### Interfaces (gRPC and REST)

gRPC `InventoryService`: `ReservePart`, `ReleaseReservation`, `IssuePart`, `ReturnPart`, `TransferStock`, `AdjustStock`, `GetStockAcrossLocations`, `SearchParts`. REST: `/v1/parts`, `/v1/stock-levels`, `/v1/inventory-transactions`.

#### Events Published

`tw.inventory.part-reserved.v1`, `tw.inventory.part-issued.v1`, `tw.inventory.stock-adjusted.v1`, `tw.inventory.below-reorder-point.v1`.

#### Events Consumed

`tw.workorder.status-changed.v1` (release reservations on cancel), `tw.workorder.closed.v1`, `tw.purchasing.po-received.v1` (receipts into stock), `tw.tenant.location-created.v1`, `tw.mobile.sync-batch-applied.v1`.

#### Dependencies

workorder-service (callers), purchasing-service (receipts via event), authz-service, Aurora, OpenSearch.

#### Scaling and Capacity

Stock rows are updated with row-level locks and a `SELECT ... FOR UPDATE SKIP LOCKED` pattern for reservations; contention is low because most parts are reserved a few times a day. The ledger grows with issues and receipts, about 6 million rows per year in a full cell. Part lookup on mobile is served from the device cache of up to 20,000 parts records. Pods: four per cell.

#### Failure Modes

An orphaned reservation, created when a work order fails after the part was reserved, is released by a sweeper after 24 hours, and the saga in Figure 9.6 releases earlier on explicit failure. Negative stock is either blocked or allowed with a flag according to the tenant policy. Ledger and `on_hand` drift is detected by a nightly reconciliation job and raises a P3 alert.

#### Requirements Traced

FR-INV-001 to FR-INV-026; FR-WO-007; FR-MOB-005; NFR-PERF-004; DR-001 to DR-030 (section 8).

**Figure 9.6 — Part reservation and issue**

```mermaid
sequenceDiagram
  autonumber
  participant T as "Technician (mobile or web)"
  participant WO as "workorder-service"
  participant INV as "inventory-service"
  participant K as "MSK"
  T->>WO: IssuePart(line, part, qty)
  WO->>INV: ReservePart(tenant, part, location, qty) deadline 2 s
  alt stock available
    INV->>INV: reserve, ledger row
    INV-->>WO: reservation id
    WO->>INV: IssuePart(reservation id)
    INV->>INV: ledger issue at WAC, on_hand down
    INV-->>WO: unit cost
    WO->>WO: write part line, roll up cost
    INV->>K: tw.inventory.part-issued.v1 (outbox)
    WO->>K: tw.workorder.part-issued.v1 (outbox)
  else insufficient stock
    INV-->>WO: failed precondition
    WO-->>T: part short, offer other locations
  end
  Note over WO,INV: If the WO transaction fails after reserve, ReleaseReservation compensates
```

The two-step reserve-then-issue protocol exists so that a technician on a flaky connection can reserve first and issue when the part is physically pulled. The issue step is idempotent on the reservation ID, which is also the idempotency key sent by the mobile client.

### 9.13 purchasing-service

purchasing-service owns the tenant's buying process, from the vendor list to the matched invoice. It is a cell service (Parts and Purchasing squad, Kotlin) that arrives in P1, with three-way match in P2. Its approval flows run as Temporal workflows.

#### Responsibilities

- The tenant vendor list (distinct from marketplace vendor profiles, though a tenant vendor can link to one) (FR-PUR-001).
- Purchase orders, created manually, from replenishment suggestions or from work order part needs; change and cancel; blanket POs and requisitions (FR-PUR-002 to FR-PUR-004, FR-PUR-012 to FR-PUR-014).
- Approval chains by amount. Default thresholds: under $2,500 auto-approved; $2,500 to $10,000 by a Purchasing Approver; over $10,000 by a Fleet Manager with Finance Viewer sign-off (FR-PUR-005, FR-PUR-006).
- Sending POs to vendors as email and PDF, receiving in full or in part, recording vendor invoices, tax and freight (FR-PUR-007 to FR-PUR-009, FR-PUR-019).
- Three-way match of PO, receipt and invoice within a tolerance of 2% or $50, whichever is smaller, with an exception queue (FR-PUR-010, FR-PUR-011).
- Export of POs and vendor invoices to the ERP through integration-hub (FR-PUR-017) and punchout orders from P3 (FR-PUR-020).

#### Owned Data

Aurora (cell): `vendors` (tenant vendors), `purchase_orders`, `po_lines`, `receipts`, `receipt_lines`, `vendor_invoices`, `approval_chains`, `po_sequences`. Human numbers `PO-000123` come from a per-tenant sequence. Money is integer minor units plus ISO 4217 currency code.

#### Interfaces (gRPC and REST)

gRPC `PurchasingService`: `CreatePurchaseOrder`, `SubmitForApproval`, `ApprovePurchaseOrder`, `RejectPurchaseOrder`, `ReceiveAgainstPo`, `RecordVendorInvoice`, `RunThreeWayMatch`. REST: `/v1/purchase-orders`, `/v1/vendor-invoices`, `/v1/vendors`, and `/v1/purchase-orders/{id}/receipts`.

#### Events Published

`tw.purchasing.po-submitted.v1`, `tw.purchasing.po-approved.v1`, `tw.purchasing.po-received.v1`, `tw.purchasing.invoice-matched.v1`.

#### Events Consumed

`tw.inventory.below-reorder-point.v1` (draft replenishment suggestions), `tw.marketplace.quote-accepted.v1` (PO for outside repair when the tenant requires one), `tw.workorder.closed.v1` (outside repair invoices), `tw.authz.role-revoked.v1` (re-route open approvals).

#### Dependencies

authz-service (approver roles and thresholds), inventory-service (receipt posting through event), notification-service (approval requests by push, SMS or email), integration-hub, Temporal.

#### Scaling and Capacity

Volume is small compared with work orders: a mid-size tenant raises a few thousand POs per year. The match job runs on each invoice and on receipt; a cell handles under 5 PO transactions per second. Approval timers run in Temporal for up to 30 days per step, with reminders every 24 hours and escalation to the next approver after 72 hours.

#### Failure Modes

Approver deactivated mid-chain: the workflow detects the role revocation event and reassigns to the next eligible approver. Duplicate receipts are prevented by a client-supplied receipt key. Threshold changes apply only to POs submitted afterwards, never retroactively to an in-flight chain, so approvals remain auditable.

#### Requirements Traced

FR-PUR-001 to FR-PUR-020; FR-INT-002; FR-INV-016; NFR-PERF-002; NFR-SEC-003.

**Figure 9.7 — Purchase order lifecycle with approval thresholds**

```mermaid
stateDiagram-v2
  [*] --> Draft
  Draft --> Submitted: submit
  Submitted --> Approved: under 2,500 USD auto-approved
  Submitted --> PendingApprover: 2,500 to 10,000 USD
  Submitted --> PendingExec: over 10,000 USD
  PendingApprover --> Approved: Purchasing Approver approves
  PendingExec --> Approved: Fleet Manager plus Finance Viewer sign off
  PendingApprover --> Rejected: rejected
  PendingExec --> Rejected: rejected
  Rejected --> Draft: revise
  Approved --> Sent: email and PDF to vendor
  Sent --> PartiallyReceived: partial receipt
  Sent --> Received: full receipt
  PartiallyReceived --> Received: remaining received
  Received --> Closed: invoice matched
  Draft --> Canceled
  Approved --> Canceled
  Sent --> Canceled
  Closed --> [*]
  Canceled --> [*]
```

The states PendingApprover and PendingExec are implementation detail of the Submitted status in the PurchaseOrder entity: the persisted `status` values are draft, submitted, approved, rejected, sent, partially_received, received, closed and canceled, and the approval chain is held in `approval_chain[]`. A PO whose total changes after approval returns to Submitted and is re-evaluated against the thresholds.

### 9.14 compliance-service

compliance-service holds the records a DOT auditor asks for. It is a cell service (Compliance squad, Kotlin), and the system of record for DVIRs, defects, certifications, annual inspections and compliance documents. Integrity of these records is a primary driver (DRV-05).

#### Responsibilities

- DVIR templates, pre-trip and post-trip submissions with signature, time, location and device, and the no-defect fast path (FR-CMP-001 to FR-CMP-003, FR-CMP-010, FR-CMP-024). About 1.6 DVIRs per CDL vehicle per operating day produce about 95 million DVIRs per year at full scale.
- Defects with severity and photos, routing to work orders, mechanic certification, driver acknowledgment, and out-of-service holds that block dispatch status (FR-CMP-004 to FR-CMP-008).
- Annual inspections, inspector qualifications, expiry alerts, the document vault and audit packs (FR-CMP-011 to FR-CMP-016).
- Record integrity: immutable history, 49 CFR 396.3 recordkeeping and retention after asset disposal (FR-CMP-017 to FR-CMP-019). Every DVIR, defect and certification row is chained: each row stores the hash of its canonical JSON and the hash of the prior row for the same asset.
- Dashboards, missing-DVIR detection and read-only auditor access (FR-CMP-009, FR-CMP-021, FR-CMP-022, FR-CMP-026).

#### Owned Data

Aurora (cell): `dvirs`, `dvir_items`, `defects`, `defect_certifications`, `annual_inspections`, `compliance_documents`, `audit_packs`, `record_chain`. S3 `tw-compliance-{region}` with Object Lock for signed PDFs and audit pack files. DVIRs and defect certifications are retained 3 years; annual inspection records 3 years; asset records 18 months after disposal, never shorter than the 7-year work order rule.

#### Interfaces (gRPC and REST)

gRPC `ComplianceService`: `SubmitDvir`, `ReportDefect`, `CertifyDefect`, `AcknowledgeRepair`, `SetOutOfService`, `RecordInspection`, `RequestAuditPack`, `VerifyChain`. REST: `/v1/dvirs`, `/v1/defects`, `/v1/annual-inspections`, `/v1/audit-packs`.

#### Events Published

`tw.compliance.dvir-submitted.v1`, `tw.compliance.defect-reported.v1`, `tw.compliance.defect-certified.v1`, `tw.compliance.inspection-expiring.v1`, `tw.compliance.oos-set.v1`.

#### Events Consumed

`tw.workorder.completed.v1` (prompt certification), `tw.workorder.status-changed.v1` (cancel linked defects), `tw.asset.status-changed.v1`, `tw.tenant.status-changed.v1`.

#### Dependencies

workorder-service (defect work orders), asset-service, notification-service, audit-service (receives the same events), S3.

#### Scaling and Capacity

DVIR submissions are the highest-volume user-facing writes: on a weekday the morning wave is concentrated between 05:00 and 08:00 local time, with 95 million per year implying roughly 380,000 per weekday across the platform and about 40,000 per hour at the peak, spread over cells. Each DVIR write is small (under 8 KB). Audit pack generation (500 assets, 12 months) must finish in 10 minutes and runs on a dedicated worker pool of 4 pods that can burst to 16. Annual inspection tables are tiny.

#### Failure Modes

A DVIR submitted offline reaches the server up to 72 hours later; the server keeps both the device timestamp and its own receipt time (NFR-CMP-005). If the work order service is unavailable when a defect is reported, the defect is stored and a retry loop creates the work order, but an out-of-service defect sets the asset's OOS hold immediately without depending on the work order. A hash chain mismatch found by the daily verification job raises a security alert (QAS-15).

#### Requirements Traced

FR-CMP-001 to FR-CMP-028; FR-WO-014, FR-WO-019; FR-MOB-011, FR-MOB-016; NFR-CMP-001 to NFR-CMP-005; NFR-RET-002, NFR-RET-003; G-06.

**Figure 9.8 — DVIR defect to repair certification**

```mermaid
sequenceDiagram
  autonumber
  participant D as "Driver (mobile)"
  participant CS as "compliance-service"
  participant WO as "workorder-service"
  participant M as "Mechanic (mobile)"
  participant NS as "notification-service"
  D->>CS: SubmitDvir (defect: brakes, severity major)
  CS->>CS: store DVIR, hash into record chain
  CS-->>NS: tw.compliance.defect-reported.v1
  CS->>WO: CreateWorkOrder (source defect)
  WO-->>CS: work order id
  Note over CS: Out-of-service severity also sets OOS hold
  M->>WO: complete repair lines
  WO-->>CS: tw.workorder.completed.v1
  M->>CS: CertifyDefect (repaired or no repair needed)
  CS->>CS: sign certification, hash into chain
  CS-->>NS: tw.compliance.defect-certified.v1
  NS->>D: push: defect repaired
  D->>CS: AcknowledgeRepair
  CS->>CS: record acknowledgment, clear OOS if set
```

The certification, not the work order completion, is what closes the defect, because a regulation-facing record needs the mechanic's signed statement (49 CFR 396.11). The driver's acknowledgment closes the loop for persona P-05 ("I never hear back") and is the last record in the chain for that defect. Traceability from DVIR defect to repair certification is 100% by construction (G-06): a defect cannot reach the status repaired or no_repair_needed without a certification row.

### 9.15 mobile-sync-service

mobile-sync-service is the server half of the offline-first technician and driver app (ADR-012). It is a cell service (Shop Floor squad, Kotlin) that implements the WatermelonDB pull/push sync protocol against the cell's domain services.

#### Responsibilities

- **Pull**: return all changes for the user's scope since a cursor, as per-table created, updated and deleted sets. The scope is the user's assigned work orders (up to 2,000), parts records (up to 20,000) and 12 months of history for assigned assets.
- **Push**: accept a batch of local changes, apply them through the owning services, and return rejections.
- **Conflict resolution**: server-authoritative for status transitions; field-level last-writer-wins for free-text and coded fields; labor and parts entries are append-only and never conflict (NFR-MOB-003, FR-MOB-008).
- **Attachments**: issue presigned S3 upload URLs for photos (up to 12 per work order line, at most 4 MB each, compressed on device) so that bytes never pass through the service.
- **Offline window**: 72 hours without connectivity; after 72 hours the app requires re-authentication before sync (FR-MOB-007, NFR-MOB-001).

#### Owned Data

Aurora (cell) `sync_changelog`: one row per changed record per scope, with a monotonically increasing `change_seq` per tenant, plus `sync_clients` (device ID, last cursor, app version) and `sync_rejections`. Change log rows are kept 14 days; clients behind the horizon perform a full resync.

#### Interfaces (gRPC and REST)

gRPC `MobileSyncService`: `Pull`, `Push`, `GetUploadUrl`, `GetSyncStatus`, `RegisterDevice`. REST (the endpoints the app calls through Kong): `GET /v1/sync/pull?cursor=`, `POST /v1/sync/push`, `POST /v1/sync/attachments/upload-url`, `POST /v1/sync/devices`.

#### Events Published

`tw.mobile.sync-batch-applied.v1`.

#### Events Consumed

`tw.workorder.created.v1`, `tw.workorder.status-changed.v1`, `tw.asset.updated.v1`, `tw.inventory.stock-adjusted.v1`, `tw.compliance.defect-reported.v1`, `tw.authz.role-assigned.v1` and `tw.authz.role-revoked.v1` (change log entries and scope updates).

#### Dependencies

workorder-service, compliance-service, asset-service, inventory-service (pushes applied through gRPC), authz-service (scope), S3.

#### Scaling and Capacity

25,000 concurrent mobile sessions at full scale. A background sync happens about every 2 minutes per active device, and each pull is a short indexed range scan; at a cell hosting 5,000 sessions this is roughly 40 pulls per second. A reconnect after 72 hours with 500 queued changes must complete in 30 seconds on LTE (NFR-PERF-009, QAS-05): the push is chunked into batches of 100 changes applied in parallel per work order, and the pull returns at most 5,000 records per page. Pods scale between 6 and 30 per cell on request rate.

#### Failure Modes

A rejected change (for example a status transition that is no longer valid because a supervisor closed the work order) is returned with a reason code and shown in the app's sync status screen (FR-MOB-009); the technician's labor entries still land, because they are append-only. Clock skew is tolerated: device time is stored with server receipt time, and server time orders field-level conflicts. An expired offline window returns `OFFLINE_WINDOW_EXPIRED`, forcing re-authentication.

#### Requirements Traced

FR-MOB-001 to FR-MOB-024; FR-CMP-024; NFR-MOB-001 to NFR-MOB-005; NFR-PERF-009; QAS-05; ADR-012.

**Figure 9.9 — Mobile sync**

```mermaid
sequenceDiagram
  autonumber
  participant App as "Mobile app (WatermelonDB)"
  participant MS as "mobile-sync-service"
  participant DS as "Domain services"
  participant S3 as "S3 (attachments)"
  App->>MS: Pull(last_cursor)
  MS-->>App: changes since cursor, new cursor
  App->>MS: Push(batch of local changes, idempotency keys)
  MS->>DS: apply changes via gRPC
  alt status transition invalid
    DS-->>MS: rejected (server authoritative)
    MS-->>App: rejection with reason
  else free-text field conflict
    MS->>MS: field-level last writer wins
  else labor or part entry
    MS->>DS: append (never conflicts)
  end
  MS-->>App: push result
  App->>MS: GetUploadUrl(photo)
  MS-->>App: presigned URL (4 MB max)
  App->>S3: PUT photo in background
  App->>MS: Pull(new_cursor) to confirm
```

The protocol is pull before push, then a confirming pull, so the client's local view converges on the server's after every cycle. Photos upload separately from the data push so a large photo never blocks a 30-second sync of structured changes; the work order line carries the S3 key and shows a placeholder until the upload completes.

### 9.16 notification-service

notification-service decides who is told what, through which channel, and when. It is a cell service (Platform squad, Kotlin) and also delivers outbound webhooks.

#### Responsibilities

- The notification event catalog and per-event templates, localized in English and Spanish at launch, French (Canada) in P3 (FR-NTF-001, FR-NTF-014, FR-NTF-011).
- Preference resolution: tenant defaults, role-based default subscriptions, user preferences and quiet hours (default 21:00 to 06:00 tenant local time, with P1 critical alerts exempt) (FR-NTF-006 to FR-NTF-008).
- Channel adapters: Amazon SES email, Twilio SMS, Firebase Cloud Messaging and APNs push, in-app center, outbound webhooks (FR-NTF-002 to FR-NTF-005, FR-NTF-013).
- Daily digests, escalation of unacknowledged notifications, delivery log (13 months) (FR-NTF-009, FR-NTF-010, FR-NTF-012).
- SMS metering against plan allowances: 1,000, 5,000 and 25,000 messages per month for Essentials, Professional and Enterprise, overage $0.02 per message.

#### Owned Data

Aurora (cell): `notifications`, `notification_preferences`, `templates`, `webhook_endpoints`, `webhook_deliveries`, `digest_queue`. ElastiCache for Valkey: rate-limit counters, dedup keys and the user/role projection.

#### Interfaces (gRPC and REST)

gRPC `NotificationService`: `SendNotification`, `GetPreferences`, `UpdatePreferences`, `ListNotifications`, `TestWebhook`. REST: `/v1/notifications`, `/v1/notification-preferences`, `/v1/webhook-endpoints`, `/v1/webhook-endpoints/{id}/deliveries`.

#### Events Published

`tw.notification.sent.v1`, `tw.notification.failed.v1`.

#### Events Consumed

`tw.pm.due-soon.v1`, `tw.pm.due.v1`, `tw.pm.overdue.v1`, `tw.fault.opened.v1`, `tw.fault.escalated.v1`, `tw.compliance.defect-reported.v1`, `tw.compliance.inspection-expiring.v1`, `tw.purchasing.po-submitted.v1`, `tw.workorder.status-changed.v1`, `tw.integration.sync-failed.v1`, `tw.analytics.report-ready.v1`, `tw.tenant.status-changed.v1`.

#### Dependencies

Amazon SES, Twilio, FCM and APNs, Valkey, authz-service (recipient resolution by scope), Aurora.

#### Scaling and Capacity

Dispatch targets: p95 30 seconds for push, SMS and in-app, and 2 minutes for email (NFR-PERF-011). The adapter workers are independent consumer groups per channel, so a Twilio slowdown does not delay push. Webhooks are signed with HMAC-SHA256 and retried with exponential backoff, 12 attempts over 24 hours, before the endpoint is disabled and its owner notified; Professional tenants may register 10 endpoints and Enterprise 50.

#### Failure Modes

Provider failures trip per-adapter circuit breakers and retry; SMS can fall back to push for users with the app. Suppressed messages (quiet hours, preferences) are recorded with status suppressed so that the delivery log explains absence. Duplicate event delivery is absorbed by a dedup key of (event ID, recipient, channel) held for 24 hours.

#### Requirements Traced

FR-NTF-001 to FR-NTF-014; FR-INT-017; FR-MOB-019; NFR-PERF-011; NFR-SEC-005.

**Figure 9.11 — Notification fan-out**

```mermaid
flowchart LR
  ev["Domain event from MSK"] --> res["Resolve recipients and preferences"]
  res --> qh{"Inside quiet hours?"}
  qh -- "yes, not P1 critical" --> sup["Suppress or add to digest"]
  qh -- "no, or P1 critical" --> tpl["Render localized template"]
  tpl --> ch{"Channels chosen"}
  ch --> ses["Amazon SES (email)"]
  ch --> tw["Twilio (SMS)"]
  ch --> push["FCM and APNs (push)"]
  ch --> inapp["In-app center"]
  ch --> wh["Webhook endpoint (HMAC-SHA256)"]
  ses --> log["Delivery log"]
  tw --> log
  push --> log
  inapp --> log
  wh --> log
  sup --> log
  log --> out["Emit tw.notification.sent.v1 or failed.v1"]
```

Recipient resolution is the expensive step and is cached for 60 seconds per tenant and event type. The figure shows the logical order; in practice channel adapters run in parallel, each with its own retry policy, and the delivery log records one row per recipient and channel.

### 9.17 integration-hub

integration-hub is the single place where the Platform talks to customers' business systems. It is a cell service (Integrations squad, Kotlin) with connector plug-ins and Temporal-scheduled sync jobs. Section 12 gives the full integration architecture; this section records the service contract.

#### Responsibilities

- Connection management and the integration catalog, with credentials held in AWS Secrets Manager and referenced by `auth_ref` (FR-INT-001).
- ERP and accounting export to Ledgerline, Bookwright Online and Quarry Financials, with GL account and cost center mapping, sync monitoring and retry (FR-INT-002 to FR-INT-006).
- Fuel card import from FuelPath and Meridian Fleet Card, matching to assets and fuel-derived meter readings (FR-INT-007 to FR-INT-010).
- OEM warranty lookup by VIN (P2) and automated claims to Northline Trucks and Corvane Engines (P3), and Axlewright punchout (P3) (FR-INT-011 to FR-INT-014).
- Generic CSV import and export, payroll labor export, and the integration audit trail (FR-INT-018 to FR-INT-020).

#### Owned Data

Aurora (cell): `integration_connections`, `sync_jobs`, `sync_job_records`, `gl_mappings`, `fuel_transactions`, `warranty_claims`. S3 staging bucket with per-tenant prefixes and a 30-day lifecycle. Connection credentials are never stored in the database.

#### Interfaces (gRPC and REST)

gRPC `IntegrationService`: `CreateConnection`, `TestConnection`, `RunSyncJob`, `GetSyncJob`, `RetrySyncJob`, `LookupWarranty`, `SubmitWarrantyClaim`. REST: `/v1/integrations`, `/v1/integrations/{id}/sync-jobs`, `/v1/gl-mappings`, `/v1/fuel-transactions`, and CSV endpoints under `/v1/imports` and `/v1/exports`.

#### Events Published

`tw.integration.sync-completed.v1`, `tw.integration.sync-failed.v1`, `tw.integration.fuel-imported.v1`, `tw.integration.warranty-claim-updated.v1`.

#### Events Consumed

`tw.workorder.closed.v1` (export queue), `tw.purchasing.po-approved.v1` and `tw.purchasing.invoice-matched.v1` (ERP export), `tw.workorder.labor-logged.v1` (payroll export), `tw.asset.created.v1` (fuel card matching), `tw.tenant.status-changed.v1` (pause syncs).

#### Dependencies

Temporal schedules, external APIs and SFTP endpoints, authz-service, asset-service (VIN and unit number lookup), workorder-service, Secrets Manager.

#### Scaling and Capacity

A Temporal schedule per connection runs nightly exports in the tenant's local time so that financial data is complete by 02:00 tenant local time (NFR-PERF-012). Professional tenants may have one ERP and one fuel card; Enterprise is unlimited, so a cell can have a few thousand active connections. Worker concurrency is capped per connection to respect vendor limits (for example four requests per second for Ledgerline).

#### Failure Modes

A failing external system pauses only its own connection: jobs retry with backoff for 24 hours, then raise `tw.integration.sync-failed.v1` and a customer notification. Partial exports are resumable from the last acknowledged record, using stable external IDs for idempotency. A mapping change creates a new `mapping_version` and never rewrites past exports.

#### Requirements Traced

FR-INT-001 to FR-INT-022; FR-PUR-017; FR-PUR-020; FR-WO-021; NFR-MAINT-001; IR-008 to IR-025; ADR-009.

### 9.18 migration-service

migration-service moves a Classic customer's data into a Platform tenant. It is a regional service (Integrations squad, Kotlin) driven by Temporal workflows. It runs in us-east-2 and reaches the Classic estate in Ashburn over a site-to-site VPN (CON-02).

#### Responsibilities

- Assess a Classic customer: counts, data quality and an estimated effort (FR-MIG-001).
- Extract data from each customer's SQL Server database, map Classic entities to Platform entities, validate, load and reconcile (FR-MIG-002 to FR-MIG-005), including seven years of work order history (FR-MIG-009) and PM schedule import (FR-PM-019).
- Trial migration into a sandbox tenant before the real run (FR-MIG-006).
- Cut over and freeze Classic (FR-MIG-007), keep Classic read-only afterward (FR-MIG-010) and roll back within 14 days (FR-MIG-008).
- Run migrations in waves. The program targets 180 of 212 Classic customers (85%) by 2028-06-30 (G-01); at least 25 migrations take place in Limited Availability, and waves of 10 to 15 customers follow, by size band, with the smallest first.

#### Owned Data

Aurora `migration`: `migration_runs` (status planned, extracting, mapping, validating, loading, verified, cut_over, rolled_back), `entity_maps`, `discrepancies`, `run_metrics`. S3 staging with SSE-KMS and a 30-day lifecycle, holding extracted files and reconciliation reports.

#### Interfaces (gRPC and REST)

gRPC `MigrationService`: `AssessCustomer`, `StartRun`, `GetRun`, `ApproveCutOver`, `RollBack`, `GetReconciliation`. REST (internal and Customer Success tools): `/internal/v1/migrations`, `/internal/v1/migrations/{id}/reconciliation`.

#### Events Published

`tw.migration.run-status-changed.v1`.

#### Events Consumed

`tw.tenant.created.v1` (target ready), `tw.asset.created.v1` and `tw.workorder.created.v1` (load counts for verification, filtered to the run's tenant).

#### Dependencies

Classic SQL Server databases (read-only service account), tenant-service (target tenant), asset-service, workorder-service, inventory-service and pm-service (bulk load APIs), Temporal.

#### Scaling and Capacity

Throughput is bounded by Classic, not by the Platform: extraction is limited to two concurrent customers per Classic host, reading in 50,000-row batches. A mid-size customer (Cardinal Freight Lines: 640 tractors, 1,100 trailers, four shops) is loaded in a few hours; a verification pass compares row counts and cost totals per entity. Bulk loads use idempotent upserts keyed by the Classic ID, so a run can be restarted.

#### Failure Modes

A validation discrepancy above the threshold (more than 0.5% of work orders, or any cost total mismatch) blocks cut-over until a Customer Success engineer approves. Roll back within 14 days: the tenant returns to its pre-cut-over state, Classic is unfrozen and delta data created on the Platform is exported for the customer. After 14 days Classic is read-only until 2028-09-30, then decommissioned.

#### Requirements Traced

FR-MIG-001 to FR-MIG-010; FR-PM-019; FR-TEN-012; G-01; SM-01; CON-02.

### 9.19 analytics-service

analytics-service builds the marts and reports that answer the managers' questions. It is a regional service (Insights squad, Kotlin plus SQL) on ClickHouse.

#### Responsibilities

- Marts for cost per mile and per engine hour, PM compliance, downtime and availability, MTTR, parts fill rate and technician utilization (FR-ANL-002 to FR-ANL-008).
- The standard report library and fleet overview dashboard (P0), the report builder, scheduled reports and sharing (P2) (FR-ANL-001, FR-ANL-011, FR-ANL-012, FR-ANL-013, FR-ANL-020).
- Exports to CSV, XLSX and PDF and, for Enterprise, export to the customer's S3 bucket (FR-ANL-014, FR-ANL-019).
- Data freshness indicators and drill-down to source records (FR-ANL-021, FR-ANL-023).

#### Owned Data

ClickHouse `analytics`: fact tables fed from the domain topics by ClickHouse Kafka-engine sinks, tenant-partitioned and ordered by `(tenant_id, ...)`; materialized views per mart; report definitions in a small PostgreSQL table. S3 holds generated report output, 30 days. Operational dashboards are fresh within 5 minutes; financial reports are rebuilt nightly and complete by 02:00 tenant local time.

#### Interfaces (gRPC and REST)

gRPC `AnalyticsService`: `RunReport`, `GetDashboard`, `CreateReportDefinition`, `ScheduleReport`, `GetFreshness`, `ExportToCustomerBucket`. REST: `/v1/reports`, `/v1/reports/{id}/runs`, `/v1/dashboards`.

#### Events Published

`tw.analytics.report-ready.v1`.

#### Events Consumed

`tw.workorder.completed.v1`, `tw.workorder.closed.v1`, `tw.workorder.labor-logged.v1`, `tw.workorder.part-issued.v1`, `tw.pm.completed.v1`, `tw.pm.overdue.v1`, `tw.asset.status-changed.v1`, `tw.inventory.stock-adjusted.v1`, `tw.purchasing.invoice-matched.v1`, `tw.integration.fuel-imported.v1`, `tw.fault.opened.v1`.

#### Dependencies

ClickHouse Cloud (PrivateLink), MSK (regional consumers, reading each cell's domain topics), S3, asset-service (dimension lookups).

#### Scaling and Capacity

A standard report on 12 months of data for an L tenant finishes in 10 seconds; scheduled heavy reports in 5 minutes. Query concurrency is governed by per-tenant ClickHouse quotas (maximum 4 concurrent queries per tenant and a memory ceiling of 4 GB per query) so one tenant's report builder cannot starve the others (NFR-TEN-003). The service is stateless apart from ClickHouse: six pods, scaling on queue depth.

#### Failure Modes

If ClickHouse is degraded, dashboards show a stale indicator and the last cached result (FR-ANL-023); operational transactions are unaffected. Backfill after an outage replays from Kafka (7 days retention). Mart definitions are versioned, and a bad mart is rebuilt from the domain topics or from S3 archives.

#### Requirements Traced

FR-ANL-001 to FR-ANL-024; NFR-PERF-005, NFR-PERF-012; DRV-13; ADR-006.

### 9.20 audit-service

audit-service writes the immutable audit log. It is a regional Go service (Compliance squad) that is a terminal consumer: it consumes every domain topic and publishes nothing.

#### Responsibilities

- Consume all domain topics (tenant, identity, authz, billing, marketplace, asset, workorder, pm, inventory, purchasing, compliance, mobile, fault, notification, integration, migration, analytics), and convert each event into an `AuditEvent` with actor, action, entity, before and after hashes, IP address and user agent.
- Write hash-chained batches to S3 with Object Lock in compliance mode for 7 years (ADR-019, NFR-CMP-001).
- Serve audit log queries for the tenant audit log viewer (FR-TEN-015) and the Read-Only Auditor role (FR-CMP-026) from a ClickHouse `audit` index.
- Run the daily hash chain verification (QAS-15).

#### Owned Data

S3 Object Lock bucket (compliance mode, 7 years) holding batch objects of up to 10,000 events or 60 seconds, each with the previous batch hash. ClickHouse `audit` index for queries, which can be rebuilt from S3. Audit log retention visible in the UI is 90 days (Essentials), 1 year (Professional) and 7 years plus export (Enterprise).

#### Interfaces (gRPC and REST)

gRPC `AuditService`: `QueryEvents`, `GetEvent`, `VerifyChain`, `ExportEvents`. REST: `GET /v1/audit-events` with filters by actor, entity and time (cursor-paginated, default 50, maximum 500).

#### Events Published

None.

#### Events Consumed

Every `tw.<context>.<event>.v1` domain topic, through one consumer group per region (`audit-writer`). Denied-access events (QAS-06) arrive as audit records written by the services themselves through the outbox, so they travel the same path.

#### Dependencies

MSK, S3, ClickHouse, KMS (bucket keys). It deliberately has no synchronous dependency on any domain service.

#### Scaling and Capacity

All domain topics together carry well under 2,000 events per second at full scale, so one consumer group with 24 partitions per topic suffices; the service runs 6 pods. Lag budget is 60 seconds. Write throughput to S3 is a few batches per second.

#### Failure Modes

If S3 is unreachable the service stops committing offsets and relies on Kafka retention (7 days). A hash discontinuity found at verification raises a high-severity alert, and the S3 objects themselves cannot be altered or deleted before the retention date, even by an administrator. Duplicates are discarded by event ID.

#### Requirements Traced

FR-CMP-017, FR-TEN-015, FR-CMP-026; NFR-CMP-001, NFR-RET-006; QAS-15; ADR-019.

### 9.21 web-bff

web-bff is the GraphQL backend-for-frontend for the React web app (ADR-013). It is a cell service in TypeScript on Node.js 20 with Apollo Server (Platform squad). Public API consumers do not use it; they use the REST API (section 11.2).

#### Responsibilities

- Expose the GraphQL schema for the web app, composed of per-domain subgraph modules, and aggregate gRPC calls from the domain services into page-shaped responses.
- Resolve the caller's tenant and permissions from the JWT, and batch authorization checks through authz-service.
- Use DataLoader batching to avoid N+1 gRPC calls and cache read-heavy queries in Valkey for 15 seconds.
- Enforce query depth (maximum 10) and cost limits, and persisted queries in production.

#### Owned Data

None; web-bff is stateless. Valkey holds the response cache and the persisted query registry.

#### Interfaces (gRPC and REST)

It exposes GraphQL at `/graphql` (queries, mutations and, for notification center updates, subscriptions over WebSocket) and consumes gRPC from every cell service. It has no gRPC server surface. REST is limited to health and readiness probes.

#### Events Published

None.

#### Events Consumed

None (subscriptions are fed by a Valkey pub/sub channel written by notification-service).

#### Dependencies

All cell services over gRPC, authz-service, Valkey, Kong in front.

#### Scaling and Capacity

It carries the web traffic of 5,000 concurrent users at full scale, so about 1,000 requests per second across cells at peak. Pods scale between 6 and 30 per cell on CPU and event-loop lag. The web app targets LCP 2.5 s and INP 200 ms at p75 (NFR-PERF-003); API reads p95 300 ms and writes p95 500 ms (QAS-04) include the BFF hop.

#### Failure Modes

A slow downstream service is isolated by per-subgraph timeouts (2 seconds); the page renders with partial data and an error marker for the affected panel. GraphQL errors are mapped to problem types consistent with the REST API. Because the BFF is stateless, a cell failover simply routes to the standby pods.

#### Requirements Traced

FR-IAM-016; NFR-PERF-001 to NFR-PERF-003; NFR-SCAL-003; QAS-04; ADR-013.

### 9.22 Telematics Services (pointer to section 10)

Three services in the catalog are specified in section 10 and are not repeated here: telematics-ingest, telematics-normalizer and fault-service.

telematics-ingest (Go, regional, Signals squad) terminates vendor connections (EMQX MQTT bridge for Keelson, webhook receivers for Brightwater and Northline, a Gannet poller, the Ridgeback RBP v3 TCP edge), deduplicates in Valkey with a 24-hour TTL, lands raw payloads in S3 and publishes `tw.telematics.raw.v1`. telematics-normalizer (Go, regional) decodes vendor payloads into Signals, resolves device-to-asset bindings, routes to cells, and publishes `tw.telematics.signal.v1`, `tw.telematics.meter-observed.v1` and `tw.telematics.fault-observed.v1`. fault-service (Kotlin, cell) deduplicates, classifies and tracks the lifecycle of fault events and creates work orders for critical faults.

The contract between this section and section 10 is narrow. Cell services consume only the cell fan-out topic `tw.telematics.signal.cell.v1` (48 partitions) and `tw.telematics.fault-observed.v1`; they never read the raw topic. asset-service consumes meter observations and records `MeterReading` rows with source telematics (section 9.9). fault-service calls `WorkOrderService.CreateWorkOrder` (section 9.10), and a critical fault must have a work order within 90 seconds at p95 (QAS-03, NFR-PERF-007). pm-service reacts to the `tw.asset.meter-recorded.v1` event that asset-service emits and recalculates within 5 minutes (Figure 9.5). The adapters for new telematics vendors can be added without a change downstream of `tw.telematics.raw.v1` (QAS-12).


## 10. Telematics Ingest and Event Streaming

Telematics is the highest-volume workload in the Platform and the only one whose shape is dictated by parties outside Tidewater (CON-05). Five device and data vendors send position, engine, meter and fault data in five different transports, and the Platform has to turn all of it into one canonical stream, store it cheaply, route it to the correct cell and, for critical faults, turn it into a work order within 90 seconds (DRV-03). This section describes the pipeline from the vendor edge to the cell consumers, the event streaming standards that every other part of the Platform shares, and the service level objectives that keep the pipeline honest. The two services involved, `telematics-ingest` and `telematics-normalizer`, are owned by the Signals squad and are both written in Go (ADR-008) because they sit on the throughput-critical path.

### 10.1 Pipeline Overview

The pipeline has seven stages. Each stage has a single owner, a single input contract and a single output contract, and each stage can be scaled, replayed and failed independently of its neighbors.

1. **Vendor edge.** Five adapters inside `telematics-ingest` terminate the vendor transports: an EMQX 5 MQTT broker with a Go bridge for Keelson KT-400 devices, an HTTPS webhook receiver for Brightwater BWX-9 and Northline OEM Connect, a Temporal-scheduled poller for Gannet, and a TCP edge for Ridgeback RBP v3. The adapters authenticate the sender, resolve the tenant from the vendor connection, deduplicate, land the original bytes in S3 and publish a raw record.
2. **Raw stream.** The regional topic `tw.telematics.raw.v1` on Amazon MSK carries every accepted vendor record in its original encoding, wrapped in an Avro envelope. It has 96 partitions and is keyed by `vendor_device_id` (ADR-003).
3. **Normalization.** `telematics-normalizer` decodes each vendor payload into one or more canonical Signals, converts units, resolves the device-to-asset binding, writes the Signals to ClickHouse and publishes them to `tw.telematics.signal.v1`.
4. **Cell routing.** The normalizer looks up the owning cell from the `tenant-routing` DynamoDB global table, writes meter and fault observations straight to the owning cell's MSK cluster, and a cell router fans the Signal stream out to `tw.telematics.signal.cell.v1` in each cell.
5. **Domain consumers.** `asset-service` validates and records meter readings, `fault-service` deduplicates faults and applies tenant rules, and `pm-service` recalculates due points from the meter readings that `asset-service` records.
6. **Storage.** ClickHouse holds 90 days of hot Signals and fault history; S3 and Apache Iceberg hold the raw archive for 25 months after receipt (ADR-006, ADR-007).
7. **Observation.** Every stage emits the same freshness and lag metrics so that one dashboard can show where a delayed signal is waiting.

**Figure 10.1 — End-to-end telematics pipeline**

```mermaid
flowchart LR
  subgraph vendors["Vendors"]
    KEL["Keelson KT-400<br/>MQTT 3.1.1 over TLS"]
    BRW["Brightwater BWX-9<br/>HTTPS webhook push"]
    GAN["Gannet Cloud API<br/>REST pull"]
    RDG["Ridgeback RB-ELD Pro<br/>RBP v3 TCP (P3)"]
    NLN["Northline OEM Connect<br/>HTTPS webhook (P3)"]
  end
  subgraph regional["Regional services (us-east-2)"]
    subgraph ingest["telematics-ingest"]
      EMQ["EMQX 5 cluster"]
      BRG["Keelson bridge"]
      WHR["Webhook receiver"]
      POL["Gannet poller"]
      RBE["RBP v3 edge"]
    end
    LND[("S3 raw landing")]
    DDK[("Valkey dedup keys")]
    RAW["tw.telematics.raw.v1<br/>96 partitions"]
    NRM["telematics-normalizer"]
    CHS[("ClickHouse signals<br/>90 days hot")]
    ICE[("S3 Iceberg archive<br/>25 months")]
    SIG["tw.telematics.signal.v1<br/>96 partitions"]
  end
  subgraph cellfan["Cell fan-out (each cell)"]
    CRT["Cell router"]
    SCT["tw.telematics.signal.cell.v1<br/>48 partitions"]
    MOT["tw.telematics.meter-observed.v1"]
    FOT["tw.telematics.fault-observed.v1<br/>24 partitions"]
  end
  subgraph cellsvc["Cell services"]
    AST["asset-service"]
    FLT["fault-service"]
    PMS["pm-service"]
  end
  KEL --> EMQ --> BRG
  BRW --> WHR
  NLN -.-> WHR
  GAN --- POL
  RDG -.-> RBE
  BRG --> RAW
  WHR --> RAW
  POL --> RAW
  RBE -.-> RAW
  ingest --> LND
  ingest --> DDK
  LND --> ICE
  RAW --> NRM
  NRM --> CHS
  NRM --> SIG
  NRM --> MOT
  NRM --> FOT
  SIG --> CRT --> SCT
  SCT --> AST
  MOT --> AST
  FOT --> FLT
  AST -->|"tw.asset.meter-recorded.v1"| PMS
```

Figure 10.1 shows the pipeline from left to right. Dashed arrows are the Phase 3 vendors (Ridgeback and Northline), which share the same raw topic and normalizer as the Phase 0 to Phase 1 vendors; adding them changes nothing downstream of `tw.telematics.raw.v1`, which is the property QAS-12 tests. The Gannet poller is drawn with an undirected link because it initiates the connection to the vendor. The meter and fault observation topics are written into each cell's own MSK cluster by the normalizer, while the full Signal stream travels through the cell router; the reason for this split is explained in section 10.7.

**Requirements and decisions traced.** The pipeline implements FR-TEL-001 through FR-TEL-024 and FR-FLT-001 through FR-FLT-016. Along the way it supports FR-AST-010 (bind telematics devices to assets), FR-WO-015 (create work orders from fault events) and FR-PM-005 (recalculate due points on new meter readings). The performance targets are NFR-PERF-006 (telematics freshness), NFR-PERF-007 (fault to work order p95 ≤ 90 s) and NFR-PERF-008 (PM recalculation within 5 minutes); the scale, availability and recovery targets are NFR-SCAL-002, NFR-AVL-004 and NFR-DR-003; and retention is governed by NFR-RET-004 and NFR-RET-005. The vendor interface contracts are IR-001 through IR-007. Quality scenarios QAS-01, QAS-02, QAS-03 and QAS-12 are tested against this pipeline. The decisions it depends on are ADR-003 (Amazon MSK), ADR-006 (ClickHouse Cloud), ADR-007 (Iceberg cold archive) and ADR-014 (EMQX).

### 10.2 Volumes and Capacity Model

The capacity model starts from the vendor mix in the product canon and works forward to partitions, pods and storage. The weighted average is about 2,180 records per connected vehicle per day (0.40 × 2,800 + 0.30 × 1,400 + 0.15 × 700 + 0.10 × 5,200 + 0.05 × 350 = 2,182).

| Vendor | Phase | Share of connected base (2028) | Records per vehicle per day | Devices at GA (60,000 connected) | Devices at full scale (196,000 connected) | Average msg/s at full scale |
| --- | --- | --- | --- | --- | --- | --- |
| Keelson Telematics | P0 | 40% | about 2,800 | 24,000 | 78,400 | about 2,540 |
| Brightwater Fleet Devices | P0 | 30% | about 1,400 | 18,000 | 58,800 | about 950 |
| Gannet Mobility | P1 | 15% | about 700 | 9,000 | 29,400 | about 240 |
| Ridgeback Systems | P3 | 10% | about 5,200 | 6,000 | 19,600 | about 1,180 |
| Northline OEM Connect | P3 | 5% | about 350 | 3,000 | 9,800 | about 40 |
| **Total** | | 100% | about 2,180 | 60,000 | 196,000 | about 4,950 |

The GA column applies the 2028 mix to the GA connected base for planning purposes. The two Phase 3 vendors are not live at GA, so the real GA mix is weighted toward Keelson and Brightwater; using the 2028 mix is the more conservative basis because Ridgeback is the heaviest vendor per vehicle.

**Message rates.** At GA the pipeline averages about 1,500 messages per second (60,000 vehicles × 2,180 ÷ 86,400). At 196,000 connected vehicles (70% of 280,000 powered vehicles, 2028-12-31) the average is about 4,950 per second. The weekday-morning peak factor is 3.5, giving about 5,300 per second at GA and about 17,300 per second at full scale. That peak is QAS-01, and the vendor-delivery-to-signal-visible target during it is p95 ≤ 60 s for push vendors.

**Design capacity.** The pipeline is built to sustain 25,000 messages per second and to absorb 50,000 messages per second for 15 minutes while vendors replay buffered data after an outage (NFR-SCAL-002, DRV-02, QAS-02). Sustained design capacity is therefore 1.45 times the full-scale peak and 5.1 times the full-scale average. The 50,000 per second burst moves 45 million messages in 15 minutes.

**Partition math.** The raw and signal topics each have 96 partitions. 96 was chosen because it divides evenly into the consumer pod counts the normalizer is expected to run (6, 8, 12, 16, 24, 48 and 96) and because it leaves headroom: each partition is a unit of parallelism for one consumer.

| Load level | Messages per second | Per partition (96) | Normalizer pods at 1,500 msg/s each |
| --- | --- | --- | --- |
| GA average | 1,500 | about 16 | 1 (floor of 8 applies) |
| Full-scale average | 4,950 | about 52 | 4 (floor of 8 applies) |
| Full-scale weekday peak | 17,300 | about 180 | 12 |
| Sustained design capacity | 25,000 | about 260 | 17 |
| Backlog replay design | 50,000 | about 521 | 34 |
| Ceiling at 96 pods | 144,000 | 1,500 | 96 |

A single normalizer pod on 2 vCPU sustains about 1,500 messages per second in load tests, dominated by Avro decoding and ClickHouse batch inserts, so even the replay design uses only about a third of the 96-pod ceiling. Keys are `vendor_device_id` on the raw topic and `asset_id` on the signal topic. The busiest single device (a Ridgeback unit at one message every 10 seconds, or a Keelson unit with an engine snapshot every 60 seconds plus position every 30 seconds) produces well under one message per second, so key skew cannot create a hot partition.

**Message sizes and bandwidth.** The average normalized Signal is 600 bytes; the average raw record, which includes vendor JSON or binary framing, is about 700 bytes. At the 25,000 per second design rate the raw topic ingests about 17.5 MB/s and the signal topic about 15 MB/s. With a replication factor of 3 the six regional brokers (`kafka.m7g.2xlarge`) see roughly 100 MB/s of write traffic at the 50,000 per second burst, well inside their capacity.

**Storage volumes at full scale.** 4,950 messages per second is about 428 million messages per day, which is about 257 GB of normalized data (600 bytes) and about 300 GB of raw data (700 bytes) before compression.

| Store | Basis | Approximate volume |
| --- | --- | --- |
| Kafka local tier, raw topic | 3 days × 300 GB × replication 3 | 2.7 TB |
| Kafka tiered storage, raw topic | days 4 to 14 × 300 GB | 3.3 TB |
| ClickHouse hot Signals | 257 GB per day ÷ 8 compression × 90 days | 2.9 TB |
| S3 Iceberg raw archive | 300 GB per day ÷ 6 (Parquet, zstd) × about 760 days | 38 TB |
| Valkey dedup keys | 428 million keys × 64 bytes | about 27 GB |

**Faults.** Vehicles emit about 0.4 fault records per connected vehicle per day before deduplication and about 0.06 fault events per vehicle per day after. At full scale that is about 78,400 fault records and 11,760 fault events per day, an average of less than one fault record per second. The fault path is therefore not a throughput concern; it is a latency concern, covered in section 10.11.

**Meter observations.** The normalizer samples meters rather than forwarding every engine snapshot. It emits a `meter-observed` record at most once every 30 minutes per meter per asset, only when the value has advanced by at least 1 mile or 0.1 engine hours, and always at ignition-off. That yields about 10 observations per connected vehicle per day, or about 2 million per day (about 23 per second) at full scale, which `asset-service` and Aurora absorb easily.

### 10.3 Vendor Adapters

Every vendor adapter is a module of `telematics-ingest` that implements the same four responsibilities: authenticate the sender and resolve a `TelematicsConnection` (and through it the tenant), deduplicate, land the original bytes durably, and publish a raw record. Everything vendor-specific stops at the raw record. The normalizer is the only component that knows how to decode a vendor payload, and the adapters are the only components that know how a vendor delivers one. This division is what allows a new vendor to be added in six engineer-weeks or less with no change downstream of `tw.telematics.raw.v1` (QAS-12).

All adapters publish the same Avro `RawTelematicsMessage` record to `tw.telematics.raw.v1`:

| Field | Type | Description |
| --- | --- | --- |
| `vendor` | enum | `keelson`, `brightwater`, `gannet`, `ridgeback`, `northline` |
| `connection_id` | string | The `tcn_` identifier of the tenant's vendor connection |
| `tenant_id` | string | Resolved from the connection; also carried as the CloudEvents `tenantid` extension |
| `vendor_device_id` | string | Device serial, or VIN for Northline OEM Connect; used as the Kafka key |
| `vendor_message_id` | string, nullable | Vendor sequence or message identifier when one exists |
| `received_at` | timestamp-micros | When the adapter accepted the record |
| `transport` | enum | `mqtt`, `webhook`, `poll`, `tcp` |
| `content_type` | string | `application/json`, `application/x-keelson-kt`, `application/x-rbp3` |
| `payload` | bytes | The vendor record exactly as received |
| `landing_ref` | string | S3 object key and byte range of the original bytes |
| `extras` | map of string | Adapter metadata such as batch identifier, poll cursor or client certificate fingerprint |

Adapters write the original bytes to the S3 raw landing bucket `tw-telematics-raw-{region}` before they acknowledge the vendor wherever the vendor protocol allows it. Objects are batched (up to 5 MB or 30 seconds for streaming transports, one object per delivery for webhooks), compressed with zstd and named by date, vendor and connection, so the landing bucket doubles as the write-ahead log for the Kafka publish and as the source for the Iceberg archive (section 10.13).

#### 10.3.1 Keelson (MQTT via EMQX)

Keelson KT-400 devices connect directly to Tidewater's self-hosted EMQX 5 cluster over MQTT 3.1.1 on TLS, at `mqtt.tidewater.app:8883` (FR-TEL-001, FR-TEL-002, IR-001, ADR-014). AWS IoT Core was rejected because at about 2,800 messages per vehicle per day its per-message pricing would exceed the entire hosting budget for the telematics-connected base.

| Property | Value |
| --- | --- |
| Transport | MQTT 3.1.1 over TLS 1.2 or 1.3 through an NLB in TCP pass-through mode |
| Authentication | Mutual TLS. Each device holds a client certificate issued by Keelson's provisioning service (IR-002); EMQX trusts a Keelson intermediate CA per tenant connection and checks revocation lists refreshed hourly |
| Authorization | Topic ACL derived from the certificate subject: a device may publish only under `keelson/v1/{serial}/` and may subscribe only to `keelson/v1/{serial}/cmd` |
| Topics | `keelson/v1/{serial}/position`, `/engine`, `/fault`, `/ignition`, `/hello` |
| QoS | 1 for all uplink messages; retained messages disabled |
| Keepalive | 60 seconds; the broker closes idle sessions after 90 seconds |
| Cadence | Position every 30 s when moving and every 15 minutes parked; engine snapshot every 60 s; faults immediately |
| Device buffer | 72 hours; the device flushes its buffer in order on reconnect |
| Cluster | 3 core nodes (`c7g.2xlarge`) scaling to 5; about 24,000 devices at GA and about 78,400 at full scale |
| Validated node ceiling | 30,000 connections and 6,000 inbound msg/s per node in load tests |

The ingest bridge is a Go consumer that joins the MQTT shared subscription `$share/tw-ingest/keelson/v1/+/#` at QoS 1, so EMQX load-balances messages across bridge pods and redelivers anything a pod fails to acknowledge. Each pod caps inflight messages at 2,000 and acknowledges to EMQX only after the Kafka producer (`acks=all`, idempotent) confirms the batch. When Kafka slows, inflight messages fill, the bridge stops acknowledging, and EMQX queues up to 100,000 messages per session in memory; this is the backpressure path described in section 10.10.

The topic's tenant is never trusted from the topic string. The certificate subject carries the Keelson account identifier and device serial, the bridge resolves the account to a `TelematicsConnection`, and a device whose serial is not registered on any connection is accepted by the broker but its records are published with a null tenant to the unmatched device queue (section 10.7). A forged or revoked certificate never reaches the bridge; the threat is analyzed in section 13.8.

The residual loss window is the interval between EMQX acknowledging a message to the device and the bridge acknowledging it onward, normally under one second. A crash of an EMQX node inside that window can drop in-memory messages the device has already deleted from its buffer. This is accepted under the raw telematics RPO of 1 hour (NFR-DR-003) because the data is positional and periodic, and it is the reason the Keelson device buffer matters for outages longer than the broker, where nothing is acknowledged and nothing is deleted.

**Figure 10.2 — Keelson MQTT ingest to normalized signal**

```mermaid
sequenceDiagram
  autonumber
  participant D as KT-400 device
  participant E as EMQX 5 broker
  participant B as telematics-ingest bridge
  participant K as Kinesis Data Streams (raw)
  participant N as telematics-normalizer
  participant C as ClickHouse signals
  D->>E: CONNECT over mTLS (client certificate)
  E-->>D: CONNACK
  D->>E: PUBLISH keelson/v1/serial/position QoS 1
  E-->>D: PUBACK
  E->>B: Deliver via shared subscription
  B->>B: Resolve connection, check dedup key in Valkey
  B->>K: PutRecords raw message (key = vendor_device_id)
  K-->>B: Sequence number assigned
  B-->>E: PUBACK to broker
  N->>K: Read raw batch
  K-->>N: Records (up to 500)
  N->>N: Decode, convert units, resolve device binding
  N->>C: Batch insert Signals (insert token)
  C-->>N: Insert acknowledged
  N->>N: Commit checkpoint
```

The raw stream in Figure 10.2 runs on Kinesis with 96 shards. The bridge writes each Keelson record to the stream with the device serial as the partition key, so all records of one device land on the same shard and are read in order, and the normalizer reads batches of up to 500 records from the shards it owns. Only after ClickHouse has acknowledged the batch insert does the normalizer commit its checkpoint, which makes the whole path at-least-once with the insert token making the ClickHouse write idempotent. The sequence also shows where the two acknowledgements sit: the device is released as soon as the broker has the message, while the broker is released only when the raw stream has it.

#### 10.3.2 Brightwater (Webhook Push)

Brightwater BWX-9 ELDs report to Brightwater's cloud, which pushes batches of up to 500 records to a per-connection HTTPS endpoint every 60 seconds (FR-TEL-003, IR-003). The endpoint is `https://ingest.tidewater.app/v1/brightwater/{connection_id}`, served by the webhook receiver behind an ALB with AWS WAF rather than through Kong, so the telematics hot path shares no capacity with the public API.

| Property | Value |
| --- | --- |
| Authentication | `X-Brightwater-Signature: t=<unix>,v1=<hex>`, an HMAC-SHA256 over `t + "." + body` with a per-connection secret held in AWS Secrets Manager |
| Replay protection | Timestamp tolerance of 5 minutes, and the Brightwater `batch_id` stored in Valkey for 24 hours |
| Body limits | 2 MB after decompression; gzip accepted |
| Success response | `202 Accepted` with `{"accepted": n, "duplicates": m}` |
| Failure semantics | 401 on a bad signature, 413 on oversize, 429 or 503 only when the receiver cannot land to S3 |
| Vendor retry | Brightwater retries non-2xx responses with backoff for up to 6 hours and offers a replay API for older windows (IR-004) |

The receiver's order of operations is chosen so that the 202 means the data is durable. The signature check precedes any parsing; the batch identifier is checked against Valkey with `SET NX` and a 24-hour TTL; the whole batch body is written to S3 as one object; each record is then published to the raw topic. If the Kafka publish fails after the S3 write succeeded, the receiver still returns 202 and a re-driver job republishes from the landing object, because the batch is already safe. Only a failure to write to S3 produces a 5xx, which the vendor retries. This ordering is what lets the telematics acceptance objective of 99.9% (NFR-AVL-004) hold through short MSK disruptions.

**Figure 10.3 — Brightwater webhook batch ingest**

```mermaid
sequenceDiagram
  autonumber
  participant BW as Brightwater cloud
  participant R as Webhook receiver
  participant V as Valkey
  participant S as S3 raw landing
  participant M as MSK tw.telematics.raw.v1
  BW->>R: POST batch (up to 500 records) with HMAC signature
  R->>R: Verify HMAC-SHA256 and timestamp window
  R->>V: SET batch_id NX EX 86400
  alt batch_id already seen
    V-->>R: Key exists
    R-->>BW: 202 Accepted (duplicates)
  else new batch
    V-->>R: OK
    R->>S: PutObject original body
    S-->>R: ETag
    R->>M: Produce one raw record per message (acks=all)
    M-->>R: Acknowledged
    R-->>BW: 202 Accepted (accepted = n)
  end
```

Figure 10.3 shows the two outcomes of the dedup check. A replayed batch is acknowledged without being reprocessed, which keeps a vendor retry storm from multiplying load, and the acknowledgement for a new batch is sent only after both the landing write and the publish. Record-level deduplication happens in addition to the batch check (section 10.9), because Brightwater occasionally re-sends individual records inside new batches after a device reconnect.

#### 10.3.3 Gannet (Polling)

Gannet Mobility offers no push interface, so Tidewater polls each tenant's Gannet account (FR-TEL-004, IR-005). Each `TelematicsConnection` of vendor `gannet` has a Temporal schedule (ADR-009) that starts a poll workflow every 120 seconds with a random jitter of up to 20 seconds so thousands of connections do not align on the same second. The overlap policy is skip: if a poll is still running when the next is due, the next is dropped rather than queued.

| Property | Value |
| --- | --- |
| Interface | REST, cursor-based; page size 1,000 records |
| Cadence | Every 120 seconds per connection |
| Poll budget | Up to 10 pages per run; if more remain, the run continues immediately instead of waiting |
| Cursor | Stored in the connection record after the Kafka publish is acknowledged (at-least-once) |
| Rate limit handling | A token bucket per connection in Valkey sized to the vendor limit of 60 requests per minute; `429` responses honor `Retry-After` |
| Failure handling | `401` marks the connection `credentials_invalid` and notifies the tenant admin; `5xx` retries with exponential backoff capped at 10 minutes |
| Freshness | p95 ≤ 180 s from vendor to signal visible: up to 120 s of poll interval plus up to 60 s of processing |
| Vendor retention | Gannet keeps 7 days of history, so a cursor survives a week of poller downtime |

Because the cursor advances only after the publish is acknowledged, a poller crash replays the last page, and the dedup keys remove the repeated records. Credentials are rotated through the connection screen (FR-TEL-023) and read by the poller from AWS Secrets Manager through the External Secrets Operator on every run, so a rotation takes effect on the next poll. The Gannet freshness target is deliberately looser than the push vendors (NFR-PERF-006); critical faults from Gannet devices therefore reach the fault pipeline up to 180 seconds after they occur, and the 90 second budget in section 10.11 is measured from the moment the platform receives the record.

**Figure 10.4 — Gannet poll cycle**

```mermaid
sequenceDiagram
  autonumber
  participant T as Temporal schedule
  participant P as Gannet poller
  participant V as Valkey token bucket
  participant G as Gannet Cloud API
  participant M as MSK tw.telematics.raw.v1
  T->>P: Start poll workflow (every 120 s, jitter up to 20 s)
  P->>P: Load connection and cursor
  loop until no more pages or 10 pages
    P->>V: Take token
    V-->>P: Granted
    P->>G: GET /vehicles/events?cursor=C&limit=1000
    alt rate limited
      G-->>P: 429 Retry-After 12
      P->>P: Sleep for Retry-After and retry
    else page returned
      G-->>P: 200 records and next cursor
      P->>M: Produce raw records (acks=all)
      M-->>P: Acknowledged
      P->>P: Persist next cursor
    end
  end
  P-->>T: Workflow complete (records published)
```

Figure 10.4 shows that the cursor is persisted inside the loop after each acknowledged page rather than at the end of the run, so a failure on page 7 loses nothing already published. Rate limit handling is cooperative: the Valkey token bucket prevents the poller from reaching Gannet's limit in the first place, and the `Retry-After` branch handles the case where the vendor limit is shared with another consumer of the same Gannet account.

#### 10.3.4 Ridgeback (RBP v3 TCP Edge)

Ridgeback RB-ELD Pro devices speak a proprietary binary protocol, RBP v3, over a long-lived TLS TCP connection, and report every 10 seconds while moving (FR-TEL-005, IR-006, Phase 3). The edge is a Go TCP server behind an NLB at `rbp.tidewater.app:7443`; it terminates TLS 1.2 or 1.3 itself so that it can bind the session to the device identity.

| Property | Value |
| --- | --- |
| Framing | 8-byte header: magic `0x52 0x42`, version `0x03`, message type, 4-byte big-endian payload length; payload; trailing CRC-32 |
| Message types | `HELLO`, `CHALLENGE`, `AUTH`, `DATA`, `ACK`, `PING`, `CLOSE` |
| Authentication | Server nonce in `CHALLENGE`; device returns HMAC-SHA256 of the nonce with its provisioned device secret in `AUTH` |
| Acknowledgement | Cumulative `ACK` carrying the highest contiguous sequence number; the device resends anything unacknowledged |
| Heartbeat | `PING` every 30 seconds; sessions idle for 90 seconds are closed |
| Limits | Maximum frame 64 KB; 20,000 concurrent sessions per pod; 4 to 8 pods; about 19,600 devices at full scale |
| Device buffer | 24 hours |

The edge sends `ACK` only after the Kafka producer confirms the frames in the range, which turns the protocol's own retransmission into the backpressure mechanism: a slow broker means late acknowledgements, and the device simply holds its buffer longer. A frame that fails its CRC is dropped without an acknowledgement so that the device resends it.

**Figure 10.5 — Ridgeback RBP v3 session**

```mermaid
sequenceDiagram
  autonumber
  participant D as RB-ELD Pro device
  participant E as RBP v3 edge
  participant M as MSK tw.telematics.raw.v1
  D->>E: TLS handshake
  D->>E: HELLO (device id, protocol 3)
  E-->>D: CHALLENGE (nonce)
  D->>E: AUTH (HMAC-SHA256 of nonce)
  E->>E: Resolve device to connection and tenant
  loop every 10 s while moving
    D->>E: DATA frames (sequence n to n+k, CRC-32)
    E->>E: Validate CRC and framing
    E->>M: Produce raw records (acks=all)
    M-->>E: Acknowledged
    E-->>D: ACK (cumulative sequence n+k)
  end
  D->>E: PING (every 30 s)
  E-->>D: PING
```

Figure 10.5 omits the dedup check for brevity; the edge records the highest acknowledged sequence number per device in Valkey and discards any frame at or below it, which handles the common case of a device resending frames whose `ACK` was lost.

#### 10.3.5 Northline OEM Connect (Webhook Push)

Northline Trucks embeds telematics in its own vehicles and forwards the data through Northline OEM Connect (FR-TEL-006, IR-007, Phase 3). Deliveries arrive as JSON webhooks at `https://ingest.tidewater.app/v1/northline/{connection_id}` on the same receiver as Brightwater: faults immediately, position every 5 minutes, odometer and engine hours daily, about 350 records per vehicle per day.

Three things differ from Brightwater. There is no separate device: the OEM identifies the vehicle by VIN, which becomes the `vendor_device_id`, and the normalizer creates the device binding automatically when exactly one asset in the tenant carries that VIN (FR-TEL-008). Authentication is an OAuth 2.0 bearer token issued to Northline plus an HMAC-SHA256 signature over the body, and the receiver additionally restricts the source to Northline's published address ranges. And a tenant enables the feed by granting consent on a Northline Trucks authorization page, after which the connection record stores the grant reference instead of a secret. The 40 messages per second that Northline contributes at full scale make it the smallest stream, but its fault deliveries are the fastest path to a work order because they are pushed at the instant the ECM sets the code.

### 10.4 telematics-ingest Service

`telematics-ingest` is a regional Go service (ADR-008) that runs once per region and is shared by all cells in that region. It is the only Platform component that accepts connections from the public internet on behalf of vendors, and it is deliberately free of domain logic: it knows connections, credentials and transports, and nothing about assets, faults or work orders.

| Property | Value |
| --- | --- |
| Squad | Signals |
| Placement | Regional, `us-east-2` at GA; `ca-central-1` regional instance at P3 (ADR-020) |
| Language | Go 1.23 |
| Deployments | `keelson-bridge`, `webhook-receiver`, `gannet-poller`, `rbp-edge` (P3), plus the EMQX 5 cluster |
| Datastores | S3 raw landing `tw-telematics-raw-{region}`; ElastiCache for Valkey (dedup keys, 24-hour TTL); `TelematicsConnection` records in an `ingest` schema of the Aurora PostgreSQL `control` cluster |
| Event published | `tw.telematics.raw.v1` |
| Internal calls | gRPC to `tenant-service` for connection metadata; no calls to cell services |

**Replicas and scaling.** Each deployment scales independently on its own signal, using Kubernetes HPA with custom metrics and Karpenter for nodes (section 17.3).

| Deployment | Pod size | Replicas (GA to full scale) | Scaling signal |
| --- | --- | --- | --- |
| keelson-bridge | 2 vCPU, 2 GiB | 4 to 16 | EMQX shared-subscription queue depth and bridge inflight saturation |
| webhook-receiver | 2 vCPU, 2 GiB | 3 to 12 | Request rate and p95 handler latency |
| gannet-poller (Temporal workers) | 1 vCPU, 1 GiB | 2 to 10 | Temporal task queue backlog |
| rbp-edge | 2 vCPU, 4 GiB | 4 to 8 | Open sessions (target 15,000 per pod) |

Each deployment spreads across three availability zones with a pod disruption budget that keeps at least two thirds of its replicas available during node drains, and each runs at a floor that tolerates the loss of one zone without breaching the 99.9% acceptance objective (NFR-AVL-004).

**Producer configuration.** All producers use `acks=all`, `enable.idempotence=true`, `compression.type=zstd`, `linger.ms=20`, `batch.size=256 KB` and `max.in.flight.requests.per.connection=5`. The topic has replication factor 3 and `min.insync.replicas=2`, so a producer acknowledgement means the record is on at least two brokers in different availability zones.

**Connection management.** A `TelematicsConnection` has a status (`pending`, `active`, `credentials_invalid`, `suspended`) and a `last_message_at` timestamp updated at most once per minute from the adapters. These two fields drive the connection health screen (FR-TEL-013), the stale-device alert (FR-TEL-014) and the usage metering that `billing-service` reads (FR-TEL-024). The service enforces plan limits on connections: Essentials with the telematics add-on allows one vendor connection, Professional up to three and Enterprise unlimited.

**Failure behavior.** The loss of Valkey degrades dedup but not acceptance: adapters fall back to accepting records and let downstream idempotency absorb the duplicates. The loss of S3 landing stops acceptance for webhook vendors (they retry) and stops landing for streaming transports (records are published but flagged `landing_ref = null` and written to a local spill file for the re-driver). The loss of MSK stops publication; webhook batches remain safe in S3 and the Keelson bridge stops acknowledging so EMQX queues; Ridgeback devices hold their buffers. None of these failures lose vendor data inside the vendor buffer windows, which is why the raw telematics RPO is 1 hour (NFR-DR-003) and not the 15 minutes of transactional data.

### 10.5 telematics-normalizer Service

`telematics-normalizer` is a regional Go service that turns vendor-specific raw records into canonical Signals, and extracts the two derived streams the cells care about most: meter observations and fault observations.

| Property | Value |
| --- | --- |
| Squad | Signals |
| Placement | Regional |
| Language | Go 1.23 |
| Consumes | `tw.telematics.raw.v1` (consumer group `telematics-normalizer`) |
| Datastores | ClickHouse `signals` (hot, 90 days); S3 Iceberg archive; Valkey for binding and last-meter caches |
| Publishes | `tw.telematics.signal.v1`, `tw.telematics.meter-observed.v1`, `tw.telematics.fault-observed.v1` |
| Replicas | Minimum 8, maximum 96 (one per raw partition), 2 vCPU and 3 GiB each |
| Throughput | About 1,500 msg/s per pod |

**Processing loop.** Each pod polls its assigned raw partitions in batches of up to 2,000 records and processes each batch in six steps. It decodes the payload using the vendor decoder selected by `vendor` and `content_type`. It converts units to the canonical set (section 10.6). It resolves the device binding (section 10.7). It writes the resulting Signals to ClickHouse in one insert with an insert deduplication token derived from the topic, partition and offset range, so a retry after a failure inserts the same block only once. It publishes the Signals to `tw.telematics.signal.v1` and the derived observations to the cell topics. And it commits its consumer offsets. If any step fails the whole batch is retried; because every output is idempotent the retry is safe.

**Vendor decoders.** A decoder is a pure Go function from raw bytes to a list of canonical Signals plus a list of decode errors, with no I/O. Decoders are table-tested against captured vendor payloads, including malformed and truncated ones, and each vendor has a version suffix (`keelson-kt@3`) recorded in the Signal so a later bug fix can be traced to the records it affects. A payload field the decoder does not recognize is kept in an `extras` map instead of being dropped, so a vendor adding a field never breaks the pipeline.

**Failure handling.** A record that cannot be decoded is not retried in place; it is published with its failure reason to `tw.telematics.dead-letter.v1` (section 10.14.4) and the batch proceeds. A ClickHouse outage is treated as transient: the pod retries with exponential backoff, the consumer lag grows, and the lag alerts of section 10.15 fire well before the 3-day Kafka retention is threatened. Because the raw topic is retained for 14 days through tiered storage, a normalizer defect found within two weeks can be fixed and the consumer group reset to reprocess the affected offsets.

**ClickHouse write path.** The normalizer inserts in batches of at least 50,000 rows or one second, whichever comes first, using native-protocol inserts to the ClickHouse Cloud service for the region through AWS PrivateLink. The `signals` table is partitioned by month, ordered by `(tenant_id, asset_id, observed_at)` and has a 90-day TTL (section 8.5, ADR-006). A companion `raw_messages` table, ordered by `(tenant_id, vendor_device_id, received_at)` with the same TTL, keeps the original payloads for the first 90 days so support engineers can query a vendor message without going to Athena.

### 10.6 Canonical Signal Schema

A Signal is the platform's one internal representation of a vendor reading. It is stored as a ClickHouse row and carried on Kafka as an Avro record registered in Apicurio Registry (ADR-005) under the subject `tw.telematics.signal.v1-value`. The schema is wide and sparse by design: one table serves all signal types, and columns that do not apply to a type are null.

| Field | Type | Applies to | Notes |
| --- | --- | --- | --- |
| `tenant_id` | string | all | First column of every key |
| `asset_id` | string, nullable | all | Null while the device is unbound |
| `device_id` | string | all | The `dev_` identifier when registered, otherwise the vendor device id |
| `vendor` | enum | all | `keelson`, `brightwater`, `gannet`, `ridgeback`, `northline` |
| `signal_type` | enum | all | `position`, `meter`, `engine`, `fault`, `ignition` |
| `observed_at` | timestamp-micros | all | Device or vendor event time in UTC |
| `received_at` | timestamp-micros | all | Time the adapter accepted the record |
| `lat`, `lon` | double | position | WGS 84 |
| `speed_mph` | float | position | Converted from km/h or knots where needed |
| `heading_deg` | smallint | position | 0 to 359 |
| `odometer_mi` | double | meter, engine | Miles |
| `engine_hours` | double | meter, engine | Hours |
| `coolant_temp_f` | float | engine | Fahrenheit |
| `oil_pressure_psi` | float | engine | PSI |
| `fuel_level_pct` | float | engine | 0 to 100 |
| `def_level_pct` | float | engine | Diesel exhaust fluid, 0 to 100 |
| `ignition_on` | boolean | ignition, engine | State change for `ignition` |
| `fault_protocol` | enum | fault | `j1939`, `obd2`, `oem` |
| `fault_spn`, `fault_fmi` | int | fault | J1939 only |
| `fault_dtc` | string | fault | OBD-II and OEM codes |
| `fault_active` | boolean | fault | Active versus cleared in the vehicle's own list |
| `vin` | string, nullable | engine, fault | When the device reports it; used by VIN matching |
| `source_message_id` | string, nullable | all | Vendor identifier used for late dedup |
| `decoder_version` | string | all | For example `keelson-kt@3` |
| `extras` | map of string | all | Unrecognized vendor fields |

A position Signal as it appears in the normalizer's debug output:

```json
{
  "tenant_id": "tnt_01JB7QK2M9",
  "asset_id": "ast_01JB7R4X1C",
  "device_id": "dev_01JB7R5A8F",
  "vendor": "keelson",
  "signal_type": "position",
  "observed_at": "2027-03-14T13:02:41.250000Z",
  "received_at": "2027-03-14T13:02:42.011000Z",
  "lat": 39.9612, "lon": -82.9988, "speed_mph": 54.0, "heading_deg": 271,
  "decoder_version": "keelson-kt@3"
}
```

**Unit conversions.** Decoders convert at the edge of the schema, never later, so every consumer sees the same units. The canonical set is miles, miles per hour, Fahrenheit, PSI, hours and percent.

| Vendor quantity | Canonical conversion |
| --- | --- |
| Kilometers, meters | Multiply by 0.621371 (km) or 0.000621371 (m) to get miles |
| Km/h, knots | Multiply by 0.621371 or 1.150779 to get mph |
| Celsius | `F = C × 9/5 + 32` |
| kPa, bar | Multiply by 0.145038 or 14.5038 to get PSI |
| Seconds, minutes of engine time | Divide by 3,600 or 60 to get hours |
| J1939 raw SPN values | Apply the SPN's resolution and offset from the catalog, then convert units |

Tenants configured for kilometers see converted values in the UI (NFR-I18N-003); the stored value is always miles. Meter values are never rounded in storage, and display rounding is a presentation concern.

### 10.7 Device-to-Asset Binding and Cell Routing

A vendor knows a device; a tenant knows an asset. The binding between them is a `DeviceBinding` owned by `asset-service` in the cell, with a `valid_from` and `valid_to` so that a device moved from one truck to another keeps correct history (FR-AST-010). The normalizer needs that binding on every record, from a regional service, without calling into cells on the hot path.

**Binding lookup.** The normalizer resolves `(vendor, vendor_device_id)` to `(tenant_id, asset_id, cell_id)` through three layers. First, an in-process LRU cache of 2 million entries with a 5-minute expiry answers more than 99% of lookups. Second, a regional Valkey hash `binding:{vendor}:{vendor_device_id}` answers a miss. Third, a gRPC call to `AssetService.ResolveDeviceBinding` in the owning cell answers a Valkey miss and repopulates both caches. The Valkey layer is fed by a binding projector that subscribes to `tw.asset.device-bound.v1` in every cell and applies each binding change within seconds; a nightly reconciliation compares Valkey against asset-service and repairs drift.

**Unbound and unmatched devices.** The adapters always know the tenant, because it comes from the connection, but not always the asset. When a device is unbound, the normalizer still writes its Signals to ClickHouse with a null `asset_id`, publishes them to the owning cell with a null asset, and `asset-service` shows the device in the unmatched device queue (FR-TEL-009). If the device reports a VIN and exactly one asset in the tenant has that VIN, `asset-service` creates the binding itself (FR-TEL-008). When a binding is created, a backfill job reattributes the unbound Signals inside the binding's validity range to the asset, within the 90-day hot window. Records from a device whose connection cannot be resolved at all are rejected at the adapter and counted, never published.

**Cell routing.** The tenant-to-cell mapping lives in the DynamoDB global table `tenant-routing`, the same table that Kong uses for request routing (section 6.2). The normalizer keeps a local copy refreshed by DynamoDB Streams, so a routing lookup costs a map access. Routing changes when a tenant moves between cells (FR-TEN-012); the normalizer then reads a new `cell_id` within about 5 seconds and the previous cell's topic stops receiving that tenant's records after at most one batch.

**Why observations bypass the cell router.** Meter and fault observations are low-volume (about 23 and less than 1 message per second at full scale) and latency-sensitive, so the normalizer produces them directly into the owning cell's MSK cluster over the regional-to-cell network path, using an idempotent producer per cell. The full Signal stream is high-volume and not latency-critical, so it goes through the regional topic and a separate cell router deployment of the normalizer binary, which consumes `tw.telematics.signal.v1` in consumer group `signal-cell-router` and writes to `tw.telematics.signal.cell.v1` in each cell. This keeps a slow or failing cell from stalling the main normalization loop: a cell outage backs up only the router's lag for that cell and the observation producer's retry queue, never the ClickHouse write path. It also means that only the owning cell's brokers ever hold a tenant's observations, which supports the cell isolation property in ADR-001 (section 6.1).

### 10.8 Kafka Topic Topology

Telematics uses two kinds of Amazon MSK cluster (ADR-003). The regional telematics cluster has 6 brokers of type `kafka.m7g.2xlarge` spread over three availability zones and carries the high-volume topics. Each cell's own MSK cluster (3 brokers, `kafka.m7g.xlarge`) carries the domain topics and the low-volume telematics topics that cell services consume. Both use Apache Kafka 3.7, tiered storage, replication factor 3 and `min.insync.replicas=2`. Topic names follow `tw.<context>.<event>.v<major>`; telematics topics are keyed by `asset_id`, or by `vendor_device_id` before binding.

| Topic | Cluster | Partitions | Key | Local retention | Producers | Consumer groups |
| --- | --- | --- | --- | --- | --- | --- |
| `tw.telematics.raw.v1` | Regional | 96 | `vendor_device_id` | 3 days local, 14 days with tiered storage | telematics-ingest adapters | `telematics-normalizer`, `raw-iceberg-compactor` |
| `tw.telematics.signal.v1` | Regional | 96 | `asset_id` (`vendor_device_id` if unbound) | 3 days | telematics-normalizer | `signal-cell-router` |
| `tw.telematics.signal.cell.v1` | Each cell | 48 | `asset_id` | 3 days | cell router | `asset-signal-projector` |
| `tw.telematics.meter-observed.v1` | Each cell | 24 | `asset_id` | 3 days | telematics-normalizer | `asset-meter-recorder` |
| `tw.telematics.fault-observed.v1` | Each cell | 24 | `asset_id` | 3 days | telematics-normalizer | `fault-service-intake` |
| `tw.telematics.dead-letter.v1` | Regional | 12 | original key | 14 days | adapters, normalizer, cell consumers | operator tooling only |

Domain topics in each cell (for example `tw.asset.meter-recorded.v1`, `tw.fault.opened.v1`, `tw.workorder.created.v1`) have 24 partitions, are keyed by `tenant_id` and are retained for 7 days. MirrorMaker 2 replicates `tw.telematics.raw.v1`, the dead-letter topic and every cell's domain topics to the us-west-2 warm standby (ADR-017); the signal topics are not mirrored because the normalizer regenerates them from the mirrored raw topic after a failover, and ClickHouse Cloud replicates its own storage.

**Figure 10.6 — Telematics Kafka topology and consumer groups**

```mermaid
flowchart TB
  subgraph reg["Regional MSK cluster (6 brokers, kafka.m7g.2xlarge)"]
    RAW["tw.telematics.raw.v1<br/>96 partitions<br/>3 d local, 14 d tiered"]
    SIG["tw.telematics.signal.v1<br/>96 partitions<br/>3 d"]
    DLQ["tw.telematics.dead-letter.v1<br/>12 partitions<br/>14 d"]
  end
  subgraph cell["Cell MSK cluster (3 brokers, per cell)"]
    SCT["tw.telematics.signal.cell.v1<br/>48 partitions"]
    MOT["tw.telematics.meter-observed.v1<br/>24 partitions"]
    FOT["tw.telematics.fault-observed.v1<br/>24 partitions"]
  end
  ING["telematics-ingest adapters"]
  NRM["Group: telematics-normalizer<br/>8 to 96 pods"]
  ICE["Group: raw-iceberg-compactor"]
  CRT["Group: signal-cell-router"]
  ASP["Group: asset-signal-projector"]
  AMR["Group: asset-meter-recorder"]
  FSI["Group: fault-service-intake"]
  MM2["MirrorMaker 2 to us-west-2"]
  ING --> RAW
  RAW --> NRM
  RAW --> ICE
  RAW -.-> MM2
  NRM --> SIG
  NRM --> MOT
  NRM --> FOT
  NRM -->|"decode failures"| DLQ
  SIG --> CRT --> SCT
  SCT --> ASP
  MOT --> AMR
  FOT --> FSI
```

Figure 10.6 lists every consumer group on the telematics path. The solid arrows from the normalizer to the cell topics cross the regional-to-cell boundary; those producers are idempotent and per-cell, so a failure in one cell's cluster surfaces as a retry queue for that cell alone. Each group's lag budget is set in section 10.14.3. The partition counts are chosen from the capacity model of section 10.2: 96 partitions for the two regional high-volume topics, 48 for the cell fan-out topic, whose per-cell load is at most a fifth of the regional total, and 24 for the observation topics, which carry only derived events.

### 10.9 Ordering, Deduplication and Late Data

**Ordering.** Kafka guarantees order only within a partition. The raw topic is keyed by `vendor_device_id`, so every record from one device is processed by one normalizer pod in the order it was accepted; the signal topic is keyed by `asset_id`, so every Signal for one asset reaches the cell router and then the cell consumers in order. There is no ordering guarantee across assets, and no consumer needs one. Arrival order is not event order, however: vendors batch, devices flush buffers and polls return pages out of order. Every consumer therefore orders by `observed_at`, never by arrival, and every table that stores Signals is ordered by `observed_at` (FR-TEL-016).

**Deduplication.** Duplicates come from at-least-once delivery at three layers: vendors re-send, the platform retries, and consumers reprocess after a rebalance. The pipeline handles each layer explicitly.

| Layer | Mechanism | Window |
| --- | --- | --- |
| Vendor batch re-send | Batch identifier in Valkey (`SET NX`, Brightwater and Northline) | 24 hours |
| Vendor record re-send | Record key in Valkey: first 16 bytes of SHA-256 over vendor, device, signal type, `observed_at` and `source_message_id` or payload hash | 24 hours |
| Platform retry on publish | Idempotent Kafka producers (`enable.idempotence=true`) | Producer session |
| Consumer reprocessing | ClickHouse insert deduplication token derived from topic, partition and offset range | Insert block |
| Domain effect | Idempotency keys on gRPC calls (for example `flt_` identifier as the work order creation key) | Permanent for the entity |

Valkey dedup keys expire after 24 hours, which keeps the key set near 428 million entries at full scale (about 27 GB across a six-shard cluster with one replica per shard). Duplicates that arrive more than 24 hours after the original are rare, because they require a vendor to resend data it has already had acknowledged; they are tolerated rather than prevented. Reads of Signals select by `(asset_id, signal_type, observed_at)`, rollups aggregate on `source_message_id` when one exists, and the nightly data quality job (section 8.11) reports the late-duplicate rate so the trend is visible.

**Late and out-of-order data.** The pipeline accepts any record regardless of age (FR-TEL-016). Keelson devices flush up to 72 hours of buffered data, Brightwater and Gannet replay windows reach back days, and Ridgeback and Northline buffer for 24 hours. Four rules govern what happens to old data.

1. Late Signals are inserted into ClickHouse with their true `observed_at`; the month partitioning makes this routine, and the 90-day TTL is evaluated on `observed_at`, so a record older than 90 days at insert time is written directly to the archive path and never to the hot table.
2. Late meter observations never move a meter backwards. The normalizer keeps the newest emitted `observed_at` per meter in Valkey (`meter:last:{asset_id}:{meter}`) and does not emit observations older than it; `asset-service` additionally applies the outlier rules of FR-AST-008 (odometer must not decrease and must not imply more than 1,000 miles per day; engine hours must not imply more than 24 per day).
3. Late fault observations adjust `first_seen_at`, `last_seen_at` and `occurrence_count` of the matching fault event but never reopen a cleared event by themselves (section 10.11).
4. A fault whose `observed_at` is more than 24 hours old at the time it is processed does not trigger automatic work order creation or critical notifications; it appears in the fault inbox flagged as historical, so a device that flushes a three-day buffer cannot flood a shop with stale work orders.

### 10.10 Backpressure and Replay

**Backpressure.** Each transport has a natural way to slow a sender without losing data, and the adapters use it before they ever shed load.

| Transport | Backpressure mechanism | Effect on the sender |
| --- | --- | --- |
| MQTT (Keelson) | Bridge stops acknowledging when its inflight window of 2,000 fills; EMQX queues up to 100,000 per session | Devices stay connected; the queue absorbs minutes of delay |
| Webhook (Brightwater, Northline) | S3 landing makes the 202 independent of Kafka; 429 only if landing is unavailable | Vendor retries for up to 6 hours |
| Poll (Gannet) | The poller simply polls less often; the cursor holds position | None; Gannet retains 7 days |
| TCP (Ridgeback) | `ACK` withheld until Kafka confirms | Device holds up to 24 hours |

Inside the platform, Kafka itself is the buffer. The raw topic keeps 3 days locally and 14 days with tiered storage, so a normalizer outage of up to two weeks can be recovered by reprocessing without any vendor involvement. The cell topics keep 3 days, so a cell outage shorter than that loses nothing.

**Replay after a vendor outage.** The hard case is the one the design capacity of 50,000 messages per second for 15 minutes exists for (QAS-02, FR-TEL-017). When a vendor recovers from an outage, every device it serves flushes its buffer at once, and a Brightwater replay or a Gannet catch-up delivers hours of data in minutes. The response has four parts.

1. **Autoscale ahead of the lag.** The ingest deployments scale on request rate and queue depth, and the normalizer scales on consumer lag per partition. Karpenter adds Graviton nodes within about 90 seconds, and a pool of low-priority placeholder pods keeps spare node capacity warm so the first scale-out steps do not wait for a node to boot.
2. **Protect the live path.** The normalizer fetches from every assigned partition proportionally, so a replay cannot starve live records of the same partition, and the live path's p95 of 60 seconds is monitored throughout the replay.
3. **Protect downstream stores.** ClickHouse inserts stay in large batches, which is cheaper at high volume than at low. The meter and fault observation producers are rate-limited per tenant at 200 messages per second, so one tenant's replay cannot saturate `asset-service`; the excess waits in the raw topic.
4. **Recover lag within a bounded time.** At the 50,000 per second burst the normalizer needs 34 pods; the ceiling is 96. After the burst, the surplus capacity of up to 144,000 messages per second drains the backlog, and the objective is consumer lag back under 60 seconds within 30 minutes of the burst ending.

**Figure 10.9 — Backlog replay at 50,000 messages per second**

```mermaid
sequenceDiagram
  autonumber
  participant V as Vendors (replay)
  participant I as telematics-ingest
  participant KP as Karpenter and HPA
  participant R as MSK raw topic
  participant N as telematics-normalizer
  participant O as Observability
  V->>I: Replay burst begins (up to 50,000 msg/s)
  I->>R: Produce at burst rate
  O->>O: Ingest request rate and consumer lag rise
  O->>KP: Scale ingest on rate and normalizer on lag
  KP->>KP: Provision Graviton nodes (about 90 s)
  KP->>I: Add receiver and bridge pods
  KP->>N: Scale normalizer from 8 toward 34 pods
  N->>R: Fetch batches of up to 2,000 per partition
  Note over N,R: Lag peaks during scale-out (target under 60 s after catch-up)
  V->>I: Burst ends after 15 minutes (45 million messages)
  N->>R: Drain remaining backlog at up to 144,000 msg/s
  O->>O: Lag below 60 s within 30 minutes
  KP->>N: Scale in after 15 minutes of low lag
```

Figure 10.9 shows that scaling is driven by two independent signals, so the ingest tier and the normalizer tier each react to the pressure on their own side of the raw topic. The scale-in step waits 15 minutes below the lag threshold so that a vendor's second wave does not catch the platform half scaled down. Keelson's 72-hour buffers drain at each device's own uplink speed, which spreads a regional outage's replay over many minutes rather than one instant.

### 10.11 fault-service and the Fault Pipeline

`fault-service` is the cell service, owned by the Signals squad, that turns fault observations into fault events and, for critical faults, into work orders (section 9.10 covers the work order side). It is a Kotlin Spring Boot service (ADR-008) because its logic is rules and state rather than throughput; the volume is under one observation per second per cell.

**Catalog and rules.** The global fault code catalog (`fcd_`, FR-FLT-001) holds J1939 codes by SPN and FMI, OBD-II codes by DTC and OEM-specific codes, each with a description, a VMRS system code, repair hints (FR-FLT-014) and a default severity of `info`, `warning` or `critical`. Tenants add `FaultRule` records (`frl_`, FR-FLT-003) that match a code or an asset class and override the severity, switch automatic work order creation on or off, set the work order priority and name the roles to notify. Severity resolution is strictly ordered: an asset-class rule beats a tenant-wide rule, which beats the catalog default. The catalog is versioned (DR-020) and a fault event records the catalog version that classified it.

**Deduplication into events.** A fault observation joins the single non-terminal event for the same `(tenant_id, asset_id, fault_code_id)` if one exists; otherwise it opens a new event (FR-FLT-002). The 24-hour deduplication window governs notification and recurrence behavior: an observation within 24 hours of `last_seen_at` increments `occurrence_count` silently, while an observation more than 24 hours after `last_seen_at` on an event that is still open counts as a recurrence, increments the count, flags the event for recurring fault analysis (FR-FLT-011) and re-notifies. The reduction from about 0.4 fault records to about 0.06 fault events per vehicle per day, roughly 6.7 to 1, is the combined result of this folding.

**Lifecycle.** A fault event moves through open, acknowledged, in repair, cleared and dismissed (the `FaultEvent` entity). A technician or supervisor acknowledges, dismisses (with a reason) or snoozes an event from the fault inbox (FR-FLT-004, FR-FLT-005). Linking the event to a work order that is started moves it to in repair (FR-FLT-007). The clear rule is the 72-hour engine-on rule: when the vehicle's own active-fault list stops reporting the code, or when 72 hours of wall-clock time pass with the asset reporting engine-on at least once per day and no new observation, the event is cleared (FR-FLT-008). Clearing never closes the linked work order; repair and diagnosis stay a human decision.

**Figure 10.7 — Fault event lifecycle**

```mermaid
stateDiagram-v2
  [*] --> Open: First observation, no event for this asset and code
  Open --> Open: Repeat observation (fold into event, 24 h window)
  Open --> Acknowledged: User acknowledges
  Open --> InRepair: Work order linked and started
  Acknowledged --> InRepair: Work order linked and started
  Open --> Dismissed: User dismisses with reason
  Acknowledged --> Dismissed: User dismisses with reason
  Open --> Cleared: Vehicle stops reporting (72-hour engine-on rule)
  Acknowledged --> Cleared: Vehicle stops reporting (72-hour engine-on rule)
  InRepair --> Cleared: Vehicle stops reporting after repair
  Cleared --> [*]: Recurrence opens a new event
  Dismissed --> [*]: Recurrence after 24 h opens a new event
  InRepair --> InRepair: Repeat observation (occurrence count)
```

Figure 10.7 shows that cleared and dismissed are terminal for an event: a fault that returns opens a new event, which is how the history keeps a clean count of separate failures (FR-FLT-009) and how recurring fault detection works. Only open, acknowledged and in-repair events accept further observations. A snoozed event stays in its current state with a suppression timestamp, so snooze does not appear as a state of its own.

**Critical fault to work order.** When an observation resolves to `critical` and the matching rule has `auto_create_wo` set (FR-FLT-006), the service executes the following in one request path: open or update the event; call `WorkOrderService.CreateWorkOrder` over gRPC with `source_ref = fault`, the rule's priority and the event identifier as idempotency key; attach the event to an existing open work order for the same asset when the tenant's rule asks for attachment instead of creation (FR-WO-015, FR-FLT-007); and publish `tw.fault.opened.v1` through the transactional outbox (ADR-004) for notification-service, which notifies the roles on the rule (FR-FLT-010). Aftertreatment derate faults additionally publish `tw.fault.escalated.v1` and notify the Fleet Manager role (FR-FLT-015). The time from fault to action is recorded on the event for SM-05 (FR-FLT-013).

The budget for the whole path is p95 ≤ 90 seconds from the moment the platform accepts the vendor record to the committed work order (NFR-PERF-007, QAS-03). The budget is allocated per hop, with a reserve:

| Hop | Budget (p95) | Notes |
| --- | --- | --- |
| Adapter accept, dedup, S3 landing, Kafka produce | 2 s | Webhook, MQTT and TCP paths; Gannet's poll delay is outside the clock |
| Raw topic to normalizer fetch | 3 s | `fetch.max.wait.ms=200`, small batches at low load |
| Decode, binding lookup, observation produce | 5 s | Cache hit above 99% |
| Fault-observed topic to fault-service poll | 5 s | Dedicated consumer group |
| Rule evaluation and event write | 10 s | Aurora write plus catalog cache |
| `CreateWorkOrder` gRPC call and commit | 20 s | Includes number sequence and cost snapshot |
| Outbox to Debezium to notification-service | 15 s | Not on the work order critical path; shown for the notification clock |
| **Sum of allocated hops** | **60 s** | |
| **Reserve for retries, GC pauses and rebalances** | **30 s** | |
| **Budget** | **90 s** | |

**Figure 10.8 — Critical fault to work order within 90 seconds**

```mermaid
sequenceDiagram
  autonumber
  participant V as Vendor adapter
  participant R as MSK raw topic
  participant N as telematics-normalizer
  participant F as fault-observed topic (cell)
  participant S as fault-service
  participant W as workorder-service
  participant X as Outbox and Debezium
  participant T as notification-service
  Note over V: t = 0 s, record accepted
  V->>R: Produce raw record (budget 2 s)
  R->>N: Fetch batch (budget 3 s, cumulative 5 s)
  N->>N: Decode and resolve binding (budget 5 s, cumulative 10 s)
  N->>F: Produce fault observation to owning cell
  F->>S: Poll observation (budget 5 s, cumulative 15 s)
  S->>S: Dedup, resolve severity, evaluate rule (budget 10 s, cumulative 25 s)
  S->>W: CreateWorkOrder (idempotency key = flt id)
  W-->>S: Work order WO-000123 committed (budget 20 s, cumulative 45 s)
  S->>X: Write tw.fault.opened.v1 to outbox
  X->>T: Event via MSK (budget 15 s, cumulative 60 s)
  T->>T: Notify roles on the rule
  Note over V,T: Allocated 60 s, reserve 30 s, p95 budget 90 s
```

Figure 10.8 puts the budget on the sequence it governs. The work order commits at about 45 seconds in the allocated plan, which leaves 45 seconds of the 90 for the retries and rebalances in the reserve; the notification at 60 seconds is a separate clock with its own target of p95 ≤ 30 seconds from the triggering event (NFR-PERF-011). The measurement is end to end: a synthetic Keelson device in each region publishes a critical test fault every five minutes against a canary tenant, and the elapsed time to the work order is the SLI in section 10.15.

### 10.12 Meter Extraction and PM Hand-off

Preventive maintenance depends on meters, and telematics is the dominant meter source: FR-TEL-010 requires odometer and engine-hour readings derived from telematics to be recorded automatically (goal G-03). The normalizer extracts meters in two situations. When a Signal carries `odometer_mi` or `engine_hours` the normalizer applies the sampling rule (at most one observation per meter per asset every 30 minutes, only if the value advanced by at least 1 mile or 0.1 engine hours, and always at ignition-off), and publishes a `MeterObserved` record with the meter type, value, unit, `observed_at` and `source = telematics` to `tw.telematics.meter-observed.v1` in the owning cell. For vendors that report meters only daily (Northline), each daily report is published unconditionally.

`asset-service` consumes the observation in group `asset-meter-recorder`, applies the validation rules of FR-AST-008 and records a `MeterReading` (`mtr_`), accepted or rejected with a reason. An accepted reading emits `tw.asset.meter-recorded.v1` through the outbox. `pm-service` consumes that event and recalculates the due points of every PM schedule that uses the meter (FR-PM-005, section 9.11). The end-to-end target from a new reading to recalculated PM due state is 5 minutes (NFR-PERF-008); the telematics share of it is the sampling interval, which does not count, because the clock starts when `asset-service` records the reading. When the recalculation crosses a threshold, `pm-service` publishes `tw.pm.due-soon.v1` or `tw.pm.due.v1`, and work order generation follows (FR-PM-007, FR-WO-013).

Fuel transactions are a second meter source handled by `integration-hub` (section 12.4), and manual and DVIR readings are a third; `asset-service` reconciles all sources into the consolidated meter history (FR-AST-009). When two sources disagree, the validation rules reject the one that violates monotonicity, and the rejected reading is retained with its reason for audit.

### 10.13 Hot, Cold and Archive Storage of Telemetry

Telemetry is stored in three tiers with different cost and latency, and a record moves through them on a schedule driven by NFR-RET-004 and NFR-RET-005 (FR-TEL-021).

| Tier | Store | Content | Retention | Access |
| --- | --- | --- | --- | --- |
| Stream | MSK `tw.telematics.raw.v1` | Raw records | 3 days local, 14 days tiered | Consumers, replay |
| Hot | ClickHouse Cloud `signals` and `raw_messages` | Normalized Signals and original payloads | 90 days | Operational queries, maps, trends, milliseconds to seconds |
| Cold archive | S3 with Apache Iceberg (Parquet, zstd) | Raw records and Signals | 25 months after receipt, then deleted | Athena, minutes |
| Rollup | ClickHouse `signal_rollup_hourly` | Hourly aggregates per asset and signal type | 7 years | Analytics, reports |
| Fault history | ClickHouse `fault_history` | Fault events and occurrences | 7 years | `fault-service`, analytics |

**Hot.** The ClickHouse `signals` table is partitioned by month, ordered by `(tenant_id, asset_id, observed_at)` and carries a 90-day TTL (ADR-006). Every query from the Platform filters on `tenant_id` first, enforced by a row policy bound to the connection user of each service, which is the data-tier layer of tenant isolation for telemetry (section 15.3). An AggregatingMergeTree materialized view maintains the hourly rollups at insert time, so a rollup is available within seconds and survives the TTL of the underlying rows.

**Cold.** Raw records are landed to S3 by the adapters and then compacted by the `raw-iceberg-compactor` consumer group into Iceberg tables in the `tw-telematics-raw-{region}` bucket: Parquet files of about 256 MB, partitioned by `day(received_at)`, `vendor` and a hash bucket of `tenant_id` (16 buckets). Compaction runs hourly. Signals leave ClickHouse through the same Iceberg path when the 90-day TTL moves them to S3 export, so an expired hot row remains queryable from the archive. Athena queries the Iceberg tables for support investigations, tenant exports (FR-TEL-022) and audit questions; Iceberg partition pruning on day and tenant bucket keeps a one-asset, one-week query to a few hundred megabytes scanned.

**Delete at 25 months.** The archive is deleted 25 months after receipt, not earlier and not later (ADR-007, NFR-RET-004). A daily job expires Iceberg snapshots and drops day partitions older than 25 months, and an S3 lifecycle rule on the Iceberg data prefix removes objects 770 days after creation as a backstop for anything the job missed. The job writes a deletion manifest that the data quality checks of section 8.11 verify. Tenant offboarding is separate: after the 90-day export window the tenant's rows are deleted from every tier within 30 days (NFR-RET-008, section 8.10), using Iceberg row-level deletes by `tenant_id` and ClickHouse lightweight deletes.

### 10.14 Event Streaming Platform Standards

The rest of the Platform publishes domain events on the same MSK technology and under the same standards as telematics. This section is the normative reference for all squads; the event catalog is in Appendix B.

#### 10.14.1 Envelope and Headers

Every event is a CloudEvents 1.0 message in binary content mode: attributes travel as Kafka headers with the `ce_` prefix and the Avro payload is the record value. Producers never publish an event without every required header; the shared Kotlin and Go producer libraries add them and a broker-side interceptor rejects messages without them in non-production environments.

| Header | Required | Value |
| --- | --- | --- |
| `ce_specversion` | yes | `1.0` |
| `ce_id` | yes | ULID, unique per event |
| `ce_source` | yes | `tw://{service}/{cell-or-region}` |
| `ce_type` | yes | `app.tidewater.{context}.{event}.v{major}` |
| `ce_time` | yes | RFC 3339 UTC time the fact occurred |
| `ce_subject` | no | Entity identifier, for example `wo_01JB7Q…` |
| `ce_datacontenttype` | yes | `application/avro` |
| `ce_dataschema` | yes | Apicurio global identifier of the writer schema |
| `ce_tenantid` | yes | Tenant identifier (extension attribute) |
| `ce_cellid` | yes | Cell code such as `use2-c01`, or `control` (extension attribute) |
| `ce_traceparent` | yes | W3C trace context (extension attribute) |

Domain topics are keyed by `tenant_id` and telematics topics by `asset_id` or `vendor_device_id`. Services publish domain events only through a transactional outbox table written in the same database transaction as the state change, and Debezium running on MSK Connect reads the outbox and publishes (ADR-004). Dual writes from application code are forbidden.

#### 10.14.2 Schema Evolution

Payloads are Avro, registered in Apicurio Registry 2.6 under the subject `{topic}-value` (ADR-005). The registry rule for every subject is `BACKWARD` compatibility, and CI enforces it: a build that changes an `.avsc` file in a way the registry rejects fails, which is the check behind QAS-13 and NFR-MAINT-002.

- **Allowed:** adding a field with a default; removing a field that has a default; adding an enum symbol at the end only with a default symbol declared on the reader.
- **Not allowed within a major version:** renaming or retyping a field, removing a field without a default, changing a key schema.
- **Rollout order:** because backward compatibility means a new reader can read old data, consumers are upgraded before producers.
- **Breaking change:** publish a new major topic (`.v2`), dual-publish for at least 90 days, migrate consumers, then retire `.v1`.
- **Vendor payloads:** vendor additions are absorbed by the `extras` map and need no schema change; they are promoted to typed fields only when a consumer needs them.

#### 10.14.3 Consumer Groups and Lag Budgets

Every consumer group is named after its service and purpose, commits offsets only after its effects are durable, and has a lag budget measured as the age of the oldest unprocessed record at the 95th percentile. Static group membership (`group.instance.id`) and cooperative rebalancing keep rolling deployments from stalling consumption.

| Consumer group | Topic | Lag budget (p95) | Page threshold |
| --- | --- | --- | --- |
| `telematics-normalizer` | `tw.telematics.raw.v1` | 15 s | 60 s for 5 minutes |
| `signal-cell-router` | `tw.telematics.signal.v1` | 15 s | 60 s for 5 minutes |
| `fault-service-intake` | `tw.telematics.fault-observed.v1` | 5 s | 30 s for 2 minutes |
| `asset-meter-recorder` | `tw.telematics.meter-observed.v1` | 60 s | 5 minutes for 10 minutes |
| `asset-signal-projector` | `tw.telematics.signal.cell.v1` | 60 s | 5 minutes for 10 minutes |
| `raw-iceberg-compactor` | `tw.telematics.raw.v1` | 2 hours | 6 hours |
| `audit-service` | all domain topics | 5 minutes | 30 minutes |
| `notification-service` | `tw.fault.opened.v1`, `tw.pm.*` and others | 10 s | 60 s for 5 minutes |

The budgets add up to the user-visible objectives: the sum of the normalizer, the router and the cell-consumer budgets is within the 60 second signal-visibility target, and the fault intake budget is the largest single term in the 90 second fault path. After a replay or an outage, QAS-02 requires lag to return under 60 seconds within 30 minutes.

#### 10.14.4 Dead-Letter Handling

Two kinds of failure are separated. A transient failure (a timeout, a database failover, a rate limit) is retried in place with exponential backoff starting at 100 ms, doubling to a maximum of 30 seconds, for up to 5 attempts, during which the partition is paused so ordering is preserved. A poison record (a failed Avro decode, a schema violation, a decoder error, a record that fails the same handler five times) is published to a dead-letter topic and the consumer moves on.

Telematics failures go to `tw.telematics.dead-letter.v1` (12 partitions, 14-day retention); domain consumers use `tw.dlq.{consumer-group}.v1` in their own cell. A dead-letter record carries the original key, value and headers as bytes, the stage that failed, the error class and message, the attempt count, the first-failure time and the consumer group. Records are never modified, so a replay is an exact re-send.

Alerts fire when dead-lettered records exceed 0.1% of a topic's traffic over 5 minutes or any dead letter occurs on the fault or audit paths. An operator tool, `twctl dlq replay --topic … --since … --filter …`, re-publishes selected records to the original topic after a fix; dead-letter volume per vendor, decoder version and error class is on the pipeline dashboard so a vendor-side format change shows up as a spike for one `decoder_version` within minutes. Raw bytes are always still in S3 landing, so a record dead-lettered for a bug is never lost and can be reprocessed from the landing object even after the Kafka retention has passed.

### 10.15 Pipeline Observability and SLOs

The pipeline exports OpenTelemetry metrics and traces from every stage to the Grafana stack described in section 19; a `traceparent` header carried in the Kafka envelope lets a trace span the vendor delivery, the normalizer batch and the cell consumer. The Signals squad owns the dashboards, alerts and runbooks, and every paging alert has a runbook (NFR-MAINT-004).

**Service level indicators.** Freshness is measured at three points by comparing timestamps stamped on the record: adapter accept time (`received_at`), ClickHouse insert time and cell consumer time. A synthetic Keelson device per region and a synthetic Brightwater feed against a canary tenant exercise the whole path every 30 seconds and every minute respectively.

| SLO | Objective | SLI | Window | Source |
| --- | --- | --- | --- | --- |
| Vendor acceptance | 99.9% of vendor deliveries accepted | Accepted deliveries divided by delivery attempts (MQTT connections held, webhook 2xx, TCP sessions healthy) | 30 days | NFR-AVL-004 |
| Signal freshness, push vendors | p95 ≤ 60 s | `signal visible − received_at` | 30 days | NFR-PERF-006, QAS-01 |
| Signal freshness, Gannet | p95 ≤ 180 s | `signal visible − vendor observed_at` | 30 days | NFR-PERF-006 |
| Critical fault to work order | p95 ≤ 90 s | `work order committed − received_at` for canary and real critical faults | 30 days | NFR-PERF-007, QAS-03 |
| PM recalculation | ≤ 5 minutes | `due recalculated − meter-recorded` | 30 days | NFR-PERF-008 |
| Backlog recovery | Lag under 60 s within 30 minutes of burst end | Lag per consumer group | Per event | QAS-02 |
| Raw data loss | 0 records inside vendor buffer windows | Gap detection by sequence | Per event | NFR-DR-003 |

**Alerting.** SLO alerts use multi-window burn rates: a page when the error budget burns at 14.4 times over both 1 hour and 5 minutes, and a ticket at 6 times over 6 hours and 30 minutes. Cause-based pages exist only where an SLO alert would be too slow: a consumer lag threshold, an EMQX node down, a Valkey memory above 85%, a ClickHouse insert error rate above 1% and a dead-letter rate above the 0.1% threshold.

**Per-tenant views.** Tenant administrators see connection health per vendor, last message time, messages in the last 24 hours, rejected and unmatched device counts and an estimate of data freshness (FR-TEL-013, FR-TEL-014, NFR-OBS-004). A device is flagged stale when it has produced nothing for three expected intervals, with a floor of 15 minutes; the alert goes to the Fleet Manager role. Operators see the same data across all tenants, grouped by vendor and cell, so that a vendor-side outage is recognized as one event instead of 200 tenant tickets, and the status page at `status.tidewater.app` is updated within 15 minutes of a confirmed vendor-side impairment (NFR-AVL-006).


## 11. API Design

The Platform exposes five kinds of interface to the outside world and one kind to itself. This section defines each of them: the public REST API that customers and partners build against, the webhooks that push events to customer systems, the GraphQL backend-for-frontend that serves the Tidewater web app, the internal gRPC contracts between services, the SCIM 2.0 endpoint for identity provisioning, and the vendor portal API. Section 12 then covers the connectors that integration-hub runs against third-party systems. The choice of style per audience is recorded in ADR-013; the event contracts that sit underneath all of them are described in section 10.14 and Appendix B.

### 11.1 API Styles and Where Each Is Used

ADR-013 settles the rule: **GraphQL for the web app, REST for anything a customer can call, gRPC between services.** Each style is used where its strengths match the consumer, and no style is exposed to a consumer it was not designed for. The public API is deliberately not GraphQL, because a public GraphQL schema forces the Platform to defend against arbitrary query shapes from callers it cannot coordinate with, and because per-request rate limiting by plan (section 11.2.7) is simple for REST and awkward for GraphQL. The web app is deliberately not REST, because its screens aggregate five to fifteen resources each, and the BFF turns that fan-out into one round trip.

| Surface | Style | Consumer | Host and path | Terminates at | Contract artifact | Phase |
| --- | --- | --- | --- | --- | --- | --- |
| Public API | REST, JSON, OpenAPI 3.1 | Customer integrations, partners, sandbox tests | `api.tidewater.app/v1` | Cell services via Kong | `openapi/public-v1.yaml` | P2 |
| Web BFF | GraphQL over HTTPS and WebSocket | Tidewater web app | `{tenant-slug}.tidewater.app/graphql` | web-bff in the tenant's cell | `schema.graphql`, persisted query manifest | P0 |
| Mobile sync | REST, JSON, WatermelonDB sync protocol | React Native app | `api.tidewater.app/sync/v1` | mobile-sync-service in the cell | `openapi/sync-v1.yaml` | P0 |
| Vendor portal API | REST, JSON | Vendor portal at `vendors.tidewater.app` | `vendors.tidewater.app/api/v1` | marketplace-service (control plane) | `openapi/vendor-v1.yaml` | P2 |
| SCIM | SCIM 2.0 (RFC 7643, 7644) | Customer identity providers | `api.tidewater.app/scim/v2` | identity-service (control plane) | SCIM discovery endpoints | P2 |
| Inbound vendor webhooks | HTTPS, JSON | Brightwater, Northline OEM Connect | `api.tidewater.app/ingest/{vendor}` | telematics-ingest (regional) | vendor contracts IR-003, IR-007 | P0 / P3 |
| Outbound webhooks | HTTPS POST, JSON, HMAC-SHA256 | Customer endpoints | Customer URL | From notification-service | Webhook event catalog | P2 |
| Internal | gRPC, protobuf | Platform services | Linkerd mesh, port 9090 | Any service | `proto/` repository | P0 |

Two further paths bypass Kong by design. Keelson devices speak MQTT 3.1.1 over TLS straight to the EMQX cluster (ADR-014, section 10.3.1), and Ridgeback devices open a TCP session to the RBP v3 ingest edge (section 10.3.4). Both authenticate with device credentials rather than API credentials and are covered in the telematics security section, 13.8.

Every HTTP surface shares four properties, enforced at Kong or in a shared Kotlin library so that no service can forget them. Each request carries a `traceparent` header that Kong creates if the client did not send one, and the trace identifier is echoed in the `X-Request-Id` response header and in error bodies (NFR-OBS-001). Each request is resolved to a single tenant from the access token or, for browser sessions, from the host name, and a mismatch between the two is rejected with `403` before routing (NFR-TEN-001, NFR-TEN-003). Each response carries `Cache-Control: no-store` unless the resource is explicitly cacheable reference data. Every state-changing call produces an `AuditEvent` through the domain event it triggers, so the audit log (section 16.3) needs no per-surface instrumentation.

**Figure 11.1 — API surface through Kong**

```mermaid
flowchart LR
    subgraph clients["Callers"]
        web["Web app<br/>(browser)"]
        mob["Mobile app"]
        vp["Vendor portal<br/>(browser)"]
        cust["Customer integrations"]
        idp["Customer IdP"]
        bwv["Brightwater and<br/>Northline OEM Connect"]
    end
    subgraph edge["Edge"]
        cf["CloudFront and WAF"]
        kong["Kong Gateway 3<br/>JWT validation, plan lookup,<br/>rate limiting"]
    end
    subgraph cp["Control plane"]
        ident["identity-service<br/>token endpoint, SCIM"]
        mkt["marketplace-service<br/>vendor portal API"]
    end
    subgraph reg["Regional"]
        tin["telematics-ingest<br/>webhook receivers"]
    end
    subgraph cell["Tenant cell"]
        bff["web-bff<br/>GraphQL"]
        pub["Domain services<br/>public REST routes"]
        msync["mobile-sync-service"]
        notif["notification-service<br/>outbound webhooks"]
    end
    egress["Egress proxy<br/>SSRF-hardened"]
    ep["Customer webhook endpoints"]

    web -->|"/graphql"| cf
    mob -->|"/sync/v1"| cf
    vp -->|"/api/v1"| cf
    cust -->|"/v1 and OAuth token"| cf
    idp -->|"/scim/v2"| cf
    bwv -->|"/ingest/{vendor}"| cf
    cf --> kong
    kong -->|"/oauth/token"| ident
    kong -->|"/scim/v2"| ident
    kong -->|"vendors host"| mkt
    kong -->|"/ingest"| tin
    kong -->|"/graphql"| bff
    kong -->|"/v1"| pub
    kong -->|"/sync/v1"| msync
    bff -->|"gRPC"| pub
    notif -->|"signed POST"| egress
    egress --> ep
```

Figure 11.1 shows that Kong is the only inbound path for HTTP traffic and that three of its routes leave the cell: token issuance and SCIM go to identity-service, the vendor host goes to marketplace-service, and vendor webhooks go to the regional ingest layer. Outbound webhooks take a separate exit through an egress proxy so that customer-supplied URLs can never be fetched from inside a cell network (section 11.3). Routing from Kong to the right cell uses the tenant-routing lookup described in section 6.2.

### 11.2 Public REST API

The public REST API is the contract that integrations, partner systems and customer scripts depend on (FR-INT-015). It is described by a single OpenAPI 3.1 document generated from the service controllers and checked into the `api-contracts` repository, where every change is diffed against the previous release in CI. The API is available from Phase 2 (2027-07-12). Before then, the same endpoints are reachable by design partners behind a feature flag (NFR-MAINT-003), so that Phase 0 and Phase 1 tenants can build their ERP exports ahead of general availability.

#### 11.2.1 Resource Model

Resources are nouns in plural kebab-case under `/v1`. Identifiers are the prefixed ULIDs of section 7.7 (`wo_01JB7Q…`), never database keys, and are opaque to clients. Human-facing numbers such as `WO-000123` appear as a `number` attribute and can be used as a filter but never as a path parameter. JSON attribute names are `snake_case`; timestamps are RFC 3339 in UTC; money is an object `{ "amount_cents": 125000, "currency": "USD" }` as defined in DR-004; enumerations use the lower-case values from the domain model.

| Resource | Path | Methods | Scope family | Owning service |
| --- | --- | --- | --- | --- |
| Assets | `/v1/assets` | GET, POST, GET and PATCH by id | `assets` | asset-service |
| Meter readings | `/v1/meter-readings` | GET, POST | `meters` | asset-service |
| Work orders | `/v1/work-orders` | GET, POST, GET and PATCH by id; `POST /{id}/transitions` | `work-orders` | workorder-service |
| Work order lines | `/v1/work-orders/{id}/lines` | GET, POST, PATCH by line id | `work-orders` | workorder-service |
| PM due items | `/v1/pm-due-items` | GET | `pm` | pm-service |
| Parts | `/v1/parts` | GET, POST, PATCH by id | `inventory` | inventory-service |
| Stock levels | `/v1/stock-levels` | GET | `inventory` | inventory-service |
| Purchase orders | `/v1/purchase-orders` | GET, POST, GET by id, `POST /{id}/transitions` | `purchasing` | purchasing-service |
| Vendor invoices | `/v1/vendor-invoices` | GET, POST, GET by id | `purchasing` | purchasing-service |
| DVIRs | `/v1/dvirs` | GET, POST, GET by id | `compliance` | compliance-service |
| Defects | `/v1/defects` | GET, GET by id | `compliance` | compliance-service |
| Fault events | `/v1/fault-events` | GET, GET by id, `POST /{id}/dismiss` | `faults` | fault-service |
| Vendors | `/v1/vendors` | GET, POST, PATCH by id | `purchasing` | purchasing-service |
| Webhook endpoints | `/v1/webhook-endpoints` | GET, POST, PATCH, DELETE | `webhooks` | notification-service |
| Report runs | `/v1/reports/{id}/runs` | GET, POST, GET by run id | `reports` | analytics-service |

The surface is intentionally narrower than the product. User administration is available only through SCIM (section 11.6), billing is not exposed at all, and marketplace writes happen only in the web app and vendor portal. Transitions are modelled as sub-resources (`POST /v1/work-orders/{id}/transitions` with `{ "action": "start" }`) rather than as a writable `status` attribute, because status changes are server-authoritative and subject to the lifecycle rules in FR-WO-003. A `PATCH` that includes a `status` attribute is rejected with `422`.

Reports are asynchronous. `POST /v1/reports/{id}/runs` returns `202 Accepted` with a run resource in state `queued`; the caller polls the run or subscribes to the `report.ready` webhook, which is fed by `tw.analytics.report-ready.v1`. Large result sets are delivered as a download URL that is valid for 15 minutes, not inline.

Collections accept `?expand=` for a fixed allow-list of one-level relations (for example `expand=asset` on work orders) to avoid N+1 patterns, capped at two expansions per request. Embedded objects never include attributes the caller's scopes would not return from the related resource itself.

#### 11.2.2 Authentication and Scopes

Two credential types are supported, and both resolve to the same JWT-shaped access token at Kong.

**OAuth 2.0 client credentials** is the recommended method. A Tenant Admin creates an OAuth client in the web app (FR-INT-016), selects scopes, and receives a `client_id` and a `client_secret` that is shown once. The client posts to `https://api.tidewater.app/oauth/token` with `grant_type=client_credentials` and receives a bearer token that lives for 60 minutes. Tokens are signed by identity-service with an RS256 key published at `/.well-known/jwks.json`; Kong validates them locally against a cached key set, so a token check adds no network hop. The token carries `tenant_id`, `cell_id`, the granted scopes, the plan code and the client identifier (`azp`).

**Scoped API keys** (`key_…`, FR-IAM-014) suit simple scripts. A key is presented in the `Authorization: Bearer` header as an opaque string, which Kong exchanges for a short-lived internal token through a Valkey-cached lookup against identity-service. Keys are tenant-bound, carry the same scopes as OAuth clients, expire after at most 365 days, and are shown once at creation (NFR-SEC-005). The Platform stores only a hash of the secret. Revocation is propagated by publishing `tw.identity.api-key-created.v1` counterparts and by deleting the Valkey entry, and takes effect everywhere within 60 seconds (QAS-20).

Scopes follow the pattern `<family>:read` and `<family>:write`, with `write` implying `read` for the same family. Essentials tenants can obtain only `:read` scopes because their API tier is read-only (section 8 of the PRD). Scopes limit which families a credential may touch, but they never widen what the credential's acting identity could do: every OAuth client is bound to a service principal, a synthetic user with a role assignment scoped to the tenant, a set of locations or a set of asset groups, and authz-service evaluates that principal on every call (ADR-010, section 14.4). A client whose principal is scoped to the Cardinal Freight Columbus shop sees only that shop's work orders, whatever scopes it holds.

| Scope | Grants | Typical use |
| --- | --- | --- |
| `assets:read` / `assets:write` | Assets, asset classes | Fleet roster sync from an HR or finance system |
| `meters:read` / `meters:write` | Meter readings | Fuel or yard-system odometer feeds |
| `work-orders:read` / `work-orders:write` | Work orders, lines, labor | ERP cost export, shop dashboards |
| `pm:read` | PM due items | Planning boards |
| `inventory:read` / `inventory:write` | Parts, stock levels | Parts system sync |
| `purchasing:read` / `purchasing:write` | POs, vendors, vendor invoices | AP integration |
| `compliance:read` / `compliance:write` | DVIRs, defects | Safety dashboards, driver app bridges |
| `faults:read` / `faults:write` | Fault events | Operations center feeds |
| `webhooks:write` | Webhook endpoints | Self-managed event subscriptions |
| `reports:read` / `reports:write` | Report runs | Scheduled extracts for BI tools |

Credential misuse is bounded in three further ways. Tokens are rejected when the calling IP is outside an optional per-client allow-list. A client unused for 90 days is flagged on the access review report (FR-IAM-017). Every token request and every authorization failure writes an audit event with the client identifier and source address.

#### 11.2.3 Pagination, Filtering and Sorting

Every collection is cursor-paginated. There is no offset pagination, because offsets over mutable data skip and repeat rows and become expensive at depth. The request parameters are `limit` (default 50, maximum 500) and `cursor`. The response envelope is:

```json
{
  "data": [ { "id": "wo_01JB7Q…", "number": "WO-000123" } ],
  "page": { "next_cursor": "eyJzIjoiLW9wZW5lZF9hdCIsImsiOiIyMDI3LTA3…", "has_more": true }
}
```

A cursor is an opaque, URL-safe token that encodes the sort key, the last row's keyset values and a checksum of the filter, signed so that clients cannot edit it. Reusing a cursor with different filters returns `400`. Cursors stay valid for 24 hours. Because the query uses keyset conditions on `(tenant_id, sort_key, id)` and the leading column of every primary key is `tenant_id`, page cost does not grow with depth. A request for 500 rows of work orders is an index range scan, and the p95 read target of 300 ms (NFR-PERF-001) holds for the maximum page size on tenants of band L.

Filters use the bracket form `filter[field]=value`, with comma-separated values meaning "any of". Range filters take the suffixes `_gte`, `_lt` and so on (`filter[opened_at_gte]=2027-07-01T00:00:00Z`). Incremental sync clients use `updated_since`, which is supported on every collection that has an `updated_at` and is backed by a covering index. Only fields that have an index are filterable; unknown or unindexed filter fields return `400` with a problem detail naming the field, rather than silently scanning.

Sorting uses `sort=-opened_at,id`, limited to two keys, each from a per-resource allow-list. `id` is always appended as a tiebreaker so that ordering is total. Free-text search (`q=`) is available on assets, work orders and parts and is served by the cell's OpenSearch indexes with the 400 ms p95 target of NFR-PERF-004; search results are eventually consistent with writes by up to the indexing lag of a few seconds (section 8.4), and the response says so with an `X-Search-Lag-Seconds` header.

#### 11.2.4 Idempotency

All `POST` requests that create or transition resources honor the `Idempotency-Key` header for 24 hours. The key is a client-generated string of 16 to 64 characters, scoped to the tenant and the credential. On first sight, the gateway layer stores a record in the cell's ElastiCache for Valkey cluster holding the key, a SHA-256 fingerprint of method, path and body, and the state `in_flight`. When the handler finishes, the record is updated with the status code and response body. A repeat with the same fingerprint replays the stored response and adds `Idempotent-Replayed: true`. A repeat with a different fingerprint returns `422` (`idempotency-key-reuse`). A repeat that arrives while the first is still in flight returns `409` (`request-in-progress`) with `Retry-After: 1`.

Idempotency records are held for 24 hours from creation and are not extended by replays. For operations whose side effects reach beyond the cell (for example a transition that triggers an export), the downstream effect is itself keyed on the same idempotency key, passed through gRPC metadata, so a retry after a gateway timeout cannot duplicate it. `PUT`, `PATCH` and `DELETE` are naturally idempotent in this API; `PATCH` supports optimistic concurrency through `If-Match` with the resource's `ETag`, and a stale tag returns `412`.

#### 11.2.5 Errors

Errors use RFC 9457 `application/problem+json` on every public surface. A problem document carries the standard members `type`, `title`, `status`, `detail` and `instance`, plus three extension members: `request_id` (the trace identifier), `code` (a stable machine-readable string) and, for validation failures, `errors`, an array of `{ "pointer": "/lines/0/vmrs_system", "message": "…" }` objects using JSON Pointer. The `type` is a dereferenceable URL under `https://api.tidewater.app/problems/`, where each code is documented with remediation steps.

| Status | `code` examples | Meaning and client guidance |
| --- | --- | --- |
| 400 | `invalid-request`, `invalid-cursor`, `unknown-filter` | Malformed request; do not retry unchanged |
| 401 | `invalid-token`, `token-expired` | Obtain a new token and retry once |
| 403 | `insufficient-scope`, `plan-entitlement`, `tenant-suspended` | Credential lacks scope or the plan lacks the feature; includes `required_scope` or `required_plan` |
| 404 | `not-found` | Resource does not exist **or belongs to another tenant**; the two cases are indistinguishable by design (QAS-06) |
| 409 | `request-in-progress`, `state-conflict` | Idempotent request still running, or a lifecycle rule blocks the transition |
| 412 | `precondition-failed` | `If-Match` did not match; re-read and retry |
| 413 | `payload-too-large` | Body exceeds 5 MB (JSON) |
| 422 | `validation-failed`, `idempotency-key-reuse`, `meter-outlier-rejected` | Well-formed but semantically invalid; fix the data |
| 429 | `rate-limit-exceeded` | Back off per `Retry-After` |
| 500 / 503 | `internal`, `unavailable` | Retry with exponential backoff and jitter; 503 includes `Retry-After` |

Two rules matter for security. Cross-tenant lookups by identifier return `404`, never `403`, so that identifiers do not leak existence; the request also writes an audit event and raises a security alert when a credential produces repeated cross-tenant misses (QAS-06, section 15.5). Error `detail` text is written for developers and never includes SQL, stack traces, internal host names or other tenants' values. Business-rule rejections that the UI explains in domain language, such as the meter outlier rule from FR-AST-008, surface in the API with the same `code` so integrations can branch on them.

#### 11.2.6 Versioning and Deprecation

The major version is part of the path (`/v1`). Within a major version the API evolves only additively: new resources, new optional request attributes, new response attributes, new enumeration values on response-only fields and new scopes. Clients are told to ignore unknown response attributes, and the contract tests in CI enforce the rule with `oasdiff`, which fails the build on any removal, type change, new required request attribute or tightened validation (NFR-MAINT-001). A breaking change requires a new major version served side by side with the old one.

Deprecation follows a fixed 12-month policy. When an endpoint, attribute or major version is deprecated, the Platform does the following on day zero: the OpenAPI document marks it `deprecated: true`; responses begin carrying `Deprecation` and `Sunset` headers (RFC 9745 and RFC 8594) naming the removal date at least 12 months out; the changelog at `developers.tidewater.app/changelog` gets an entry; and Tenant Admins whose credentials have called the deprecated surface in the last 30 days receive an email and an in-app notification, repeated at 6 months, 3 months, 30 days and 7 days before the sunset. After the sunset date the endpoint returns `410 Gone` for 90 days with a problem document that points at the replacement, and is then removed. Per-credential usage of deprecated surfaces is available in the admin usage dashboard (FR-TEN-016), so customers can find their own stragglers.

Webhook payloads are versioned the same way, through the `api_version` attribute in the event envelope. A webhook endpoint is pinned to the API version that was current when it was created and moves only when the tenant changes it.

#### 11.2.7 Rate Limiting

Kong enforces rate limits using a sliding-window counter in the cell's Valkey cluster, keyed by tenant. The limit is per tenant, shared across all of the tenant's credentials, so adding more API keys never raises the ceiling. The limit depends on plan, as set by the commercial terms:

| Plan | Requests per minute | 10-second burst ceiling | API access |
| --- | --- | --- | --- |
| Essentials | 120 | 30 | Read-only |
| Professional | 600 | 150 | Read/write |
| Enterprise | 1,200 | 300 | Read/write |

The per-minute window protects the cell over time; the 10-second ceiling, which is 25% of the minute limit, prevents a client from spending a whole minute's allowance in a single burst. Sandbox tenants (Enterprise only) have their own counters and the Professional-level limit. Every response carries `RateLimit-Limit`, `RateLimit-Remaining` and `RateLimit-Reset` headers (IETF draft structured form). When a request exceeds a limit, Kong answers `429` with a problem document and a `Retry-After` header in whole seconds, without touching a backend service. Requests rejected with `429` are not counted against the window, and rejected requests are cheap enough that a tenant hammering a closed door consumes a fraction of a Kong core.

Rate limiting is the first of the noisy-neighbor controls in section 15.4 (NFR-TEN-003). QAS-07 sets the acceptance test: when one tenant floods the API, it is throttled at its plan limit and the p95 latency of every other tenant stays within 10% of baseline. Three mechanisms make that true. The counter check is a single Valkey round trip of well under a millisecond. Backend services have per-tenant concurrency limits in the Linkerd policy, so a tenant that stays under its request limit but sends only expensive queries cannot take every worker thread. And the heaviest read paths (search, report runs) have their own, lower per-tenant ceilings: report runs are limited to 10 concurrent per tenant and 60 per hour. The admin usage dashboard shows request volume, throttled requests and the top consumers (FR-INT-022).

**Figure 11.2 — OAuth 2.0 client credentials, REST call and rate limiting**

```mermaid
sequenceDiagram
    autonumber
    participant C as API client
    participant K as Kong Gateway
    participant I as identity-service
    participant V as Valkey (rate counters)
    participant W as workorder-service
    participant Z as authz-service
    C->>K: POST /oauth/token (client_id, client_secret, scope)
    K->>I: Forward token request
    I->>I: Verify secret hash and plan entitlement
    I-->>K: Access token (RS256 JWT, 60 minutes)
    K-->>C: 200 access_token, expires_in 3600
    C->>K: GET /v1/work-orders?limit=50 (Bearer token)
    K->>K: Validate JWT against cached JWKS
    K->>V: INCR sliding window for tenant (plan limit 600 or 1,200 per minute)
    alt Over the plan limit
        V-->>K: Limit exceeded
        K-->>C: 429 problem+json with Retry-After
    else Within the limit
        V-->>K: Count and remaining
        K->>W: gRPC ListWorkOrders (tenant_id, principal, deadline 2 s)
        W->>Z: Check can_view on work orders
        Z-->>W: Allowed (cached)
        W->>W: SELECT with RLS and keyset condition
        W-->>K: Page of 50 and next cursor
        K-->>C: 200 data[50], page.next_cursor, RateLimit headers
    end
```

Figure 11.2 follows a Professional or Enterprise integration from token request to a paged response. The token is obtained once per hour; the REST call is validated at the gateway without calling identity-service; the rate counter is the only shared state consulted before the request reaches a domain service; and the domain service still performs its own authorization and tenant filtering, so the gateway checks are an optimization and an early rejection point, not the sole line of defense. The 600 and 1,200 requests-per-minute limits shown are the Professional and Enterprise values; an Essentials caller is limited to 120 per minute and can only reach read routes.

### 11.3 Webhooks

Outbound webhooks let a tenant's systems react to Platform events without polling (FR-INT-017, FR-NTF-013). They are available from Phase 2. Professional tenants may register up to 10 endpoints and Enterprise tenants up to 50; Essentials has no webhooks. Delivery is owned by notification-service, which already holds the subscription tables, the delivery log and the retry machinery for the other channels, so webhooks are one more channel adapter rather than a separate service.

**Subscriptions.** An endpoint (`whk_…`) has an HTTPS URL, a list of event types, a status (`active`, `paused`, `disabled`) and a signing secret held in AWS Secrets Manager by `secret_ref`. The catalog maps externally stable event names to internal topics.

| Webhook event | Source topic | Notes |
| --- | --- | --- |
| `work_order.created`, `work_order.status_changed`, `work_order.completed`, `work_order.closed` | `tw.workorder.*` | Includes source reference (PM, fault, defect) |
| `fault.opened`, `fault.escalated`, `fault.cleared` | `tw.fault.*` | Critical faults only unless the endpoint opts in to all severities |
| `pm.due`, `pm.overdue` | `tw.pm.*` | One event per due item |
| `defect.reported`, `defect.certified` | `tw.compliance.*` | Never includes driver signature artefacts |
| `po.approved`, `po.received` | `tw.purchasing.*` | |
| `part.below_reorder_point` | `tw.inventory.below-reorder-point.v1` | |
| `inspection.expiring` | `tw.compliance.inspection-expiring.v1` | |
| `report.ready` | `tw.analytics.report-ready.v1` | Carries a 15-minute download URL |

Webhook payloads are not the Avro events. A mapper projects each internal event into a public JSON envelope: `{ "id": "evt_…", "type": "work_order.closed", "api_version": "2027-07-12", "tenant_id": "tnt_…", "created_at": "…", "sequence": 8841, "data": { … } }`. The projection is where internal-only attributes are removed, so the public contract can evolve independently of the Avro schemas (section 10.14.2).

**Signing.** Each delivery carries `Tidewater-Signature: t=<unix seconds>,v1=<hex>`, where `v1` is the HMAC-SHA256 of the string `<t>.<raw body>` under the endpoint secret (NFR-SEC-011). Receivers should reject timestamps more than 5 minutes old to blunt replay. Secrets are rotated on request: for 24 hours after rotation both the old and the new secret sign each delivery, so receivers can switch without dropping events (two `v1` values appear in the header).

**Delivery and retries.** A delivery succeeds when the endpoint answers `2xx` within 10 seconds. Any other outcome, including timeouts, TLS failures and `3xx` (redirects are never followed), is a failed attempt. The delivery is retried on an exponential schedule, 12 attempts in total over 24 hours, with ±20% jitter on each delay.

| Attempt | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Time since event | 0 | 1 min | 5 min | 15 min | 45 min | 2 h | 4 h | 7 h | 10 h | 14 h | 19 h | 24 h |

After the twelfth failure the endpoint is set to `disabled`, further events for it are dropped from the retry queue (they remain in the delivery log), and a Tenant Admin receives an email and an in-app notification. A tenant admin can re-enable the endpoint and request replay of failed deliveries from the log for up to 7 days. An endpoint that fails 100 consecutive deliveries before the schedule completes is paused early, which protects the shared worker pool from dead targets. Delivery order is best effort: events for the same entity are dispatched in order, but a retry can overtake a later event, so receivers should use `sequence` and `id` to deduplicate and order. Delivery is at least once.

**SSRF defense.** Because a customer chooses the URL, the delivery path is hardened as a server-side request forgery boundary. The URL must be `https` on port 443 or 8443. At registration and again at every delivery, the hostname is resolved and the connection is pinned to the resolved address; any address in loopback, link-local (including the instance metadata range `169.254.0.0/16`), RFC 1918, carrier-grade NAT (`100.64.0.0/10`) or IPv6 unique-local space is refused. Deliveries leave through a dedicated egress proxy fleet in its own subnet with no route to cell resources, so even a bypass of the application check cannot reach internal services. The proxy also enforces the 10-second timeout and a 1 MB response read limit and discards response bodies other than a 2 KB excerpt stored in the delivery log for debugging. The threat is analysed in section 13.2.

**Delivery log.** Every attempt is recorded (status, latency, response excerpt, attempt number) and retained for 13 months, matching the notification delivery log retention. The log is visible in the web app and through `GET /v1/webhook-endpoints/{id}/deliveries`.

**Figure 11.3 — Outbound webhook delivery with retries**

```mermaid
sequenceDiagram
    autonumber
    participant S as workorder-service
    participant M as MSK domain topic
    participant N as notification-service
    participant P as Egress proxy
    participant E as Customer endpoint
    participant A as Tenant Admin
    S->>M: tw.workorder.closed.v1 (via outbox and Debezium)
    M->>N: Consume event
    N->>N: Match active endpoints and map to public envelope
    N->>N: Sign body with HMAC-SHA256 (t, v1)
    loop Up to 12 attempts over 24 hours
        N->>P: POST with Tidewater-Signature (resolved IP pinned)
        P->>E: HTTPS POST (10 s timeout)
        alt 2xx within 10 s
            E-->>P: 200 OK
            P-->>N: Success
            N->>N: Log delivery and stop retrying
        else Failure or timeout
            E--xP: 5xx or timeout
            P-->>N: Failed attempt
            N->>N: Schedule next attempt with backoff and jitter
        end
    end
    N->>N: Set endpoint to disabled after the 12th failure
    N->>A: Email and in-app notice that the endpoint is disabled
```

Figure 11.3 shows the lifecycle of one event. The retry loop leaves only on a `2xx`, or on exhaustion of the 12-attempt schedule, at which point the endpoint is disabled and the administrator is told. The consumer position in Kafka is committed once the delivery has been durably scheduled in notification-service's Aurora tables, so a notification-service restart resumes the schedule rather than replaying the topic.

### 11.4 GraphQL Backend-for-Frontend

web-bff is a TypeScript service on Node.js 20 running Apollo Server, deployed once per cell (ADR-013). It is the only API the Tidewater web app uses. Its job is to turn screen-shaped queries into gRPC calls against the domain services in the same cell, to batch and cache those calls, and to translate failures into a stable error vocabulary. It holds no business rules and no authoritative data; its only store is a response cache in ElastiCache for Valkey for reference data (asset classes, locations, VMRS code sets) with a 60-second TTL.

**Schema design.** The schema is organized by domain (`Asset`, `WorkOrder`, `Part`, `Dvir`, `FaultEvent`) and follows Relay conventions: global object identifiers, `Connection` types with `first`/`after`, and mutations that take one input object and return a payload with `userErrors`. Entities link to each other across services (`WorkOrder.asset`, `Defect.workOrder`), and the BFF resolves those links with DataLoader batching so that a work order list with 50 rows costs one `GetAssets` call, not 50. The GraphQL schema is not a public contract. It is versioned with the web app by deploying the BFF and the SPA from the same release train, with a compatibility window of one release for already-open browser tabs; fields are removed only after an additive release has moved clients off them.

**Execution limits.** In production the BFF accepts only **persisted queries**: the web build extracts every operation into a manifest hashed by SHA-256, the manifest is published to the BFF at deploy time, and arbitrary query text is rejected. As defense in depth, queries have a depth limit of 10 and a cost budget of 1,000 points (a connection field costs its `first` argument times its child cost). Subscriptions run over `graphql-ws` and are limited to the fault inbox, the notification center and sync status; they are fed from Valkey pub/sub channels populated by notification-service and fault-service.

**Authentication and tenant context.** The browser holds a session cookie (HTTP-only, `SameSite=Lax`) issued by identity-service after an Auth0 login; web-bff exchanges it for the session's JWT. The BFF verifies the token, rejects any request whose host-derived tenant differs from the token's `tenant_id`, and attaches `x-tw-tenant-id`, `x-tw-user-id`, `x-tw-roles-version` and `traceparent` to every outgoing gRPC call as metadata. It never forwards a tenant identifier supplied by the client.

**Resilience.** The default gRPC deadline from the BFF is 2 seconds, and the remaining budget is propagated down the call chain. Resolvers for non-critical panels are marked as nullable so that a failure of one downstream service yields a partial response with an entry in `errors`, instead of a blank page. gRPC status codes map to extension codes (`NOT_FOUND`, `FORBIDDEN`, `CONFLICT`, `UNAVAILABLE`, `DEADLINE_EXCEEDED`), and the web app has a single error-handling path for them. The web p95 targets rest on this layer: API reads at 300 ms and an LCP of 2.5 s at p75 (NFR-PERF-001, NFR-PERF-003).

### 11.5 Internal gRPC Contracts

Services call each other synchronously only where the caller needs an answer to proceed; everything else is an event (section 9.3). Synchronous calls use gRPC with protobuf over HTTP/2, secured by Linkerd mutual TLS. Contracts live in a single `proto` repository, organized by package (`tidewater.workorder.v1`, `tidewater.inventory.v1`, and so on), and are the source of generated Kotlin, Go and TypeScript stubs.

| Rule | Detail |
| --- | --- |
| Deadlines | Required on every call. A call without a deadline is rejected by the client interceptor. Default 2 s, maximum 10 s; each hop subtracts elapsed time |
| Retries | Done by Linkerd, only for methods annotated `idempotent`, with a retry budget of 20% of requests and no retry after a deadline error |
| Metadata | `x-tw-tenant-id`, `x-tw-user-id` (or service principal), `x-tw-cell-id`, `traceparent`; services refuse calls that lack tenant metadata |
| Errors | `google.rpc.Status` with `ErrorInfo` details (domain `tidewater.app`, reason code) |
| Pagination | `page_size` (max 500) and opaque `page_token` on every `List*` method |
| Updates | Field masks (`google.protobuf.FieldMask`) on every `Update*`; unknown fields preserved |
| Compatibility | `buf breaking` against `main` in CI; field numbers are never reused; removed fields are `reserved` |
| Authorization | The called service performs its own `Check` against authz-service (ADR-010); the caller's check does not substitute for it |

Contract changes follow the same additive discipline as events: a field is added, consumers migrate, and only then is the old field removed in a later release. Because services deploy independently by cell and by canary (ADR-018), the compatibility window is two releases of each service.

| Service | Representative methods |
| --- | --- |
| `WorkOrderService` | `CreateWorkOrder`, `GetWorkOrder`, `ListWorkOrders`, `TransitionWorkOrder`, `AddLaborEntry`, `AddPartLine`, `RollUpCost` |
| `InventoryService` | `ReservePart`, `IssuePart`, `ReturnPart`, `GetStockLevels`, `AdjustStock`, `TransferStock` |
| `AssetService` | `GetAsset`, `ListAssets`, `RecordMeterReading`, `BindDevice`, `ResolveDeviceBinding` |
| `PmService` | `RecalculateDue`, `ListDueItems`, `CompleteDueItem`, `DeferDueItem` |
| `FaultService` | `OpenFaultEvent`, `AcknowledgeFault`, `DismissFault`, `LinkWorkOrder` |
| `ComplianceService` | `SubmitDvir`, `CertifyDefect`, `AcknowledgeRepair`, `SetOutOfService`, `RequestAuditPack` |
| `AuthzService` | `Check`, `BatchCheck`, `ListObjects`, `WriteRelationships` |
| `TenantService` | `ResolveTenant`, `GetEntitlements`, `GetCellForTenant` |

The `AuthzService.Check` call is the most frequently used method on the platform. It is served from read replicas of the `authz` database in each cell (section 9.6), carries a consistency token so that a role change made a second ago is visible to the next check, and is answered from a per-pod cache with a 30-second TTL for repeated identical checks. The consistency token and the cache are described in section 14.4.

### 11.6 SCIM 2.0 Endpoint

identity-service serves SCIM 2.0 at `https://api.tidewater.app/scim/v2` so that customer identity providers can create, update and deactivate users automatically (FR-IAM-005). SCIM is an Enterprise plan feature available from Phase 2, and it is the reason a Fleet Systems Administrator such as Sanjay Iyer does not disable accounts by hand at midnight (persona P-08). Auth0 remains the login broker (ADR-011) but does not speak SCIM to customers; the endpoint is served by Tidewater's own service so that provisioning can write the OpenFGA relationship tuples and Tidewater `User` rows in one transaction.

The endpoint supports `/Users`, `/Groups`, `/ServiceProviderConfig`, `/ResourceTypes` and `/Schemas`, with the core user schema, the enterprise extension and a small Tidewater extension for `locale`, `phone` and a `defaultLocationId`. Filtering supports `eq` and `and` on `userName`, `externalId` and `active`. PATCH uses RFC 7644 operations, including the `active` toggle used by IdPs for deprovisioning. Bulk is not supported. List responses are limited to 100 resources per page through `count` and `startIndex`. ETags are returned on resources and honored on `PUT`.

Authentication is a long-lived bearer token minted in the tenant's identity settings. The token is tenant-bound, shown once, stored hashed, valid for at most 365 days and rotatable with a 24-hour overlap, the same lifecycle as API keys (NFR-SEC-005). It is rate limited to 300 requests per minute per tenant, separately from the public API budget, because a first sync of 2,500 users is bursty by nature.

Group provisioning maps IdP groups to Tidewater roles. A Tenant Admin defines mapping rules (`fleet-managers` to the Fleet Manager role scoped to the whole tenant; `shop-columbus` to Shop Supervisor scoped to the Columbus location). When SCIM creates or updates a membership, identity-service writes the resulting role assignment through authz-service and emits `tw.identity.user-provisioned.v1`. Deactivation (`active: false`) sets the user's status, revokes sessions and refresh tokens, and emits `tw.identity.user-deactivated.v1`; the revocation is effective everywhere within 60 seconds (FR-IAM-010). Drivers without email addresses (FR-IAM-011) are not managed by SCIM. The end-to-end flow is shown in Figure 14.2 and discussed in section 14.3.

### 11.7 Vendor Portal API

The vendor portal at `vendors.tidewater.app` (FR-MKT-013) is a React single-page application for outside shops, parts suppliers, towing companies and mobile repair vendors. It talks to a REST API at `vendors.tidewater.app/api/v1`, served by marketplace-service in the control plane (ADR-016). Using REST rather than a vendor-specific BFF is a deliberate simplification: the portal's screens are narrow, the vendor API needs to be easy to document for vendors who want to automate quoting, and there is no cell to host a BFF in.

Vendor users (role Vendor User, FR-IAM-015) sign in through a dedicated Auth0 connection, separate from fleet users, and their tokens carry `vendor_profile_id` instead of `tenant_id`. Kong routes the vendor host to marketplace-service and rejects fleet tokens on it, and rejects vendor tokens on every other host.

| Resource | Path | Purpose |
| --- | --- | --- |
| Profile | `/api/v1/profile` | Services, service area, certifications, insurance expiry |
| Documents | `/api/v1/documents` | Insurance certificates and tax forms via presigned S3 upload |
| Service requests | `/api/v1/service-requests` | Requests the vendor was invited to or matched by radius |
| Quotes | `/api/v1/service-requests/{id}/quotes` | Submit and revise quotes |
| Work updates | `/api/v1/awards/{id}/updates` | Status updates on awarded work |
| Invoices | `/api/v1/invoices` | Submit invoices against awarded work |
| Messages | `/api/v1/service-requests/{id}/messages` | Conversation with the fleet |
| Payout onboarding (P3) | `/api/v1/payouts/onboarding-link` | Stripe Connect Express link |

Tenant isolation in this API is a first-class requirement (FR-MKT-022, NFR-TEN-005, DRV-14). A vendor sees only the projection of a service request that the fleet chose to share when posting it: the asset class, make, model and year, the requested VMRS codes, the description, a city-level location and the needed-by date. Unit numbers, VINs, tenant names, maintenance history and cost data are shared only on award, and then only the fields needed to do the job. The projection is built at post time, stored in the marketplace schema and tagged with the vendor set that may read it, so marketplace-service never queries a cell database on behalf of a vendor. Every query includes a mandatory `vendor_profile_id` predicate enforced by the same RLS mechanism used in cells. Vendor-facing rate limits are 300 requests per minute per vendor profile, and quote submission is idempotent through the `Idempotency-Key` header.

## 12. Integration Architecture and External Systems

The Platform integrates with 16 outside systems in addition to the five telematics vendors covered in section 10 (DRV-12). Customer-facing business integrations (ERP and accounting, fuel cards, OEM warranty, parts punchout) run in integration-hub, a Kotlin service that is deployed in every cell. Platform providers (Stripe, Auth0, SES, Twilio, FCM and APNs) are called directly by the services that own the capability. This split is deliberate: a business integration is configured per tenant, scheduled, mapped and monitored, while a platform provider is a single global account used by one service.

### 12.1 integration-hub Design

integration-hub owns the `IntegrationConnection`, `SyncJob`, `FuelTransaction` and `WarrantyClaim` entities, its slice of the cell's Aurora PostgreSQL cluster, and an S3 staging prefix per tenant. It publishes `tw.integration.sync-completed.v1`, `tw.integration.sync-failed.v1`, `tw.integration.fuel-imported.v1` and `tw.integration.warranty-claim-updated.v1`. It places integrations in the cell rather than in the control plane because every integration reads or writes tenant data at volume, and a cell failure should affect only that cell's tenants (QAS-10, ADR-001).

The design has four rules. **Connectors are plug-ins, not services:** each connector is a Kotlin module implementing the connector interface and is registered in the hub at build time, so adding the ninth connector is a code change in one repository and not a new deployment unit. **Every unit of work is a Temporal workflow** (ADR-009): scheduled syncs, claim submissions and status polls are workflows with durable state, so a pod restart in the middle of a 40,000-record export resumes from the last checkpoint. **Everything crossing the boundary is staged:** exports are written to S3 as files before they are sent, and imports are landed as files before they are parsed, giving support engineers the exact bytes exchanged and giving the hub a replay point. **Every connection has a health state** that the tenant can see (NFR-OBS-004).

| Concern | Design choice |
| --- | --- |
| Scheduling | One Temporal schedule per active `IntegrationConnection`, in the tenant's time zone, with jitter of up to 5 minutes to avoid synchronized spikes at the top of the hour |
| Isolation of workloads | One Temporal task queue per connector type, each with its own worker pool and concurrency limit (default 20), so a slow Ledgerline does not delay FuelPath |
| Credentials | OAuth tokens and SFTP keys held in AWS Secrets Manager, referenced by `auth_ref`; the hub holds no plaintext secrets and rotates OAuth refresh tokens automatically |
| Mapping | Versioned mapping documents per connection (`mapping_version`), covering GL accounts, cost centers, vendor codes and tax codes; changes create a new version and never rewrite history |
| Sync records | One `SyncJob` per run with direction, status, records OK, records failed, start and end times and a pointer to the staged files |
| Idempotency | Every outbound record carries an external reference of the form `tw:{tenant_id}:{entity}:{id}:{version}`; connectors use it to upsert in systems that support it and to deduplicate otherwise |
| Plan limits | Essentials: CSV export only (FR-INT-018); Professional: one ERP and one fuel card; Enterprise: unlimited. Entitlements are checked by billing-service when a connection is created |

Entitlement enforcement for the number of active connections happens at connection creation and at every run, so a downgrade stops excess connections without deleting them.

### 12.2 Connector Framework

The connector interface is small. A connector declares its capabilities (`EXPORT`, `IMPORT`, `LOOKUP`, `SUBMIT`, `POLL`), its configuration schema (rendered as a form in the web app by the integration catalog, FR-INT-001), and implements the operations it advertises: `validate(connection)`, `extract(window)`, `transform(batch, mapping)`, `deliver(batch)` and `reconcile(result)`. The hub supplies a typed HTTP client with retry and circuit-breaker policy, an SFTP client, a rate limiter keyed by external system and credential, a cursor store and a metrics reporter. Connectors never open their own connections, never write to Aurora directly and never publish events directly; they return results to the hub, which writes the `SyncJob`, updates cursors and publishes events through the transactional outbox (ADR-004).

**Figure 12.1 — integration-hub connector framework**

```mermaid
flowchart LR
    subgraph hub["integration-hub (per cell)"]
        sch["Temporal schedules<br/>one per connection"]
        wf["Sync workflows<br/>task queue per connector"]
        subgraph plug["Connector plug-ins"]
            led["Ledgerline"]
            bkw["Bookwright"]
            qry["Quarry"]
            fpa["FuelPath"]
            mer["Meridian"]
            nth["Northline Trucks"]
            crv["Corvane Engines"]
            axl["Axlewright"]
        end
        map["Mapping engine<br/>versioned GL, cost center,<br/>vendor and tax maps"]
        jobs[("Aurora<br/>IntegrationConnection<br/>SyncJob")]
    end
    stg[("S3 staging<br/>per-tenant prefix")]
    sec["Secrets Manager<br/>credentials"]
    svc["Domain services<br/>gRPC reads and writes"]
    ext["External systems"]
    msk["MSK<br/>outbox events"]

    sch --> wf
    wf --> plug
    plug --> map
    map --> stg
    wf --> jobs
    plug -.->|"auth_ref"| sec
    plug --> svc
    stg <--> ext
    plug <--> ext
    jobs -->|"Debezium"| msk
```

Figure 12.1 shows the path of a sync run. A schedule starts a workflow on the connector's own task queue; the connector reads from or writes to domain services over gRPC; the mapping engine translates between Tidewater and external codes; the staged file is the record of what crossed the boundary; and the sync job and its events are written transactionally so a failed run is always visible. Because the staging prefix is per tenant and encrypted with the tenant's data key where it holds attachments, a support engineer working a ticket sees one tenant's files at a time (section 13.4).

**Data volume.** A Professional tenant of 300 vehicles generates roughly 2,700 closed work orders a year, about 7 a day, and nightly exports are small. The largest case, an XL Enterprise tenant of 3,200 vehicles, closes about 80 work orders a day, with fuel files of up to 3,200 daily rows. No scheduled sync in the catalog is expected to exceed 50,000 records; backfills do, and are run as chunked child workflows of 1,000 records each so that a single failure re-runs one chunk.

### 12.3 ERP and Accounting Connectors (Ledgerline, Bookwright, Quarry)

Three finance systems are supported (FR-INT-002, FR-INT-003, FR-INT-004). They share the same export model and differ in transport.

| System | Interface | Authentication | Direction | Phase | Requirement |
| --- | --- | --- | --- | --- | --- |
| Ledgerline ERP | REST API, JSON | OAuth 2.0 authorization code, refresh token stored per connection | Export | P1 | IR-008 |
| Bookwright Online | REST API, JSON | OAuth 2.0 authorization code | Export | P1 | IR-009 |
| Quarry Financials | SFTP drop of CSV files | SSH key pair per connection | Export | P2 | IR-010 |

**What is exported.** Three document types leave the Platform: closed work orders (cost roll-up by account, with labor, parts and outside repair lines), purchase orders (on approval and on receipt) and vendor invoices once matched or approved (FR-PUR-017). Every document is exported as a journal entry or bill with its GL account and cost center resolved through the mapping, and its Tidewater number in the memo field so an accountant can trace it back. Closed work orders are exported once; a reopened work order within the 30-day window (FR-WO-012) produces a reversing entry followed by a new entry, not an update of the original, so the ledger keeps a faithful history.

**Mapping.** The mapping step is where most integration effort lands in practice. The Tenant Admin maps each combination of asset class, location and cost type (labor, parts, outside repair) to a GL account and cost center (FR-INT-005). Unmapped combinations do not block the run: the record is parked with status `unmapped`, the run completes with a warning, and a "needs mapping" queue appears on the connection's health page. This addresses persona P-08's complaint that exports break when new cost centers appear.

**Schedule and watermark.** Exports run nightly at 02:30 in the tenant's time zone, after the financial reporting jobs complete at 02:00 (NFR-PERF-012), and can be run on demand. Each run reads closed records past a watermark held in the connection and advances it only after the external system has acknowledged the batch.

**Figure 12.2 — Ledgerline nightly export**

```mermaid
sequenceDiagram
    autonumber
    participant T as Temporal schedule
    participant H as integration-hub
    participant WO as workorder-service
    participant PU as purchasing-service
    participant S as S3 staging
    participant L as Ledgerline ERP
    T->>H: Start nightly export at 02:30 tenant time
    H->>H: Create SyncJob (running), load mapping_version 7
    H->>WO: ListClosedWorkOrders since watermark
    WO-->>H: Closed work orders with cost lines
    H->>PU: ListExportablePurchaseOrders and VendorInvoices
    PU-->>H: Approved POs and matched invoices
    H->>H: Resolve GL account and cost center for each line
    H->>S: Write staged batch files (JSON)
    H->>L: POST /oauth/token (refresh token grant)
    L-->>H: Access token
    loop Batches of 200 entries
        H->>L: POST journal entries (external ref tw:tnt:wo:id:v1)
        alt Accepted
            L-->>H: 201 with Ledgerline entry ids
        else Rejected or rate limited
            L-->>H: 4xx or 429
            H->>H: Park failed records, back off per Retry-After
        end
    end
    H->>H: Advance watermark and update SyncJob counts
    H-->>T: tw.integration.sync-completed.v1 (or sync-failed)
```

Figure 12.2 shows one nightly run. Reads happen before any write, the batch is staged before it is sent, and the watermark moves only after acknowledgment, so a crash between steps repeats work but never skips it; the external reference makes the repeated work harmless. When Ledgerline rejects individual entries, such as a closed accounting period, the hub parks those entries as failed records, completes the rest, marks the job `partial` and notifies the Tenant Admin (section 12.9).

**Quarry** has no API for the tenant version it supports. The hub renders a CSV file in the layout fixed by IR-010 (a header row, one row per journal line, ISO dates, decimal amounts with two places) and uploads it over SFTP to a per-tenant directory on Quarry's side, then verifies the upload by reading back the file size. Quarry's own import job picks the file up. Acknowledgment is therefore weaker than with REST: the hub marks the job `delivered` and looks for a processed marker file the next morning, raising a warning if none appears.

### 12.4 Fuel Card Connectors (FuelPath, Meridian)

Fuel card data serves three purposes: cost per mile that includes fuel (FR-ANL-017), a second source of odometer readings (FR-INT-010) and detection of theft or misuse. Both connectors are Phase 2 and are limited to one per Professional tenant.

**FuelPath** delivers a daily file over SFTP (IR-011). integration-hub pulls it from FuelPath's host at 04:00 tenant time, stages it in S3 and parses the fixed-width records. **Meridian Fleet Card** exposes a REST API (IR-012) polled every 4 hours with a cursor of the last transaction identifier, which means Meridian transactions appear in Tidewater within 4 hours of settlement.

**Matching** transactions to assets (FR-INT-009) tries, in order: a card-to-asset mapping configured by the tenant, the vehicle identifier field on the transaction matched to the unit number, then the driver identifier matched against a driver-to-vehicle assignment for the day. A transaction that matches none is retained as `unmatched` and shown in a queue so a fleet clerk can resolve it; once resolved, the rule is learned for later transactions. When a transaction carries an odometer value, the hub proposes a `fuel` source meter reading to asset-service, which applies the same validation as any other reading (FR-AST-008). Rejected readings are recorded with a rejection reason rather than dropped, and a typo from a fuel pump keypad does not move a PM due point.

**Figure 12.3 — FuelPath daily file import**

```mermaid
sequenceDiagram
    autonumber
    participant T as Temporal schedule
    participant H as integration-hub
    participant F as FuelPath SFTP
    participant S as S3 staging
    participant A as asset-service
    participant M as MSK
    T->>H: Start daily import at 04:00 tenant time
    H->>F: Connect with SSH key and list new files
    F-->>H: fuelpath_2027-09-14.dat
    H->>S: Store original file unchanged
    H->>H: Parse records and validate checksums
    loop Each transaction
        H->>H: Match card, vehicle id or driver to asset
        alt Matched with odometer
            H->>A: RecordMeterReading (source fuel, odometer_mi)
            A->>A: Validate against FR-AST-008 rules
            A-->>H: Accepted or rejected with reason
        else Matched without odometer
            H->>H: Store FuelTransaction only
        else Unmatched
            H->>H: Add to unmatched queue
        end
    end
    H->>M: tw.integration.fuel-imported.v1 (counts, matched, unmatched)
    H->>F: Move file to processed folder
```

Figure 12.3 shows why the raw file is stored before anything else happens: if parsing rules change or a card issuer sends corrected data, the hub can replay the staged file. The `RecordMeterReading` call is what produces the `tw.asset.meter-recorded.v1` event that downstream pm-service uses to recalculate due points (section 9.11), so a fuel-derived reading can pull a PM forward without the hub knowing anything about PM.

### 12.5 OEM Warranty Connectors (Northline Trucks, Corvane Engines)

Warranty recovery is a revenue lever for customers (FR-WO-021). The Platform integrates with the two OEMs whose vehicles and engines dominate the Phase 0 design partner fleets. Northline Trucks provides a warranty portal API (IR-013) and Corvane Engines a claim API (IR-014).

**Phase 2: coverage lookup.** When a work order is opened on an asset with a known VIN, or a technician taps "check warranty" on mobile, the hub calls the OEM's coverage endpoint with the VIN and returns the matching coverage (basic, powertrain, extended), expiry dates and mileage limits (FR-INT-011). Results are cached in Valkey for 24 hours per VIN. The lookup is on the interactive path, so it has a hard 3-second timeout; on failure the UI shows "coverage unavailable" and the technician proceeds. Lookup is available to Professional and Enterprise plans.

**Phase 3: automated claims.** For Enterprise tenants, a completed work order of type `warranty` triggers a claim workflow (FR-INT-012, FR-INT-013). The workflow assembles the claim from the work order (complaint, cause and correction, parts, labor hours, failure photos), validates it against the OEM's required fields, submits it, records the OEM claim number, and then polls for status every 6 hours for up to 90 days. Status changes (`submitted`, `approved`, `rejected`, `paid`) update the `WarrantyClaim` and publish `tw.integration.warranty-claim-updated.v1`. Payment amounts feed the warranty recovery report (FR-ANL-024). Rejections are surfaced as tasks, not retried; a human decides whether to resubmit.

**Figure 12.4 — OEM warranty lookup (P2) and claim submission (P3)**

```mermaid
sequenceDiagram
    autonumber
    participant U as Technician or supervisor
    participant W as workorder-service
    participant H as integration-hub
    participant O as OEM warranty API
    participant M as MSK
    rect rgb(245, 245, 245)
    Note over U,O: Phase 2 coverage lookup
    U->>W: Open work order for asset with VIN
    W->>H: LookupCoverage(vin)
    H->>H: Check Valkey cache (24 h)
    H->>O: GET coverage by VIN (3 s timeout)
    O-->>H: Coverage terms, expiry, mileage limit
    H-->>W: Coverage summary
    W-->>U: Show warranty banner
    end
    rect rgb(235, 245, 255)
    Note over U,O: Phase 3 automated claim
    W->>M: tw.workorder.completed.v1 (type warranty)
    M->>H: Consume completion event
    H->>W: GetWorkOrder with lines, labor, photos
    W-->>H: Claim source data
    H->>O: POST claim
    O-->>H: Claim number, status submitted
    H->>M: tw.integration.warranty-claim-updated.v1
    loop Every 6 hours up to 90 days
        H->>O: GET claim status
        O-->>H: Status (approved, rejected, paid)
        H->>M: tw.integration.warranty-claim-updated.v1
    end
    end
```

Figure 12.4 shows both phases of the OEM integration side by side. The lookup is synchronous and best effort; the claim path is asynchronous, driven by a domain event, and durable. The two OEMs differ in payload but share the same hub workflow, so the second connector is mostly a mapping exercise.

### 12.6 Parts Punchout (Axlewright)

Axlewright Parts Supply offers cXML punchout (IR-015), which lets a purchasing user browse the supplier's catalog inside the supplier's own site and return a cart to the Platform (FR-PUR-020, FR-INT-014). It is a Phase 3 capability for Professional and Enterprise tenants. The flow has four steps. The Platform sends a `PunchOutSetupRequest` with the tenant's shared secret and a buyer cookie; Axlewright answers with a one-time start URL; the user's browser opens that URL in a frame or new tab; and on checkout Axlewright posts a `PunchOutOrderMessage` back to a callback endpoint on the hub, carrying the cart lines. The hub validates the buyer cookie, converts the cart into a draft purchase order in purchasing-service (with part numbers matched to the tenant's catalog or created as description-only lines) and returns the user to the PO screen. The draft then follows the ordinary approval thresholds: under $2,500 auto-approved, $2,500 to $10,000 by a Purchasing Approver, and over $10,000 by a Fleet Manager with Finance Viewer sign-off. Prices in the cart are advisory; the three-way match against the eventual invoice uses the PO price.

The callback endpoint is the only inbound surface of the hub. It accepts only `POST` from the supplier's published address ranges, requires the buyer cookie to be unexpired (60 minutes), and rejects a cookie that has already been used.

### 12.7 Platform Providers (Stripe, Auth0, SES, Twilio, FCM and APNs)

Platform providers are global accounts operated by the owning service, not tenant-configured connections.

| Provider | Used by | Purpose | Interface | Key design points |
| --- | --- | --- | --- | --- |
| Stripe Billing (IR-017) | billing-service | Subscriptions, invoices, usage records, dunning | REST and webhooks | Billing is the source of truth for plans; Stripe is the source of truth for payment state. Webhooks are verified by signature, deduplicated by event id and processed idempotently. No card data touches the Platform (CON-04) |
| Stripe Connect Express (IR-018) | marketplace-service | Vendor onboarding and payouts (P3) | REST and webhooks | Vendors onboard through Stripe-hosted flows; the 2.5% fee, capped at $250 per invoice, is applied as an application fee |
| Auth0 (IR-019) | identity-service | Login, MFA, SAML and OIDC federation | OIDC, Management API | One Auth0 tenant, one Auth0 Organization per Tidewater tenant; enterprise connections per customer IdP; contract runs through 2029 (CON-09) |
| Amazon SES (IR-021) | notification-service | Email | SESv2 API, SNS feedback | Configuration set per cell; bounces and complaints consumed from SNS and suppress further sends |
| Twilio Programmable Messaging (IR-022) | notification-service | SMS | REST and status callbacks | Per-tenant message counts feed the SMS overage meter (1,000, 5,000 or 25,000 included per month; $0.02 over) |
| FCM and APNs (IR-023) | notification-service | Push to mobile | HTTP v1 API and APNs HTTP/2 | Device tokens are stored per user device; invalid tokens are pruned on provider feedback |

Three principles govern how these providers are called. **Webhook-first state.** Wherever a provider has a webhook (Stripe, Twilio, SES via SNS), the Platform updates its state from the webhook rather than from the original API response, and treats the API response as provisional. **No provider in the synchronous path of core work.** A work order can be created, a DVIR submitted and a PM generated while Stripe, Twilio, SES and Auth0's Management API are all unavailable (NFR-AVL-005). Only login depends on Auth0 being reachable, and an already-issued token continues to work until it expires. **Provider-neutral interfaces.** Each of these capabilities sits behind a Kotlin interface (`EmailSender`, `SmsSender`, `PushSender`, `PaymentGateway`), so replacing a provider is an adapter change.

**Stripe usage reporting** deserves one note. billing-service computes the billable vehicle high-water mark daily and reports it to Stripe once per billing period as a usage record, plus a monthly true-up for growth. Report calls carry an idempotency key derived from the tenant and period, so a retried job cannot double-bill (FR-BIL-009, ADR-015). The flow is documented in section 9.7.

### 12.8 Classic Integration During Migration

Tidewater Classic stays in the Ashburn colocation facility until 2028-06-30 (CON-02) and is read-only until 2028-09-30. For the 180 or more customers who will migrate, and for the period when a customer is partly on each system, three integrations matter.

**Extraction link.** migration-service, a regional service, reads Classic data over redundant IPsec Site-to-Site VPN tunnels between the us-east-2 migration VPC and the Ashburn facility. Each Classic customer has one SQL Server database; the hub-side extractor connects with a read-only SQL login created per customer for the migration window, pulls data table by table in 50,000-row chunks, and writes it to the migration S3 staging prefix as Parquet. Classic's database is never written to from the Platform side, apart from a single `migration_status` flag set at cut-over. Extraction runs against Classic's nightly restore replica, not the production database, to avoid any load on a customer still working in Classic.

**ERP continuity.** Classic customers using ERP exports run Classic's own export jobs. At migration, migration-service reads the existing GL account mappings from Classic, proposes a Platform mapping (FR-INT-005) and runs the first Platform export in shadow mode, writing the file to staging but not delivering it, so the Tenant Admin can compare it with the last Classic export. On cut-over, the Classic export job is disabled and the Platform connection goes live from the Classic watermark, so no work order is exported twice or skipped (FR-MIG-007).

**Rollback window.** For 14 days after cut-over a customer can roll back (FR-MIG-008). The hub's connections are suspended, not deleted, during that window, and any exports performed since cut-over are recorded in the migration run so they can be reversed in the customer's ERP if the customer returns to Classic. After 14 days, the rollback option closes and Classic becomes read-only for that customer (FR-MIG-010).

Tenants migrating also bring their historical work orders (seven years, FR-MIG-009) and PM schedules (FR-PM-019). Those loads do not pass through the public API; migration-service writes through the same domain services' gRPC interfaces with a migration principal, so validation and events behave identically, and it is rate limited separately from customer traffic.

### 12.9 External System Failure Handling

External systems fail more often than internal ones, and their failures are the integration team's to absorb. The hub treats every outbound call with the same policy.

| Mechanism | Setting |
| --- | --- |
| Timeouts | Connect 5 s, read 30 s (3 s for interactive lookups) |
| Retries | Up to 5 attempts for idempotent calls, exponential backoff starting at 2 s with full jitter, honoring `Retry-After` |
| Circuit breaker | Opens at 50% failures over 20 calls in 60 s; half-open probe after 2 minutes; keyed per external system and credential |
| Rate limiting | Client-side token bucket per credential, set to 80% of the vendor's published limit |
| Bulkhead | Separate Temporal task queue and worker pool per connector |
| Poison records | A record that fails validation three times is parked with its error; the run continues |
| Workflow retries | Failed runs retry hourly up to 24 hours (daily imports) or at the next schedule (nightly exports), then page the owner squad if the tenant has Enterprise support |
| Dead letters | Events the hub cannot process go to `tw.integration.dlq.v1`, with the handling described in section 10.14.4 |

Failures are made visible to customers as well as engineers. Each connection has a health state of `healthy`, `degraded` (recent failures or parked records) or `failing` (circuit open or credentials rejected), shown on the integration page and in the admin health view (NFR-OBS-004). A transition to `failing` notifies Tenant Admins and, after 24 hours, the customer success manager. Credential expiry is predicted: OAuth refresh tokens and SFTP keys with known lifetimes raise a warning 14 days before expiry. A tenant with an unreachable external system loses only that integration; work orders, PM, DVIRs and inventory are unaffected (NFR-AVL-005), and the hub catches up from its watermark when the system returns. Operational runbooks exist for each connector, as required of every paging alert (NFR-MAINT-004).

Because customers' own systems break the other direction as well, inbound rejections are handled symmetrically: when the ERP rejects entries for a closed period, the hub parks them, reports counts to the tenant and offers a "re-export after fixing mapping" action that re-queues only parked records.

### 12.10 Integration Catalog Table

The table lists every outside system, its interface, the direction of data, cadence, plan eligibility and phase. The IR identifiers are those of section 16 of the PRD.

| System | IR | Owner | Interface and auth | Direction | Cadence | Plans | Phase |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Ledgerline ERP | IR-008 | integration-hub | REST, OAuth 2.0 | Export | Nightly 02:30 tenant time, on demand | Professional (1 ERP), Enterprise | P1 |
| Bookwright Online | IR-009 | integration-hub | REST, OAuth 2.0 | Export | Nightly 02:30 | Professional (1 ERP), Enterprise | P1 |
| Quarry Financials | IR-010 | integration-hub | SFTP, CSV, SSH key | Export | Nightly | Professional (1 ERP), Enterprise | P2 |
| FuelPath | IR-011 | integration-hub | SFTP, fixed-width file | Import | Daily 04:00 | Professional (1 card), Enterprise | P2 |
| Meridian Fleet Card | IR-012 | integration-hub | REST, API key | Import | Every 4 hours | Professional (1 card), Enterprise | P2 |
| Northline Trucks warranty | IR-013 | integration-hub | REST, API key per account | Lookup (P2), claims (P3) | On demand; status every 6 h | Professional (lookup), Enterprise (claims) | P2 / P3 |
| Corvane Engines warranty | IR-014 | integration-hub | REST, OAuth 2.0 client credentials | Lookup (P2), claims (P3) | On demand; status every 6 h | Professional (lookup), Enterprise (claims) | P2 / P3 |
| Axlewright Parts Supply | IR-015 | integration-hub | cXML punchout, shared secret | Bidirectional | On demand | Professional, Enterprise | P3 |
| VIN decoding service | IR-016 | asset-service | REST | Lookup | On asset create | All | P0 |
| Stripe Billing | IR-017 | billing-service | REST and webhooks | Bidirectional | Continuous | Platform | P1 |
| Stripe Connect | IR-018 | marketplace-service | REST and webhooks | Bidirectional | Continuous | Marketplace | P3 |
| Auth0 and customer IdPs | IR-019 | identity-service | OIDC, SAML 2.0, Management API | Bidirectional | Continuous | Professional, Enterprise (SSO) | P1 |
| SCIM client IdPs | IR-020 | identity-service | SCIM 2.0, bearer token | Inbound | Per IdP push | Enterprise | P2 |
| Amazon SES | IR-021 | notification-service | SESv2, SNS | Outbound | Continuous | All | P0 |
| Twilio | IR-022 | notification-service | REST, status callbacks | Outbound | Continuous | All (included volumes) | P1 |
| FCM and APNs | IR-023 | notification-service | HTTP v1, HTTP/2 | Outbound | Continuous | All | P1 |
| Tidewater public REST API | IR-024 | Kong, cell services | REST, OAuth 2.0 or API key | Inbound | Plan limit | Essentials (read), Professional, Enterprise | P2 |
| Tidewater webhooks | IR-025 | notification-service | HTTPS, HMAC-SHA256 | Outbound | Event-driven | Professional (10), Enterprise (50) | P2 |

The five telematics vendors, IR-001 to IR-007, are specified in section 10.3. The table gives the Platform a single place where support can ask "what does this tenant have connected, and to what?", and it is the basis of the `IntegrationConnection.system` enumeration. Adding a system to the catalog requires an entry here, an IR in the PRD, a runbook, a Secrets Manager path convention and an owner squad (Integrations for hub connectors, Platform for provider integrations).


## 13. Security Architecture

This section defines how the Tidewater Fleet Platform protects tenant data, regulatory records and the integrity of the telematics pipeline. It is written for the security reviewer (Hamid Farzan, CISO), for the squads that implement controls, and for the SOC 2 auditor who will map controls to evidence in section 16.1. Identity and access are detailed in section 14, tenant isolation in section 15 and compliance controls in section 16. The numbers used here come from the PRD security requirements NFR-SEC-001 to NFR-SEC-012 and are restated where they matter.

### 13.1 Security Principles

The platform follows eight principles. Each is a design rule that reviewers can test, not a slogan, and each maps to at least one mechanism described later in this part.

| # | Principle | What it means in practice | Main mechanism |
| --- | --- | --- | --- |
| SP-1 | Tenant context is mandatory | No data access path exists without a tenant identifier derived from a verified credential, never from a client-supplied field alone | JWT claims, service guards, RLS (ADR-002) |
| SP-2 | Defense in depth | Every isolation or authentication control has at least one independent control behind it | Section 15.1 layers |
| SP-3 | Least privilege everywhere | Human users, services, CI pipelines and Tidewater staff receive only the permissions their task needs, scoped and time-limited | OpenFGA (ADR-010), IAM roles for service accounts, break-glass |
| SP-4 | Zero trust inside the network | Network position grants nothing; every service call is mutually authenticated and authorized | Linkerd mTLS, service identity tokens |
| SP-5 | Encrypt everything, separate keys by purpose | TLS in transit, AES-256 at rest, per-tenant keys for attachments | AWS KMS, envelope encryption |
| SP-6 | Records that matter are tamper-evident | Compliance and audit records are hash-chained and stored write-once | ADR-019, S3 Object Lock |
| SP-7 | Secure by default, configurable by exception | Defaults are the strict value; relaxations are explicit, audited tenant settings | Tenant settings, entitlement checks |
| SP-8 | Detect and prove | Every security-relevant decision emits an audit event or a metric, so that the control can be proven to an auditor | audit-service, evidence pipeline (Figure 16.2) |

Two corollaries shape day-to-day engineering. First, a missing tenant context is a fault, not a default: a database session with no `app.tenant_id` set returns zero rows rather than all rows (section 15.3). Second, security controls are owned by the Platform squad (identity-service, authz-service, tenant-service, infrastructure) and the Compliance squad (audit-service, compliance-service), but every squad is accountable for applying them in its own services. The Platform squad publishes a service template that bakes in the guards, the gRPC interceptors, the logging redaction filters and the dependency policies, so that a new service starts compliant.

The security organization consists of the CISO, a security engineering team of five and an embedded security champion in each of the eight squads. Champions review threat-model deltas for their squad's changes and own the closure of findings in their services. The security review board meets weekly, approves any new external integration and any new data classification, and records its decisions as numbered items in the architecture change log.

### 13.2 Threat Model (THR-01 – THR-18)

The threat model uses STRIDE (Spoofing, Tampering, Repudiation, Information disclosure, Denial of service, Elevation of privilege) applied to the data flow diagram in Figure 13.1. It was produced in the Platform and Compliance squads' design workshops between June and September 2026 and is reviewed whenever a trust boundary changes, and at least twice a year alongside the regional failover game day (section 20.7).

Six trust boundaries structure the analysis. TB-1 is the internet boundary at CloudFront and the AWS WAF. TB-2 is the edge boundary at Kong Gateway on EKS, where credentials are verified and tenant context is derived. TB-3 separates the control plane from the cells. TB-4 separates a cell from the regional shared services (telematics, analytics, audit, migration). TB-5 separates all of the platform from third-party systems (telematics vendors, ERPs, Stripe, Auth0, messaging providers). TB-6 is the boundary around the mobile device, which Tidewater does not control.

**Figure 13.1 — Data flow diagram with trust boundaries**

```mermaid
flowchart LR
    subgraph TB1["TB-1 Internet"]
        USR["Web users and drivers"]
        MOB["Mobile app (TB-6 device)"]
        VND["Marketplace vendors"]
        DEV["Keelson KT-400 devices"]
        VWH["Brightwater, Northline, Gannet, Ridgeback clouds"]
        IDP["Customer IdPs"]
    end
    subgraph TB2["TB-2 Edge"]
        CF["CloudFront and WAF"]
        KONG["Kong Gateway"]
        EMQX["EMQX broker (mTLS)"]
        ING["telematics-ingest adapters"]
    end
    subgraph TB3["TB-3 Control plane"]
        IDS["identity-service"]
        AZS["authz-service (OpenFGA)"]
        TNS["tenant-service"]
        MKS["marketplace-service"]
        BIL["billing-service"]
        CPDB[("Aurora control, authz, marketplace")]
    end
    subgraph TB4["TB-4 Cell and regional"]
        BFF["web-bff"]
        SVC["Domain services"]
        CELLDB[("Aurora cell with RLS")]
        MSK[("Amazon MSK")]
        NRM["telematics-normalizer"]
        AUD["audit-service"]
        S3[("S3 raw, attachments, Object Lock")]
        CH[("ClickHouse Cloud")]
    end
    subgraph TB5["TB-5 Third parties"]
        A0["Auth0"]
        STR["Stripe"]
        MSG["SES, Twilio, FCM and APNs"]
        ERP["ERPs, fuel cards, OEM portals"]
    end
    USR --> CF
    MOB --> CF
    VND --> CF
    CF --> KONG
    KONG --> BFF
    KONG --> SVC
    KONG --> IDS
    KONG --> MKS
    IDS <--> A0
    A0 <--> IDP
    DEV --> EMQX
    VWH --> ING
    EMQX --> ING
    ING --> MSK
    MSK --> NRM
    NRM --> CH
    NRM --> MSK
    BFF --> SVC
    SVC --> CELLDB
    SVC --> MSK
    SVC --> AZS
    AZS --> CPDB
    IDS --> CPDB
    TNS --> CPDB
    BIL <--> STR
    SVC --> S3
    MSK --> AUD
    AUD --> S3
    SVC --> MSG
    SVC <--> ERP
```

The diagram shows that every request from the internet crosses TB-1 into TB-2 before it reaches any service, and that device and vendor telemetry takes a separate path through EMQX and the ingest adapters rather than through Kong. The control plane holds credentials and routing and is never in the data path for work order or DVIR records. The audit-service consumes the event backbone as a terminal consumer, so that a compromise of a domain service cannot rewrite the audit trail (THR-11, THR-16). Flows to third parties leave from cell services through egress controls described in section 13.3.

The register below lists the eighteen threats. Ratings use likelihood (L) and impact (I) on a three-level scale, and the residual column states the rating after the listed controls. All residual ratings are accepted by the CISO as low or medium; none is high.

| ID | Threat | STRIDE | Boundary | L / I | Primary controls | Residual |
| --- | --- | --- | --- | --- | --- | --- |
| THR-01 | Cross-tenant read by guessing or enumerating record IDs | Information disclosure | TB-2, TB-4 | M / H | ULID identifiers with type prefix, composite key `(tenant_id, id)`, RLS, 404 not 403 on foreign IDs, security alert (QAS-06) | Low |
| THR-02 | RLS bypass because a query runs without tenant context | Elevation of privilege | TB-4 | L / H | `SET LOCAL app.tenant_id` in the transaction interceptor, non-owner database role, `FORCE ROW LEVEL SECURITY`, CI tests for missing context | Low |
| THR-03 | Stolen or lost mobile device with offline data | Information disclosure | TB-6 | M / M | Encrypted WatermelonDB store, device-bound keys, remote revoke, 72-hour offline authorization limit, biometric unlock | Medium |
| THR-04 | Telematics spoofing with a forged or stolen Keelson client certificate | Spoofing | TB-2 | L / M | Per-device client certificates from a private CA, EMQX ACL by device ID, certificate revocation, anomaly checks in the normalizer | Low |
| THR-05 | Replay of a captured Brightwater webhook | Spoofing, Tampering | TB-2 | M / L | HMAC signature with timestamp window, dedup keys in Valkey for 24 hours, source IP allow-list | Low |
| THR-06 | Leak of a Gannet account credential held by Tidewater | Information disclosure | TB-5 | L / M | Credentials in Secrets Manager referenced by `credentials_ref`, per-tenant rotation (FR-TEL-023), no credential in logs | Low |
| THR-07 | Leak or abuse of a tenant API key | Spoofing, Elevation of privilege | TB-1 | M / M | Scoped tenant-bound keys, hashed at rest, shown once, expiry at 365 days or less, revocation effective within 60 seconds (QAS-20), last-used tracking | Low |
| THR-08 | Webhook SSRF through a customer-supplied URL | Elevation of privilege | TB-5 | M / H | Egress proxy with deny-list for private ranges and link-local addresses, DNS pinning, HTTPS only, no redirects followed | Low |
| THR-09 | Theft of a SCIM bearer token | Spoofing | TB-1 | L / H | Token scoped to one tenant and to the SCIM endpoint, hashed at rest, 180-day rotation, IP allow-list option, provisioning audit events | Low |
| THR-10 | Vendor user escalates into fleet data | Elevation of privilege | TB-3 | M / H | Separate Vendor User role, vendor portal API with its own authorization model, OpenFGA relation checks, tenant data referenced not copied (ADR-016, FR-MKT-022) | Low |
| THR-11 | Insider access by Tidewater staff to customer data | Information disclosure | TB-3, TB-4 | L / H | No standing production access, customer-consented support sessions (FR-TEN-013), break-glass with dual approval, session recording, quarterly access reviews | Medium |
| THR-12 | Ransomware or destructive action against S3 | Tampering, Denial of service | TB-4 | L / H | Object Lock compliance mode for audit and compliance buckets, versioning, MFA delete on management accounts, cross-region copy, separate backup account | Low |
| THR-13 | Log injection of personal data or forged log lines | Tampering, Information disclosure | TB-4 | M / L | Structured JSON logging only, field allow-lists, redaction filters, no free-text user input as message templates | Low |
| THR-14 | Dependency supply-chain compromise | Tampering | Build | M / H | Snyk, Trivy, Cosign signature verification at admission, pinned digests, private mirror, SBOM per image | Medium |
| THR-15 | Distributed denial of service against ingest or API | Denial of service | TB-1, TB-2 | M / M | CloudFront and WAF rate rules, Kong per-tenant limits, ingest autoscaling with Karpenter, vendor retry semantics | Low |
| THR-16 | Tampering with DVIR or other compliance records | Tampering, Repudiation | TB-4 | L / H | Append-only compliance tables, hash chain, S3 Object Lock, daily verification (QAS-15), signed submissions | Low |
| THR-17 | Marketplace invoice fraud (altered bank details or forged invoices) | Spoofing, Tampering | TB-3 | M / M | Stripe Connect Express onboarding with KYC, payout details never editable through Tidewater, invoice-to-quote binding, dual approval above threshold, vendor verification (FR-MKT-002) | Medium |
| THR-18 | Exposure of Temporal workflow history | Information disclosure | TB-4 | L / M | Payload codec encrypting workflow inputs with a KMS-backed data converter, ids not payloads in histories, namespace per region, restricted Temporal UI | Low |

Several of these deserve a brief rationale beyond the table.

**THR-01 and THR-02** are the threats that make cross-tenant exposure the single most damaging failure for the business, which is why isolation is enforced in at least six independent layers (section 15.1). A request for another tenant's record by identifier returns 404, writes an audit event of type `security.cross_tenant_probe` and raises a security alert when more than five such probes occur from one principal within ten minutes. Returning 404 rather than 403 avoids confirming that the identifier exists.

**THR-03** is rated medium after controls because the offline window of 72 hours is a deliberate product decision (DRV-04). The residual risk is accepted on the basis that the local store is encrypted with a key held in the iOS Keychain or Android Keystore, that the cache is limited to the technician's own assignments (up to 2,000 work orders), and that an administrator can revoke the device so that the next network contact wipes the store (section 13.7).

**THR-11** is medium because no technical control completely removes a trusted employee's capability. The compensating controls are procedural and detective: every support session is recorded, every access event is a customer-visible audit entry, and quarterly access reviews are evidence for SOC 2 (section 16.1).

**THR-14** is medium because the platform consumes several hundred open source packages across Kotlin, Go and TypeScript. The mitigation focuses on making compromise visible and bounded: images are built from pinned base images, signatures are verified before a pod is admitted, and new dependencies with fewer than a defined number of maintainers or releases require security champion approval.

**THR-17** exists only from Phase 3, when payments run through the platform with Stripe Connect Express (ADR-015). Until then the marketplace records quotes and invoices without moving money (FR-MKT-016 is a P3 requirement), so fraud exposure is limited to forged invoice documents, which are bound to an accepted quote and a work order.

### 13.3 Network Security

The network design is detailed in section 17.2. This section states the security requirements the topology must satisfy.

**Perimeter.** All public traffic enters through Amazon CloudFront and AWS WAF in front of Kong Gateway 3 on EKS. WAF runs the AWS managed rule groups (core rule set, known bad inputs, IP reputation) plus Tidewater rules: a rate-based rule of 2,000 requests per five minutes per source IP on authentication paths, a geo rule that blocks traffic from sanctioned jurisdictions, and a body-size limit of 10 MB on API paths other than attachment uploads. Attachments never pass through Kong; clients upload directly to S3 with presigned URLs scoped to one object key, one content type and a 15-minute expiry.

**TLS.** TLS 1.2 is the minimum and TLS 1.3 is preferred (NFR-SEC-001). The CloudFront and Kong listeners accept only modern cipher suites with forward secrecy; HSTS is set with a one-year max-age on `tidewater.app` and all tenant subdomains. Certificates are issued by AWS Certificate Manager for edge endpoints and renewed automatically. The EMQX listener requires mutual TLS with TLS 1.2 or later.

**East-west traffic.** Linkerd 2 provides mTLS between all meshed pods, with workload identities derived from Kubernetes service accounts and certificates rotated every 24 hours. Authorization policies deny by default: a service can call another only when a `Server` and `AuthorizationPolicy` resource explicitly allows its identity. Calls between the control plane and a cell traverse VPC peering or Transit Gateway attachments with security groups that allow only the gRPC ports of the specific services involved.

**Segmentation.** Each cell has its own VPC with three availability zones and private subnets for compute and data. Data stores (Aurora, MSK, OpenSearch, ElastiCache for Valkey) accept connections only from the cell's EKS node security group. The control plane, regional shared services and each cell are separate Kubernetes clusters, so a pod escape in one cell does not reach another cell's network. ClickHouse Cloud is reached only through AWS PrivateLink; it has no public endpoint enabled.

**Egress.** Outbound traffic from cell and regional workloads leaves through NAT gateways in each availability zone. Two egress paths exist. Platform providers (Stripe, Auth0, SES, Twilio, FCM and APNs) are reached by services directly, with network policies allowing only the provider hostnames resolved through a managed allow-list. Customer-supplied destinations, which means outbound webhooks and customer S3 export, are reached only through an egress proxy that resolves DNS itself, rejects private, loopback and link-local address ranges (including the cloud metadata address), pins the resolved address for the connection and refuses redirects. This is the primary control for THR-08.

**Administrative access.** No bastion hosts and no SSH. Engineers reach clusters through AWS IAM Identity Center federated to the corporate IdP, with short-lived credentials, and reach databases only through an SSM-based session that is recorded. Production access follows section 14.7.

**Threat detection.** AWS GuardDuty, Security Hub and VPC Flow Logs are enabled in every account. GuardDuty findings of high severity page the security on-call within five minutes. Kubernetes audit logs and runtime events are shipped to the security log archive account, which engineering cannot modify.

### 13.4 Encryption and Key Management

All data is encrypted in transit and at rest (NFR-SEC-001, NFR-SEC-002). At rest, every store uses AES-256 with keys managed in AWS KMS. Attachments additionally use per-tenant data keys through envelope encryption (NFR-TEN-004), so that cryptographic deletion of a tenant's attachments is possible at offboarding.

**Key hierarchy.** KMS keys are separated by region and by purpose, so that a policy mistake on one key cannot expose an unrelated class of data. The purposes are: database (Aurora), streaming (MSK), object storage (S3 general), compliance records (S3 Object Lock buckets), telematics raw landing, search and cache (OpenSearch and Valkey), secrets (Secrets Manager), and tenant attachment keys. Each purpose has a customer-managed key per region (us-east-2, us-west-2, and ca-central-1 from P3). Keys are never shared across regions; replicated data is re-encrypted under the destination region's key, which is how Aurora Global Database and S3 replication are configured for the us-west-2 standby (ADR-017).

**Tenant attachment keys.** Each tenant has a tenant master key reference in the control plane, backed by a KMS key in the tenant's region. Attachment objects are encrypted with a data key generated by `GenerateDataKey` under the tenant's key, wrapped, and stored in the object's metadata. The S3 bucket policy requires SSE-KMS, and the key policy allows decryption only to the cell's attachment role with an encryption context of `tenant_id` and `cell_id`. A request for a tenant's object using another tenant's context fails at KMS even if the S3 policy were misconfigured. Using one KMS key per tenant would hit KMS key quotas at 600 tenants and add cost, so the platform uses one KMS key per cell and purpose and relies on the encryption context to bind data keys to tenants; the wrapped data key per tenant is held in the control plane tenant registry and rotated annually by re-wrapping.

**Rotation.** KMS automatic annual rotation is enabled on all symmetric keys. Tenant data keys are re-wrapped annually and on demand at the request of an Enterprise tenant. Auth0 signing keys rotate under Auth0's schedule and are fetched through the JWKS endpoint with a five-minute cache. The internal JWT signing keys of identity-service rotate every 90 days with a 7-day overlap window.

**Figure 13.2 — Key hierarchy**

```mermaid
flowchart TB
    ROOT["AWS KMS (FIPS 140 validated HSMs)"]
    subgraph R1["us-east-2 keys"]
        K1["cmk-db-use2 (Aurora)"]
        K2["cmk-stream-use2 (MSK)"]
        K3["cmk-s3-use2 (general objects)"]
        K4["cmk-compliance-use2 (Object Lock buckets)"]
        K5["cmk-telemetry-use2 (raw landing)"]
        K6["cmk-secrets-use2 (Secrets Manager)"]
        K7["cmk-attach-use2c01 (cell attachments)"]
    end
    subgraph R2["us-west-2 keys (DR)"]
        K8["cmk-db-usw2"]
        K9["cmk-s3-usw2"]
        K10["cmk-compliance-usw2"]
    end
    subgraph R3["ca-central-1 keys (P3)"]
        K11["cmk-db-cac1"]
        K12["cmk-attach-cac1c01"]
    end
    DK["Per-tenant data keys (wrapped, encryption context tenant_id and cell_id)"]
    OBJ["Attachment objects (SSE-KMS, envelope encrypted)"]
    DBS["Encrypted storage volumes and snapshots"]
    ROOT --> K1
    ROOT --> K2
    ROOT --> K3
    ROOT --> K4
    ROOT --> K5
    ROOT --> K6
    ROOT --> K7
    ROOT --> K8
    ROOT --> K9
    ROOT --> K10
    ROOT -.-> K11
    ROOT -.-> K12
    K7 --> DK
    K12 -.-> DK
    DK --> OBJ
    K1 --> DBS
    K8 --> DBS
    K1 -. "re-encrypt on replicate" .-> K8
    K4 -. "replicate" .-> K10
```

The figure shows that keys are regional and purpose-specific, that the attachment hierarchy has a third level of per-tenant data keys under a per-cell key, and that cross-region replication re-encrypts under the destination region's key rather than sharing key material. Dashed lines to ca-central-1 are Phase 3 and match the region-pinned cell design of ADR-020. The compliance key is distinct from the general object key so that its policy can deny administrative deletion and so that its use appears as a separate stream in CloudTrail.

**Key policy rules.** Key administrators and key users are disjoint roles. No human principal has `kms:Decrypt` on production data keys; decryption occurs only through service roles. Disabling or scheduling deletion of any production key requires two approvers and triggers a page. Key deletion has a 30-day waiting period, which is longer than the 7-day minimum, to allow detection of malicious or mistaken deletion.

**Application-level encryption.** Beyond storage encryption, three fields are encrypted at the application layer with a KMS data key before they reach the database: integration credentials references (only the reference is stored; the secret itself is in Secrets Manager), driver phone numbers used for SMS, and API key hashes (stored as salted SHA-256 digests of the 256-bit secret, never reversible). Vehicle location data is not application-encrypted, but its visibility is restricted by authorization (NFR-PRIV-001).

**Transport for events.** MSK clients authenticate with IAM and encrypt with TLS. Event payloads on the backbone do not carry secrets or credentials. Personal data in events is limited to identifiers; names and emails are resolved at the consumer from identity-service where needed.

### 13.5 Secrets Management

No secret appears in source code, container images, Helm values or Terraform state in clear text (NFR-SEC-012). The mechanisms are:

| Secret class | Store | Delivery to workload | Rotation |
| --- | --- | --- | --- |
| Database credentials (Aurora) | AWS Secrets Manager, managed rotation | External Secrets Operator syncs to a Kubernetes Secret; services also support IAM database authentication | 30 days, dual-user rotation with no downtime |
| Third-party API keys (Stripe, Twilio, Auth0 management API, SES SMTP) | Secrets Manager | External Secrets Operator | 90 days or at provider-supported cadence |
| Tenant integration credentials (Gannet, Ledgerline, Bookwright, FuelPath, Meridian, OEM portals) | Secrets Manager, one secret per connection, referenced by `credentials_ref` | Fetched at job start by integration-hub or telematics-ingest, cached in memory for the job only | On tenant request, on staff offboarding, and on suspected leak (FR-TEL-023) |
| Webhook signing secrets (customer endpoints) | Secrets Manager, referenced by `secret_ref` on `WebhookEndpoint` | Fetched by notification-service | Customer-initiated with 24-hour overlap |
| mTLS client certificates for Keelson devices | Private CA (AWS Private CA) | Provisioned to devices at manufacture or enrollment | Per device lifetime of two years, with revocation list |
| CI/CD secrets | GitHub Actions OIDC federation to AWS roles | No long-lived keys; role assumption per job | Not applicable (short-lived tokens) |

External Secrets Operator polls Secrets Manager every five minutes and updates Kubernetes Secrets, which services read from mounted files rather than environment variables so that a value change does not require a restart where the library supports reload. Kubernetes Secrets are encrypted at rest with a KMS envelope key on every EKS cluster.

Secret scanning runs in three places: a pre-commit hook for engineers, a GitHub push-protection rule on every repository, and a nightly scan of container images in the registry. A detected secret is treated as compromised: the owner rotates it within 24 hours regardless of whether the repository is private.

Tenant integration credentials deserve extra care because they are the platform's most sensitive third-party material (THR-06). They are accessed through a narrow broker interface in integration-hub and telematics-ingest, never returned in API responses and never logged. Every read of a secret by a service role emits a CloudTrail event, and anomalous read volume (more than ten times the 30-day baseline) raises an alert.

### 13.6 Application Security and Secure SDLC

**Secure development lifecycle.** The pipeline described in section 18.2 contains the following gates. A change cannot merge unless each passes.

| Stage | Control | Tool | Blocking threshold |
| --- | --- | --- | --- |
| Pre-commit | Secret and lint checks | gitleaks, ktlint, golangci-lint, ESLint | Any secret finding |
| Pull request | Static analysis | CodeQL and Semgrep rule packs for Kotlin, Go and TypeScript | New high or critical findings |
| Pull request | Dependency scanning | Snyk | New critical or high vulnerability with a fix available |
| Pull request | Isolation tests | Cross-tenant test suite (section 15.5) | Any failure |
| Pull request | Schema compatibility | Apicurio compatibility check (ADR-005) | Any incompatible change |
| Build | Image scanning | Trivy | Critical findings, or high findings older than the SLA |
| Build | Signing and SBOM | Cosign, Syft | Unsigned image is not admitted to any cluster |
| Pre-release | Dynamic scanning | OWASP ZAP against the staging environment | New high findings |
| Release | Approval | Two-person review for security-sensitive paths | Missing approval from a code owner |

Code owners files require review by a Platform squad member for changes to identity, authorization, tenant context, encryption or audit code. A change touching those paths cannot be self-approved even by the author's tech lead.

**Vulnerability management.** Remediation times follow NFR-SEC-007: critical vulnerabilities are fixed within 7 days, high within 30 days and medium within 90 days of confirmation. The clock starts when a finding is triaged as applicable, not when it is published. Findings that cannot be fixed in time need a time-limited exception signed by the CISO, recorded in the risk register and reviewed monthly. Dependency updates are automated weekly with Renovate; base images are rebuilt weekly even without code changes.

**Penetration testing.** An independent third party performs an annual penetration test, and an additional test occurs before general availability in 2027-05 (NFR-SEC-008). The scope covers the web application, the public REST API, the vendor portal, the mobile app, the SCIM endpoint, the MQTT and webhook ingest paths, and tenant isolation specifically. A bug bounty is scheduled for after GA; before that a vulnerability disclosure policy and `security.txt` are published at `tidewater.app`.

**Application-level protections.**

- **Input handling.** All inputs are validated against schemas: OpenAPI 3.1 for REST, the GraphQL schema for the BFF and protobuf for gRPC. jOOQ parameterized queries are mandatory; string-built SQL is blocked by a static rule.
- **Output encoding.** The React web app escapes output by default; `dangerouslySetInnerHTML` is prohibited by lint except in one reviewed component that renders sanitized rich text.
- **CSRF.** The web app uses same-site cookies for session and a double-submit token on state-changing requests; the REST API uses bearer tokens and is not cookie-authenticated.
- **CORS.** The API allows only tenant subdomains of `tidewater.app` and registered origins of customer applications.
- **Content security.** A strict Content Security Policy with nonces, `frame-ancestors 'none'`, and Subresource Integrity for third-party scripts.
- **File uploads.** Uploaded attachments are scanned for malware by an asynchronous scanner (ClamAV workers) before they become downloadable (DR-018); files are served from a separate domain with `Content-Disposition: attachment` for non-image types.
- **Rate limiting and abuse controls.** Authentication endpoints are rate-limited per account and per IP with progressive delays; password reset flows are uniform in response timing.
- **Dependency policy.** Libraries with an AGPL license are prohibited in the distributed mobile app (CON-10) and flagged for review elsewhere.

**Logging hygiene.** Application logs use structured JSON through a shared library that applies field allow-lists and redaction patterns for emails, phone numbers, VINs in free text, tokens and card-like numbers. User-controlled strings are never used as the log message template (THR-13). Logs are retained for 30 days hot in Loki and one year in the archive (section 19.2).

### 13.7 Mobile Device Security

The React Native app serves technicians and drivers on iOS 16+ and Android 11+, including rugged devices (CON-08, ADR-012). It stores work orders and parts records locally to support the 72-hour offline window, which makes the device a point of exposure (THR-03).

**Local data protection.** The WatermelonDB SQLite database is encrypted with SQLCipher using a 256-bit key generated at first sign-in and stored in the iOS Keychain (accessible after first unlock, this device only) or the Android Keystore (hardware-backed where available). Photos awaiting upload are stored in the app's private directory and encrypted with the same key. Local caches are limited to the technician's scope: up to 2,000 work orders, 20,000 parts records and 12 months of history for assigned assets. Driver users cache only their assigned vehicles and their own DVIRs.

**Authentication on device.** Sign-in uses the system browser with Authorization Code and PKCE through Auth0 (section 14.2); the app never handles the user's password for SSO accounts. The refresh token lasts 30 days and is rotated on use; reuse of a rotated token revokes the whole token family. Offline authorization is valid for the 72-hour offline window: after 72 hours without connectivity the app requires re-authentication before further sync, and the cached authorization snapshot (roles and scopes from OpenFGA, signed by authz-service) expires. Biometric or device passcode unlock is required to open the app after five minutes in the background; administrators can shorten this interval per tenant.

**Device lifecycle.** Each installation registers a device record with a public key. Tenant administrators can see registered devices and revoke one, which invalidates its refresh token family immediately and queues a wipe command. When the device next contacts the platform, the app deletes its local database and key. If a device is lost while offline, the data remains encrypted and the authorization snapshot expires at 72 hours; the pending offline changes on that device are lost, which is the accepted trade-off. Managed configuration for MDM-deployed devices (FR-MOB-022, P2) allows customers to enforce passcode policy and remote wipe through their own MDM.

**Platform hardening.**

- Certificate pinning to `api.tidewater.app` with two pinned public keys (current and backup); pin failure blocks sync and logs a security event.
- Jailbreak and root detection raises a warning event and, by tenant setting, blocks sign-in on Enterprise tenants.
- No sensitive data in screenshots on the app switcher (secure window flag), and no sensitive data in push payloads; notifications carry identifiers and a generic title only.
- Release builds are obfuscated (Hermes bytecode, R8) and signed; build provenance is recorded for every store submission.
- Third-party SDKs are limited to Expo modules, Sentry and Firebase Cloud Messaging; each is reviewed for data collection and licensing (CON-10).

**Attachments from the device.** Photos are compressed to 4 MB or less (up to 12 per work order line), uploaded in the background with presigned S3 URLs, and linked after the upload completes. The presigned URL is bound to the tenant prefix and expires in 15 minutes; the device requests a new URL if the upload outlasts that window.

### 13.8 Telematics Ingest Security

The telematics path is the platform's largest inbound surface by message count, and the one where Tidewater cannot choose the protocol (CON-05). Each vendor adapter in telematics-ingest authenticates its source, binds the message to a tenant connection and rejects what it cannot bind. The pipeline itself is described in section 10; this section covers the security controls.

| Vendor | Transport | Authentication | Replay and integrity controls | Related threat |
| --- | --- | --- | --- | --- |
| Keelson KT-400 | MQTT 3.1.1 over TLS to EMQX | Mutual TLS with a per-device client certificate from AWS Private CA; EMQX authorizes publish only to the device's own topic (`keelson/{device_id}/#`) | Device sequence numbers, 24-hour dedup in Valkey, certificate revocation list checked at connect | THR-04 |
| Brightwater BWX-9 | HTTPS webhook to `ingest.tidewater.app` | HMAC-SHA256 signature over the body with a per-connection secret; source IP allow-list published by Brightwater | Signed timestamp with a 5-minute tolerance, batch ID dedup in Valkey for 24 hours | THR-05 |
| Gannet Mobility | Tidewater pulls the Gannet Cloud API | OAuth 2.0 credentials per tenant stored in Secrets Manager | Cursor-based pull; only Tidewater initiates, so there is no inbound surface | THR-06 |
| Ridgeback RB-ELD Pro | RBP v3 over TLS TCP (P3) | TLS with a device certificate; RBP session handshake carries a device ID and a signed nonce | Frame sequence numbers and acknowledgements, 24-hour dedup | THR-04 |
| Northline OEM Connect | HTTPS webhook JSON (P3) | HMAC-SHA256 signature and mutual TLS at the Northline gateway | Signed timestamp, event ID dedup | THR-05 |

**Binding messages to tenants.** A device or webhook identifier by itself never establishes tenancy. The normalizer resolves the vendor device identifier to an asset through the current `DeviceBinding` (section 10.7), and only then attaches `tenant_id` and cell routing. A message from an unbound device is held in the unmatched device queue (FR-TEL-009) and is not visible to any tenant until an administrator binds it. A device bound to a tenant cannot be rebound by another tenant without releasing the existing binding, which is an audited action.

**Plausibility checks.** The normalizer rejects or flags signals that are physically implausible: timestamps more than 24 hours in the future, positions that imply speeds above 150 mph, odometer decreases, and engine hours implying more than 24 per day (FR-AST-008). Implausible signals are stored in the raw archive for forensics but are not promoted to meter readings or fault events. A burst of implausible messages from one certificate raises an alert, which is how a forged client certificate would most likely be detected (THR-04).

**Abuse and capacity protection.** Per-connection rate limits apply at EMQX (publish rate and payload size) and at the webhook receivers (batch of at most 500 records, body at most 2 MB). The ingest edge sits behind WAF rate rules for webhooks and behind network load balancers for MQTT and RBP. Ingest autoscales with Karpenter (section 10.10) to absorb backlog replay at 50,000 messages per second for 15 minutes (DRV-02) without turning legitimate replay into a denial of service for other vendors. Vendors retry on a non-2xx response, so a deliberate short rejection under attack loses no data (NFR-AVL-004).

**Certificate lifecycle.** The private CA issues device certificates with a two-year lifetime. The CA root is offline; an intermediate CA in AWS Private CA signs leaf certificates. When a tenant reports a lost or compromised device, the platform adds the certificate to the revocation list, which EMQX loads every minute, and the device is disconnected on the next control message. Keelson devices buffer 72 hours, so a revoked-then-reissued device recovers its buffered data under the new certificate once it is rebound.

## 14. Identity and Access Management

Identity answers who is calling; authorization answers what that caller may do. The platform separates the two: identity-service and Auth0 establish identity (ADR-011), and authz-service on OpenFGA decides permissions (ADR-010). This separation lets the platform change the identity provider or add a federation without touching permission logic, and lets services check permissions the same way whether the caller arrived from the web, mobile app or public API (FR-IAM-016).

### 14.1 Identity Architecture

**Components.**

| Component | Placement | Role |
| --- | --- | --- |
| Auth0 (Okta Customer Identity) | External SaaS, contract through 2029 (CON-09) | Login, password and breached-password check, MFA, SAML 2.0 and OIDC enterprise connections, one Auth0 organization per tenant |
| identity-service (Kotlin) | Control plane | User records, session management, SAML/OIDC connection configuration, SCIM 2.0 endpoint, API keys, token minting for internal JWTs |
| authz-service (Go, OpenFGA 1.6) | Control plane, read replicas in each cell | Relationship store, check and list-objects APIs |
| tenant-service | Control plane | Tenant and cell registry that identity-service consults to put `tenant_id` and `cell_id` into tokens |
| Aurora PostgreSQL `control` and `authz` | Control plane | Users, API keys, connections; OpenFGA tuples |

**Principals.** Five kinds of principal exist: tenant users (including technicians, managers and admins), drivers, vendor users, API clients (keys and OAuth clients), and services. Drivers may have no email address (FR-IAM-011); they sign in with a tenant-scoped username and a PIN or password, or by SSO where the tenant uses it. Vendor users belong to a vendor profile rather than to a tenant (FR-IAM-015) and have no tenant claim; they carry a `vendor_profile_id` claim instead, which is how the vendor portal prevents access to fleet data (THR-10).

**Token model.** Auth0 issues the initial token. identity-service exchanges it for a Tidewater session JWT signed with the internal key, which is what Kong and the services validate. Claims are:

| Claim | Meaning |
| --- | --- |
| `sub` | User identifier (`usr_` ULID) |
| `tenant_id` | Tenant identifier (`tnt_` ULID); absent for vendor users |
| `cell_id` | Cell code such as `use2-c01`, used by edge routing (section 6.2) |
| `roles` | Short role summary for UI hints only; never used for authorization decisions |
| `amr` | Authentication methods used, including `mfa` |
| `sid` | Session identifier, for revocation |
| `exp`, `iat` | Expiry and issue time |

Access tokens last 15 minutes. The web session cookie is `HttpOnly`, `Secure` and `SameSite=Lax`. Session limits are an absolute 12 hours and an idle timeout of 30 minutes for admin roles and 4 hours for other roles (NFR-SEC-004). Mobile refresh tokens last 30 days and are rotated on use (section 13.7).

**Revocation.** Session revocation uses a deny-list of `sid` values held in Valkey and replicated to every cell, checked by Kong in memory with a one-second refresh. Deactivating a user (FR-IAM-010) writes the deny-list entry and removes the user's OpenFGA tuples. API key revocation follows the same path and takes effect everywhere within 60 seconds (QAS-20); in practice propagation is under five seconds, and the 60-second figure is the alerting threshold.

**Passwords and MFA.** For non-SSO accounts the password policy requires at least 12 characters and a breached-password check at set and at sign-in (NFR-SEC-006). MFA (TOTP, WebAuthn passkeys and SMS as a last-resort fallback) is required for Tenant Owner, Tenant Admin and Finance roles and optional for others (NFR-SEC-003). When a tenant uses SSO, MFA is enforced by the customer's IdP and the `amr` claim is checked: a Tenant Admin session without an `mfa` method in `amr` is limited to read-only actions until step-up completes.

### 14.2 Authentication Flows

Four flows exist: interactive web sign-in, SSO with SAML or OIDC, mobile sign-in, and machine access. Machine access is covered in section 11.2.2 (OAuth 2.0 client credentials and API keys). The SAML flow is shown below because it involves the most parties.

**Figure 14.1 — SAML SSO login**

```mermaid
sequenceDiagram
    autonumber
    participant B as Browser
    participant K as Kong Gateway
    participant A as Auth0
    participant I as Customer IdP
    participant S as identity-service
    participant T as tenant-service
    B->>K: GET https://harlow.tidewater.app
    K-->>B: 302 to Auth0 with organization for the tenant
    B->>A: Authorization request (PKCE, organization)
    A-->>B: 302 to customer IdP SAML endpoint
    B->>I: SAML AuthnRequest
    I-->>B: Sign-in and MFA at customer IdP
    I-->>B: SAML Response (signed assertion)
    B->>A: POST assertion to ACS endpoint
    A->>A: Validate signature, audience and time
    A-->>B: 302 to callback with authorization code
    B->>S: Callback with code and PKCE verifier
    S->>A: Exchange code for ID token
    A-->>S: ID token (idp subject, email, amr)
    S->>T: Resolve tenant and cell for organization
    T-->>S: tenant_id and cell_id
    S->>S: Match or provision user (JIT), create session
    S-->>B: Session cookie and JWT with tenant_id and cell_id
    B->>K: Request with session cookie
    K->>K: Verify JWT, check sid deny-list
    K-->>B: Forward to the cell web-bff
```

The sequence shows that the tenant is established from the Auth0 organization bound to the tenant's subdomain, not from any claim in the assertion, so a customer IdP cannot assert membership in a different tenant. identity-service resolves `tenant_id` and `cell_id` from tenant-service and mints the session JWT; the assertion's attributes only identify the user. When no matching user exists and just-in-time provisioning is enabled (FR-IAM-018, P1), identity-service creates the user with the default role mapped from IdP group claims; otherwise it rejects the login.

**Web sign-in without SSO.** The browser reaches Auth0's hosted login page with the tenant's organization hint. Auth0 validates the password, the breached-password check and MFA, then returns the same code-exchange path as in Figure 14.1 from step 11 onward. Universal Login is branded per tenant.

**Mobile sign-in.** The app opens the system browser (ASWebAuthenticationSession or Custom Tabs) with Authorization Code and PKCE and a tenant slug entered or preloaded from the MDM configuration. On return it receives the session JWT and a rotating refresh token. The app caches an OpenFGA authorization snapshot for the offline window (section 14.4).

**Step-up and sensitive actions.** Actions marked sensitive require a fresh MFA within the last 10 minutes: changing roles, creating API keys, exporting all tenant data, approving purchase orders above $10,000, and starting a break-glass-style support consent. Step-up uses Auth0's `max_age` and `acr_values` parameters.

**Failure and abuse handling.** Five failed sign-ins in ten minutes lock the account for 15 minutes with a notification to the user; Auth0 anomaly detection blocks credential stuffing from known bad IPs. Responses to unknown users and wrong passwords are indistinguishable.

### 14.3 Enterprise Federation and SCIM

**Federation.** Professional and Enterprise tenants can connect SAML 2.0 or OIDC identity providers (FR-IAM-003, FR-IAM-004, P1). A Tenant Admin supplies metadata or discovery URL; identity-service creates an Auth0 enterprise connection attached to the tenant's organization through the Management API, and runs a test login before activation. Attribute mapping covers email, display name, employee ID and group membership; group-to-role mappings translate IdP groups to Tidewater roles and scopes. Tenants may enforce SSO-only sign-in, which disables password login for non-owner users. A Tenant Owner retains a break-glass password plus MFA login so that a misconfigured IdP cannot lock the tenant out; use of it generates a notification to all owners.

**SCIM 2.0.** SCIM is available to Enterprise tenants (FR-IAM-005, P2) and served by identity-service at `https://api.tidewater.app/scim/v2` (section 11.6), not by Auth0. The reason is control: the tenant's roles, scopes and OpenFGA tuples are Tidewater concepts that Auth0 cannot write. Each tenant receives one SCIM bearer token, scoped to its tenant and to the SCIM endpoints only, hashed at rest, shown once and rotated at 180 days (THR-09). Supported resources are `Users` and `Groups`, with the `PATCH` operations that the common IdPs (Entra ID, Okta, Ping) use. Deprovisioning sets the user to inactive, revokes sessions and removes OpenFGA tuples within 60 seconds, which meets the need of P-08 to stop disabling accounts by hand.

**Figure 14.2 — SCIM provisioning**

```mermaid
sequenceDiagram
    autonumber
    participant P as Customer IdP
    participant K as Kong Gateway
    participant S as identity-service
    participant Z as authz-service
    participant D as Aurora control
    participant M as Amazon MSK
    P->>K: POST /scim/v2/Users (bearer token)
    K->>K: Authenticate token, apply SCIM rate limit
    K->>S: Forward with tenant context
    S->>D: Insert user and outbox event in one transaction
    S->>Z: WriteTuples (user to role, scope)
    Z-->>S: Written
    S-->>P: 201 Created with SCIM User resource
    D-->>M: Debezium publishes tw.identity.user-provisioned.v1
    M-->>Z: Consumers update caches
    P->>K: PATCH /scim/v2/Users/{id} (active false)
    K->>S: Forward
    S->>D: Mark inactive and write outbox
    S->>Z: DeleteTuples for user
    S->>S: Add sid values to deny-list
    S-->>P: 200 OK
    D-->>M: Debezium publishes tw.identity.user-deactivated.v1
```

The figure shows two operations. On create, the user row and the outbox event commit in one transaction (ADR-004), the role tuples are written to OpenFGA before the response is returned so that a newly provisioned user can act immediately, and `tw.identity.user-provisioned.v1` is published for downstream consumers such as notification-service and audit-service. On deactivation, tuple deletion and session deny-listing happen before the response so that access is cut off synchronously, while the event follows asynchronously. SCIM writes are idempotent by `externalId`, and the endpoint is limited to 60 requests per minute per tenant to prevent a misbehaving IdP from flooding the control plane.

### 14.4 Authorization Model in OpenFGA

authz-service wraps OpenFGA 1.6 with a Tidewater-specific API so that services call `Check(user, permission, object)` and `ListObjects(user, permission, type)` and never speak the OpenFGA API directly. The model is Zanzibar-style: relationships are tuples, permissions are computed from relations. This was chosen over RBAC tables in each service because roles are scoped to the whole tenant, to locations or to asset groups (FR-IAM-008), and because list queries such as "which work orders may this user see" need efficient reverse lookups (ADR-010).

**Model sketch.** The authorization model defines these types and relations, shown in OpenFGA DSL.

```
model
  schema 1.1
type user
type tenant
  relations
    define owner: [user]
    define admin: [user] or owner
    define member: [user] or admin
type location
  relations
    define tenant: [tenant]
    define supervisor: [user]
    define technician: [user]
    define can_assign_work_order: supervisor or admin from tenant
    define can_work_order: technician or supervisor or admin from tenant
type asset_group
  relations
    define tenant: [tenant]
    define viewer: [user]
type asset
  relations
    define location: [location]
    define group: [asset_group]
    define can_view: member from location or viewer from group
    define can_certify_defect: supervisor from location or technician from location
```

In practice, built-in roles are expressed as permission bundles: a role is an object with a permission list, and a role assignment is a tuple linking a user, a role and a scope (tenant, location or asset group). Evaluating a permission walks from the object through its location and asset group to the assignments that grant it. The tenant boundary is encoded into the model: every object type has a `tenant` relation, and a check on an object whose tenant differs from the caller's tenant fails closed.

**Check path.**

**Figure 14.3 — Authorization check**

```mermaid
sequenceDiagram
    autonumber
    participant W as workorder-service
    participant C as Local check cache
    participant Z as authz-service
    participant F as OpenFGA (cell read replica)
    W->>C: Lookup (user, permission, object, token)
    alt cache hit and token fresh
        C-->>W: allow or deny
    else miss
        W->>Z: gRPC Check with consistency token (deadline 50 ms)
        Z->>F: Check with MINIMIZE_LATENCY or HIGHER_CONSISTENCY
        F-->>Z: allowed true or false
        Z-->>W: Decision and new consistency token
        W->>C: Store decision for 30 s
    end
    alt allowed
        W->>W: Continue request
    else denied
        W-->>W: Return 403 and write audit event
    end
```

The diagram shows the two paths a check can take. Services keep a short-lived in-process cache of decisions (30 seconds, keyed by user, permission, object and consistency token) and call authz-service on a miss with a 50 ms deadline. Authz-service queries a read replica in the caller's cell, using OpenFGA's consistency parameter: default checks use `MINIMIZE_LATENCY`; after a write to the permission model (a role assignment, a revocation) the writer receives a consistency token and requests passing that token use `HIGHER_CONSISTENCY`, so that revocation is visible to the very next request. The p99 target for a check is 15 ms; the deadline is 50 ms, and on timeout the service fails closed with a 503 rather than allowing the action.

**Latency and list queries.** Every API read passes through at least one check, so authorization must stay cheap inside the p95 ≤ 300 ms read budget (NFR-PERF-001). List endpoints do not check each row; they call `ListObjects` once to obtain the permitted scope (location and asset group identifiers) and push it down as a filter into the query alongside RLS. The cache hit rate target is 85 percent.

**Offline snapshot.** For mobile, authz-service produces a signed snapshot of the user's role assignments and scopes, valid for the 72-hour offline window. The sync layer enforces the snapshot on the device; on the server, every pushed change is re-checked against live OpenFGA state, so a revoked technician cannot push offline work after reconnecting beyond what the server accepts (section 9.15).

**Failure behavior.** If authz-service or OpenFGA is unavailable, cached allow decisions remain valid for their 30-second lifetime, and then requests fail closed. Because work orders, PM and DVIR flows depend on authorization, authz-service runs with at least three replicas per cell and a read-replica database, and its availability target is 99.99 percent (it sits in the path of the 99.95 percent Enterprise SLA).

### 14.5 Built-In and Custom Roles

Twelve built-in roles exist (FR-IAM-006, P0): Tenant Owner, Tenant Admin, Fleet Manager, Shop Supervisor, Technician, Parts Clerk, Purchasing Approver, Compliance Officer, Driver, Finance Viewer, Read-Only Auditor and Vendor User. Custom roles are composed from the same permission catalog (FR-IAM-007, P2): Professional tenants can create up to 10, Enterprise tenants an unlimited number.

Permissions are named `<domain>.<resource>.<action>`, for example `workorder.line.log_labor`, `purchasing.po.approve`, `compliance.defect.certify`, `tenant.billing.manage`. The catalog contains about 190 permissions at GA. Built-in roles are immutable global objects (tenant_id null). A custom role is a tenant-owned object whose permission list is validated against the catalog and against entitlement checks (a Professional tenant cannot grant `identity.scim.manage`).

| Role | Typical scope | Example permissions | MFA |
| --- | --- | --- | --- |
| Tenant Owner | Tenant | All, including `tenant.billing.manage`, `tenant.delete` | Required |
| Tenant Admin | Tenant | `identity.user.manage`, `tenant.settings.edit`, `integration.connection.manage`; no billing | Required |
| Fleet Manager | Tenant, location | All maintenance, PM, analytics; `purchasing.po.approve` over $10,000 together with Finance Viewer | Optional |
| Shop Supervisor | Location | `workorder.assign`, `workorder.close`, `workorder.reopen` (30-day window), `compliance.defect.certify` | Optional |
| Technician | Location | `workorder.line.log_labor`, `inventory.part.issue`, `compliance.defect.certify` when qualified | Optional |
| Parts Clerk | Location | `inventory.*` | Optional |
| Purchasing Approver | Location | `purchasing.po.approve` from $2,500 to $10,000 | Optional |
| Compliance Officer | Tenant, location | `compliance.dvir.review`, `compliance.audit_pack.generate` | Optional |
| Driver | Asset group | `compliance.dvir.submit`; read own assigned vehicles' defect status | Optional |
| Finance Viewer | Tenant | Cost reports, `integration.sync.view`; co-signs POs over $10,000 | Required |
| Read-Only Auditor | Tenant, time-boxed | Read compliance records and audit log; expiry up to 90 days (FR-IAM-012, FR-CMP-026) | Optional |
| Vendor User | Vendor profile | Service requests, quotes and invoices addressed to their vendor | Optional |

Role assignments carry `scope_type`, `scope_ids` and optional `expires_at`. Role changes are audited and are step-up protected. The access review report (FR-IAM-017, P2) lists every assignment, last login and last use, and is an evidence source for customers' own audits.

### 14.6 Service-to-Service Identity

Every service call is authenticated at two layers. Linkerd mTLS authenticates the calling workload (service account identity), and a signed service token carries the end-user context.

**Workload identity.** Pods run under Kubernetes service accounts. AWS access uses IAM Roles for Service Accounts (IRSA), with one role per service and least-privilege policies; no node-level instance role grants data access. Linkerd authorization policies list which workload identities may call which gRPC services.

**Propagating the user.** When a user request fans out, web-bff forwards the user's JWT in gRPC metadata. Services validate it against the JWKS of identity-service, check authorization on the user's behalf, and set the tenant context for the database (section 15.2). For background work with no user (Temporal activities, Kafka consumers, schedulers), the service acts under a system principal and takes the tenant from the event's `tenantid` extension attribute; such work still sets `app.tenant_id` per transaction and is recorded with `actor_type = service` in audit events.

**Impersonation rules.** A service may never call another service with a user token it received for a different purpose. A service-to-service call that needs elevated rights (for example billing-service reading tenant status) uses a token minted by identity-service with the `svc` audience, the calling service name, a five-minute lifetime and an explicit permission list.

**Kafka authentication.** MSK access is by IAM authentication with topic-level ACLs: producers can write only their own topics, consumers can read only declared topics. Telematics-ingest can write `tw.telematics.raw.v1` only; audit-service has read on all domain topics and write on none.

### 14.7 Support Access and Break-Glass

Tidewater staff have no standing access to tenant data (SP-3, NFR-SEC-010). Two routes exist.

**Customer-consented support access (FR-TEN-013, P1).** A tenant admin grants support access from the settings page, choosing a duration of 1 to 72 hours and optionally a scope. This creates a time-limited OpenFGA tuple for the named support engineer with the `support_agent` role, which has read access and a defined set of troubleshooting actions but cannot export data, change roles or view billing. Each support action is written to the tenant's audit log with the staff member's identity, visible to the customer in the audit log viewer (FR-TEN-015).

**Break-glass.** For a production incident where consent cannot be obtained quickly, a break-glass role may be assumed by an on-call engineer with approval from a second person (incident commander or CISO). Break-glass grants access to infrastructure, not tenant UI impersonation: it lets the engineer read pod logs and run read-only database sessions. The session lasts at most 4 hours, is recorded through SSM Session Manager, raises a PagerDuty notification to the security on-call, and generates an after-action review within two business days. Tenants affected by any break-glass access to their data are notified within 72 hours. Break-glass use is reviewed in the monthly access review and counted in the evidence pipeline (section 16.6).

Staff accounts use the corporate IdP with phishing-resistant MFA (WebAuthn security keys). Access to production AWS accounts is through IAM Identity Center with permission sets that expire after 8 hours. Quarterly access reviews recertify every standing permission.

## 15. Multi-Tenancy Isolation Controls

Tenant isolation is the first-order security property of the platform (DRV-06, NFR-TEN-001 to NFR-TEN-005). The architecture is cells with a shared schema inside each cell (ADR-001, ADR-002). Because tenants share a database, isolation is enforced as layers that fail independently. This section lists the layers, shows how tenant context moves through a request, and describes the tests that prove the layers work.

### 15.1 Isolation Layers

**Figure 15.1 — Tenant isolation layers**

```mermaid
flowchart TB
    REQ["Request from client"]
    L1["Layer 1: Kong edge (tenant from host and token, mismatch rejected)"]
    L2["Layer 2: JWT claims (tenant_id, cell_id verified, cell routing check)"]
    L3["Layer 3: Service guards (tenant context interceptor, OpenFGA check)"]
    L4["Layer 4: PostgreSQL RLS (app.tenant_id, FORCE ROW LEVEL SECURITY)"]
    L5["Layer 5: S3 prefix policy and KMS encryption context"]
    L6["Layer 6: Per-tenant data keys (attachments)"]
    L7["Layer 7: OpenSearch index filters (tenant_id filter and document-level security)"]
    L8["Layer 8: ClickHouse row policies (tenant_id)"]
    DATA[("Tenant data")]
    REQ --> L1 --> L2 --> L3
    L3 --> L4 --> DATA
    L3 --> L5 --> L6 --> DATA
    L3 --> L7 --> DATA
    L3 --> L8 --> DATA
```

The figure shows eight layers. A request passes layers 1 to 3 in every case, and then reaches the data through the layer that matches the store: RLS for Aurora, prefix policy and per-tenant keys for S3, index filters for OpenSearch and row policies for ClickHouse. The point of the design is that a bug in one layer, such as a service that forgets to filter by tenant in a query, is caught by the layer beneath it rather than leaking data.

| Layer | Mechanism | What it stops | Owner |
| --- | --- | --- | --- |
| 1. Kong edge | Tenant slug in host must match `tenant_id` in the token; API keys are tenant-bound | Token replay against another tenant's subdomain | Platform |
| 2. JWT claims | Signed `tenant_id` and `cell_id`; cell routing check rejects a token for a different cell | Forged or cross-cell requests | identity-service |
| 3. Service guards | Interceptor sets tenant context from the verified token; OpenFGA checks object tenancy | Missing or wrong tenant context in code | Each squad, with shared library |
| 4. Database RLS | Policy `tenant_id = current_setting('app.tenant_id')`; application role is not table owner | Queries that omit tenant filters | Platform |
| 5. S3 prefix and KMS | Objects under `{tenant_id}/` prefix; IAM and KMS encryption context bind to tenant | Cross-tenant object read | Platform |
| 6. Per-tenant keys | Envelope encryption of attachments (NFR-TEN-004) | Disclosure through storage misconfiguration | Platform |
| 7. OpenSearch filters | Every query includes a mandatory tenant filter added by a shared client; document-level security on cell indices | Search results crossing tenants | Each squad |
| 8. ClickHouse row policies | Row policy on `tenant_id` for the analytics role; tables partitioned by tenant | Analytics queries leaking rows | Insights |

**Marketplace and vendor boundary.** The marketplace runs in the control plane because vendors serve many tenants (ADR-016). It references tenant data (a service request carries a description, vehicle class and location, not the full asset record) and never copies it in full. Vendor Users have no `tenant_id` claim and the vendor portal API (section 11.7) can reach only marketplace objects addressed to their vendor profile. This enforces FR-MKT-022 and NFR-TEN-005.

### 15.2 Tenant Context Propagation

Tenant context is created once, at the edge, and carried unchanged to the data tier.

1. Kong verifies the JWT or API key and compares the tenant slug in the host name to the token's `tenant_id`. A mismatch returns 401.
2. Kong routes to the cell indicated by `cell_id`; the tenant routing lookup (DynamoDB global table `tenant-routing`) is performed once, at login or token mint, and the result is embedded in the token (section 6.2).
3. The cell's web-bff or service receives the request with the JWT. A shared Kotlin library, `tw-tenant-context`, extracts `tenant_id`, stores it in a coroutine-scoped context and rejects the request if it is absent. Go services use an equivalent middleware.
4. gRPC calls forward the tenant context in metadata; the callee re-verifies the token and does not trust the metadata alone.
5. Before executing any SQL, the transaction interceptor runs `SET LOCAL app.tenant_id = '<tnt_...>'` inside the transaction. `SET LOCAL` limits the setting to the transaction so that pooled connections cannot carry context from a prior request.
6. Kafka consumers take the tenant from the CloudEvents `tenantid` attribute, set the same database context for each processed message and emit new events with the same attribute.
7. Temporal activities receive `tenant_id` as a required parameter of the workflow input and set the context at the start of each activity.
8. Log lines, metrics labels (for tenant-level SLOs, section 19.4) and traces carry the tenant identifier as a baggage item.

Unit tests of the library assert that tenant context cannot leak across coroutines or threads. A static check in CI rejects any repository class that obtains a database connection without going through the interceptor.

### 15.3 Data Tier Enforcement

**Aurora PostgreSQL.** Every tenant-owned table has `tenant_id` as the first column of its primary key (DR-001) and the following policy:

```sql
ALTER TABLE work_order ENABLE ROW LEVEL SECURITY;
ALTER TABLE work_order FORCE ROW LEVEL SECURITY;
CREATE POLICY tenant_isolation ON work_order
  USING (tenant_id = current_setting('app.tenant_id', true)::text)
  WITH CHECK (tenant_id = current_setting('app.tenant_id', true)::text);
```

The application connects as a role that does not own the tables and does not hold `BYPASSRLS`. If `app.tenant_id` is unset, `current_setting(..., true)` returns null and the policy matches no rows, so a missing context returns an empty result and writes fail the `WITH CHECK` (THR-02). Migrations run as a separate owner role that is not available to the running services. A nightly job scans the catalog and fails the pipeline if any table with a `tenant_id` column lacks an enabled and forced policy.

**S3.** Tenant objects live under `s3://tw-attachments-{region}/{cell_id}/{tenant_id}/...`. The service role policy allows access only through an access point with a prefix condition derived from the session tags (`tenant_id`) set when the service assumes its role for a request. Presigned URLs are generated for one key and cannot be extended to other prefixes. The compliance bucket `tw-compliance-{region}` uses Object Lock in compliance mode.

**OpenSearch.** Indexes are per cell, with a mandatory `tenant_id` filter applied by the shared search client; the OpenSearch domain's fine-grained access control provides document-level security on `tenant_id` as a second layer. The marketplace `vendors` index contains only vendor profile data and no tenant data.

**ClickHouse.** Tables are partitioned by month and ordered by `(tenant_id, asset_id, observed_at)`. The analytics service connects as one of two roles: a per-request role with a row policy `tenant_id = {session tenant}`, and a platform role used only by the normalizer's sink for writing. Queries from analytics-service always set the tenant setting before execution.

**Dedicated cells.** Large Enterprise tenants (2,000 vehicles and up) may purchase a dedicated cell from Phase 3 at $6,000 per month (bible plan terms), which gives a separate database and event bus with the same logical design. Dedicated cells are not a replacement for the logical layers; the same policies apply inside them.

### 15.4 Noisy-Neighbor Controls

A shared cell requires explicit fairness controls so that one tenant's load does not degrade another's (NFR-TEN-003, QAS-07).

| Control | Mechanism | Limit |
| --- | --- | --- |
| API rate limit | Kong rate limiting keyed by tenant and API key, sliding window | Essentials 120 requests/min read-only; Professional 600; Enterprise 1,200 |
| Concurrency cap | Per-tenant concurrent request limit at web-bff | 100 in-flight requests per tenant |
| Query timeout | Statement timeout and max rows per request | 10 s default; 30 s for reports |
| Report queue | Per-tenant concurrency of 2 heavy reports; fair-share scheduler | Others wait in queue; no starvation |
| Bulk import | Rate-limited import workers, 10,000 assets per job | Chunked at 500 rows |
| Connection pool | PgBouncer per service with per-tenant pool weight | Cap on connections per tenant per service |
| Kafka quotas | Producer quotas keyed by tenant-driven client IDs on domain topics | Producer byte rate limits |
| Ingest | Per-connection limits at EMQX and webhook receivers | Section 13.8 |
| Search | Per-tenant query rate limit at the shared client | 20 queries per second |
| Storage | Entitlement quotas for attachments | 25 GB, 250 GB, 2 TB by plan |

When a limit is hit the response is `429` with a `Retry-After` header and an RFC 9457 problem document. The objective in QAS-07 is that one tenant's flood is throttled at its plan limit and that other tenants' p95 latency stays within 10 percent of baseline. Per-tenant telemetry for these controls is visible on the tenant SLO dashboards (section 19.4). The hard per-tenant limits of 12,000 assets, 60 locations and 2,500 user accounts (NFR-SCAL-005) cap the size of the largest tenant in a shared cell. Cells hold at most 150 tenants or 60,000 powered vehicles (NFR-SCAL-006), which bounds blast radius and the number of tenants that share any one noisy neighbor.

### 15.5 Isolation Testing

Isolation is tested continuously and independently (NFR-TEN-002).

- **Unit and integration tests.** Every repository and every endpoint has a generated cross-tenant test: create data as tenant A, attempt read, update and delete as tenant B with a valid token, and assert 404 and no change. The generator reads the OpenAPI and GraphQL schemas, so new endpoints get tests automatically.
- **Missing-context tests.** A test harness runs each query with `app.tenant_id` unset and asserts zero rows or a failed write.
- **Policy audit.** The nightly catalog audit described in 15.3 verifies RLS flags, the absence of `BYPASSRLS` on application roles and the S3 bucket policies.
- **Property-based tests.** Random tenant interleavings across threads and coroutines are used to test context handling in the shared library.
- **Quarterly isolation test.** The security team and an engineer outside the owning squad run a manual and tool-assisted test with two seeded tenants in a pre-production cell, attempting identifier enumeration, token swap, header injection, GraphQL aliasing and search filter bypass. Results are filed as evidence for SOC 2 (section 16.1).
- **Third-party test.** The annual and pre-GA penetration tests include tenant isolation as an explicit objective (section 13.6).
- **Production canaries.** Two synthetic tenants in each cell continuously attempt cross-tenant reads with valid credentials; any success pages the security on-call. Probes that return the expected 404 confirm that the audit event and alert path work (QAS-06).

## 16. Compliance Controls

### 16.1 SOC 2 Control Mapping

Tidewater is pursuing SOC 2 Type I, with the report by 2027-03-31, and Type II, with an observation window from 2027-04-01 to 2027-09-30 and the report by 2027-11-15 (NFR-SEC-009, DRV-09). The scope covers the Security, Availability and Confidentiality trust services criteria. There is no PCI scope because card data is held only by Stripe (CON-04). The mapping below ties the Common Criteria to the architectural mechanisms in this document.

| Criteria | Control objective | Architectural mechanism | Section |
| --- | --- | --- | --- |
| CC1 Control environment | Security governance | Security review board, policies, security champions | 13.1 |
| CC2 Communication | Internal and external communication | Status page, DPA and subprocessor list (NFR-PRIV-003) | 16.4, 20.8 |
| CC3 Risk assessment | Threat and risk identification | Threat model THR-01 to THR-18, risk register | 13.2 |
| CC5 Control activities | Technology controls | Secure SDLC gates, code owners | 13.6 |
| CC6.1 Logical access | Authentication and authorization | Auth0, MFA, OpenFGA, session policy | 14 |
| CC6.2 and CC6.3 Provisioning | User lifecycle | SCIM, deactivation, quarterly access review | 14.3, 14.7 |
| CC6.6 Boundary protection | Network security | WAF, Kong, Linkerd, egress proxy | 13.3 |
| CC6.7 Data transmission | Encryption in transit | TLS 1.2+, mTLS | 13.3, 13.4 |
| CC6.1 Encryption at rest | Data protection | KMS, per-tenant keys | 13.4 |
| CC7.1 and CC7.2 Monitoring | Detection | GuardDuty, Security Hub, alerting | 13.3, 19.5 |
| CC7.3 to CC7.5 Incidents | Response and recovery | Incident management, post-incident reviews | 20.8 |
| CC8.1 Change management | Controlled change | GitOps, canary, two-person review | 18 |
| CC9 Risk mitigation | Vendor management | Subprocessor review, integration approval | 12 |
| A1.1 to A1.3 Availability | Capacity, backup, recovery | Cells, backups, DR game days | 20 |
| C1.1 and C1.2 Confidentiality | Classification, disposal | Tenant isolation, retention, purge | 15, 16.4 |

Each control has a named owner, a test procedure and an evidence source. About 90 controls are in scope for the Type I report. Controls run on a calendar: daily (audit hash verification, vulnerability scans), weekly (dependency updates, access anomaly review), monthly (break-glass review, vendor SLA review), quarterly (access recertification, isolation test, cell-level restore test), and twice a year (regional failover game day, threat model review).

### 16.2 DOT and FMCSA Record Integrity

The DOT recordkeeping rules require that DVIRs, defect certifications and inspection records are retained and can be produced unaltered (49 CFR 396; CON-11; NFR-CMP-001 to NFR-CMP-005). The platform applies five mechanisms.

1. **Append-only records.** DVIR, defect certification and annual inspection tables in compliance-service permit insert and a limited set of status transitions. Updates that change submitted content are rejected; a correction is a new record linked to the original (FR-CMP-017). Database privileges for the application role deny `UPDATE` on content columns and `DELETE`.
2. **Hash chain.** Each compliance record carries a SHA-256 hash of its canonical content and the hash of the previous record in the same tenant chain. The audit-service additionally chains batches of audit events (section 16.3). A record altered outside the application is detected by hash-chain verification within 24 hours (QAS-15).
3. **Signature artefacts.** Every submission records the signing user, server timestamp, device identifier, device timestamp and location (NFR-CMP-002, NFR-CMP-005). The driver signature is stored as an image and as a cryptographic attestation over the record hash.
4. **Reproducibility.** Records render exactly as submitted, by storing the inspection template version with the record and rendering from the stored template (NFR-CMP-003). Audit packs are PDF plus CSV in a ZIP (NFR-CMP-004).
5. **Retention.** DVIRs and defect certifications are kept 3 years (regulatory minimum 3 months), annual inspection records 3 years (minimum 14 months), and maintenance records after asset disposal 18 months but never less than the 7-year work order rule. These are enforced by lifecycle jobs and tested in section 20.3.

Tenant administrators cannot delete compliance records. The offboarding purge (30 days after the 90-day export window) is the only deletion path, and it is executed by a privileged workflow with dual approval; the hash chain of the audit log records the purge event (QAS-16).

### 16.3 Audit Logging

audit-service (Go, regional) consumes every domain topic and writes immutable audit events (ADR-019). An audit event contains the tenant, actor type and identifier, action, entity type and identifier, before and after hashes, IP address, user agent and time. Personal data is minimized: the event holds identifiers, hashes and changed field names, not field values, except for security events where the value is needed.

**Hash chain.** Events are written in batches of up to 1,000 events or 60 seconds, whichever comes first. Each batch is serialized canonically, hashed with SHA-256 together with the previous batch's hash, and written to S3 with Object Lock in compliance mode and a 7-year retention (NFR-RET-006). A manifest file per day lists batch hashes and the final chain hash. A verification job runs daily, recomputes the chain from the manifest and compares it with S3 object checksums; failure pages the security on-call.

**Figure 16.1 — Audit hash chain**

```mermaid
sequenceDiagram
    autonumber
    participant D as Domain services
    participant M as Amazon MSK
    participant A as audit-service
    participant S as S3 Object Lock
    participant V as Verification job
    participant C as ClickHouse audit index
    D->>M: Publish domain events (via outbox and Debezium)
    M->>A: Consume batch (consumer group audit-writer)
    A->>A: Canonicalize events and compute batch hash H(n) = SHA-256(H(n-1) and batch)
    A->>S: PutObject batch n with retention 7 years (compliance mode)
    S-->>A: Version ID and checksum
    A->>C: Index events for queries
    A->>M: Commit offsets only after S3 and index succeed
    Note over A,S: Daily manifest lists batch hashes and final chain hash
    V->>S: Read manifest and batches
    V->>V: Recompute chain and compare
    alt chain valid
        V-->>A: Record verification success metric
    else mismatch
        V-->>A: Page security on-call and open incident
    end
```

The figure shows that offsets are committed only after the batch is durable in S3 and indexed, so a crash re-reads and re-writes the same batch idempotently under a deterministic object key. The daily verification closes the loop; because the objects are locked, an attacker with administrator rights still cannot rewrite history, and any divergence between chain and manifest is evidence of tampering. The ClickHouse `audit` index serves queries for the audit log viewer (FR-TEN-015); it is derived data and can be rebuilt from S3.

**Customer-facing retention.** The UI shows audit history for 90 days (Essentials), 1 year (Professional) or 7 years plus export (Enterprise); the immutable store keeps all of it for 7 years regardless of plan. The Read-Only Auditor role can query it (FR-CMP-026).

### 16.4 Privacy and Data Subject Requests

The platform processes personal data of tenant staff and drivers: names, emails, phone numbers, signatures and vehicle location tied to drivers. Tidewater acts as a processor for tenant data and as a controller for its own account and billing data.

**Minimization and visibility.** Driver location is visible only to roles with a permission scoped to the asset (NFR-PRIV-001). Location history is kept as signals in ClickHouse and is excluded from analytics exports unless the tenant requests it.

**Data subject requests.** A data subject request (access, correction, deletion) received by Tidewater is routed to the tenant controller. The tenant admin can run the request tools in the UI: a user export (JSON), a user anonymization that replaces name, email and phone with a pseudonymous token while retaining DVIR and work order integrity, and a deletion that respects retention rules, because regulatory records cannot be deleted before their minimum retention. Requests are fulfilled within 30 days (NFR-PRIV-002) and tracked as a workflow in tenant-service with audit events.

**Subprocessors.** A published list of subprocessors (AWS, ClickHouse Cloud, Auth0, Stripe, Twilio, Sentry, PagerDuty, Snyk) with 30 days' notice of changes (NFR-PRIV-003). The data processing agreement template is part of the order form.

**Inventory and lineage.** A personal data inventory (DR-027) lists fields, stores and retention. Deletion and purge verification (DR-030) produces a signed report after a purge run.

### 16.5 Canadian Residency Controls

From Phase 3 (2027-11-01), Canadian tenants' data stays in ca-central-1 (CON-06, NFR-PRIV-005, FR-TEN-014). The design (ADR-020, status Proposed) places Canadian tenants in the region-pinned cell `cac1-c01`. The control plane remains in the US, but for Canadian tenants it holds only routing and billing metadata; the tenant identifier, cell, plan, billable vehicle counts and invoice amounts, and no operational or personal content.

Controls that enforce residency:

- **Placement guard.** tenant-service refuses to place a tenant flagged `region=ca` in any cell outside ca-central-1, and refuses to move one out (FR-TEN-012).
- **Region-scoped keys.** All keys for the Canadian cell are in ca-central-1 and never replicated outside it. The `cmk-db-cac1` and attachment keys in Figure 13.2 are Canadian only.
- **Replication policy.** Service control policies deny replication of buckets and databases tagged `residency=ca` to other regions. Backups and the disaster recovery copy stay within Canada; the Canadian cell's DR target is a second Canadian availability zone configuration, with a cross-region Canadian target to be decided (open issue tracked in Appendix E).
- **Identity handling.** Canadian users authenticate through Auth0 organizations; user profile data for Canadian tenants is limited to what Auth0 needs to sign in, and identity-service stores the user record in the Canadian cell, not in the US control plane.
- **Telemetry.** Canadian vendor traffic is received on regional endpoints in ca-central-1 and processed there; ClickHouse Cloud is provisioned in the Canadian region.
- **Support access.** Support sessions for Canadian tenants require the customer-consented route, with logs kept in the Canadian region.

### 16.6 Evidence Collection

SOC 2 Type II requires evidence that controls operated throughout the observation window. Evidence is collected automatically from the systems of record, not assembled by hand before the audit.

**Figure 16.2 — SOC 2 evidence pipeline**

```mermaid
flowchart LR
    subgraph SRC["Control sources"]
        GH["GitHub (reviews, branch protection)"]
        AWS["AWS Config, CloudTrail, Security Hub"]
        IDS["Identity provider and IAM Identity Center"]
        AUDS["audit-service verification results"]
        SNY["Snyk and Trivy results"]
        PD["PagerDuty incidents"]
        HR["HR system (onboarding, offboarding)"]
        GD["Game day and restore test records"]
    end
    EC["Evidence collector (scheduled jobs, API pullers)"]
    STORE[("Evidence store (S3, versioned, Object Lock)")]
    CP["Compliance platform (control tests, exceptions)"]
    AUD["Auditor (read-only access)"]
    GH --> EC
    AWS --> EC
    IDS --> EC
    AUDS --> EC
    SNY --> EC
    PD --> EC
    HR --> EC
    GD --> EC
    EC --> STORE
    STORE --> CP
    CP --> AUD
```

The figure shows that evidence flows one way, from systems of record through an evidence collector into a write-once store and then into the compliance platform where control tests run against the evidence; the auditor gets read-only access to the compliance platform rather than to production systems. The collector captures, for example, the list of pull requests merged without a code-owner review (expected: zero), the users with administrative access compared to the approved list, completed quarterly access reviews, the daily audit-chain verification results and the dates and outcomes of the restore tests. Exceptions are recorded with an owner and a remediation date, so that the Type II report shows both the control and how a deviation was handled.

Evidence is retained for the audit period plus one year. A monthly compliance review chaired by the CISO and Gloria Featherstone (Director of Regulatory Compliance) checks open exceptions, upcoming certificate and credential expiries, and the status of subprocessor reviews. The Type I report is due 2027-03-31, the Type II observation window runs 2027-04-01 to 2027-09-30 and the Type II report is due 2027-11-15.


## 17. Infrastructure

This section describes where the Platform runs and how it is built: accounts, regions, networks, compute, data infrastructure and the Terraform code that creates all of it. It implements the cell model of ADR-001 and the warm standby posture of ADR-017, and it is the physical counterpart of the logical container view in section 5 and the control plane and cell split in section 6. The sizing numbers here are the starting point for the capacity plan in section 21.1 and the cost model in section 21.2. They serve DRV-01 (cost at or below $1.10 per powered vehicle per month), DRV-07 (availability up to 99.95%) and DRV-08 (recoverability), and satisfy NFR-SCAL-001 through NFR-SCAL-006 and FR-TEN-012 (cell placement).

### 17.1 AWS Account and Region Strategy

Tidewater runs on AWS only (CON-01). The enterprise agreement commits $2.4M per year of spend from 2027, which the full-scale run rate in section 21 comfortably exceeds by the end of 2027. Accounts are organized under one AWS Organization managed by the Platform squad (Kenji Arakawa, Director of Platform Engineering, is the account owner of record). Isolation between accounts is the first blast-radius boundary, ahead of VPCs and namespaces.

| Account | Purpose | Regions | Notes |
| --- | --- | --- | --- |
| `tw-management` | Organization root, billing, SCPs, IAM Identity Center | us-east-2 | No workloads; two break-glass users with hardware keys |
| `tw-security` | GuardDuty and Security Hub delegated admin, CloudTrail organization trail, Config aggregator | us-east-2, us-west-2, ca-central-1 | Log archive bucket with Object Lock (compliance mode, 1 year) |
| `tw-shared-services` | Container registry (ECR), Terraform state buckets, Cosign key references, CI runners | us-east-2, us-west-2 | Images replicated to us-west-2 within 5 minutes of push |
| `tw-prod-us` | Production control plane, regional services and cells in us-east-2; warm standby in us-west-2 | us-east-2, us-west-2 | Holds all US tenant data (CON-06) |
| `tw-prod-ca` | Production cell `cac1-c01` and in-region routing metadata store | ca-central-1 | Created in Phase 3; no US tenant data ever lands here |
| `tw-staging` | Pre-production environment that mirrors production topology at one-tenth scale | us-east-2 | Receives synthetic telematics load for soak tests |
| `tw-dev` | Shared development clusters and per-squad preview environments | us-east-2 | Nightly scale-to-zero |
| `tw-sandbox` | Customer sandbox tenants (Enterprise, from P2) | us-east-2 | Separate account so that sandbox data can never share an encryption key with production |
| `tw-data-lake` | Iceberg archive buckets, Athena workgroups, Glue catalog | us-east-2, us-west-2 | Cross-account read through bucket policies and Lake Formation |

Service control policies deny disabling CloudTrail, deleting KMS keys without a 30-day window, creating IAM users, and launching resources outside the three approved regions. The organization uses IAM Identity Center for human access, backed by the corporate identity provider with MFA; workloads use IRSA (IAM Roles for Service Accounts) and never long-lived keys.

**Region roles.** us-east-2 (Ohio) is the primary region and holds the global control plane, the regional shared services and the US cells `use2-c01`, `use2-c02` and `use2-c03` at GA. us-west-2 (Oregon) is the disaster recovery region and holds a scaled-down copy of the control plane and regional services, plus Aurora Global Database secondaries and MirrorMaker 2 targets, as decided in ADR-017. ca-central-1 hosts `cac1-c01` from Phase 3 (2027-11-01) in support of Canadian residency (CON-06, DRV-10), with the caveat that ADR-020 is still Proposed (see Appendix E). Ohio was chosen over us-east-1 for lower correlated-failure history and lower inter-AZ pricing parity, and because the Classic facility in Ashburn is close enough (about 8 ms round trip over the Direct Connect link) to make migration transfers fast.

**Why a separate sandbox account.** Enterprise sandbox tenants are non-production copies of a tenant (see the glossary). Placing them in their own account with their own KMS keys means a mistaken restore cannot expose production attachments, and it lets the SOC 2 scope for production stay narrow.

**Connectivity to Classic.** A pair of AWS Direct Connect 1 Gbps connections terminates in the Ashburn colocation facility and attaches to a transit gateway in `tw-prod-us`. A site-to-site VPN is the backup path. Only migration-service and the temporary Classic sync connectors (section 12.8) may route to Ashburn, enforced with transit gateway route tables and security groups. The connections are decommissioned after 2028-09-30, when Classic is retired.

**Figure 17.1 — AWS deployment view**

```mermaid
flowchart TB
  subgraph USE2["us-east-2 (primary), account tw-prod-us"]
    subgraph CP["Global control plane cluster"]
      CPS["tenant-service, identity-service, authz-service<br/>billing-service, marketplace-service"]
      CPD[("Aurora control, authz, marketplace<br/>DynamoDB tenant-routing global table")]
    end
    subgraph RS["Regional shared services"]
      RSS["telematics-ingest, telematics-normalizer<br/>analytics-service, audit-service<br/>migration-service, EMQX, Temporal"]
      RSD[("MSK telematics (6 brokers)<br/>S3 raw landing and Iceberg")]
    end
    C1["Cell use2-c01"]
    C2["Cell use2-c02"]
    C3["Cell use2-c03"]
  end
  subgraph USW2["us-west-2 (warm standby)"]
    CPW["Scaled-down control plane"]
    RSW["Scaled-down regional services"]
    CW["Cell standby footprints x3"]
    AGS[("Aurora Global secondaries<br/>MSK mirror clusters")]
  end
  subgraph CAC1["ca-central-1 (Phase 3)"]
    CAC["Cell cac1-c01"]
    CAR[("In-region routing and billing metadata")]
  end
  CH[("ClickHouse Cloud<br/>per-region service")]
  CPS --> C1
  CPS --> C2
  CPS --> C3
  RSS --> C1
  RSS --> C2
  RSS --> C3
  RSS --> CH
  CPD -. "Global Database replication" .-> AGS
  RSD -. "MirrorMaker 2" .-> AGS
  CPS -. "P3 routing" .-> CAC
  CAC --- CAR
```

Figure 17.1 shows the three regional footprints. The US cells share one regional service tier and one control plane in us-east-2; us-west-2 holds standby copies fed by replication (dashed lines); and ca-central-1 is attached to the control plane only for routing and billing metadata, so that Canadian business data stays in region. ClickHouse Cloud is shown outside the VPC boundaries because it is a managed service reached over PrivateLink (section 17.2).

### 17.2 Network Topology

Every cell, the control plane cluster and the regional tier each live in their own VPC. This is a deliberate choice in favor of blast-radius reduction over IP economy: a misconfigured security group or route in one cell cannot reach another cell's database subnets, because no route exists.

| VPC | CIDR | Purpose |
| --- | --- | --- |
| `vpc-use2-edge` | 10.10.0.0/20 | Kong public NLBs, outbound NAT, WAF-protected ALBs |
| `vpc-use2-cp` | 10.11.0.0/18 | Control plane EKS, `control`, `authz` and `marketplace` Aurora clusters |
| `vpc-use2-reg` | 10.12.0.0/17 | Regional services, EMQX, Temporal, telematics MSK |
| `vpc-use2-c01` | 10.20.0.0/17 | Cell `use2-c01` |
| `vpc-use2-c02` | 10.21.0.0/17 | Cell `use2-c02` |
| `vpc-use2-c03` | 10.22.0.0/17 | Cell `use2-c03` |
| `vpc-usw2-*` | 10.110.0.0/16 and up | Standby mirrors of the above, same relative layout |
| `vpc-cac1-c01` | 10.30.0.0/17 | Cell `cac1-c01` (Phase 3) |

Cell VPCs are spaced at 10.2N.0.0/17 so that later cells (`use2-c04` through `use2-c06`) fit without renumbering. VPCs are connected through a transit gateway with explicit route tables: cells may reach the control plane and regional VPCs, but cell-to-cell routes are absent. Each VPC spans three Availability Zones, with three subnet tiers per AZ: public (load balancers and NAT only), private application (EKS nodes and pods), and private data (Aurora, OpenSearch, Valkey, MSK) with no route to the internet at all.

**Ingress path.** Public traffic enters through Amazon CloudFront and AWS WAF, then reaches Kong Gateway 3 on EKS through network load balancers in the edge VPC. CloudFront terminates TLS 1.3 (TLS 1.2 minimum) for `*.tidewater.app`, `api.tidewater.app`, `vendors.tidewater.app` and `status.tidewater.app` (the status page is hosted outside Tidewater's own infrastructure so that it survives a total outage). WAF carries the AWS managed rule groups, a rate-based rule of 2,000 requests per 5 minutes per source IP on unauthenticated paths, and custom rules for the webhook receiver paths. The edge Kong tier forwards to the cell's web-bff and to services through Linkerd-meshed internal load balancers; the tenant routing lookup is described in section 6.2.

**Telematics ingress** takes separate paths because the protocols are fixed by vendors (CON-05). Keelson KT-400 devices connect with MQTT 3.1.1 over TLS to an NLB with TLS passthrough on port 8883, in front of the EMQX cluster; client certificates are validated by EMQX. Ridgeback RBP v3 arrives on a dedicated NLB on TCP port 9443 with its own security group allow-listing Ridgeback's published egress ranges (Phase 3). Brightwater and Northline webhooks and Gannet polling use HTTPS through the same CloudFront and WAF path, on `ingest.tidewater.app` paths, with HMAC verification in telematics-ingest (section 10.3).

**Egress.** Each VPC has one NAT gateway per AZ. Outbound calls to third parties (Stripe, Auth0, Twilio, SES endpoints, FuelPath SFTP, ERP APIs and OEM APIs) leave through NAT gateways with Elastic IPs that are published to customers who need IP allow-listing, such as Ledgerline on-premises relays. S3, DynamoDB, KMS, ECR, STS and CloudWatch use gateway or interface VPC endpoints to keep that traffic off the NAT and to reduce per-GB charges (see section 21.3). Egress from application subnets to the internet is denied by default and allowed through an AWS Network Firewall domain allow-list in the edge VPC for integration-hub and notification-service namespaces only.

**ClickHouse Cloud** is reached through AWS PrivateLink interface endpoints in `vpc-use2-reg`; no ClickHouse traffic traverses the public internet. Cells do not talk to ClickHouse directly except through analytics-service and fault-service, which run with endpoint access granted by security group and by ClickHouse IP access lists tied to the PrivateLink endpoint.

**Figure 17.2 — Network topology of a US region**

```mermaid
flowchart TB
  Internet(("Internet"))
  subgraph Edge["vpc-use2-edge"]
    CF["CloudFront + AWS WAF"]
    NLB["Kong NLBs<br/>(3 AZs)"]
    NAT["NAT gateways x3"]
    NFW["Network Firewall<br/>domain allow-list"]
  end
  subgraph TGW["Transit gateway (explicit route tables)"]
    T["tgw-use2"]
  end
  subgraph Cell["vpc-use2-c01 (one of three)"]
    subgraph PubC["Public subnets x3 AZ"]
      ALB["Internal load balancers"]
    end
    subgraph AppC["Private application subnets x3 AZ"]
      EKS["EKS nodes and pods<br/>Linkerd mesh"]
    end
    subgraph DataC["Private data subnets x3 AZ"]
      DB[("Aurora, OpenSearch<br/>Valkey, MSK")]
    end
    VPCE["VPC endpoints<br/>S3, KMS, ECR, STS"]
  end
  subgraph Reg["vpc-use2-reg"]
    EMQX["EMQX cluster"]
    PL["PrivateLink endpoint"]
  end
  CHC[("ClickHouse Cloud")]
  Keelson["Keelson KT-400 devices"]
  Internet --> CF
  CF --> NLB
  Keelson -- "MQTT over TLS 8883" --> EMQX
  NLB --> T
  T --> ALB
  ALB --> EKS
  EKS --> DB
  EKS --> VPCE
  EKS --> NFW
  NFW --> NAT
  NAT --> Internet
  T --> Reg
  Reg --> PL
  PL --> CHC
```

Figure 17.2 shows the layered path of a request and the separate device path. Public traffic always crosses WAF before Kong, then the transit gateway, then the cell's internal load balancers. Data subnets are reachable only from application subnets. Outbound internet access passes through the firewall and NAT, while AWS service traffic uses endpoints. The device path to EMQX bypasses CloudFront because MQTT cannot traverse it; it is protected by mutual TLS and the controls in section 13.8.

**Security groups and mesh.** Security groups are default-deny and generated from Terraform modules per tier. Inside the cluster, Linkerd 2 provides mTLS between every pod (certificates rotated every 24 hours, trust anchor in AWS Private CA with a 5-year root and 1-year intermediate), and authorization policies restrict which namespaces may call each service. Kubernetes NetworkPolicies repeat the same rules at the CNI layer as defense in depth (section 15.4 covers noisy-neighbor controls built on top).

### 17.3 Compute (EKS and Karpenter)

Compute is Amazon EKS on Kubernetes 1.30 with Graviton (arm64) nodes throughout, because all three languages in CON-03 (Kotlin on JVM 21, Go, Node.js 20) run well on arm64 and Graviton3 lowers the compute line of the cost model by about 20% compared with equivalent x86 instances. There is one EKS cluster per VPC: the control plane cluster, the regional cluster, and one cluster per cell. Clusters are upgraded one minor version at a time, within 90 days of the EKS release becoming available, always in the order dev, staging, a canary cell, then the remaining cells.

Karpenter provisions nodes directly from pod requirements, replacing static managed node groups for everything except the small system pool that runs Karpenter itself, Linkerd and Argo CD.

| Pool | Instance family | Used by | Capacity | Scaling bounds (per cell) |
| --- | --- | --- | --- | --- |
| `system` | m7g.large, 3 nodes, managed node group | Karpenter, Linkerd control plane, Argo CD, External Secrets Operator, CoreDNS | On-Demand | fixed at 3 |
| `general` | m7g.2xlarge (8 vCPU, 32 GiB) | All Kotlin domain services, web-bff | 85% On-Demand baseline via Savings Plans, remainder Spot for stateless workers | 12 to 40 nodes |
| `memory` | r7g.2xlarge | analytics-service report workers, Temporal workers with large histories | On-Demand | 0 to 8 |
| `ingest` (regional) | c7g.2xlarge | telematics-ingest, telematics-normalizer | On-Demand, no Spot | 8 to 60 nodes |
| `mqtt` (regional) | c7g.2xlarge, dedicated, tainted | EMQX nodes | On-Demand | 3 to 5 nodes |
| `batch` | m7g.xlarge Spot | Audit pack generation, scheduled reports, migration load jobs | Spot with 2-minute interruption handling | 0 to 20 |

**Node lifecycle.** Karpenter `NodePool` objects set `consolidationPolicy: WhenEmptyOrUnderutilized` with a 5-minute `consolidateAfter` on `general` and `batch`, and `expireAfter: 336h` (14 days) so that nodes are replaced regularly with fresh AMIs (Bottlerocket for arm64, patched through the AMI pipeline, not in place). Disruption budgets cap voluntary disruption at 10% of nodes at once and block disruption during the weekday-morning telematics peak window (06:00 to 10:00 Eastern) for the `ingest` pool.

**Workload defaults.** Every Deployment declares CPU and memory requests equal to the 90th percentile of observed usage and a memory limit 25% above the request; CPU limits are not set for JVM services to avoid throttling. JVM services use `-XX:MaxRAMPercentage=70` and run with at least 2 replicas spread by `topologySpreadConstraints` across the three AZs (`maxSkew: 1`, `whenUnsatisfiable: DoNotSchedule`). PodDisruptionBudgets require `minAvailable: 66%`. Horizontal Pod Autoscalers scale on CPU (target 60%) for most services and on Kafka consumer lag, through KEDA, for telematics-normalizer and the Debezium-fed indexers. gRPC calls require deadlines (default 2 seconds, never unbounded), and Linkerd retries are budgeted at 20% extra load to avoid retry storms.

**Spot usage.** Spot capacity is used only for work that tolerates interruption: batch jobs, report workers and the stateless overflow share of the `general` pool. Stateful workloads (EMQX, Temporal frontends, OpenFGA) and the ingest pool run On-Demand. Spot interruption notices drain pods through the Karpenter interruption queue.

**Autoscaling during backlog replay.** When a vendor outage ends and devices or vendor clouds replay buffers, the ingest pool must absorb up to 50,000 msg/s for 15 minutes (DRV-02, QAS-02). Karpenter can add c7g.2xlarge nodes within about 90 seconds; telematics-ingest therefore keeps standing headroom of 35% over the sustained 25,000 msg/s design target and relies on KEDA scaling on request rate and Kafka producer queue depth. Section 10.10 explains the replay sequence in detail.

### 17.4 Data Infrastructure Sizing

All sizes below are launch (GA) values from the architecture baseline and are reviewed quarterly against section 21.1. They are chosen so that each cell holds at most 150 tenants or 60,000 powered vehicles (ADR-001), with p95 reads at or below 300 ms and writes at or below 500 ms (NFR-PERF-001, QAS-04).

**Per-cell data infrastructure at GA**

| Component | Configuration | Notes |
| --- | --- | --- |
| Aurora PostgreSQL 16 | Writer db.r7g.4xlarge plus 2 readers (db.r7g.2xlarge), Multi-AZ, storage autoscaling; Performance Insights on | One cluster per cell; PITR 35 days; Global Database secondary in us-west-2 |
| Amazon MSK (Kafka 3.7) | 3 brokers kafka.m7g.xlarge, one per AZ; 2 TB EBS per broker; tiered storage enabled | Domain topics: 24 partitions, replication factor 3, `min.insync.replicas=2`, 7-day retention |
| Amazon OpenSearch Service 2.15 | 3 data nodes r7g.large.search plus 3 dedicated master nodes m7g.large.search | Indices `assets`, `workorders`, `parts`; 1 primary and 1 replica shard per index per tenant group |
| ElastiCache for Valkey 7.2 | cache.r7g.large, 1 primary plus 2 replicas, cluster mode off | web-bff response cache, notification dedup, rate-limit counters local to the cell |
| S3 | Per-tenant prefixes in `tw-attachments-{region}` and `tw-compliance-{region}` | SSE-KMS with per-tenant data keys for attachments |
| EKS general pool | 12 to 40 nodes m7g.2xlarge | Average 18 nodes at GA |

**Regional and control plane data infrastructure at GA**

| Component | Configuration | Notes |
| --- | --- | --- |
| Aurora `control` cluster | Writer db.r7g.2xlarge plus 2 readers | tenant-service, identity-service, billing-service data; Global Database |
| Aurora `authz` cluster | Writer db.r7g.xlarge plus 2 readers | OpenFGA store; read replicas exposed to each cell for low-latency checks |
| Aurora `marketplace` cluster | Writer db.r7g.xlarge plus 1 reader | marketplace-service; OpenSearch `vendors` index on 3 nodes r7g.large.search |
| Aurora `migration` cluster | Writer db.r7g.large plus 1 reader | migration-service; retired after Classic sunset |
| DynamoDB | Global table `tenant-routing`, on-demand, us-east-2 and us-west-2 replicas | Tenant to cell lookup, point reads under 5 ms |
| MSK (telematics) | 6 brokers kafka.m7g.2xlarge across 3 AZs, 6 TB EBS each, tiered storage | `tw.telematics.raw.v1` 96 partitions; 3-day retention, extended to 14 days with tiered storage for raw |
| EMQX 5 | 3 nodes c7g.2xlarge, scaling to 5 | About 24,000 Keelson devices at GA; about 78,400 at full scale |
| Temporal 1.25 | Self-hosted, frontend 3, history 4, matching 3, worker 3 pods; persistence on a dedicated Aurora cluster (db.r7g.xlarge plus 1 reader) and OpenSearch for visibility | One cluster per region |
| ClickHouse Cloud | One service per region, 3 replicas, auto-scaling between 3 x 64 GiB and 3 x 256 GiB | Tenant-partitioned MergeTree tables; `signals` TTL 90 days (ADR-006) |
| S3 | `tw-telematics-raw-{region}`, Iceberg warehouse in `tw-data-lake` | Lifecycle delete at 25 months (ADR-007) |

**EMQX sizing logic.** Each Keelson device sends position every 30 seconds when moving, an engine snapshot every 60 seconds, and fault records immediately, which is about 2,800 records per device per day. At GA, 40% of 60,000 connected vehicles are Keelson devices, which is about 24,000 devices and an average of about 780 messages per second into EMQX. A c7g.2xlarge EMQX node is rated at 20,000 concurrent connections and 15,000 inbound messages per second in load tests with TLS, so three nodes provide N+1 headroom for the weekday-morning peak (3.5 times average, about 2,700 messages per second from Keelson alone). At full scale there are about 78,400 devices, requiring 5 nodes, which is also the ceiling the architecture assumes without a cluster re-sharding exercise (an open issue in Appendix E).

**Why not larger single clusters.** A single regional Aurora cluster for all US tenants would be simpler, but ADR-001 chooses cells to bound blast radius and to let capacity grow by adding cells. The cost is more clusters to patch and monitor, which the infrastructure-as-code approach in section 17.6 and the fleet migration process in section 18.5 absorb.

### 17.5 Cell Anatomy

A cell is the isolated deployment unit that hosts a set of tenants (see the glossary) with a capacity of 150 tenants or 60,000 powered vehicles, whichever is reached first. It contains everything needed to serve those tenants' day-to-day operations without calling another cell. The cell contains the 11 cell-placed services from the service catalog in section 9.2: asset-service, workorder-service, pm-service, inventory-service, purchasing-service, compliance-service, mobile-sync-service, fault-service, notification-service, integration-hub and web-bff.

| Layer | Contents | Kubernetes namespaces |
| --- | --- | --- |
| Edge-facing | web-bff (3 to 12 replicas), Kong data plane replicas for the cell | `cell-edge` |
| Domain services | asset, workorder, pm, inventory, purchasing, compliance, mobile-sync | `cell-domain` |
| Signal consumers | fault-service plus the cell's consumers of `tw.telematics.signal.cell.v1` (asset meter updater, pm hand-off) | `cell-signals` |
| Messaging and integration | notification-service, integration-hub, Temporal workers for pm-service and integration-hub | `cell-async` |
| Platform add-ons | Debezium connectors on MSK Connect (3 workers), KEDA, External Secrets Operator, OpenTelemetry collector (DaemonSet and gateway) | `platform` |
| Data | Aurora cluster, MSK, OpenSearch, Valkey, S3 prefixes (outside the cluster) | n/a |

**Cell identity.** Every cell has a code (`use2-c01`), a region, a status (provisioning, open, draining, full, closed), a tenant count and a vehicle count, held by tenant-service in the `control` cluster. A cell is `open` for new tenant placement until it reaches 80% of either capacity measure (120 tenants or 48,000 vehicles); from there, it is `full` for new placement but continues to serve growth of existing tenants up to the 100% limits. That 20% reserve is how existing tenants add vehicles without moving.

**Data in the cell.** The cell's Aurora cluster holds all tenant-owned tables for that cell's tenants in a single shared schema, with `tenant_id` as the first column of each primary key and Row-Level Security enforced by ADR-002. The Debezium connectors read outbox tables and publish to the cell's MSK domain topics. Section 15.3 describes the data-tier controls. A cell never reads another cell's data store. Cross-cell needs (a marketplace vendor serving several tenants, for example) go through the control plane per ADR-016.

**What the cell does not contain.** The cell does not run identity, authorization writes, billing, marketplace or the telematics pipeline. authz-service has read replicas inside each cell for low-latency checks (typically under 5 ms at p95 with the cache described in section 14.4), but relationship writes go to the control plane. Telematics signals reach the cell as a routed fan-out stream, so the cell's blast radius is not exposed to vendor traffic directly.

**Figure 17.3 — Cell anatomy**

```mermaid
flowchart LR
  subgraph EKS["EKS cluster, cell use2-c01"]
    subgraph NSE["cell-edge"]
      BFF["web-bff"]
      KongDP["Kong data plane"]
    end
    subgraph NSD["cell-domain"]
      AST["asset-service"]
      WO["workorder-service"]
      PM["pm-service"]
      INV["inventory-service"]
      PUR["purchasing-service"]
      CMP["compliance-service"]
      MOB["mobile-sync-service"]
    end
    subgraph NSS["cell-signals"]
      FLT["fault-service"]
    end
    subgraph NSA["cell-async"]
      NTF["notification-service"]
      INT["integration-hub"]
    end
    subgraph NSP["platform"]
      DBZ["Debezium on MSK Connect"]
      OTEL["OTel collector"]
    end
  end
  AUR[("Aurora writer + 2 readers")]
  MSK[("MSK 3 brokers")]
  OS[("OpenSearch 3 data nodes")]
  VK[("Valkey primary + 2 replicas")]
  S3[("S3 prefixes per tenant")]
  KongDP --> BFF
  BFF --> WO
  BFF --> AST
  WO --> AUR
  AST --> AUR
  AST --> OS
  INV --> AUR
  DBZ --> AUR
  DBZ --> MSK
  FLT --> MSK
  NTF --> VK
  BFF --> VK
  MOB --> S3
  CMP --> S3
```

Figure 17.3 shows how the cell's workloads, grouped by namespace, relate to the data stores they own. Aurora is the system of record; MSK carries events published through the outbox (ADR-004); OpenSearch provides tenant-filtered search (section 8.4); Valkey serves caches and counters; S3 holds attachments and compliance records. Namespaces are the unit for NetworkPolicy, ResourceQuota and Linkerd authorization policy.

**Provisioning a cell** is automated end to end and completes in under 4 hours of elapsed time, well inside the one-business-day target of QAS-17 (see Figure 18.3 in section 18.3). The first three cells are created before GA; `use2-c04` is scheduled for 2028-Q1 and the capacity plan in section 21.1 shows when later cells are needed.

### 17.6 Infrastructure as Code

All infrastructure is defined in Terraform 1.9 and stored in the `tidewater/infrastructure` GitHub repository, owned by the Platform squad. The layout reflects the cell model.

| Path | Contents | State |
| --- | --- | --- |
| `modules/network` | VPC, subnets, route tables, endpoints, transit gateway attachments | n/a (module) |
| `modules/eks` | EKS cluster, Karpenter, IRSA roles, add-on bootstrap | n/a |
| `modules/cell` | Composes network, EKS, Aurora, MSK, OpenSearch, Valkey, S3, KMS keys, Debezium | n/a |
| `modules/regional` | Regional services tier, EMQX, Temporal, telematics MSK, S3 landing buckets | n/a |
| `envs/prod-us/cells/use2-c01` ... | One root module per cell | One workspace and state file per cell |
| `envs/prod-us/control-plane`, `envs/prod-us/regional` | Control plane and regional tier | One workspace each |
| `envs/prod-ca/cells/cac1-c01` | Canadian cell (Phase 3) | One workspace |
| `envs/staging`, `envs/dev` | Lower environments | One workspace each |

**One workspace per cell** keeps the blast radius of a `terraform apply` to a single cell and allows cells to be at different module versions during a staged rollout. State lives in S3 in `tw-shared-services` with DynamoDB locking, versioning on, and SSE-KMS. Module versions are pinned with Git tags (`modules/cell@v1.14.2`). The upgrade pattern is the same as for software: staging first, then one canary cell, then the rest in batches of one.

**Workflow.** Changes go through pull requests. A plan runs automatically for every affected workspace using Atlantis-style GitHub Actions jobs with OIDC-assumed roles; the plan output is posted to the pull request. Policy as code (Open Policy Agent `conftest` against the plan JSON) blocks: public S3 buckets, unencrypted volumes, security groups open to 0.0.0.0/0 except on the edge NLBs, missing tags, RDS or Aurora clusters without deletion protection, and instance families outside the approved list. `tflint` and `checkov` run alongside, and `infracost` posts a monthly cost delta that supports the cost review in section 21.3. Apply requires one approval from the Platform squad and, for production, a second approval from SRE (Isaac Boateng's team). Applies run from a protected branch only.

**Drift and secrets.** A nightly job runs `terraform plan -detailed-exitcode` against every workspace and opens a ticket on drift. Kubernetes objects are not managed by Terraform beyond bootstrap; everything else is delivered through Argo CD (section 18.3), which avoids two systems competing to own the same resource. Secrets are never stored in Terraform state values where avoidable; Aurora master credentials are managed by AWS Secrets Manager rotation, and workloads obtain secrets through External Secrets Operator (section 13.5).

**Tagging.** Every resource carries `tw:cell`, `tw:service`, `tw:squad`, `tw:env` and `tw:cost-center` tags. Cost allocation tags feed the per-cell and per-service cost views required by the cost model in section 21.2 and the monthly cost review that tests QAS-19.

## 18. Deployment and Delivery

Delivery is built around three ideas: every change reaches production through the same GitOps path (ADR-018), every deployment is a progressive canary with automated analysis, and no deployment may cause downtime (NFR-AVL-003, QAS-11). With 58 engineers in 8 squads shipping in parallel (DRV-11), the pipeline is deliberately uniform: a squad changes its service, not the machinery. The Platform squad owns the pipeline, and each squad owns the pipeline configuration for its services.

### 18.1 Environments

| Environment | Account | Purpose | Data | Deployment trigger |
| --- | --- | --- | --- | --- |
| Local / preview | `tw-dev` | Per-pull-request preview namespaces with ephemeral Aurora clones (Aurora fast cloning from a masked template), Kafka in a shared dev MSK | Synthetic only | Pull request label `preview` |
| `dev` | `tw-dev` | Integration of main-branch builds; used by squads for cross-service testing | Synthetic only | Every merge to `main` |
| `staging` | `tw-staging` | Production-like topology at one-tenth scale; load, soak, failover and migration rehearsals; synthetic Keelson and Brightwater device fleets | Synthetic plus masked structural samples; never customer data | Automatic after dev checks pass |
| `prod-us` | `tw-prod-us` | Production, control plane, regional tier and cells `use2-c01` to `use2-c03` | Customer data | Promotion by release train, canary per cell |
| `prod-ca` | `tw-prod-ca` | Production Canadian cell from Phase 3 | Canadian customer data | Same pipeline, manually approved start |
| `sandbox` | `tw-sandbox` | Customer sandbox tenants from P2 (Enterprise) | Customer-created sandbox copies | Follows production version, one day behind |

Production data is never copied to lower environments. Staging obtains realistic shapes from a masking job that consumes anonymized statistical profiles, not rows. Design partner tenants (Phase 0) run in `prod-us` from the first day, in cell `use2-c01`, because CON-07 fixes the P0 date at 2027-01-11 and a separate alpha environment would delay hardening. Their tenants carry a `design_partner` flag that routes their canary traffic first, so they receive changes ahead of other customers by roughly 24 hours, with their written consent.

**Release cadence.** Services deploy continuously to dev and staging. Production promotion runs as a daily release train at 10:00 Eastern on weekdays with a freeze at 15:00 Eastern on Fridays and for 48 hours around US federal holidays; a break-glass hotfix path bypasses the train but not the canary. The freeze does not apply to rollbacks or security patches under the vulnerability SLAs of section 13.6 (critical in 7 days, high in 30, medium in 90).

### 18.2 CI Pipeline

CI is GitHub Actions on self-hosted ephemeral runners (arm64 and amd64) in `tw-shared-services`. A monorepo per squad holds each squad's services; shared libraries are versioned packages. The pipeline for a service has the following stages, each blocking.

| Stage | Tools | Fails the build when |
| --- | --- | --- |
| Build | Gradle (Kotlin), `go build`, `pnpm` (TypeScript) | Compile errors; reproducible build check differs |
| Unit and component tests | JUnit 5, Testcontainers (PostgreSQL 16, Kafka), Go test | Any failure; coverage below 70% line coverage on changed files |
| Contract tests | Pact for gRPC and REST consumers; Avro compatibility check against Apicurio Registry | Backward-incompatible schema (QAS-13) or broken consumer contract |
| Static analysis | detekt, golangci-lint, ESLint, Semgrep rules for tenant context | Any high finding; missing `tenant_id` guard in a repository method |
| Dependency scan | Snyk | Critical or high vulnerabilities without an approved exception |
| Container build and scan | Docker buildx (arm64), Trivy | Critical or high OS or library vulnerabilities |
| Sign and attest | Cosign keyless signing with GitHub OIDC; SBOM (CycloneDX) attestation | Signing failure |
| Publish | Push to ECR in `tw-shared-services`, replicate to us-west-2 | Registry push error |
| Manifest update | Bot opens a pull request to the GitOps repository changing the image digest | None; PR merges automatically for dev and staging |

Image references use the immutable digest, not a tag. Admission control in each cluster (Kyverno) rejects images that are unsigned, not from the approved ECR registry, or running as root. This implements the software supply-chain controls required by threat THR-14 in section 13.2.

**Test pyramid targets.** The suite for a typical domain service runs in under 8 minutes on CI. End-to-end tests (Playwright for web, Detox for mobile) run against `dev` after merge and gate promotion to staging; a nightly contract suite exercises every vendor adapter with recorded fixtures for the five telematics vendors. Performance regressions are caught by a k6 suite in staging run on every release train, comparing p95 reads (300 ms) and writes (500 ms) against budget (NFR-PERF-001).

**Figure 18.1 — CI/CD pipeline**

```mermaid
flowchart LR
  Dev["Developer pull request"] --> GH["GitHub Actions"]
  subgraph CI["CI stages"]
    B["Build"] --> T["Unit, component, contract tests"]
    T --> S["Semgrep, Snyk"]
    S --> I["Image build, Trivy scan"]
    I --> SG["Cosign sign + SBOM"]
  end
  GH --> B
  SG --> ECR[("ECR registry<br/>tw-shared-services")]
  ECR --> GOPS["GitOps repo<br/>image digest PR"]
  GOPS --> ACD["Argo CD per cluster"]
  ACD --> ARO["Argo Rollouts<br/>canary 5, 25, 100 percent"]
  ARO --> PROD["Production cell"]
  ARO -. "analysis fails" .-> RB["Automatic rollback"]
```

Figure 18.1 follows a change from pull request to production. Quality gates are all before the registry; after the image is signed, the only way to change what runs is a pull request to the GitOps repository, which Argo CD reconciles per cluster. Argo Rollouts performs the canary and the rollback path is automatic when analysis fails.

### 18.3 GitOps with Argo CD

ADR-018 selects Argo CD with Argo Rollouts. Each EKS cluster runs its own Argo CD instance (an "Argo CD per cluster" model rather than one central controller), so that a failure or compromise of a central tool cannot affect every cell and so that a cell can be reconciled while the control plane is unreachable. The GitOps repository `tidewater/deployments` holds Kustomize bases for each service and overlays per environment and cell. Overlays set replica counts, resource requests, feature flag defaults and the cell's identity (`CELL_ID=use2-c01`).

**Reconciliation.** Argo CD applications are generated by an ApplicationSet that scans the `clusters/` directory. Sync is automated with self-heal enabled and prune enabled, with these exceptions: CRDs and namespaces are synced with manual approval, and Aurora-bound migrations are not run by Argo CD (they use the process in section 18.5). Sync waves order bootstrap: wave 0 namespaces and CRDs, wave 1 Linkerd and External Secrets, wave 2 platform add-ons, wave 3 domain services, wave 4 edge. Drift is corrected within three minutes. Manual `kubectl` writes in production are forbidden by RBAC and detected by Kyverno audit policy.

**Promotion.** Promotion is a Git operation. After a service passes staging, a promotion bot raises one pull request per production cluster in a defined order: control plane cluster and regional cluster first, then one canary cell (`use2-c01`), then `use2-c02` and `use2-c03` together. The canary cell is rotated quarterly so that a single cell does not always take new code first. Each pull request merges only after the previous cluster's rollout reports healthy for 30 minutes, measured by the SLO burn rates in section 19.3.

**Provisioning a new cell.** Argo CD is also the final step of cell provisioning. Terraform creates the cell's infrastructure, installs Argo CD and registers the cluster; Argo CD then syncs the whole stack from Git. Because the baseline in Git is the same as the existing cells', a new cell is a copy rather than a bespoke build, which is how QAS-17 (provisioned and serving in under one business day) is met in practice with about 4 hours elapsed.

**Figure 18.3 — New cell provisioning**

```mermaid
sequenceDiagram
  autonumber
  participant Ops as SRE engineer
  participant TF as Terraform workspace
  participant AWS as AWS (EKS, Aurora, MSK, OpenSearch, Valkey)
  participant ACD as Argo CD (new cluster)
  participant SM as Smoke tests
  participant TS as tenant-service
  Ops->>TF: create workspace envs/prod-us/cells/use2-c04
  TF->>AWS: apply network, EKS, data stores, KMS keys
  AWS-->>TF: resources ready (about 90 min)
  TF->>ACD: install Argo CD, register cluster, apply root application
  ACD->>ACD: sync waves 0 to 4 from deployments repo
  ACD-->>Ops: all applications Healthy and Synced
  Ops->>SM: run cell smoke suite
  SM->>AWS: create synthetic tenant, asset, work order, DVIR
  SM-->>Ops: pass (cell serves traffic, RLS test passes, DR replication lag under 60 s)
  Ops->>TS: mark cell use2-c04 status open
  TS-->>TS: cell becomes eligible for tenant placement
```

Figure 18.3 shows the sequence for adding a cell, referred to in section 17.5 and tested as QAS-17. The smoke suite creates a synthetic tenant, exercises the work order, mobile sync and telematics routing paths, runs the cross-tenant isolation tests from section 15.5 and confirms that Global Database replication lag is under 60 seconds. Only after the suite passes does tenant-service mark the cell open.

### 18.4 Progressive Delivery

Every production deployment of a service uses an Argo Rollouts canary with three steps: 5% of traffic, then 25%, then 100%. Traffic splitting uses Linkerd's SMI-compatible `TrafficSplit` resources, which means that the split applies to east-west gRPC traffic as well as to edge traffic through Kong. Between steps the rollout pauses for an automated analysis run.

| Step | Traffic | Minimum hold | Analysis checks |
| --- | --- | --- | --- |
| 1 | 5% | 10 minutes | Error rate, p95 latency, saturation versus the stable version |
| 2 | 25% | 10 minutes | Same checks, plus consumer lag for event-driven services |
| 3 | 100% | 10 minutes of post-promotion observation | SLO burn rate for the service's SLIs |

**Analysis templates.** The `AnalysisTemplate` for domain services queries Grafana Mimir for four metrics: the canary's HTTP/gRPC success ratio must be at least 99.5% and not more than 0.3 percentage points below the stable version; p95 latency must be no more than 20% above stable and below the budget (300 ms for reads, 500 ms for writes); the JVM or Go runtime saturation (CPU, memory, GC pause) must be within bounds; and, for services that publish events, the outbox lag must be under 5 seconds. Services with Kafka consumers also check consumer group lag against the budget in section 10.14.3. Two consecutive failed measurements, taken 60 seconds apart, trigger an abort.

**Automated rollback.** On an abort, Argo Rollouts shifts traffic to the stable ReplicaSet within seconds and marks the revision degraded. The full cycle from the first bad measurement to restored traffic is bounded by the 10-minute rollback target in QAS-11. Rollouts for services in the canary cell page the owning squad; rollbacks in other cells open a ticket and the promotion bot halts further promotions of that version.

**Figure 18.2 — Canary rollout state machine**

```mermaid
stateDiagram-v2
  [*] --> Stable
  Stable --> Canary5 : new revision approved
  Canary5 --> Analysis5 : hold 10 min
  Analysis5 --> Canary25 : checks pass
  Analysis5 --> Aborted : checks fail
  Canary25 --> Analysis25 : hold 10 min
  Analysis25 --> Full : checks pass
  Analysis25 --> Aborted : checks fail
  Full --> Observed : 100 percent traffic
  Observed --> Stable : SLO burn within budget
  Observed --> Aborted : burn rate breach
  Aborted --> RolledBack : shift traffic to stable
  RolledBack --> Stable : revision marked degraded
```

Figure 18.2 shows the lifecycle of a rollout. The only forward path passes through two automated analyses, and every state after the first canary step has a path back through `Aborted` and `RolledBack` to the previous stable revision. A rollout that passes all steps still returns to `Stable` only after the post-promotion observation window shows the service within its error budget.

**Zero-downtime requirements.** Services must tolerate rolling updates: readiness probes gate traffic; `preStop` hooks hold 15 seconds so that the load balancer deregisters first; JVM services drain in-flight gRPC calls for up to 30 seconds; and graceful consumer shutdown commits Kafka offsets before exit. Database changes follow the expand-contract rules of section 18.5. Two versions of a service must always be able to run together during a rollout, so event schemas and gRPC contracts are backward compatible (ADR-005, QAS-13). Scheduled maintenance is not excluded from the SLA (a commercial term of all three plans), so there is no maintenance window at all.

### 18.5 Database Migrations in a Cell Fleet

A fleet of cells means every schema change must be applied to many Aurora clusters (three at GA, up to eight or so by the end of 2028) without downtime and without letting cells drift. Services use Flyway with versioned SQL migrations stored beside the service. Migrations never run as part of application start-up in production; they run as a Kubernetes Job in a pre-sync hook through the same GitOps path, once per cell, using a dedicated database role (`migrator`) with DDL rights, while the application role has none.

The rules, enforced by CI linting (a custom Flyway check plus `squawk` for PostgreSQL), are as follows.

1. **Expand, then contract.** A schema change ships as at least two releases. The expand release adds nullable columns, new tables or new indexes (created `CONCURRENTLY`); the code is deployed that writes both forms; data is backfilled in batches by a Temporal workflow; the contract release drops the old column no sooner than two release trains after the last reader is gone.
2. **No long locks.** Statements that take `ACCESS EXCLUSIVE` locks are rejected unless they set `lock_timeout = '3s'` and are retried with backoff. `ALTER TABLE ... ADD COLUMN` with a volatile default is rejected; `NOT NULL` constraints are added as `NOT VALID` then validated.
3. **RLS is part of the migration.** A new tenant-owned table must define `tenant_id` as the first primary key column, enable and force Row-Level Security, and create the `tenant_isolation` policy. The CI check fails any migration that creates a table without them (section 15.3).
4. **Idempotence and order.** Migrations are idempotent where possible, forward-only in production, and checked for checksum drift against the repository. Rollback is by a compensating forward migration, not by reversing.
5. **Large backfills** run as throttled Temporal workflows that copy 5,000 rows per batch with a 100 ms pause and stop automatically if Aurora writer CPU exceeds 65% or replica lag exceeds 5 seconds.

**Rolling across cells.** The migration job runs in staging first, then in the canary cell, then in the other cells one at a time with the 30-minute health gate used for deployments. A schema version table in the control plane records the version of each cell and service, and a dashboard shows any cell more than one migration behind. The rule that every release must be compatible with the previous schema version, and the previous release with the next, allows cells to be briefly at different versions without incident. Control plane databases (`control`, `authz`, `marketplace`) follow the same pipeline but are migrated before the cells, because cell services depend on them.

**Event schema changes** are handled separately. Avro schemas are registered in Apicurio Registry with backward compatibility; the registry check in CI blocks incompatible changes (QAS-13) and the compatibility mode is enforced per subject. See section 10.14.2.

### 18.6 Feature Flags

Feature flags use OpenFeature SDKs with flagd. The flag definitions are stored in Git (`tidewater/flags`), reviewed through pull requests, and distributed to every cluster by flagd sidecars or the in-process provider; no flag evaluation calls leave the cluster, so an external dependency cannot affect request latency or availability. NFR-MAINT-003 requires that every phased capability sits behind a flag, which is how the Phase 1, 2 and 3 scopes are released without separate code branches.

| Flag type | Example | Targeting | Lifetime |
| --- | --- | --- | --- |
| Release | `marketplace.quotes.enabled` | Per environment, per plan, per tenant, per cell | Removed within 2 releases after full rollout |
| Entitlement | `plan.professional.custom-roles` | Derived from the tenant's plan by billing-service and tenant-service entitlements | Permanent, owned by billing-service |
| Operational | `ingest.gannet.polling.enabled`, `notifications.sms.kill-switch` | Global, with SRE as owner | Permanent |
| Experiment | `wo.list.virtualized-grid` | Percent of users, by tenant | Up to 60 days |
| Migration | `migration.cutover.rollback-window` | Per tenant | Removed at Classic sunset |

Flags are evaluated with a context including `tenant_id`, `cell_id`, `plan_code` and `user_role`. Each flag has an owner, an expiry date and a kill-switch status; a weekly job opens tickets for flags past expiry. A flag may not gate a security control or a data-integrity rule (for example, RLS cannot be flagged off). Changes to operational flags in production are written to the audit log (section 16.3), and any flag change affecting more than 5% of tenants requires a second approver. The mobile app reads a signed flag bundle during sync so that offline behavior remains deterministic for up to 72 hours (section 18.7).

### 18.7 Mobile Release Process

The mobile app is one React Native 0.76 application for technicians and drivers (ADR-012). It supports iOS 16+ and Android 11+ (CON-08), including rugged devices, and cannot contain AGPL-licensed code (CON-10, enforced by a license scan in CI). Releases pass through the stores and, for JavaScript-only changes, an over-the-air path.

| Channel | Audience | Mechanism | Cadence |
| --- | --- | --- | --- |
| Internal | Tidewater employees | TestFlight internal and Firebase App Distribution | Every merge to `main` |
| Beta | Design partners and opted-in tenants | TestFlight external, Play Console closed testing | Weekly |
| Production | All users | App Store and Google Play, staged rollout (iOS phased release over 7 days; Android 5% → 20% → 50% → 100%) | Every two weeks |
| OTA hotfix | All users on compatible native build | Expo EAS Update (self-hosted update server), signed bundles | As needed, JavaScript and assets only |

**Compatibility with offline use.** A technician may be offline for up to 72 hours (NFR-MOB-001, DRV-04), so the server must serve clients up to three release generations old. The sync protocol (section 9.15) is versioned: mobile-sync-service accepts the current protocol version and the previous two, and responds with `426 Upgrade Required` plus a deprecation date only after 90 days. Local WatermelonDB migrations are applied on upgrade and must be additive; a destructive local change requires a full re-sync, which the app does automatically when connectivity is good. The minimum supported app version is raised only through a feature flag and always with at least 30 days' notice in-app.

**Quality gates.** A release candidate must pass the Detox end-to-end suite on a device farm (the reference mid-tier rugged Android device with 6 GB RAM, and iPhone SE class hardware), a cold-start benchmark of 3 seconds or less (NFR-PERF-009), a sync of 500 queued changes in 30 seconds or less on throttled LTE (QAS-05), and a crash-free sessions rate of at least 99.5% in beta. Sentry captures crashes and symbolicated errors (section 19.1), and a staged rollout halts automatically if the crash-free rate falls below 99.0% in the first 5% cohort.

## 19. Observability

Observability serves three audiences: engineers who debug and operate the Platform, SRE who run the on-call rotation and error budgets, and customers' tenant administrators who need to see the health of their own integrations and telematics (NFR-OBS-004). The architecture requires that every request is traced end to end (NFR-OBS-001), that SLO dashboards exist per tenant (NFR-OBS-002), that on-call is 24x7 (NFR-OBS-003), and that every paging alert has a runbook (NFR-MAINT-004).

### 19.1 Telemetry Standards

All services emit telemetry through OpenTelemetry SDKs (Java agent for Kotlin, the Go SDK, and the Node.js SDK for web-bff and the web client), exporting OTLP to a collector in the same cluster. A DaemonSet collector collects node and pod metrics and logs; a gateway collector tier applies tail-based sampling, attribute processing and redaction before data reaches the backends. The mobile app and the React web app send errors and performance events to Sentry and traces through the OTLP/HTTP endpoint at the edge with a 10% sampling rate.

**Figure 19.1 — Observability pipeline**

```mermaid
flowchart LR
  subgraph Sources
    JVM["Kotlin services<br/>OTel Java agent"]
    GO["Go services<br/>OTel Go SDK"]
    NODE["web-bff<br/>OTel Node SDK"]
    LNK["Linkerd proxies"]
    INFRA["Aurora, MSK, OpenSearch<br/>CloudWatch exporters"]
  end
  subgraph Clients
    WEB["React web app"]
    MOB["React Native app"]
  end
  DS["OTel collector<br/>DaemonSet"]
  GW["OTel collector gateway<br/>tail sampling, redaction"]
  MIM[("Grafana Mimir<br/>metrics")]
  LOK[("Grafana Loki<br/>logs")]
  TMP[("Grafana Tempo<br/>traces")]
  GRA["Grafana dashboards<br/>and alert rules"]
  PD["PagerDuty"]
  SEN["Sentry"]
  JVM --> DS
  GO --> DS
  NODE --> DS
  LNK --> DS
  INFRA --> GW
  DS --> GW
  GW --> MIM
  GW --> LOK
  GW --> TMP
  MIM --> GRA
  LOK --> GRA
  TMP --> GRA
  GRA --> PD
  WEB --> SEN
  MOB --> SEN
  SEN --> PD
```

Figure 19.1 shows the path of telemetry. Server-side signals flow through the two collector tiers to Mimir, Loki and Tempo; Grafana queries all three and evaluates alert rules that page through PagerDuty. Client errors go to Sentry, which also integrates with PagerDuty for regression spikes. Keeping a single standard (OpenTelemetry) means that a backend can be replaced without touching application code.

**Conventions.** Every span, metric and log record carries the resource attributes `service.name`, `service.version`, `deployment.environment`, `tw.cell_id`, `tw.region` and `tw.squad`. Request-scoped telemetry also carries `tw.tenant_id` (a ULID, never a name) and a W3C `traceparent` that is propagated through HTTP, gRPC and Kafka headers, so that a single trace can follow a technician's mobile sync through Kong, mobile-sync-service, the outbox, Debezium and the downstream consumers. Metric labels never include user identifiers or free text, and tenant labels are applied only to a defined set of per-tenant metrics (section 19.4) to control cardinality.

**Logging standard.** Logs are JSON, one line per event, with `timestamp`, `level`, `message`, `trace_id`, `span_id`, `tw.tenant_id` and an `event.code` for anything alertable. Personal data (names, phone numbers, email addresses, GPS positions, VINs in free text) must not be logged; a redaction processor in the gateway collector masks email addresses, phone numbers and 17-character VIN patterns as defense in depth, and a CI rule flags log statements that pass whole domain objects. This mitigates the log-injection threat THR-13 described in section 13.2.

### 19.2 Metrics, Logs and Traces

| Signal | Backend | Retention | Volume at full scale (estimate) | Sampling and notes |
| --- | --- | --- | --- | --- |
| Metrics | Grafana Mimir (S3 block storage, 3 zones) | 13 months at 1-minute resolution, downsampled to 5 minutes after 30 days | About 6 million active series | Prometheus-compatible; histograms use native histograms with the SLI buckets 50, 100, 300, 500, 800, 1,200 ms |
| Logs | Grafana Loki (S3, tenant-labelled streams) | 30 days hot, 1 year archive in S3 | About 2.5 TB per day before compression | Debug logs off in production; info logs sampled 1-in-10 for high-volume health checks |
| Traces | Grafana Tempo (S3) | 14 days | About 150 GB per day | Tail sampling: 100% of errors and traces over 1 second; 100% of critical fault traces; 5% of others |
| Client errors | Sentry (SaaS, EU data processing disabled, US region) | 90 days | n/a | Mobile and web crashes with symbolication; scrubbed of PII before send |
| Audit events | audit-service (not observability) | 7 years | n/a | Separate system; see section 16.3 |

These retention periods follow the bible retention table: application logs 30 days hot and 1 year archive, traces 14 days. Observability data is kept out of the audit log's scope on purpose; operational telemetry may be sampled and rewritten, while audit events may not (ADR-019).

**Metrics.** The four golden signals are the baseline for each service via a shared library: request rate, error ratio, latency histogram, and saturation. In addition, services expose business metrics which feed alerting and dashboards: for example `workorder_created_total`, `outbox_lag_seconds`, `pm_recalc_duration_seconds`, `sync_batch_duration_seconds`, `fault_to_wo_duration_seconds`, `ingest_accepted_total{vendor}` and `signal_visible_latency_seconds{vendor}`. Kafka consumer lag is collected from MSK through the Prometheus JMX exporter and through Burrow-style lag calculations, then used both for alerts and for KEDA autoscaling.

**Logs.** Loki indexes only the labels `cluster`, `namespace`, `service`, `level` and `tw.tenant_id`; the log body is searched with LogQL line filters. Access to logs is role-restricted and logged; support engineers see tenant-scoped logs only through the support access process in section 14.7. Compression and S3 intelligent tiering keep logging near 4% of infrastructure cost.

**Traces.** Tempo stores traces with the service graph and span metrics generated at ingest. A critical-fault trace spans seven services and four Kafka hops; each hop records its own latency and the pipeline latency budget in Figure 10.8 is checked against it. Exemplars link slow histogram buckets to specific traces from the Grafana dashboards, which is the main debugging workflow for latency budget breaches.

### 19.3 Service Level Objectives

SLOs are defined as code in the `tidewater/slo` repository (Sloth-style specifications) and generate the Mimir recording rules, the multi-window burn-rate alerts and the Grafana dashboards. The platform-wide monthly availability objective is 99.9% (NFR-AVL-001), and plan SLAs are 99.5% (Essentials), 99.9% (Professional) and 99.95% (Enterprise) (NFR-AVL-002). The SLO table restates the performance targets of the requirements; the error budget for a 99.9% objective is 43.2 minutes per 30-day month, and for 99.95% it is 21.6 minutes.

| SLI | SLO target | Window | Source |
| --- | --- | --- | --- |
| API read availability and latency | p95 ≤ 300 ms, p99 ≤ 800 ms | 30 days | Kong and web-bff histograms |
| API write latency | p95 ≤ 500 ms, p99 ≤ 1,200 ms | 30 days | Kong histograms |
| Web LCP and INP | LCP ≤ 2.5 s at p75; INP ≤ 200 ms at p75 | 28 days | Real-user monitoring through OTel web SDK |
| Search | p95 ≤ 400 ms on a 1M-document tenant index | 30 days | OpenSearch client spans |
| Standard report, 12 months, L tenant | ≤ 10 s | 30 days | analytics-service spans |
| Operational dashboard freshness | ≤ 5 minutes | 30 days | Lag between Aurora commit and ClickHouse visibility |
| Telematics vendor delivery to signal visible | p95 ≤ 60 s (push vendors); p95 ≤ 180 s (Gannet, polled) | 30 days | `signal_visible_latency_seconds` |
| Telematics ingest acceptance | 99.9% of vendor deliveries accepted | 30 days | telematics-ingest response codes |
| Critical fault to auto-created work order | p95 ≤ 90 s | 30 days | `fault_to_wo_duration_seconds` |
| New meter reading to PM due recalculated | ≤ 5 minutes | 30 days | pm-service spans |
| Mobile cold start | ≤ 3 s on the reference rugged Android device | per release | Device farm and Sentry performance |
| Mobile sync of 500 queued changes | ≤ 30 s on LTE | per release | Synthetic sync probe plus real telemetry |
| Notification dispatch | p95 ≤ 30 s (push, SMS, in-app); ≤ 2 minutes (email) | 30 days | notification-service spans |
| Audit pack export, 500 assets and 12 months | ≤ 10 minutes | 30 days | compliance-service workflow duration |

**Burn-rate alerting.** Each availability SLO has two alert pairs on the multi-window, multi-burn-rate pattern: a fast burn (14.4 times the budget over 1 hour and 5 minutes) pages immediately; a slow burn (6 times over 6 hours and 30 minutes) pages during business hours or opens a ticket depending on remaining budget. Alerts are defined per service and per cell, so a single failing cell cannot hide inside a healthy global ratio.

**Error budget policy.** When a service has consumed more than 50% of its monthly error budget before mid-month, the owning squad must reserve its next sprint's capacity for reliability work, and promotions of risky changes (schema changes, dependency upgrades) are paused. At 100% budget consumption, feature deployments for that service stop until the budget recovers, excepting fixes that improve reliability. The monthly SLO review in the operations meeting reports the status against SM-12 (platform availability at or above 99.9%).

### 19.4 Per-Tenant Observability

Tenant-level visibility has two purposes: internal (detect that one tenant is suffering or causing harm) and external (give tenant administrators health views for integrations and telematics, NFR-OBS-004, NFR-OBS-002).

**Internal.** A defined set of metrics carries `tw.tenant_id`, with cardinality bounded by tenant count (600 tenants at most by 2028-12-31): request counts and latency by tenant at Kong, API throttling events by tenant (QAS-07), sync batch sizes and error rates, outbox lag, telematics messages received per tenant and vendor, and integration sync outcomes. Per-tenant SLO dashboards show the tenant's observed availability and latency against its plan SLA and the service credit tiers (10% below the SLA; 25% below the SLA minus 0.5 points; 50% below 99.0%). A monthly SLO report is generated for each Enterprise tenant for the customer success manager, and the same data is used by finance to compute service credits.

**Noisy-neighbor detection.** An alert fires when any tenant accounts for more than 40% of a cell's API requests over 15 minutes, or when a single tenant's database time exceeds 30% of cell Aurora load (from Performance Insights tagged by the `application_name` that carries the tenant ID hash). The response runbook first checks plan limits at Kong, then applies tighter per-tenant throttles; enforcement mechanisms are in section 15.4.

**External.** Tenant admins see an Integration Health page and a Telematics Health page in the web app. Both are built from the same events and metrics, but filtered and exposed through the API of analytics-service and integration-hub, never by letting tenants query the observability stack.

| View | Contents | Freshness |
| --- | --- | --- |
| Integration Health | Last sync time, status, records succeeded and failed, mapping errors, next scheduled run, for each connection (Ledgerline, Bookwright, Quarry, FuelPath, Meridian, OEM, Axlewright) | 1 minute |
| Telematics Health | Per connection and vendor: last message time, device count reporting, silent devices over 24 hours, fault ingestion rate, dedup rate, binding gaps | 5 minutes |
| Mobile Sync Health | Users with pending changes older than 24 hours, oldest unsynced change, devices needing re-authentication after 72 hours | 5 minutes |
| Notification Delivery | Failed and suppressed notifications by channel | 5 minutes |
| Status | Platform status incidents, with per-cell scope hidden | Within 15 minutes of detection (NFR-AVL-006) |

### 19.5 Alerting and On-Call

Alerts are of two kinds: symptoms, which page, and causes, which do not. A page must be actionable, urgent, and linked to a runbook (NFR-MAINT-004); anything else becomes a ticket or a dashboard. PagerDuty is the system of record for paging. The on-call model is 24x7 with a primary and a secondary SRE (a rotation of 8 engineers on weeklong shifts, "follow-the-sun" not used because of team size), and a squad on-call per service group during business hours, which engages for application-specific incidents. The incident commander role rotates among senior engineers and SRE (section 20.8).

| Severity | Examples | Notification | Acknowledge target |
| --- | --- | --- | --- |
| SEV1 | Platform-wide outage; loss of a cell; data integrity risk; security incident confirmed | Phone call plus push to primary, secondary and incident commander; engineering manager auto-added after 10 minutes | 5 minutes |
| SEV2 | Major feature unavailable (work orders, mobile sync, DVIR); telematics pipeline lag above budget; one-tenant outage | Push and SMS to primary; secondary after 10 minutes | 15 minutes |
| SEV3 | Degradation with workaround; single integration down; elevated errors without customer impact | Ticket plus Slack; paged only in business hours | 4 business hours |
| SEV4 | Cosmetic issues, non-urgent defects | Ticket | Next sprint |

**Alert hygiene.** Every alert has an owner, a runbook link, a dashboard link and a severity. Alerts that fire without action more than twice in a month are reviewed and removed or retuned in the monthly alert review. The target is fewer than 5 pages per on-call week and under 2 out-of-hours pages per night on average; the number of pages and time-to-acknowledge are tracked as operational metrics. Dependencies are modeled so that an upstream failure suppresses downstream symptoms: if the Aurora writer of cell `use2-c02` fails over, alerts about its services' error rates are grouped under one incident.

**Runbooks** live beside the service in Git (`runbooks/<alert-name>.md`) with the standard sections Meaning, Impact, Diagnosis, Mitigation, Escalation and Rollback, and are checked by CI for the existence of one for every alert definition. The status page (`status.tidewater.app`) is updated within 15 minutes of the declaration of a customer-visible incident (NFR-AVL-006, see Figure 20.2).

## 20. Reliability and Disaster Recovery

The reliability design combines redundancy within a region (three Availability Zones), isolation between cells, graceful degradation of non-critical dependencies, and a warm standby in a second region. The canonical targets are RPO 15 minutes and RTO 4 hours for transactional data after the loss of the primary region (NFR-DR-001, NFR-DR-002, ADR-017), and an RPO of 1 hour for raw telematics (NFR-DR-003), because vendors replay from their buffers and Keelson devices buffer for 72 hours.

### 20.1 Failure Domains

The architecture defines nested failure domains and what each is expected to survive. Each larger domain is a rarer event, and the recovery mechanism is correspondingly more deliberate.

| Domain | Example failure | Scope of impact | Expected behavior | Recovery |
| --- | --- | --- | --- | --- |
| Pod / node | JVM crash, node reclaimed by Spot | One replica | No customer impact; requests retried by Linkerd | Automatic, seconds |
| Availability zone | AZ power or network loss | One third of capacity in every VPC | No data loss; services keep serving from remaining two AZs | Automatic, ≤ 5 minutes (QAS-08) |
| Service | Bad deployment, resource exhaustion | One service in one or all cells | Dependent features degrade; callers use timeouts and circuit breakers | Rollback within 10 minutes (QAS-11) |
| Datastore | Aurora writer failure, OpenSearch red status | One cell's database or search | Aurora failover 30 to 60 seconds; search degrades to Aurora-backed list views | Automatic failover; restore if needed |
| Cell | Cell-wide issue: bad migration, control-plane misconfiguration | Only that cell's tenants (up to 150 tenants or 60,000 vehicles) | Control plane and other cells unaffected (QAS-10) | Cell-level recovery, section 20.6 |
| Control plane | Auth0, tenant-service or routing outage | Login and new routing | Cached routes and tokens keep existing sessions working | Failover within region; DR if regional |
| Region | us-east-2 unavailable | All US tenants | Fail over to us-west-2 | Regional failover, section 20.5; RTO 4 hours, RPO 15 minutes (QAS-09) |
| Third party | Stripe, Twilio, SES, ERP, vendor cloud outage | Specific features | Queue and retry; core maintenance unaffected | Automatic on recovery |

### 20.2 Availability Design

The platform-wide availability objective is 99.9% per month, and Enterprise tenants are offered 99.95%. The design choices that support those numbers are these.

**Redundancy across three AZs.** Every stateful tier is Multi-AZ: Aurora with one writer and readers in different AZs (failover to a reader in 30 to 60 seconds, automatic); MSK brokers one per AZ with replication factor 3 and `min.insync.replicas=2` (ISR loss of one broker does not interrupt producers using `acks=all`); OpenSearch with zone awareness; Valkey with a replica per AZ; EMQX nodes spread across AZs. Stateless services run at least 2 replicas spread by topology constraints. Loss of an AZ removes at most one third of capacity; services keep a minimum headroom of 50% above peak per AZ so that the remaining two zones can carry full load (a "N+1 AZ" rule that appears in capacity reviews).

**Cell isolation.** A cell contains no shared dependency on another cell. A failing deployment is canaried one cluster at a time. A cell outage affects at most 150 tenants and 60,000 vehicles, which is 25% or less of all tenants at full scale (ADR-001, QAS-10). For Enterprise customers who need stronger isolation, a dedicated cell is offered from Phase 3 (add-on $6,000 per month, 2,000 vehicle minimum).

**Graceful degradation (NFR-AVL-005).** Work orders, PM and DVIR must keep working when telematics or analytics is down. The design achieves this by decoupling those paths with events and by ensuring no core workflow synchronously calls telematics or ClickHouse. If ClickHouse is unavailable, dashboards show stale data with a banner and fault history uses Aurora's open-fault table; if OpenSearch is down, list views fall back to Aurora queries with reduced filtering; if Valkey is down, web-bff goes straight to services and idempotency uses Aurora; if authz-service is unreachable, services use their cached decisions for up to 5 minutes for reads but deny writes (fail closed for writes, open-with-cache for reads); if Auth0 is down, existing sessions continue (tokens validated locally with cached JWKS) while new logins fail, and mobile users keep working offline for 72 hours regardless.

**Dependency timeouts and breakers.** Every gRPC call has a deadline (default 2 seconds, 10 seconds for report calls). Resilience4j circuit breakers on the JVM and gobreaker in Go open after 50% failures in a sliding window of 20 calls with a 30-second half-open probe. Retries are idempotent only, with jittered exponential backoff, and are capped by the Linkerd retry budget.

**Telematics availability.** The ingest tier accepts 99.9% of vendor deliveries (NFR-AVL-004). Because vendors retry and Keelson devices buffer for 72 hours, a short outage loses no data; webhook receivers return 503 with `Retry-After` when overloaded, rather than silently dropping, and the ingest pipeline persists first to S3 raw landing before acknowledging pushed batches.

**Zero-downtime changes** (NFR-AVL-003) are covered in sections 18.4 and 18.5: canary rollouts, readiness gating, expand-contract migrations, and Karpenter disruption budgets. Aurora minor-version upgrades use blue/green deployments with a cutover under 60 seconds, scheduled by cell, and EKS node rotations use pod disruption budgets.

**Compute to SLA mapping.** A monthly availability of 99.9% allows 43.2 minutes of downtime; in 2027 the Platform targets this for all tenants. Because Essentials is offered at a 99.5% SLA (3.6 hours per month), Professional at 99.9% and Enterprise at 99.95% (21.6 minutes), the architecture does not have differentiated infrastructure by plan; the differences are in contractual credits, support response times and the optional dedicated cell. Single availability for all plans simplifies operations and is cheaper than tiered stacks.

### 20.3 Backup Strategy

| Data | Mechanism | Retention | Location | Verification |
| --- | --- | --- | --- | --- |
| Aurora PostgreSQL (all clusters) | Continuous backup with point-in-time recovery | 35 days | Same region; Global Database secondary in us-west-2 holds a live replica | Quarterly cell-level restore test |
| Aurora daily snapshots | Automated daily snapshot | 35 days | Same region; copied to us-west-2 | Restore test weekly in staging (automated) |
| Aurora monthly snapshots | Monthly snapshot retained | 12 months | Copied to us-west-2 | Annual restore verification |
| MSK | Replication factor 3; tiered storage; MirrorMaker 2 to DR | 7 days domain; 3 days telematics (14 days raw with tiered storage) | us-east-2 plus mirrored topics in us-west-2 | Mirror lag alert, replay test |
| S3 attachments and compliance | Versioning, cross-region replication to us-west-2; Object Lock (compliance mode) on `tw-compliance-{region}` | Per retention rules | Both regions | Inventory reports, monthly checksum sampling |
| S3 audit log | Object Lock, compliance mode, 7 years; replicated cross-region | 7 years | Both regions | Daily hash-chain verification (section 16.3) |
| ClickHouse | ClickHouse Cloud backups (daily, 14 days); `signals` also recoverable from raw archive | 14 days | Provider-managed, same cloud region | Quarterly rebuild test from archive |
| Temporal | Persistence in Aurora (covered above); workflow histories archived | Aurora retention | Same | Included in cell and regional restores |
| OpenSearch | Rebuildable from Aurora; automated snapshots to S3 daily | 14 days | us-east-2 | Index rebuild measured in game days |
| Configuration | Git (Terraform, GitOps, flags) | Indefinite | GitHub plus mirror in `tw-shared-services` | Disaster test: rebuild a cluster from Git |

Backups containing a tenant age out within 35 more days after the 90-day post-contract export window and 30-day hard delete (tenant offboarding, see section 8.10 and QAS-16). Backup encryption uses the same KMS key hierarchy as production data, with separate keys per region (section 13.4). Backups are protected from tampering by SCPs that deny deletion of snapshots in the production account except through an approved process with two-person approval.

### 20.4 Disaster Recovery Strategy

ADR-017 chooses a warm standby in us-west-2 over active-active multi-region and over backup-and-restore only. The reasons are cost and complexity: active-active would double the stateful footprint and require conflict resolution on a shared-schema model, while backup-and-restore could not meet a 4-hour RTO for a platform with 600 tenants. Warm standby has an incremental cost of about 14% of production run rate, in line with the cost model in section 21.2.

| Objective | Value | Source |
| --- | --- | --- |
| RPO, transactional data | 15 minutes | NFR-DR-001, ADR-017 |
| RTO, full region loss | 4 hours | NFR-DR-002, ADR-017 |
| RPO, raw telematics | 1 hour | NFR-DR-003; vendors replay from their buffers; Keelson devices buffer 72 hours |
| Cell restore (single cell) | Within the 4-hour RTO; tested quarterly | NFR-DR-004 |
| DR test cadence | Full regional failover game day twice a year; cell-level restore quarterly | NFR-DR-004 |

**Standby composition.** In us-west-2 the following are always running: Aurora Global Database secondaries for the `control`, `authz`, `marketplace` and each cell's cluster (replication lag normally under 1 second, alerting above 60 seconds and paging above 5 minutes against the 15-minute RPO); DynamoDB global table replicas; MSK mirror clusters fed by MirrorMaker 2 (mirrored topics carry the `use2.` prefix, for example `use2.tw.workorder.created.v1`); S3 cross-region replication; ECR replicas; an EKS cluster per VPC role scaled to a minimum footprint (about 15% of production nodes) with Argo CD already synced; and a ClickHouse Cloud service restored from backups and hydrated by replaying MSK topics. Services in the standby run at minimum replicas with traffic disabled. Karpenter scales the standby to production size during failover; the plan reserves On-Demand Capacity Reservations in us-west-2 for the critical node pools (about 40% of peak) so that capacity is certain even during a regional event that drives demand.

**What is lost.** Up to 15 minutes of transactional writes (bounded by Global Database replication lag, which in practice is under 5 seconds); in-flight Temporal workflows recover from replicated persistence, and workflows lose at most the same window; raw telematics messages in the same window are re-delivered by vendors (a one-hour RPO). Mobile devices hold unsynced changes locally and replay them after cutover; the append-only labor and parts entries never conflict (QAS-05). After a failover, the platform runs in us-west-2 until a deliberate and rehearsed fail-back, scheduled within two weeks, and the standby role moves to us-east-2.

**Customer commitments.** The status page announces a regional failover event within 15 minutes of declaration. Tenants see read-only mode for the duration of promotion (about 20 minutes) and then full service. SLA credits still apply to the downtime.

### 20.5 Regional Failover Runbook

The failover is a human-decided but largely automated procedure. Automation exists so that the 4-hour recovery time is dominated by decision and validation, not by typing. The runbook is `runbooks/dr/region-failover.md`; the steps below summarize it with target elapsed times.

| Step | Action | Owner | Target elapsed |
| --- | --- | --- | --- |
| 0 | Detect: multi-signal alert (synthetic probes from 3 external locations failing, AWS Health event, Route 53 health checks) pages SEV1 | SRE on-call | T+0 to T+10 min |
| 1 | Declare: incident commander assembles; decision to fail over requires the CTO or delegate (Marcus Lindqvist or the Chief Architect) when AWS has not given a recovery estimate under 2 hours | Incident commander | T+10 to T+30 min |
| 2 | Fence the primary: stop writes by scaling down us-east-2 writers if reachable; revoke primary's Route 53 records | SRE | T+30 to T+40 min |
| 3 | Promote Aurora Global Database secondaries (`failover-global-cluster` with `allow-data-loss`) for `control`, `authz`, `marketplace` first, then cells in parallel | SRE | T+40 to T+60 min |
| 4 | Scale the standby: Karpenter pools scale to production size; Argo CD enables traffic; Temporal cluster promoted | SRE | T+50 to T+90 min |
| 5 | Switch MSK consumers to mirrored topics: Debezium connectors restart against the promoted Aurora; consumers' offsets translated by MirrorMaker 2 checkpoints | Data platform | T+60 to T+100 min |
| 6 | Hydrate ClickHouse and OpenSearch; rebuild indexes if the lag exceeds the budget | Data platform | T+60 to T+150 min |
| 7 | DNS cutover: Route 53 failover records for `*.tidewater.app`, `api.tidewater.app`, `ingest.tidewater.app` and the EMQX endpoint to us-west-2 (TTL 60 s) | SRE | T+90 to T+110 min |
| 8 | Validate: synthetic transaction suite (create work order, sync, DVIR, ingest probe, SSO login), data reconciliation of the last 15 minutes of outbox sequence numbers per cell | SRE and squads | T+110 to T+180 min |
| 9 | Announce full service; status page updated; customer success notified | Incident commander | By T+4 h |

Telematics ingestion resumes at step 7; vendor clouds (Brightwater, Gannet, Northline) retry against the new endpoint, Keelson devices reconnect, and replay of any backlog follows the procedure in section 10.10. The objective RTO of 4 hours leaves about 60 minutes of margin over the 180-minute plan, which absorbs surprises in capacity or promotion. Authentication continues from Auth0 (which is multi-region by the provider), and Stripe, Twilio and SES are region-independent.

**Figure 20.1 — Regional failover sequence**

```mermaid
sequenceDiagram
  autonumber
  participant Mon as Monitoring (probes, AWS Health)
  participant IC as Incident commander
  participant SRE as SRE on-call
  participant AUR as Aurora Global Database (us-west-2)
  participant MSK as MSK mirror and consumers
  participant DNS as Route 53
  participant VAL as Validation suite
  Mon->>SRE: SEV1 page, primary region unreachable
  SRE->>IC: assemble incident team
  IC->>IC: decide failover with CTO approval (T+30 min)
  IC->>SRE: execute runbook region-failover
  SRE->>AUR: promote secondaries, control plane first, then cells
  AUR-->>SRE: writers available (T+60 min, RPO 15 min)
  SRE->>MSK: restart Debezium, switch consumers to mirrored topics
  MSK-->>SRE: lag under budget (T+100 min)
  SRE->>DNS: cut over api, web, ingest and MQTT records (TTL 60 s)
  DNS-->>SRE: records propagated
  SRE->>VAL: run synthetic transaction suite and reconciliation
  VAL-->>IC: pass
  IC->>Mon: announce recovery (within RTO 4 hours)
```

Figure 20.1 shows the recovery sequence and the target moments. Promotion of the data tier precedes traffic movement, and DNS cutover is the last mutating step so that no client reaches a half-recovered stack. Validation is a hard gate before the announcement. The sequence demonstrates the recovery objectives: RPO 15 minutes through the replication lag bound on the promoted databases, and RTO 4 hours as the interval from detection to announcement.

### 20.6 Cell-Level Recovery

Single-cell failures are more likely than regional ones and are practiced more often (quarterly). The target for a cell is to restore service within the 4-hour RTO, with data loss bounded by the 15-minute RPO. Three scenarios are defined.

| Scenario | Trigger | Procedure | Expected time |
| --- | --- | --- | --- |
| Aurora writer or AZ failure | Instance or AZ outage | Aurora automatic failover to a reader | 30 to 60 seconds; no data loss |
| Corrupt data or faulty migration in a cell | Bad deployment or operator error | Point-in-time restore to a new cluster at a timestamp before the incident; cut services over by changing the cluster endpoint in the cell overlay; replay outbox events after the restore point | 1 to 3 hours depending on size |
| Complete cell loss | Cell VPC or cluster compromised | Provision a replacement cell with Terraform and Argo CD (about 4 hours, Figure 18.3), restore Aurora from the latest snapshot plus PITR, repoint tenants through tenant-service routing | Within 4 hours; tenants moved by changing the `tenant-routing` DynamoDB entry |

**Tenant-level restore.** A request to restore a single tenant's data (for example after a customer's own mistake) is handled by restoring the cell to a side cluster at the requested time and extracting that tenant's rows with a controlled script that respects `tenant_id` and re-applies them through the application API; it is a manual, audited operation with a service-level target of 2 business days. Row-level soft deletion covers most accidental deletions: records are recoverable for 30 days.

**Control plane recovery.** Because the control plane holds routing, identity and billing, its recovery targets the same 15-minute RPO. The DynamoDB `tenant-routing` global table keeps the routing available even when the Aurora `control` cluster is being restored: the edge consults DynamoDB, not Aurora, for routing, and caches routes for 5 minutes. The details of the routing sequence are in Figure 6.2.

### 20.7 Game Days and Chaos Testing

The DR posture is only credible if it is exercised. NFR-DR-004 requires a full regional failover game day twice a year and cell-level restores quarterly. The Platform schedule is below.

| Exercise | Cadence | Scope | Pass criteria |
| --- | --- | --- | --- |
| Full regional failover game day | Twice a year (March and September) | Staging first for rehearsal; production in a pre-announced window, with a non-peak weekend slot and customer notice 14 days ahead | RTO ≤ 4 hours; RPO ≤ 15 minutes measured by outbox sequence reconciliation; all synthetic transactions pass |
| Cell-level restore | Quarterly | Restore one production cell's snapshot to a side cluster and validate row counts, RLS tests and a smoke suite | Restore within 4 hours; zero RLS leakage |
| AZ failure drill | Quarterly | Cordon and drain all nodes of one AZ in one cell with AWS Fault Injection Service | No customer-visible errors beyond 5 minutes (QAS-08) |
| Backlog replay drill | Before GA and twice a year | Replay 50,000 msg/s for 15 minutes into staging ingest | No loss; lag under 60 s within 30 minutes (QAS-02) |
| Dependency failure injection | Monthly, in staging; selectively in production | Latency and error injection (Chaos Mesh) for Auth0, Stripe, Twilio, vendor clouds, ClickHouse and OpenSearch | Degradation matches section 20.2; no core workflow failure |
| Backup restore verification | Weekly automated | Restore a masked snapshot in staging and run integrity checks | Automated check passes |
| Security tabletop | Twice a year | Ransomware on S3, credential leak, insider access | Runbooks updated within 10 business days |

Each game day produces a written report with measured RTO and RPO, defects found, and owners. Findings are tracked until closed and the report becomes SOC 2 evidence (section 16.6). The first full production regional failover game day is scheduled for 2027-05, before GA on 2027-07-12, to verify the recovery sequence at scale.

### 20.8 Incident Management

Incident management follows a standard structure with defined roles, so that responders can coordinate without negotiation under stress. The roles are the incident commander (decides, does not debug), the operations lead (hands on keyboards), the communications lead (status page and customer communication) and a scribe (timeline). Slack channels are created automatically per incident by a PagerDuty integration, and a video bridge is opened for SEV1 and SEV2.

**Severity definitions** follow section 19.5. The communication commitments are: the status page is updated within 15 minutes of the incident declaration for any customer-visible incident (NFR-AVL-006); updates follow every 30 minutes for SEV1 and every 60 minutes for SEV2 until resolved; Enterprise customers with a named CSM are contacted directly for SEV1; and Professional support response is within 1 hour for P1 (Enterprise: 30 minutes; Essentials: 4 business hours).

**Figure 20.2 — Incident severity and escalation path**

```mermaid
flowchart TB
  A["Alert or customer report"] --> B{"Customer-visible<br/>impact?"}
  B -- "No" --> C["SEV3 or SEV4<br/>ticket, squad triage"]
  B -- "Yes" --> D{"Scope"}
  D -- "One tenant or feature<br/>workaround exists" --> E["SEV2<br/>page primary SRE"]
  D -- "Platform, cell or data integrity<br/>no workaround" --> F["SEV1<br/>page primary, secondary, IC"]
  E --> G["Incident commander named<br/>within 15 minutes"]
  F --> G
  G --> H["Status page update<br/>within 15 minutes"]
  H --> I["Engineering manager<br/>and CSM notified"]
  F --> J["CTO notified<br/>within 30 minutes"]
  J --> K{"Region at risk?"}
  K -- "Yes" --> L["Regional failover runbook<br/>(Figure 20.1)"]
  K -- "No" --> M["Mitigate, restore, verify"]
  E --> M
  L --> M
  M --> N["Resolved update, status page"]
  N --> O["Blameless review<br/>within 5 business days"]
```

Figure 20.2 shows how an alert becomes a classified incident, who is engaged at each level and where the regional failover is invoked. The status page update within 15 minutes is a hard path step for every customer-visible incident. Every SEV1 and SEV2 ends in a review.

**Post-incident review.** A blameless review is held within 5 business days for every SEV1 and SEV2, producing a document with timeline, contributing factors, detection and response gaps, and action items with owners and due dates, stored in the `incidents` repository. Reviews feed the error budget policy (section 19.3), the game day scenario list and the risk register. For incidents that touch customer data, the privacy process in section 16.4 determines whether notification obligations apply (a security incident with confirmed exposure is handled under the 72-hour assessment target in the incident response policy described in section 16.6).

**Customer communication.** Tenant admins can subscribe to the status page by email, SMS and webhook. Post-incident reports are published for SEV1 incidents within 5 business days. SLA credits are computed from the measured availability per tenant (section 19.4), not from the status page's headline figure, and are applied automatically on the next invoice by billing-service on request validation by customer success.

## 21. Capacity and Cost

Capacity and cost are planned together because the cost target, at or below $1.10 per powered vehicle per month at full scale (DRV-01, G-07, SM-13), is only reachable if capacity is added in step with load. Classic cost $2.85 per powered vehicle per month to host; the Platform has to cost less than 40% of that. The constraint CON-12 caps the infrastructure run rate at $310,000 per month at full scale (280,000 vehicles at $1.10 is $308,000 per month).

### 21.1 Capacity Plan to 2028

The plan uses the business targets (260 tenants and 120,000 powered vehicles by 2027-12-31; 600 tenants and 280,000 powered vehicles by 2028-12-31, with about 150,000 non-powered assets by the end of 2028) and the telematics model (about 60,000 connected vehicles at GA, 70% of vehicles connected by the end of 2028, or 196,000). Growth is met by adding cells, scaling the regional tier and resizing shared data services at defined trigger points rather than by calendar date alone.

| Milestone | Tenants | Powered vehicles | Connected vehicles | Telematics average msg/s | Keelson devices | US cells | EMQX nodes | Telematics MSK |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| P0 Private Alpha, 2027-01-11 | 5 | about 2,400 | about 1,500 | about 40 | about 600 | 1 in use (3 provisioned) | 3 | 6 brokers |
| P1 Limited Availability, 2027-04-05 | 40 | about 14,000 | about 8,000 | about 200 | about 3,200 | 1 in use | 3 | 6 brokers |
| P2 GA, 2027-07-12 | open sale | about 85,000 | about 60,000 | about 1,500 | about 24,000 | 3 | 3 | 6 brokers |
| 2027-12-31 | 260 | 120,000 | about 84,000 | about 2,100 | about 33,600 | 3 (at 67% of vehicle capacity) | 3 to 4 | 6 brokers |
| 2028-06-30 (Classic sunset) | about 430 | about 200,000 | about 140,000 | about 3,500 | about 56,000 | 5 | 4 | 6 to 9 brokers |
| 2028-12-31 | 600 | 280,000 | 196,000 | about 4,950 (peak 17,300) | about 78,400 | 6 | 5 | 9 brokers |

The GA rows show that the system is provisioned ahead of demand: the design capacities are 25,000 msg/s sustained and 50,000 msg/s for 15 minutes (NFR-SCAL-002), more than 14 times the GA average and about 5 times the full-scale average. The headroom is intentional because the ceiling that matters is the replay case (QAS-02), not the average.

**Cell growth.** With the placement ceiling at 80% of a cell's capacity (120 tenants or 48,000 vehicles) and the hard limit at 100% (150 tenants or 60,000 vehicles), 280,000 vehicles require 280,000 / 48,000, rounded up, which is 6 cells; 600 tenants need 5. The vehicle measure binds first. `use2-c04` is scheduled for 2028-Q1, `use2-c05` for 2028-Q2 and `use2-c06` for 2028-Q3, each triggered by the earlier of a cell reaching 70% of vehicle capacity or a 90-day lead-time rule. Dedicated cells for large Enterprise tenants (Phase 3, 2,000 vehicle minimum) are additional. `cac1-c01` in ca-central-1 is created for Phase 3 on 2027-11-01.

**Per-tenant limits** protect cells from outliers: 12,000 assets (powered plus non-powered), 60 locations and 2,500 user accounts (NFR-SCAL-005). An XL tenant of 3,200 vehicles plus 1.7 non-powered assets per powered vehicle for trucking would exceed 8,600 assets and occupies about 5% of a cell by vehicles, so cell placement for XL tenants is manual (FR-TEN-012).

**Scaling triggers.** Capacity review is monthly, with the following triggers in the runbooks.

| Resource | Trigger | Action |
| --- | --- | --- |
| Cell vehicle count | 70% of 60,000 (42,000) | Schedule next cell; stop placing M, L, XL tenants above 80% |
| Aurora writer CPU | p95 above 55% over a week | Scale writer one size (db.r7g.4xlarge to db.r7g.8xlarge) at the next maintenance slot using blue/green |
| Aurora connections | Above 70% of the max | Tune PgBouncer pools (transaction pooling, 200 pooled connections per service pod set); scale writer |
| MSK storage | Above 60% of disk | Increase EBS per broker (online); review tiered storage retention |
| Telematics consumer lag | Above 30 s sustained at peak | Add partitions' consumers via KEDA; review normalizer CPU; consider partition increase only with a planned re-key (96 partitions allow up to 96 consumers) |
| EMQX | Above 70% of connection or message rating | Add node (3 to 5); above 5 nodes requires cluster re-sharding design |
| OpenSearch | JVM pressure above 75% or shard size above 40 GB | Add data node; re-index |
| ClickHouse | Storage above 70% or merge backlog | Scale replicas vertically; revisit hot retention (open issue in Appendix E) |
| Karpenter nodes | Provisioning wait above 120 s | Review limits and capacity reservations |
| Kong | CPU above 60% at peak | Add replicas; the target is 5,000 concurrent web users and 25,000 mobile sessions (NFR-SCAL-003) |

**Load assumptions.** Work orders: about 9 per powered vehicle per year, 2.5M per year at full scale (about 7,000 per day, with a peak of 700 per hour in the morning). DVIRs: about 1.6 per CDL vehicle per operating day, 95M per year at full scale (roughly 260,000 per day on average, concentrated at shift start and end). The DVIR write path is therefore sized for about 90 writes per second at the evening peak across all cells, which is modest compared with telematics but is spread over the latency-sensitive mobile channel. Concurrency of 5,000 web users and 25,000 mobile sessions is spread across cells at full scale.

### 21.2 Cost Model per Vehicle

The full-scale infrastructure cost budget is $308,000 per month, or $1.10 per powered vehicle per month at 280,000 powered vehicles. The model assigns shares to cost categories. It includes the warm standby in us-west-2 (about 14% of the run rate) and the Canadian cell.

| Category | Share | Monthly cost at full scale | Per vehicle per month | Main components |
| --- | --- | --- | --- | --- |
| Compute | 34% | $104,720 | $0.374 | EKS nodes across cells, regional and control plane; Karpenter Spot share; Savings Plans coverage of 70% of baseline |
| Databases | 24% | $73,920 | $0.264 | Aurora (cells, control, authz, marketplace, migration, Temporal), OpenSearch, Valkey, DynamoDB |
| ClickHouse | 12% | $36,960 | $0.132 | ClickHouse Cloud services in us-east-2 and us-west-2 |
| MSK | 10% | $30,800 | $0.110 | Cell MSK clusters, telematics MSK, tiered storage, MirrorMaker 2 transfer |
| Third-party services | 9% | $27,720 | $0.099 | Auth0, Twilio and SES base, Sentry, PagerDuty, Snyk, Grafana support and observability SaaS, Stripe fees excluded (netted from revenue) |
| Storage | 6% | $18,480 | $0.066 | S3 attachments, raw archive and Iceberg, compliance, audit, backups, Loki/Tempo/Mimir blocks |
| Network | 5% | $15,400 | $0.055 | NAT, data transfer, inter-AZ, PrivateLink, CloudFront, load balancers, Direct Connect until decommissioned |
| **Total** | **100%** | **$308,000** | **$1.10** | Within CON-12 ($310,000) |

**Reading the model.** Compute and databases together are 58% of cost, which matches the architecture's biggest bets: Graviton instances and cells sized by tenant load rather than peak. ClickHouse at 12% is the largest uncertainty, because telemetry volume (about 4,950 msg/s average at 600-byte normalized size is about 257 GB per day before compression, or roughly 23 TB of hot data at 90 days before about 8x compression) depends on actual compression ratios and query load. It is listed as an open issue in Appendix E. MSK at 10% reflects tiered storage and the 3-day retention for telematics topics. The regional tier's fixed cost is amortized over the whole base, which is why the cost per vehicle falls as tenants are added; at GA with about 85,000 vehicles the estimated cost is about $1.70 per vehicle, below Classic's $2.85 but above the target, and the platform reaches $1.10 only near full scale. This GA gap is accepted in the business plan (G-07 applies at full scale).

**Cost per tenant band.** The cell model makes unit costs visible per cell. An S-band tenant of 100 vehicles uses about $110 per month of infrastructure; an XL tenant of 3,200 vehicles uses about $3,500, with telematics-heavy tenants (trucking with 1.7 trailers per vehicle and Ridgeback devices at about 5,200 records per vehicle per day) costing more per vehicle than municipal fleets. The Essentials price of $14 per vehicle, the Professional price of $27 and the Enterprise price of $41 give gross margin well above the 78% goal at the blended realized price of about $16.70 per vehicle per month (G-07: gross margin at least 78%).

### 21.3 Cost Controls

QAS-19 requires a monthly cost review with hosting cost at or below $1.10 per powered vehicle, measured by the AWS cost and usage report (SM-13). The controls are:

| Control | Mechanism | Owner |
| --- | --- | --- |
| Allocation | Mandatory tags (`tw:cell`, `tw:service`, `tw:squad`, `tw:env`, `tw:cost-center`) enforced by Terraform policy and SCP; cost and usage report loaded into Athena; per-cell and per-service dashboards | Platform squad |
| Budgets and anomaly detection | AWS Budgets at 80%, 100% of monthly plan per account; Cost Anomaly Detection alerts above $2,000 or 20% in a day | SRE |
| Commitments | Compute Savings Plans covering 70% of baseline compute; reserved instances for Aurora and OpenSearch at 1 year; overall commitment tracking against the $2.4M per year enterprise agreement (CON-01) | Finance with Platform |
| Right-sizing | Quarterly review of requests versus usage (VPA recommendations); Karpenter consolidation; Graviton-only policy | Squads |
| Environment hygiene | Dev and preview scale to zero nightly; staging at one-tenth scale; TTL tags on preview environments | Platform squad |
| Storage lifecycle | S3 lifecycle rules and intelligent tiering; Iceberg compaction; raw telematics deleted at 25 months (ADR-007); log retention per section 19.2 | Data platform |
| Network | VPC endpoints for S3, DynamoDB, ECR; same-AZ routing preference for Kafka consumers (rack awareness: `client.rack`); compression on Kafka producers (zstd) to reduce transfer | Platform squad |
| Telemetry cost | Tail sampling; log levels; label cardinality limits; ClickHouse TTL and rollups (hourly rollups retained 7 years instead of raw) | Data platform |
| Design reviews | Any new service or datastore requires an estimated monthly cost at full scale in its design record | Chief Architect |
| Per-tenant outliers | Monthly report on top 20 tenants by cost per vehicle; Ridgeback and high-frequency telemetry tenants reviewed for pricing | Finance with Platform |

The monthly cost review is chaired by the Director of Platform Engineering (Kenji Arakawa) with the CFO's delegate (Carl Ostrowski's team) and the Chief Architect. The standing agenda compares actual cost per vehicle by category against the shares in section 21.2, lists the commitment utilization, reviews anomalies and approves capacity actions from section 21.1. If the cost per vehicle exceeds the target by more than 5% for two consecutive months once the base exceeds 150,000 vehicles, the Platform squad produces a corrective plan within 30 days. Savings opportunities with the highest expected value are, in order: raising Savings Plans coverage, tiering Kafka storage, tuning ClickHouse compression and TTL, and consolidating cells with low utilization during the first two quarters after GA.


## 22. Architecture Decision Records

### 22.1 ADR Process and Template

Architecture decisions are recorded as ADRs in the `architecture` repository, one Markdown file per decision, numbered in the order the Architecture Review Board (ARB) first discussed them. The ARB is chaired by Tomasz Wierzbicki (Chief Architect) and includes Kenji Arakawa (Platform), Hamid Farzan (security), Lena Hartmann (data and telematics) and Isaac Boateng (reliability), plus the squad lead of whichever squad the decision touches. The ARB meets weekly. A decision is Accepted when the chair and at least two other members approve it in the pull request that adds the ADR; Marcus Lindqvist (CTO) is the escalation point and signs decisions with a cost impact above $250,000 per year.

This section holds the twenty decisions that shape the Platform. ADR-001 to ADR-019 are Accepted. ADR-020 is Proposed and still open (see Appendix E). Every ADR is cited by number throughout this document, so the decision stated here is the authoritative one: where another section restates a number, it restates the number given in the ADR.

**Template.** Each ADR uses the same sub-headings.

| Sub-heading | Content |
| --- | --- |
| Status | Proposed, Accepted, Superseded by ADR-NNN, or Deprecated |
| Date | ISO date the ARB accepted it (or first discussed it, for Proposed ADRs) |
| Context | The forces: drivers (DRV), constraints (CON), scenarios (QAS) and scale numbers that make the decision necessary |
| Decision | What was decided, in the active voice, with concrete versions, sizes and limits |
| Alternatives Considered | The options rejected and the reason for each |
| Consequences | What becomes easier, what becomes harder, and what the decision commits the organization to |
| Related Requirements | The FR and NFR IDs that drive or are satisfied by the decision |

**Rules.** An ADR is never edited after acceptance except to change its Status or to correct a typo. A change of mind is a new ADR that supersedes the old one, and the old one keeps its text. A decision that touches a published contract (an event schema, a public API behavior, a retention period) must name the section of this document that implements it. Reversal cost is stated in the Consequences of every ADR so the ARB can see which decisions are one-way doors: ADR-001, ADR-002, ADR-003 and ADR-006 are the hardest to reverse because data and tenants have to move.

**Figure 22.1 — ADR dependency graph**

```mermaid
flowchart LR
    ADR008["ADR-008<br/>Kotlin and Go"]
    ADR001["ADR-001<br/>Cells and control plane"]
    ADR002["ADR-002<br/>Shared schema and RLS"]
    ADR003["ADR-003<br/>Amazon MSK"]
    ADR004["ADR-004<br/>Outbox and Debezium"]
    ADR005["ADR-005<br/>Avro and Apicurio"]
    ADR006["ADR-006<br/>ClickHouse Cloud"]
    ADR007["ADR-007<br/>S3 and Iceberg archive"]
    ADR009["ADR-009<br/>Temporal"]
    ADR010["ADR-010<br/>OpenFGA"]
    ADR011["ADR-011<br/>Auth0"]
    ADR012["ADR-012<br/>React Native and WatermelonDB"]
    ADR013["ADR-013<br/>GraphQL BFF, REST, gRPC"]
    ADR014["ADR-014<br/>EMQX"]
    ADR015["ADR-015<br/>Stripe"]
    ADR016["ADR-016<br/>Marketplace in control plane"]
    ADR017["ADR-017<br/>Warm standby DR"]
    ADR018["ADR-018<br/>Argo CD and Rollouts"]
    ADR019["ADR-019<br/>Audit log and hash chain"]
    ADR020["ADR-020 (Proposed)<br/>Region-pinned cells"]

    ADR001 --> ADR002
    ADR001 --> ADR016
    ADR001 --> ADR020
    ADR001 --> ADR017
    ADR001 --> ADR018
    ADR002 --> ADR010
    ADR003 --> ADR004
    ADR003 --> ADR005
    ADR003 --> ADR007
    ADR003 --> ADR017
    ADR003 --> ADR019
    ADR004 --> ADR005
    ADR005 --> ADR006
    ADR006 --> ADR007
    ADR008 --> ADR009
    ADR008 --> ADR013
    ADR011 --> ADR010
    ADR014 --> ADR003
    ADR015 --> ADR016
    ADR012 --> ADR013
    ADR020 -.-> ADR017
```

An arrow reads "is a premise of". ADR-001 is the root of the tenancy decisions: the cell model forces the shared-schema choice in ADR-002, places the marketplace outside cells (ADR-016), shapes the disaster recovery unit (ADR-017) and the per-cluster delivery model (ADR-018), and makes Canadian residency a matter of cell placement (ADR-020). ADR-003 is the root of the data-movement decisions: the outbox (ADR-004), the schema registry (ADR-005), the cold archive (ADR-007), MirrorMaker 2 in the DR design (ADR-017) and the audit consumer (ADR-019) all assume Kafka. ADR-008 sets the language split that ADR-009 (Temporal SDKs) and ADR-013 (gRPC code generation) build on. The dotted edge from ADR-020 to ADR-017 marks a decision that is still open: the Canadian cell needs its own DR answer, which ADR-017 does not yet cover.

**Figure 22.2 — ADR decision timeline, 2026-05 to 2026-10**

```mermaid
timeline
    title ADR decisions accepted by the Architecture Review Board
    2026-05 : ADR-008 Kotlin and Go (05-11) : ADR-001 Cells (05-18) : ADR-002 RLS (05-18) : ADR-003 MSK (05-27)
    2026-06 : ADR-004 Outbox (06-03) : ADR-005 Avro (06-03) : ADR-012 React Native (06-10) : ADR-013 GraphQL BFF (06-10) : ADR-006 ClickHouse (06-17) : ADR-007 Iceberg archive (06-17) : ADR-009 Temporal (06-24)
    2026-07 : ADR-010 OpenFGA (07-08) : ADR-011 Auth0 (07-08) : ADR-014 EMQX (07-22) : ADR-015 Stripe (07-29)
    2026-08 : ADR-016 Marketplace (08-05) : ADR-017 Warm standby DR (08-19) : ADR-018 Argo CD (08-26)
    2026-09 : ADR-019 Audit log (09-09)
    2026-10 : ADR-020 Canadian cells (10-07, Proposed)
```

The timeline shows the order in which the ARB closed decisions, not the order of their numbers. The language decision (ADR-008, 2026-05-11) came first because every later choice depends on what the 58 engineers can build in Kotlin, Go and TypeScript (CON-03). The tenancy and event-backbone decisions followed within three weeks, and the data-store and workflow decisions filled June. Identity, telematics edge and billing were settled in July once the vendor contracts were clear. The disaster recovery and delivery decisions in August depended on the cell model, and the audit log decision in September waited for the SOC 2 control mapping (section 16.1). ADR-020 is the latest and the only open decision.

### ADR-001 — Cell-based multi-tenancy with a global control plane

#### Status

Accepted.

#### Date

2026-05-18

#### Context

The Platform must reach 600 tenants and 280,000 powered vehicles by 2028-12-31 (NFR-SCAL-001) at a hosting cost of no more than $1.10 per powered vehicle per month (DRV-01, CON-12). It must keep one tenant's failure or load from reaching others (DRV-06, QAS-07, QAS-10) and let the platform add capacity in one business day (QAS-17). Classic proved that a deployment per customer is safe but expensive: $2.85 per vehicle per month and a 64-day go-live. A single shared deployment would be cheap but would make every incident platform-wide and every deployment a risk to all 600 tenants.

#### Decision

Tenants are placed in cells. A cell is a self-contained deployment of the cell-placed services (section 9.2) with its own EKS cluster, Aurora PostgreSQL cluster, MSK cluster, OpenSearch domain and Valkey cluster. A cell holds at most 150 tenants or 60,000 powered vehicles, whichever is reached first. Three cells run at GA in us-east-2 (`use2-c01`, `use2-c02`, `use2-c03`); `cac1-c01` follows in ca-central-1 at P3. A global control plane, running once per region, holds the services that must see all tenants: tenant-service, identity-service, authz-service, billing-service and marketplace-service. Routing from tenant to cell is a lookup in the DynamoDB global table `tenant-routing`, cached at the edge (section 6.2, Figure 6.2). Cell placement is decided by tenant-service at provisioning time and tenants can be moved between cells (FR-TEN-012). Large Enterprise tenants can buy a dedicated cell (P3, $6,000 per month, minimum 2,000 vehicles).

#### Alternatives Considered

A **single shared deployment** was rejected because its blast radius is the whole customer base, a noisy tenant can degrade everyone, and a 600-tenant database would exceed what one Aurora writer can serve at p95 reads of 300 ms. A **deployment per tenant** was rejected on cost: a minimal cell costs roughly $14,000 per month, which cannot be recovered from a 50-vehicle Essentials tenant paying $700 per month.

#### Consequences

Failure of a cell affects only its tenants (QAS-10). New cells are created from the same Terraform workspace template (section 17.5) and a new cell serves traffic within one business day. The cost is operational: the fleet of cells needs fleet-wide tooling for migrations (section 18.5), observability (section 19.4) and upgrades. Cross-tenant features (marketplace, benchmarks) must live in the control plane or be built from events. A tenant move is a data migration and is treated as a planned operation with a maintenance window of under 30 minutes of read-only mode for the tenant. About five US cells are expected at 280,000 vehicles.

#### Related Requirements

NFR-SCAL-001, NFR-SCAL-006, NFR-TEN-001, NFR-AVL-001, NFR-AVL-002, FR-TEN-012, FR-TEN-014; DRV-01, DRV-06, DRV-07; QAS-10, QAS-17.

### ADR-002 — Shared schema with PostgreSQL Row-Level Security

#### Status

Accepted.

#### Date

2026-05-18

#### Context

Within a cell, up to 150 tenants share one Aurora PostgreSQL cluster. The tenant data model must keep isolation strong (NFR-TEN-001, QAS-06), support schema migrations across many cells without per-tenant steps, and keep the per-vehicle database cost within the $1.10 target (DRV-01). The median tenant has 210 powered vehicles, and the hard per-tenant limit is 12,000 assets, so tenant tables are small relative to what PostgreSQL handles in one schema.

#### Decision

Every tenant-owned table has a `tenant_id` column that is the first column of its primary key, as `(tenant_id, id)`. Every such table has Row-Level Security enabled and forced, with a policy of the form `USING (tenant_id = current_setting('app.tenant_id')::text)`. The service sets `app.tenant_id` with `SET LOCAL` at the start of each transaction, taking the value from the verified JWT claim, never from a request parameter (section 8.3, Figure 8.1). Application roles do not own tables and do not have `BYPASSRLS`; migrations run under a separate owner role. A request without tenant context returns an error rather than an empty set. Dedicated cells (ADR-001) are the answer for tenants whose size or contract demands physical separation.

#### Alternatives Considered

**Schema per tenant** was rejected because 150 schemas per cluster multiply catalog size, make Flyway migrations run 150 times per cell and 90,000 times across 600 tenants, and slow connection pooling through prepared-statement churn. **Database per tenant** was rejected for the same reasons at larger scale and because it defeats connection sharing, so the pooled connection count would exceed Aurora limits.

#### Consequences

One migration per cell serves all its tenants (section 18.5). A missing `SET LOCAL` is the main risk (THR-02); it is mitigated by a database-session guard in the shared Kotlin and Go libraries, by integration tests that run every repository method without tenant context and expect an error, and by the cross-tenant tests in CI (section 15.5). Indexes always lead with `tenant_id`. Query plans for a tenant with 12,000 assets are stable because RLS predicates are simple equality. Per-tenant backup and restore is harder than with database per tenant: restoring one tenant means point-in-time restore to a scratch cluster and a tenant-scoped copy (section 20.6).

#### Related Requirements

NFR-TEN-001, NFR-TEN-002, NFR-SEC-010, NFR-CMP-001; FR-TEN-009, FR-TEN-010; DRV-06; QAS-06.

### ADR-003 — Amazon MSK (Apache Kafka) as the event backbone

#### Status

Accepted.

#### Date

2026-05-27

#### Context

The Platform moves two kinds of events. Domain events (work order closed, meter recorded, defect certified) are low volume but must be reliable and ordered per tenant. Telematics messages are high volume: about 1,500 messages per second at GA, about 4,950 average and 17,300 at the weekday-morning peak at full scale, with a design capacity of 25,000 messages per second sustained and 50,000 per second for 15 minutes during backlog replay (NFR-SCAL-002, QAS-01, QAS-02). Consumers need replay, and the audit trail and analytics sinks need every domain event.

#### Decision

Amazon MSK running Apache Kafka 3.7 with tiered storage is the event backbone for all domain and telematics streams. Each cell has an MSK cluster of 3 brokers (kafka.m7g.xlarge) for domain topics with 24 partitions. The us-east-2 region has a regional telematics cluster of 6 brokers (kafka.m7g.2xlarge) with `tw.telematics.raw.v1` and `tw.telematics.signal.v1` at 96 partitions, which is about 260 messages per second per partition at 25,000 messages per second. Retention is 7 days for domain topics and 3 days for telematics topics, with tiered storage extending `tw.telematics.raw.v1` to 14 days for replay. MirrorMaker 2 replicates topics to us-west-2 (ADR-017). Debezium runs on MSK Connect (ADR-004).

#### Alternatives Considered

**Amazon Kinesis Data Streams** was rejected for four reasons: Debezium and MirrorMaker 2 are Kafka-native, and no equivalent CDC or cross-region replicator exists for Kinesis; consumer group semantics and partition rebalancing in Kafka match the lag and replay model used by the normalizer and fault pipelines; tiered storage gives 14-day replay without paying for long Kinesis retention; and at 96 partitions with 25,000 messages per second and multiple consumer groups the per-shard, per-PUT-unit and enhanced fan-out charges exceed the cost of the MSK brokers. **SNS plus SQS** gives no replay and no ordering across fan-out. **Self-managed Pulsar** adds a platform the 8 squads cannot staff.

#### Consequences

The organization needs Kafka operational skill; the Platform squad owns it. Topic naming, envelope and compatibility rules are fixed in section 10.14. Consumer lag is a first-class SLO (section 10.15). A regional telematics cluster concentrates risk, so the ingest edge buffers to S3 raw landing when MSK is unreachable, and vendors retry. Kinesis is not used anywhere in the Platform.

#### Related Requirements

NFR-SCAL-002, NFR-AVL-004, NFR-DR-003, NFR-MAINT-002; FR-TEL-002, FR-TEL-003; DRV-02; QAS-01, QAS-02, QAS-12.

### ADR-004 — Transactional outbox with Debezium CDC

#### Status

Accepted.

#### Date

2026-06-03

#### Context

Services must change their own state and tell the rest of the Platform about it, and the two must not drift. A work order closed event that is lost leaves the cost dashboards, the ERP export and the audit log wrong (QAS-18). A dual write to Aurora and Kafka cannot be made atomic, and failure between the two writes is not rare at 2.5 million work orders and 95 million DVIRs per year.

#### Decision

Every service that publishes events writes them to an `outbox` table in the same database transaction as the state change. The outbox row holds the event type, the aggregate key, the Avro payload, the CloudEvents attributes (`tenantid`, `cellid`, `traceparent`) and a ULID event id. Debezium, running on MSK Connect in each cell, reads the Aurora write-ahead log through a logical replication slot and publishes outbox rows to the topic named by the row, using the outbox event router transform. Domain topics are keyed by `tenant_id`; the router moves CloudEvents attributes into Kafka headers. Published outbox rows are deleted by a nightly job after 7 days. Delivery is at least once, and every consumer deduplicates on the event id (section 9.3). Telematics services do not use an outbox: they publish to Kafka directly and rely on idempotent producers and the deduplication in section 10.9.

#### Alternatives Considered

**Dual writes** were rejected because they lose events on partial failure. **An application-level relay** (a poller in each service that reads the outbox and publishes) was rejected because it duplicates Debezium's work in two languages, adds polling latency of seconds, and puts offset-tracking correctness in every squad's code.

#### Consequences

Event publication adds roughly 30 to 150 ms between commit and appearance on Kafka, which is inside every latency budget (the critical fault path in section 10.11 does not cross an outbox before work order creation). Replication slots must be monitored: a stalled connector holds WAL on the Aurora writer, so an alarm fires when slot lag exceeds 2 GB or 5 minutes. Schema changes to outbox payloads follow ADR-005. Events can be replayed from the outbox only within its 7-day window; beyond that, replay comes from Kafka tiered storage or from the audit log.

#### Related Requirements

NFR-MAINT-002, NFR-PERF-012, NFR-CMP-001; FR-WO-013, FR-WO-014; QAS-13, QAS-18.

### ADR-005 — Avro schemas in Apicurio Registry

#### Status

Accepted.

#### Date

2026-06-03

#### Context

Eight squads publish and consume events independently. A producer that renames a field must not break a consumer that was deployed last month. The Platform also needs compact payloads for telematics at 600 bytes average and a registry that CI can query (QAS-13).

#### Decision

Event payloads are Avro. Schemas are registered in Apicurio Registry 2.6 with the compatibility rule BACKWARD. The envelope is CloudEvents 1.0 carried in Kafka headers (binary content mode) with extension attributes `tenantid`, `cellid` and `traceparent`, so the Avro payload is the pure domain data. Subjects follow the topic name (`tw.workorder.closed.v1-value`). The major version is part of the topic name; a breaking change creates a new topic with a `v2` suffix and a dual-publish period of at least 90 days. CI runs the Apicurio compatibility check on every pull request that touches a `.avsc` file and fails the build on an incompatible change. Producers use the registry serializer with auto-registration disabled in all environments except development.

#### Alternatives Considered

**JSON Schema** was rejected because payloads are larger by roughly a factor of two to three at telematics volumes, and JSON Schema compatibility rules are weaker and tool-specific. **Protobuf on Kafka** was rejected because the team already uses protobuf for gRPC and the temptation to share messages between synchronous contracts and events would couple the two evolution paths; Avro's reader-writer schema resolution is also a better fit for long-lived topics and Iceberg and ClickHouse sinks.

#### Consequences

Every event in Appendix B has a schema version and an owner. Adding an optional field with a default is routine; removing or retyping a field is blocked. Consumers must tolerate unknown fields. A schema registry outage does not stop running producers or consumers because both cache schema ids, but it blocks deployments of changed schemas. The registry is replicated to us-west-2 with the DR design (ADR-017). Developers who prefer ad hoc JSON events for prototypes must still register an Avro schema before the event leaves a development cluster.

#### Related Requirements

NFR-MAINT-002, NFR-SCAL-002; FR-TEL-020; DRV-12; QAS-12, QAS-13.

### ADR-006 — ClickHouse Cloud for telemetry and analytics

#### Status

Accepted.

#### Date

2026-06-17

#### Context

The Platform stores about 2,180 normalized records per connected vehicle per day. At 196,000 connected vehicles that is about 427 million rows per day, kept hot for 90 days: roughly 38 billion rows and, at 600 bytes uncompressed, about 23 TB before compression. Operational dashboards must refresh within 5 minutes and standard 12-month reports for an L tenant must return in 10 seconds (NFR-PERF-005, NFR-PERF-012). The same store serves analytics marts such as cost per mile and PM compliance.

#### Decision

ClickHouse Cloud on AWS, one service per region (us-east-2 and, when needed, ca-central-1), hosts the telemetry and analytics databases `signals`, `analytics` and `audit` (the audit query index only; the record of truth is S3, ADR-019). Tables use MergeTree engines with `tenant_id` leading the sorting key, for example `ORDER BY (tenant_id, asset_id, observed_at)` for signals, partitioned by month. Hot telemetry has a 90-day TTL after which rows are exported to the cold archive (ADR-007). Row policies bind each tenant-scoped query role to its tenant. Cells reach the service through AWS PrivateLink. Sinks from Kafka use ClickHouse's Kafka-connected ingestion with at-least-once semantics and `ReplacingMergeTree` for idempotence on `(tenant_id, asset_id, observed_at, signal_type)`.

#### Alternatives Considered

**TimescaleDB** was rejected because compression and query speed at 38 billion rows would need a large self-managed cluster. **Amazon Timestream** was rejected because query cost and limits on cardinality made it a poor fit for tenant-scoped analytics, and it offers no tool for the report builder. **Apache Druid** was rejected because it carries more operational surface (five process types) than the Platform squad can staff.

#### Consequences

ClickHouse becomes a managed third-party dependency inside the trust boundary, covered by the SOC 2 subprocessor list. Its cost is the largest uncertainty in the cost model (about 12% of infrastructure spend, section 21.2) and appears in Appendix E. Cross-region DR for ClickHouse relies on rebuilding from Kafka and the cold archive rather than live replication, which is consistent with the 1-hour RPO for raw telematics (NFR-DR-003).

#### Related Requirements

NFR-PERF-004, NFR-PERF-005, NFR-PERF-012, NFR-RET-004, NFR-RET-005, NFR-SCAL-002; FR-ANL-001, FR-FLT-009; DRV-02, DRV-13.

### ADR-007 — S3 and Apache Iceberg cold archive for raw telematics

#### Status

Accepted.

#### Date

2026-06-17

#### Context

Raw telematics messages are kept 90 days hot and then archived for a bounded period so that disputes, fault investigations and vendor reprocessing can be served, and then deleted for privacy and cost reasons (NFR-RET-004, FR-TEL-021). Driver location data is sensitive (NFR-PRIV-001), so indefinite retention is not acceptable.

#### Decision

After 90 days, raw telematics messages move from ClickHouse to Amazon S3 as Parquet files managed as Apache Iceberg tables, partitioned by day and vendor, with `tenant_id` as a clustering column. Amazon Athena queries the tables. An S3 lifecycle rule deletes raw data **25 months** after receipt. The same lifecycle deletes the S3 raw landing objects in `tw-telematics-raw-{region}` that precede normalization. Iceberg metadata tracks the expiry so that a tenant-scoped delete (offboarding, data subject request) rewrites only affected files. Normalized hourly rollups and fault events are not archived this way; they stay in ClickHouse and Aurora for 7 years (NFR-RET-005).

#### Alternatives Considered

**A Glacier-only archive** was rejected because retrieval takes hours and cannot be queried, and the 90-day to 25-month window is queried in practice for fault disputes. **Keeping everything in ClickHouse** was rejected because 25 months of raw data at full scale is about 280 TB uncompressed and would roughly triple the ClickHouse bill.

#### Consequences

Archived data costs about one tenth of hot data. Queries over archived data are slower (tens of seconds) and are available to support and analytics, not to end-user screens. Iceberg compaction jobs run weekly. The 25-month figure is a product of the 24-month contractual dispute window and one month of lifecycle slack; the data retention table in section 8.8 repeats it, and a change would be a new ADR.

#### Related Requirements

NFR-RET-004, NFR-RET-008, NFR-PRIV-001, NFR-PRIV-002; FR-TEL-021, FR-TEN-010; DRV-05.

### ADR-008 — Kotlin for domain services, Go for high-throughput paths

#### Status

Accepted.

#### Date

2026-05-11

#### Context

58 engineers in 8 squads must deliver 21 services against a fixed phase plan (DRV-11). Hiring is concentrated in Raleigh and remote. Classic is .NET Framework 4.8 and little of it carries over. The constraint is three languages in total (CON-03).

#### Decision

Domain services are Kotlin 2.0 on JVM 21 with Spring Boot 3.3, jOOQ for typed SQL and Flyway for migrations. High-throughput and latency-critical services are Go 1.23: telematics-ingest, telematics-normalizer, audit-service and authz-service (OpenFGA is itself Go). The web-bff and the web and mobile clients are TypeScript (Node.js 20, React 18, React Native 0.76). SQL is used in analytics-service marts. Shared libraries exist in Kotlin and Go for tenant context, event publishing, gRPC deadlines and telemetry; TypeScript has an equivalent for the BFF.

#### Alternatives Considered

**All Go** was rejected because the domain services are model-heavy with rich business rules, where Kotlin's type system and Spring's transaction and security support reduce code. **All Kotlin** was rejected because ingest needs a very small memory footprint per connection and fast start-up for Karpenter scale-out: a Go ingest pod handles 5,000 messages per second with under 300 MB. **Node.js services** were rejected for domain logic because of weaker typing at the persistence boundary and CPU-bound work in PM and cost roll-ups.

#### Consequences

Engineers can move between squads within a language. Kotlin service images are larger and start in 8 to 12 seconds; services use CDS and readiness gates so canaries are not held up. The Go services need their own copies of shared library behavior, which is tested by contract tests. No fourth language may be introduced without an ADR.

#### Related Requirements

NFR-MAINT-001, NFR-PERF-001, NFR-PERF-002, NFR-SCAL-002; DRV-11; CON-03.

### ADR-009 — Temporal for long-running workflows

#### Status

Accepted.

#### Date

2026-06-24

#### Context

Several flows span minutes to months and need retries, timers and compensation: PM work order generation, purchase order approvals with escalation, tenant provisioning and offboarding, Classic migration runs, and scheduled integration syncs (FR-PM-007, FR-PUR-005, FR-TEN-010, FR-MIG-001 to FR-MIG-010, FR-INT-006). Hand-coded state machines in each service are a recurring source of bugs.

#### Decision

Temporal 1.25, self-hosted on EKS, one cluster per region, with its persistence in a dedicated Aurora PostgreSQL cluster and visibility in OpenSearch. Workflows are written with the Kotlin SDK (pm-service, purchasing-service, tenant-service, migration-service, integration-hub) and the Go SDK (the Gannet poller in telematics-ingest). Each task queue is namespaced per service. Workflow histories hold identifiers, never personal data or payloads (THR-18); the Temporal data converter encrypts any payload with a KMS data key. Activities are idempotent. Workflow code is versioned with the Temporal patching API.

#### Alternatives Considered

**AWS Step Functions** was rejected because Standard workflows are billed per state transition, which is costly for per-tenant, per-120-second polling schedules, and because definitions in Amazon States Language are harder to test than code. **Hand-written sagas** were rejected because they reproduce a workflow engine in every squad.

#### Consequences

The Platform squad runs two Temporal clusters (three with Canada). Workflow determinism rules are a training item for new engineers. Cell services use the regional Temporal cluster for schedules, with a namespace per cell, so a Temporal outage pauses scheduled jobs but not user-facing requests (NFR-AVL-005). Workflows survive deployments; long-running ones are replayed in CI against recorded histories before release.

#### Related Requirements

NFR-AVL-005, NFR-MAINT-003; FR-PM-007, FR-PUR-005, FR-TEN-010, FR-MIG-008, FR-INT-006; DRV-12.

### ADR-010 — OpenFGA for authorization

#### Status

Accepted.

#### Date

2026-07-08

#### Context

Roles are scoped to the whole tenant, to locations, or to asset groups, and custom roles are composed from permissions (FR-IAM-006 to FR-IAM-008, FR-IAM-016). Authorization checks must be consistent across web, mobile and API, and list endpoints need "which objects can this user see" answers, not only yes/no checks.

#### Decision

OpenFGA 1.6 holds a Zanzibar-style relationship model with types for tenant, location, asset group, asset and role. authz-service (Go, control plane, with read replicas in each cell) wraps OpenFGA and exposes `Check`, `BatchCheck` and `ListObjects` over gRPC. Role assignments (`RoleAssignment`) are written as relationship tuples; custom roles expand to the permission tuples of their definition. Services call authz-service with a consistency token returned by the last write so a just-assigned role is honored. Each cell caches positive checks for up to 30 seconds. Target latency for a check is p99 ≤ 25 ms. The store runs on Aurora PostgreSQL `authz`.

#### Alternatives Considered

**Amazon Verified Permissions (Cedar)** was rejected because its list-objects capability and scale limits did not fit asset-group scopes with thousands of assets, and because it would tie the model to a managed service. **RBAC tables in each service** were rejected because they would put permission logic in 21 places and make FR-IAM-016 (consistent checks) untestable.

#### Consequences

Every request adds an authorization call; the cache and the batch API keep this within the read latency target (NFR-PERF-001). A tuple write on role change is asynchronous with a consistency token. A model change is a versioned migration. The Platform squad owns the model; squads own permission names for their services.

#### Related Requirements

NFR-SEC-010, NFR-TEN-001, NFR-TEN-005; FR-IAM-006, FR-IAM-007, FR-IAM-008, FR-IAM-012, FR-IAM-016; DRV-06.

### ADR-011 — Auth0 as the identity provider

#### Status

Accepted.

#### Date

2026-07-08

#### Context

Tenants need email and password sign-in with MFA, SAML 2.0 and OIDC federation to customer identity providers (FR-IAM-001 to FR-IAM-004), and Sanjay Iyer's city IT department expects SCIM 2.0 (FR-IAM-005). Drivers may have no email address (FR-IAM-011). The company has an Auth0 contract that runs through 2029 (CON-09), and the team of 58 should not build login, MFA and federation.

#### Decision

Auth0 (Okta Customer Identity) is the identity provider. Each Platform tenant maps to an Auth0 Organization. Enterprise connections (SAML 2.0, OIDC) are created per Organization. Password policy is a 12-character minimum with the breached-password check; MFA is required for Tenant Owner, Tenant Admin and Finance roles and is enforced by the customer IdP when SSO is used (NFR-SEC-003, NFR-SEC-006). identity-service owns the Platform's user records, sessions, API keys and the **SCIM 2.0 endpoint**; Auth0 handles authentication only. After login, identity-service exchanges the Auth0 token for a Platform JWT containing `tenant_id` and `cell_id`, with the session limits of 12 hours absolute and 30 minutes (admin) or 4 hours (others) idle (NFR-SEC-004). Driver accounts without email use a tenant-scoped username and PIN with device binding.

#### Alternatives Considered

**Amazon Cognito** was rejected because its enterprise federation per tenant, custom attribute limits and weak organization model do not fit 600 tenants with different IdPs. **Keycloak, self-hosted**, was rejected because running a highly available identity cluster adds an on-call burden and a SOC 2 scope the team does not want.

#### Consequences

Auth0 is a critical external dependency: its outage blocks new logins, but existing sessions continue until expiry, and mobile apps work offline for 72 hours. Auth0 pricing grows with monthly active users, and the contract through 2029 gives a cost ceiling. SCIM stays in the Platform so that provisioning writes OpenFGA tuples and emits `tw.identity.user-provisioned.v1` in one place (section 14.3).

#### Related Requirements

NFR-SEC-003, NFR-SEC-004, NFR-SEC-006; FR-IAM-001 to FR-IAM-005, FR-IAM-010, FR-IAM-011, FR-IAM-018; CON-09.

### ADR-012 — React Native with WatermelonDB for offline-first mobile

#### Status

Accepted.

#### Date

2026-06-10

#### Context

Keisha Barnwell works in garage bays with no Wi-Fi and weak LTE, and drivers like Luis Ortega complete DVIRs on Android phones (P-02, P-05). The app must work for 72 hours offline, cache up to 2,000 work orders, 20,000 parts records and 12 months of history for assigned assets, and start cold in 3 seconds on a 6 GB rugged Android device (DRV-04, NFR-MOB-001 to NFR-MOB-005, NFR-PERF-009). It must run on iOS 16+ and Android 11+ (CON-08) and contain no AGPL-licensed code (CON-10).

#### Decision

One React Native 0.76 app serves technicians and drivers, with a driver mode (FR-MOB-016). The on-device store is WatermelonDB over SQLite. Sync follows the WatermelonDB pull/push protocol against mobile-sync-service: pull changes since a cursor, push a batch of local changes, with attachments uploaded in the background through presigned S3 URLs (section 9.15, Figure 9.9). Conflict policy: server-authoritative for status transitions, field-level last-writer-wins for free-text and coded fields, and append-only labor and parts entries that never conflict. Photos are compressed to 4 MB or less, at most 12 per work order line. Camera and barcode scanning use Expo modules. After 72 hours offline the app requires re-authentication before syncing.

#### Alternatives Considered

**Native Swift and Kotlin apps** were rejected because doubling the codebase is not affordable with the mobile squad's size and CON-03. **Flutter** was rejected because Dart is outside the three-language limit. A **progressive web app** was rejected because background sync, local database capacity and camera control are unreliable on rugged Android devices.

#### Consequences

Web and mobile share TypeScript types and validation. React Native upgrades are scheduled twice a year. All dependencies pass a license scan that blocks AGPL (section 13.6). Sync correctness is the highest-risk area and has its own test harness that simulates 500 queued changes and a 72-hour gap (QAS-05).

#### Related Requirements

NFR-MOB-001 to NFR-MOB-005, NFR-PERF-009, NFR-ACC-002, NFR-ACC-003; FR-MOB-007, FR-MOB-008, FR-MOB-016; DRV-04; QAS-05.

### ADR-013 — GraphQL BFF for web, REST for public API, gRPC internally

#### Status

Accepted.

#### Date

2026-06-10

#### Context

The web app shows screens that combine data from several services, such as an asset page with open work orders, PM due items, faults and DVIRs. External integrators need a stable, documented, versioned API. Service-to-service calls need typed contracts, deadlines and efficiency.

#### Decision

Three API styles, each with one purpose. The web app talks to a GraphQL backend-for-frontend, web-bff, an Apollo Server on Node.js 20 deployed in every cell; it aggregates gRPC calls and caches responses in Valkey. The public API is REST described by OpenAPI 3.1 at `api.tidewater.app/v1`, served through Kong with OAuth 2.0 client credentials and scoped API keys, cursor pagination (default 50, maximum 500) and `Idempotency-Key` on POST for 24 hours (section 11.2). Services call each other over gRPC with protobuf and a mandatory deadline on every call, secured by Linkerd mTLS. GraphQL is not exposed publicly.

#### Alternatives Considered

**REST everywhere** was rejected because web screens would make many calls per view or force bespoke aggregate endpoints in domain services. **A GraphQL public API** was rejected because query cost control, rate limiting by plan and 12-month deprecation guarantees are simpler with fixed REST resources.

#### Consequences

The BFF is stateless and scales horizontally, but it is on every web request path, so it has its own SLO and a query-depth and complexity limit. REST resources and GraphQL types are generated from the same domain contracts where possible to limit drift. The mobile app uses REST-like sync endpoints, not GraphQL.

#### Related Requirements

NFR-PERF-001, NFR-PERF-002, NFR-PERF-003, NFR-MAINT-001, NFR-SEC-005; FR-INT-015, FR-INT-016, FR-INT-022; DRV-12; QAS-04, QAS-07.

### ADR-014 — EMQX for device-direct MQTT

#### Status

Accepted.

#### Date

2026-07-22

#### Context

Keelson KT-400 devices speak MQTT 3.1.1 over TLS directly to the Platform and are 40% of the connected base at full scale. A device sends about 2,800 records per day: position every 30 seconds when moving and every 15 minutes parked, an engine snapshot every 60 seconds, and faults immediately. The Platform expects about 24,000 Keelson devices at GA and about 78,400 at full scale. Devices buffer 72 hours of data and replay after reconnecting.

#### Decision

A self-hosted EMQX 5 cluster on EKS terminates device connections: three c7g.2xlarge nodes at GA, scaling to five. Each device authenticates with an X.509 client certificate issued by the Platform's device CA, and the topic ACL pins the device to its own topic prefix. The telematics-ingest MQTT bridge subscribes with shared subscriptions and publishes to `tw.telematics.raw.v1` (section 10.3.1, Figure 10.2). The cluster sits behind a Network Load Balancer with TLS passthrough in three AZs.

#### Alternatives Considered

**AWS IoT Core** was rejected on cost. At about 2,800 messages per vehicle per day, 78,400 devices send about 6.6 billion messages a month, which is more than $6,500 a month in message charges alone at list price, before rules actions and connection charges, and the cost scales with a metric that the pricing model does not tie to revenue. **HiveMQ** was rejected because its enterprise clustering features carry licensing cost comparable to the compute saved.

#### Consequences

The Platform runs a stateful broker and owns its patching, certificate rotation and capacity (Appendix E tracks the practical cluster ceiling). Device replay after a broker outage is absorbed by the 72-hour device buffer. The ingest bridge is stateless. Certificate revocation uses a certificate revocation list pushed to EMQX within 5 minutes (THR-04).

#### Related Requirements

NFR-SCAL-002, NFR-DR-003, NFR-AVL-004, NFR-SEC-001; FR-TEL-001, FR-TEL-002; DRV-02, DRV-12; CON-05.

### ADR-015 — Stripe Billing and Stripe Connect

#### Status

Accepted.

#### Date

2026-07-29

#### Context

Subscriptions are per billable vehicle with annual invoices in advance and a monthly true-up, three plans, volume discounts, a 14-day payment grace period and SLA credits. The Platform must not enter PCI scope (CON-04). The marketplace will pay vendors from P3 and collect a 2.5% fee capped at $250 per invoice.

#### Decision

Stripe Billing holds customers, subscriptions, invoices and payment methods. billing-service meters the high-water mark of active powered assets per day and reports usage records to Stripe monthly (section 9.7, Figure 9.3). Card and ACH are used for Essentials and Professional; Enterprise uses invoices with NET 30. Failed payments follow Stripe's retry schedule within the 14-day grace period, after which billing-service sets the tenant to read-only; suspension follows at 45 days. Stripe Connect Express accounts serve marketplace vendors from P3 with payouts triggered by invoice payment. Card data is only entered into Stripe-hosted elements, so the Platform stores only Stripe identifiers.

#### Alternatives Considered

**Chargebee** was rejected because it adds a second subscription layer over Stripe for payment processing and has no marketplace payout product. **In-house billing** was rejected because proration, dunning and tax handling are not core and would add PCI-adjacent risk.

#### Consequences

Stripe webhooks are a critical input and are verified, deduplicated and processed through the outbox pattern. billing-service keeps its own invoice mirror to survive Stripe outages for read access. Pricing changes require updating Stripe prices and entitlements together, driven by tenant-service plan events.

#### Related Requirements

FR-BIL-001, FR-BIL-002, FR-BIL-004, FR-BIL-009, FR-BIL-010, FR-BIL-016, FR-MKT-016, FR-MKT-017; CON-04; DRV-01.

### ADR-016 — Marketplace in the control plane

#### Status

Accepted.

#### Date

2026-08-05

#### Context

A vendor such as Derek Fontaine's Fontaine Diesel and Tire serves many fleets and must have one profile, one rating history and one inbox, not one per tenant (P-07). Fleets post service requests that vendors in a radius (default 50 miles) can see, and tenant data must not leak across tenants (DRV-14, FR-MKT-022, NFR-TEN-005).

#### Decision

marketplace-service runs in the control plane, outside the cells, with its own Aurora PostgreSQL `marketplace` database and OpenSearch `vendors` index. Service requests carry a minimal, vendor-safe projection of tenant data: asset class, year, make, model, description and VMRS codes, with location rounded to the service center, never the unit number, VIN or full maintenance history unless the fleet attaches it to the request. Accepting a quote emits `tw.marketplace.quote-accepted.v1`, which creates an outside-repair work order in the tenant's cell. Vendor users authenticate as Vendor User role holders and see only requests, quotes and invoices addressed to their vendor (FR-IAM-015).

#### Alternatives Considered

**A marketplace per cell with replication** was rejected because vendor profiles and ratings would be duplicated across cells and kept consistent by replication, and a vendor would need to see requests across cells through a fan-out query.

#### Consequences

The marketplace has the broadest blast radius in the control plane, so it has no write path into cell databases: it communicates only through events and gRPC calls to the cell. Referenced tenant data is fetched at read time rather than copied. Marketplace payments (P3) sit in the same service with Stripe Connect (ADR-015).

#### Related Requirements

FR-MKT-003, FR-MKT-004, FR-MKT-009, FR-MKT-013, FR-MKT-019, FR-MKT-022; NFR-TEN-005; DRV-14.

### ADR-017 — Warm standby disaster recovery in us-west-2

#### Status

Accepted.

#### Date

2026-08-19

#### Context

The Platform must recover transactional data within a recovery point of 15 minutes and the full service within 4 hours after the loss of us-east-2 (DRV-08, NFR-DR-001, NFR-DR-002). Raw telematics has a recovery point of 1 hour because vendors replay from their buffers, and Keelson devices buffer 72 hours (NFR-DR-003). The hosting budget cannot support two full regions.

#### Decision

Warm standby in us-west-2. Aurora Global Database replicates every cell and control-plane cluster, with secondary clusters of reduced size. MSK topics replicate with MirrorMaker 2. A scaled-down EKS footprint runs in us-west-2 with Argo CD keeping manifests current; Karpenter scales it up during failover. Monthly snapshots are copied to us-west-2. The targets are **RTO 4 hours and RPO 15 minutes**, and 1 hour for raw telematics. Full regional failover game days run twice a year and cell-level restores quarterly (section 20.7).

#### Alternatives Considered

**Active-active multi-region** was rejected because it would roughly double the infrastructure cost and require conflict resolution for transactional data. **Backup-and-restore only** was rejected because rebuilding every cell from snapshots cannot meet a 4-hour recovery time.

#### Consequences

The standby costs about 12% of production infrastructure. Runbooks and DNS cutover are rehearsed (Figure 20.1). ClickHouse is rebuilt in the DR region from replicated Kafka topics and the cold archive. ADR-020 will extend the design to ca-central-1, which does not have a paired region inside Canada's data residency boundary yet.

#### Related Requirements

NFR-DR-001 to NFR-DR-004, NFR-AVL-001; DRV-07, DRV-08; QAS-08, QAS-09.

### ADR-018 — GitOps delivery with Argo CD and Argo Rollouts

#### Status

Accepted.

#### Date

2026-08-26

#### Context

Services deploy many times a week across a growing fleet of clusters (control plane, cells, regional, DR). Deployments must cause no downtime and roll back automatically on SLO breach within 10 minutes (NFR-AVL-003, QAS-11).

#### Decision

Argo CD runs in every cluster and syncs from environment repositories. Argo Rollouts performs canary releases in three steps, 5% then 25% then 100% of traffic through Linkerd traffic splitting, with an analysis run at each step against error rate, p95 latency and saturation. A failed analysis aborts and rolls back automatically. Images are signed with Cosign and admission policy rejects unsigned images. Cells receive a release in waves: internal cell first, then one production cell at a time with a bake time (section 18.4).

#### Alternatives Considered

**Spinnaker** was rejected because of its operational weight. **Plain Helm from CI** was rejected because it gives CI broad cluster credentials, provides no automated analysis, and drift is invisible.

#### Consequences

Cluster credentials stay in the cluster. Every change is a Git commit and is auditable. Rollouts take 20 to 40 minutes per service per wave. Database migrations must be backward compatible for one release (section 18.5).

#### Related Requirements

NFR-AVL-003, NFR-MAINT-003, NFR-MAINT-004; DRV-11; QAS-11.

### ADR-019 — Immutable audit log on S3 Object Lock with a hash chain

#### Status

Accepted.

#### Date

2026-09-09

#### Context

Compliance records and administrative actions must be tamper-evident and kept 7 years (NFR-CMP-001, NFR-RET-006, G-06). A record altered outside the application must be detected within 24 hours (QAS-15). Anita Sorensen's auditors need proof, not assertions (P-04).

#### Decision

audit-service (Go) consumes all domain topics and writes audit events. Events are grouped in batches of up to 1,000 events or 60 seconds. Each batch is hashed with SHA-256 together with the previous batch's hash, forming a chain per region, and written as an object to an S3 bucket with Object Lock in compliance mode and 7-year retention. A daily verification job recomputes the chain and raises a security alert on mismatch. A ClickHouse `audit` index serves queries in the UI. Compliance-service additionally hash-chains DVIR and certification records inside Aurora (section 16.2).

#### Alternatives Considered

**An append-only Postgres table** was rejected because a privileged operator can alter it. **QLDB** was rejected because AWS has announced its end of support.

#### Consequences

Records cannot be deleted before 7 years even by administrators, so data subject requests are handled by pseudonymization at write time (section 16.4). Hash chains are per region, so a verification run is bounded.

#### Related Requirements

NFR-CMP-001, NFR-CMP-003, NFR-RET-006; FR-TEN-015, FR-CMP-017; DRV-05; QAS-15.

### ADR-020 — Region-pinned cells for Canadian residency

#### Status

Proposed. Open; see Appendix E.

#### Date

2026-10-07

#### Context

From P3 (2027-11-01) the Platform sells in Canada with French-Canadian localization and CAD billing. Canadian tenant data must stay in ca-central-1 (CON-06, DRV-10, NFR-PRIV-005, FR-TEN-014).

#### Decision

Canadian tenants are placed in `cac1-c01`, a cell pinned to ca-central-1, with its own ClickHouse service, MSK cluster and Aurora cluster. The global control plane in us-east-2 stores only routing and billing metadata for Canadian tenants: tenant id, cell id, plan and Stripe customer. Users, assets and records for Canadian tenants live in the cell. Identity data for Canadian users is held in a regional identity schema inside the cell.

#### Alternatives Considered

**A separate Canadian control plane** was rejected for now because it would duplicate five control-plane services for an expected 3 to 5% of tenants.

#### Consequences

Open points: the disaster recovery target for the Canadian cell, whether routing metadata is itself regulated, and the Auth0 tenant location. Until accepted, no Canadian tenant is contracted.

#### Related Requirements

NFR-PRIV-005, NFR-I18N-002; FR-TEN-014, FR-BIL-014; DRV-10; CON-06.

## Appendix A. Requirements Traceability

This appendix links requirements to the services and decisions that satisfy them. Requirement IDs and titles are defined in the PRD; the services are those of section 9.2; the decisions are those of section 22.

### A.1 Functional Areas to Services and Decisions

| FR area | Capability | Owning service(s) | Decisions |
| --- | --- | --- | --- |
| FR-AST (18) | Asset registry | asset-service | ADR-002, ADR-004, ADR-005 |
| FR-WO (30) | Work orders | workorder-service | ADR-002, ADR-004, ADR-008, ADR-012 |
| FR-PM (22) | Preventive maintenance | pm-service | ADR-009, ADR-004, ADR-008 |
| FR-INV (26) | Parts inventory | inventory-service | ADR-002, ADR-004 |
| FR-PUR (20) | Purchasing | purchasing-service | ADR-009, ADR-002 |
| FR-MOB (24) | Technician mobile app | mobile-sync-service, React Native client | ADR-012, ADR-013 |
| FR-TEL (24) | Telematics ingest | telematics-ingest, telematics-normalizer | ADR-003, ADR-006, ADR-007, ADR-014 |
| FR-FLT (16) | Fault management | fault-service | ADR-003, ADR-006, ADR-009 |
| FR-CMP (28) | Compliance | compliance-service, audit-service | ADR-019, ADR-002, ADR-004 |
| FR-MKT (22) | Marketplace | marketplace-service | ADR-016, ADR-015, ADR-001 |
| FR-ANL (24) | Analytics and reporting | analytics-service | ADR-006, ADR-003 |
| FR-INT (22) | Integrations | integration-hub | ADR-009, ADR-013, ADR-015 |
| FR-TEN (16) | Tenant administration | tenant-service | ADR-001, ADR-009, ADR-020 |
| FR-IAM (18) | Identity and access | identity-service, authz-service | ADR-010, ADR-011 |
| FR-BIL (16) | Billing and subscription | billing-service | ADR-015 |
| FR-NTF (14) | Notifications | notification-service | ADR-013, ADR-004 |
| FR-MIG (10) | Classic migration | migration-service | ADR-009, ADR-001 |

The 350 functional requirements split across the 17 areas as shown in parentheses. Every area has exactly one primary owning service or squad pair, with squad ownership as in section 9.2; IAM is shared by identity-service and authz-service.

**Figure A.1 — Capability areas mapped to owning services**

```mermaid
flowchart LR
    subgraph CAP["Capability areas"]
        AST["AST Assets"]
        WO["WO Work orders"]
        PM["PM Preventive maintenance"]
        INV["INV Inventory"]
        PUR["PUR Purchasing"]
        MOB["MOB Mobile"]
        TEL["TEL Telematics"]
        FLT["FLT Faults"]
        CMP["CMP Compliance"]
        MKT["MKT Marketplace"]
        ANL["ANL Analytics"]
        INT["INT Integrations"]
        TEN["TEN Tenant admin"]
        IAM["IAM Identity"]
        BIL["BIL Billing"]
        NTF["NTF Notifications"]
        MIG["MIG Migration"]
    end
    subgraph CP["Control plane"]
        tenant["tenant-service"]
        identity["identity-service"]
        authz["authz-service"]
        billing["billing-service"]
        market["marketplace-service"]
    end
    subgraph CELL["Cell"]
        asset["asset-service"]
        wo["workorder-service"]
        pm["pm-service"]
        inv["inventory-service"]
        pur["purchasing-service"]
        sync["mobile-sync-service"]
        cmp["compliance-service"]
        flt["fault-service"]
        ntf["notification-service"]
        hub["integration-hub"]
    end
    subgraph REG["Regional"]
        ing["telematics-ingest"]
        norm["telematics-normalizer"]
        anl["analytics-service"]
        mig["migration-service"]
        aud["audit-service"]
    end
    AST --> asset
    WO --> wo
    PM --> pm
    INV --> inv
    PUR --> pur
    MOB --> sync
    TEL --> ing
    TEL --> norm
    FLT --> flt
    CMP --> cmp
    CMP --> aud
    MKT --> market
    ANL --> anl
    INT --> hub
    TEN --> tenant
    IAM --> identity
    IAM --> authz
    BIL --> billing
    NTF --> ntf
    MIG --> mig
```

The figure shows that the 17 capability areas map onto 20 of the 21 services; the remaining service, web-bff, serves every area for the web client and owns no capability of its own. Control-plane services carry TEN, IAM, BIL and MKT, which are the cross-tenant areas. Ten areas are served by cell services, and three (TEL, ANL, MIG) by regional services: the two telematics services, analytics-service and migration-service. audit-service, also regional, reads all domain topics. Compliance is the only area that spans a cell service and a regional service, because audit records are written by audit-service while DVIR and inspection records are held by compliance-service.

### A.2 Non-Functional Requirements to Mechanisms

| NFR category | Primary mechanisms | Decisions | Described in |
| --- | --- | --- | --- |
| NFR-PERF | Cell-local reads, Valkey caches, OpenSearch indexes, ClickHouse marts, gRPC deadlines, canary analysis | ADR-006, ADR-013, ADR-018 | Sections 8, 9, 17 |
| NFR-SCAL | Cells of 150 tenants or 60,000 vehicles, 96-partition raw topic, Karpenter, EMQX scaling | ADR-001, ADR-003, ADR-014 | Sections 6, 10, 21 |
| NFR-AVL | Three-AZ cells, zero-downtime canaries, graceful degradation of telematics and analytics | ADR-001, ADR-018 | Sections 17, 18, 20 |
| NFR-DR | Warm standby in us-west-2, Aurora Global Database, MirrorMaker 2, game days | ADR-017 | Section 20 |
| NFR-SEC | TLS 1.2+, Linkerd mTLS, KMS, Auth0 MFA, signed images, scoped API keys | ADR-011, ADR-018 | Sections 13, 14 |
| NFR-PRIV | Location minimization, pseudonymized audit events, cohorts of 10 tenants, ca-central-1 | ADR-019, ADR-020 | Section 16 |
| NFR-TEN | RLS, per-tenant keys, OpenFGA scopes, per-tenant rate limits | ADR-001, ADR-002, ADR-010 | Sections 8, 15 |
| NFR-OBS | OpenTelemetry, Mimir, Loki, Tempo, per-tenant SLO dashboards, PagerDuty | ADR-018 | Section 19 |
| NFR-ACC | WCAG 2.2 AA component library, 48 dp targets | ADR-012 | Section 5.1 |
| NFR-I18N | Locale-aware formatting, per-tenant units, French (Canada) in P3 | ADR-012, ADR-020 | Sections 5.1, 16.5 |
| NFR-MOB | WatermelonDB, 72-hour window, append-only labor and parts | ADR-012 | Section 9.15 |
| NFR-RET | Hot and cold telemetry tiers, 25-month raw deletion, Object Lock audit, soft delete | ADR-007, ADR-019 | Section 8.8 |
| NFR-MAINT | Avro compatibility in CI, OpenFeature flags, runbooks for paging alerts, 12-month API deprecation | ADR-005, ADR-013, ADR-018 | Sections 10.14, 11, 18 |
| NFR-CMP | Hash-chained compliance records, signature metadata, audit packs | ADR-019, ADR-002 | Section 16.2 |
| NFR-USE | Task-based mobile design, three-minute DVIR flow | ADR-012 | Section 5.1 |

### A.3 Quality Attribute Scenarios to Decisions

| QAS | Scenario | Decisions that satisfy it |
| --- | --- | --- |
| QAS-01 | Weekday-morning telematics peak (17,300 msg/s) | ADR-003, ADR-014 |
| QAS-02 | Backlog replay at 50,000 msg/s | ADR-003, ADR-014 |
| QAS-03 | Critical fault to work order, p95 ≤ 90 s | ADR-003, ADR-008 |
| QAS-04 | 5,000 concurrent web users | ADR-013, ADR-001 |
| QAS-05 | 72 hours offline, 500 changes | ADR-012 |
| QAS-06 | Cross-tenant record request returns 404 | ADR-002, ADR-010 |
| QAS-07 | One tenant floods the API | ADR-001, ADR-013 |
| QAS-08 | Loss of one availability zone | ADR-001, ADR-017 |
| QAS-09 | Loss of the primary region | ADR-017 |
| QAS-10 | Failure of one cell | ADR-001, ADR-016 |
| QAS-11 | Zero-downtime deploy with auto-rollback | ADR-018 |
| QAS-12 | Adding a telematics vendor | ADR-003, ADR-005 |
| QAS-13 | Incompatible event schema blocked | ADR-005 |
| QAS-14 | Audit pack for 500 assets, 12 months | ADR-006, ADR-019 |
| QAS-15 | Altered compliance record detected | ADR-019 |
| QAS-16 | Tenant offboarding purge | ADR-007, ADR-002 |
| QAS-17 | New cell in one business day | ADR-001, ADR-018 |
| QAS-18 | Work order visible in dashboards in 5 minutes | ADR-004, ADR-006 |
| QAS-19 | Hosting at or below $1.10 per vehicle | ADR-001, ADR-006, ADR-014 |
| QAS-20 | API key revoked everywhere in 60 s | ADR-011, ADR-010 |

## Appendix B. Event Catalog

All events use the CloudEvents 1.0 envelope in Kafka headers, Avro payloads registered in Apicurio Registry (ADR-005) and the topic name pattern `tw.<context>.<event>.v<major>`. Domain topics have 24 partitions per cell and are keyed by `tenant_id`; telematics topics are keyed by `asset_id` (or `vendor_device_id` before binding). All schemas are at major version 1 (`v1`). The audit-service consumes every domain topic and is therefore omitted from the Consumers column except where it is the sole consumer.

| Topic | Producer | Consumers | Key |
| --- | --- | --- | --- |
| `tw.tenant.created.v1` | tenant-service | identity-service, billing-service, authz-service, analytics-service | tenant_id |
| `tw.tenant.plan-changed.v1` | tenant-service | billing-service, notification-service | tenant_id |
| `tw.tenant.status-changed.v1` | tenant-service | identity-service, billing-service | tenant_id |
| `tw.tenant.location-created.v1` | tenant-service | authz-service, inventory-service | tenant_id |
| `tw.identity.user-provisioned.v1` | identity-service | authz-service, notification-service | tenant_id |
| `tw.identity.user-deactivated.v1` | identity-service | authz-service, mobile-sync-service | tenant_id |
| `tw.identity.api-key-created.v1` | identity-service | notification-service | tenant_id |
| `tw.authz.role-assigned.v1` | authz-service | notification-service | tenant_id |
| `tw.authz.role-revoked.v1` | authz-service | mobile-sync-service | tenant_id |
| `tw.billing.subscription-updated.v1` | billing-service | tenant-service | tenant_id |
| `tw.billing.invoice-paid.v1` | billing-service | tenant-service, notification-service | tenant_id |
| `tw.billing.payment-failed.v1` | billing-service | tenant-service, notification-service | tenant_id |
| `tw.marketplace.service-request-posted.v1` | marketplace-service | notification-service | tenant_id |
| `tw.marketplace.quote-submitted.v1` | marketplace-service | notification-service | tenant_id |
| `tw.marketplace.quote-accepted.v1` | marketplace-service | workorder-service, purchasing-service | tenant_id |
| `tw.marketplace.vendor-verified.v1` | marketplace-service | notification-service | vendor_profile_id |
| `tw.asset.created.v1` | asset-service | pm-service, analytics-service | tenant_id |
| `tw.asset.updated.v1` | asset-service | analytics-service | tenant_id |
| `tw.asset.status-changed.v1` | asset-service | pm-service, billing-service, analytics-service | tenant_id |
| `tw.asset.meter-recorded.v1` | asset-service | pm-service, analytics-service | tenant_id |
| `tw.asset.device-bound.v1` | asset-service | telematics-normalizer | tenant_id |
| `tw.workorder.created.v1` | workorder-service | notification-service, analytics-service | tenant_id |
| `tw.workorder.status-changed.v1` | workorder-service | asset-service, notification-service, analytics-service | tenant_id |
| `tw.workorder.completed.v1` | workorder-service | pm-service, fault-service, compliance-service | tenant_id |
| `tw.workorder.closed.v1` | workorder-service | integration-hub, analytics-service | tenant_id |
| `tw.workorder.labor-logged.v1` | workorder-service | integration-hub, analytics-service | tenant_id |
| `tw.workorder.part-issued.v1` | workorder-service | inventory-service, analytics-service | tenant_id |
| `tw.pm.due-soon.v1` | pm-service | notification-service | tenant_id |
| `tw.pm.due.v1` | pm-service | workorder-service, notification-service | tenant_id |
| `tw.pm.overdue.v1` | pm-service | notification-service, analytics-service | tenant_id |
| `tw.pm.completed.v1` | pm-service | analytics-service | tenant_id |
| `tw.inventory.part-reserved.v1` | inventory-service | workorder-service | tenant_id |
| `tw.inventory.part-issued.v1` | inventory-service | workorder-service, analytics-service | tenant_id |
| `tw.inventory.stock-adjusted.v1` | inventory-service | integration-hub, analytics-service | tenant_id |
| `tw.inventory.below-reorder-point.v1` | inventory-service | purchasing-service, notification-service | tenant_id |
| `tw.purchasing.po-submitted.v1` | purchasing-service | notification-service | tenant_id |
| `tw.purchasing.po-approved.v1` | purchasing-service | notification-service, integration-hub | tenant_id |
| `tw.purchasing.po-received.v1` | purchasing-service | inventory-service | tenant_id |
| `tw.purchasing.invoice-matched.v1` | purchasing-service | integration-hub, analytics-service | tenant_id |
| `tw.compliance.dvir-submitted.v1` | compliance-service | analytics-service | tenant_id |
| `tw.compliance.defect-reported.v1` | compliance-service | workorder-service, notification-service | tenant_id |
| `tw.compliance.defect-certified.v1` | compliance-service | notification-service, asset-service | tenant_id |
| `tw.compliance.inspection-expiring.v1` | compliance-service | notification-service | tenant_id |
| `tw.compliance.oos-set.v1` | compliance-service | asset-service, notification-service | tenant_id |
| `tw.mobile.sync-batch-applied.v1` | mobile-sync-service | analytics-service | tenant_id |
| `tw.fault.opened.v1` | fault-service | notification-service, analytics-service | tenant_id |
| `tw.fault.escalated.v1` | fault-service | notification-service | tenant_id |
| `tw.fault.cleared.v1` | fault-service | workorder-service, analytics-service | tenant_id |
| `tw.fault.dismissed.v1` | fault-service | analytics-service | tenant_id |
| `tw.notification.sent.v1` | notification-service | analytics-service | tenant_id |
| `tw.notification.failed.v1` | notification-service | analytics-service | tenant_id |
| `tw.integration.sync-completed.v1` | integration-hub | notification-service | tenant_id |
| `tw.integration.sync-failed.v1` | integration-hub | notification-service | tenant_id |
| `tw.integration.fuel-imported.v1` | integration-hub | asset-service, analytics-service | tenant_id |
| `tw.integration.warranty-claim-updated.v1` | integration-hub | workorder-service, notification-service | tenant_id |
| `tw.migration.run-status-changed.v1` | migration-service | tenant-service, notification-service | tenant_id |
| `tw.telematics.raw.v1` | telematics-ingest | telematics-normalizer | asset_id or vendor_device_id |
| `tw.telematics.signal.v1` | telematics-normalizer | cell fan-out, ClickHouse sink | asset_id |
| `tw.telematics.signal.cell.v1` | telematics-normalizer (fan-out) | asset-service, fault-service, pm-service | asset_id |
| `tw.telematics.meter-observed.v1` | telematics-normalizer | asset-service | asset_id |
| `tw.telematics.fault-observed.v1` | telematics-normalizer | fault-service | asset_id |
| `tw.analytics.report-ready.v1` | analytics-service | notification-service | tenant_id |

Partition counts: domain topics 24; `tw.telematics.raw.v1` 96 (regional); `tw.telematics.signal.v1` 96 (regional); `tw.telematics.signal.cell.v1` 48; `tw.telematics.fault-observed.v1` 24. Retention: 7 days for domain topics and 3 days for telematics topics, with tiered storage extending `tw.telematics.raw.v1` to 14 days.

## Appendix C. Glossary

| Term | Definition |
| --- | --- |
| Asset | Any tracked unit: a powered vehicle, a non-powered asset (trailer, attachment, generator) or a piece of equipment. Each has a tenant-unique unit number |
| Powered asset / vehicle | An asset with an engine or motor; the billable unit |
| Non-powered asset | Trailer, attachment, generator or other asset without propulsion; billed at 40% of the vehicle rate |
| Unit number | Tenant-assigned asset identifier painted on the vehicle (for example `T-1042`) |
| VIN | 17-character Vehicle Identification Number |
| Location | A shop, yard, service center or parts room belonging to a tenant |
| Meter | A cumulative measure used for maintenance intervals: odometer (miles), engine hours, or PTO hours |
| Meter reading | A dated value of a meter, from telematics, a DVIR, a fuel transaction or manual entry |
| Work order (WO) | The record of maintenance or repair work on one asset; tenant-numbered `WO-000123` |
| Work order line | One task on a work order, coded with VMRS codes, carrying labor and parts |
| VMRS | Vehicle Maintenance Reporting Standards, the industry coding system for systems, assemblies, components, reasons for repair and work accomplished |
| PM | Preventive maintenance: scheduled service by meter, time or both |
| PMI | Preventive maintenance inspection, the inspection task inside a PM service |
| Service program | A set of PM schedules applied to an asset class (for example "Class 8 Tractor — Severe Duty") |
| PM schedule | One recurring service with its interval (miles, engine hours, days) and task list |
| Due point | The meter value or date at which a PM becomes due |
| Due soon | A PM within its due-soon threshold (default 10% of interval or 7 days) |
| PM on-time | A PM completed no later than its due point plus tolerance (default 5% of the meter interval or 3 calendar days) |
| PM compliance | PMs completed on time divided by PMs that came due in the period |
| DTC | Diagnostic trouble code reported by a vehicle |
| J1939 | SAE heavy-duty vehicle network standard; faults identified by SPN and FMI |
| SPN | Suspect Parameter Number (J1939): what component or parameter is faulting |
| FMI | Failure Mode Identifier (J1939): how it is failing |
| OBD-II | Light- and medium-duty diagnostic standard; faults are P, B, C and U codes |
| Signal | A normalized telematics reading in Tidewater's canonical format (position, meter, fault, engine data) |
| Fault event | A deduplicated fault occurrence on one asset, with a lifecycle (open, acknowledged, in repair, cleared, dismissed) |
| Critical fault | A fault whose severity rule resolves to `critical` (for example engine derate, low oil pressure, aftertreatment SCR inducement) |
| Device binding | The association between a telematics device and an asset over a time range |
| DVIR | Driver Vehicle Inspection Report (49 CFR 396.11 and 396.13), pre-trip and post-trip |
| Defect | A condition reported on a DVIR or found in inspection |
| Defect certification | A mechanic's signed statement that a defect was repaired or that repair is unnecessary |
| Annual inspection | The periodic inspection required by 49 CFR 396.17 for commercial motor vehicles |
| Out of service (OOS) | An asset that must not be dispatched; set by a critical defect, a failed inspection or a manual hold |
| Audit pack | A generated export of compliance records for selected assets and dates, PDF plus CSV in a ZIP |
| Outside repair | Work done by an external vendor, tracked as a work order of type Outside Repair |
| Service request | A fleet's request for outside work posted to the marketplace |
| Quote | A vendor's priced response to a service request |
| Vendor | An external supplier: outside shop, parts supplier, towing or mobile repair. Marketplace vendors have a vendor profile shared across tenants |
| Purchase order (PO) | Tenant-numbered `PO-000123` order to a vendor for parts or services |
| Three-way match | Matching PO, receipt and vendor invoice within tolerance (2% or $50, whichever is smaller) |
| Reorder point | Stock level at which the platform suggests replenishment |
| Core charge | Deposit on a remanufacturable part refunded when the old core is returned |
| Bin | A storage position within a location's parts room |
| Weighted average cost (WAC) | The default inventory costing method |
| Cost per mile (CPM) | Maintenance cost (labor, parts, outside repairs, optionally fuel) divided by miles driven |
| MTTR | Mean time to repair: average time from WO open to WO completed for corrective work |
| Availability | Share of scheduled hours an asset is not out of service |
| Tenant | One customer organization; the unit of data isolation and billing |
| Cell | An isolated deployment unit (cluster, database, event bus) that hosts a set of tenants |
| Control plane | Global services that route tenants to cells and hold cross-tenant data (identity, billing, marketplace, tenant registry) |
| Entitlement | A plan-derived permission to use a feature or quantity |
| Billable vehicle | The highest count of active powered assets on any day of the billing period (high-water mark) |
| Sandbox tenant | A non-production copy of a tenant for Enterprise customers |

## Appendix D. Diagram Index

Every figure from Figure 1.1 to Figure A.1, in document order.

| Figure | Section | Type | Subject |
| --- | --- | --- | --- |
| 1.1 | 1.3 | flowchart | Classic and Platform coexistence during migration |
| 3.1 | 3.2 | mindmap | Quality attribute utility tree |
| 4.1 | 4.3 | flowchart | System context with personas and external systems |
| 5.1 | 5 | flowchart | Container view |
| 5.2 | 5.6 | flowchart | Data store ownership |
| 6.1 | 6 | flowchart | Control plane, regional services and cells |
| 6.2 | 6.2 | sequenceDiagram | Request routing to a cell |
| 7.1 | 7.1 | flowchart | Bounded context map |
| 7.2 | 7.2 | erDiagram | Asset and telematics model |
| 7.3 | 7.3 | erDiagram | Work order and PM model |
| 7.4 | 7.4 | erDiagram | Parts and purchasing model |
| 7.5 | 7.5 | erDiagram | Compliance model |
| 7.6 | 7.6 | erDiagram | Control plane model |
| 8.1 | 8.3 | sequenceDiagram | RLS tenant context |
| 8.2 | 8.7 | flowchart | Data movement and CDC |
| 8.3 | 8.8 | stateDiagram-v2 | Record and telemetry lifecycle |
| 9.1 | 9.3 | flowchart | Service interaction map |
| 9.2 | 9.4 | sequenceDiagram | Tenant provisioning workflow |
| 9.3 | 9.7 | sequenceDiagram | Usage metering |
| 9.4 | 9.10 | stateDiagram-v2 | Work order status lifecycle |
| 9.5 | 9.11 | sequenceDiagram | PM due recalculation |
| 9.6 | 9.12 | sequenceDiagram | Part reservation and issue |
| 9.7 | 9.13 | stateDiagram-v2 | Purchase order lifecycle |
| 9.8 | 9.14 | sequenceDiagram | DVIR defect to certification |
| 9.9 | 9.15 | sequenceDiagram | Mobile sync |
| 9.10 | 9.8 | stateDiagram-v2 | Service request and quote lifecycle |
| 9.11 | 9.16 | flowchart | Notification fan-out |
| 10.1 | 10.1 | flowchart | End-to-end telematics pipeline |
| 10.2 | 10.3.1 | sequenceDiagram | Keelson MQTT ingest |
| 10.3 | 10.3.2 | sequenceDiagram | Brightwater webhook batch |
| 10.4 | 10.3.3 | sequenceDiagram | Gannet poller |
| 10.5 | 10.3.4 | sequenceDiagram | Ridgeback RBP v3 edge |
| 10.6 | 10.8 | flowchart | Kafka topic topology |
| 10.7 | 10.11 | stateDiagram-v2 | Fault event lifecycle |
| 10.8 | 10.11 | sequenceDiagram | Critical fault to work order |
| 10.9 | 10.10 | sequenceDiagram | Backlog replay |
| 11.1 | 11.1 | flowchart | API surface through Kong |
| 11.2 | 11.2.2 | sequenceDiagram | OAuth client credentials call |
| 11.3 | 11.3 | sequenceDiagram | Outbound webhook delivery |
| 12.1 | 12.2 | flowchart | Connector framework |
| 12.2 | 12.3 | sequenceDiagram | Ledgerline nightly export |
| 12.3 | 12.4 | sequenceDiagram | FuelPath file import |
| 12.4 | 12.5 | sequenceDiagram | OEM warranty lookup and claims |
| 13.1 | 13.2 | flowchart | Data flow and trust boundaries |
| 13.2 | 13.4 | flowchart | Key hierarchy |
| 14.1 | 14.2 | sequenceDiagram | SAML SSO login |
| 14.2 | 14.3 | sequenceDiagram | SCIM provisioning |
| 14.3 | 14.4 | sequenceDiagram | Authorization check |
| 15.1 | 15.1 | flowchart | Tenant isolation layers |
| 16.1 | 16.3 | sequenceDiagram | Audit hash chain |
| 16.2 | 16.6 | flowchart | SOC 2 evidence pipeline |
| 17.1 | 17.1 | flowchart | AWS deployment view |
| 17.2 | 17.2 | flowchart | Network topology |
| 17.3 | 17.5 | flowchart | Cell anatomy |
| 18.1 | 18.2 | flowchart | CI/CD pipeline |
| 18.2 | 18.4 | stateDiagram-v2 | Canary rollout |
| 18.3 | 18.5 | sequenceDiagram | New cell provisioning |
| 19.1 | 19.2 | flowchart | Observability pipeline |
| 20.1 | 20.5 | sequenceDiagram | Regional failover |
| 20.2 | 20.8 | flowchart | Incident escalation |
| 22.1 | 22.1 | flowchart | ADR dependency graph |
| 22.2 | 22.1 | timeline | ADR decision timeline |
| A.1 | A.1 | flowchart | Capability areas to services |

## Appendix E. Open Architecture Issues

| # | Issue | Owner | Status and next step |
| --- | --- | --- | --- |
| E-01 | ADR-020 is Proposed. The disaster recovery design for `cac1-c01`, the location of the Canadian Auth0 tenant and whether routing metadata counts as regulated data are undecided. Needed before the P3 code complete date of 2027-10-04 | Tomasz Wierzbicki | ARB review scheduled; legal opinion requested from Gloria Featherstone |
| E-02 | ClickHouse Cloud cost at full scale. The model puts ClickHouse at 12% of the infrastructure budget; a 2x error would push cost per vehicle above $1.10 (QAS-19) | Lena Hartmann | Load test at 196,000 simulated connected vehicles in P1; negotiate committed-use pricing |
| E-03 | EMQX cluster ceiling. Five c7g.2xlarge nodes are sized for about 78,400 Keelson devices; the connection and session limit per node has not been proven past 20,000 devices | Kenji Arakawa | Soak test at 30,000 devices per node before P2 |
| E-04 | Temporal cluster capacity for 600 tenants of per-120-second Gannet schedules and PM workflows; history size and visibility index growth | Isaac Boateng | Benchmark with 2,000 schedules; decide on sharding by namespace |
| E-05 | OpenFGA check latency with asset-group scopes of thousands of assets at p99 ≤ 25 ms | Kenji Arakawa | Prototype of ListObjects for the largest L tenant in P1 |
| E-06 | Dedicated cell product (P3): whether cells for Enterprise tenants use the same Terraform template and whether the 2,000-vehicle minimum covers cost | Kenji Arakawa | Costing with Carl Ostrowski before P3 |
| E-07 | Restore of a single tenant from a shared-schema cluster (ADR-002) takes a scratch cluster restore plus a tenant-scoped copy; time not yet measured for a 12,000-asset tenant | Isaac Boateng | Quarterly cell-level restore test to include a tenant restore |
| E-08 | Marketplace vendor-safe projection of tenant data (ADR-016) needs a privacy review of location rounding for rural service centers | Hamid Farzan | Review with Gloria Featherstone before P2 |
| E-09 | Pseudonymization of audit events for data subject requests (ADR-019) has to be reconciled with the 7-year immutable retention | Hamid Farzan | Design note due before SOC 2 Type II window opens on 2027-04-01 |
| E-10 | Mobile sync at 25,000 concurrent sessions: sync_changelog growth and pull query plans on the largest cells | Lena Hartmann | Benchmark with 500 queued changes per session in P1 |


