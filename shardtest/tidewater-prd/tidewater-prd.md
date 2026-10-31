# Tidewater Fleet Platform — Product Requirements Document

## Document Control

### Document Information

| Field | Value |
| --- | --- |
| Document title | Tidewater Fleet Platform — Product Requirements Document |
| Version | 1.4 |
| Date | 2026-10-12 |
| Status | Approved for Phase 0 build; Phase 1 through Phase 3 scope baselined |
| Document owner and primary author | Priya Ramanathan, VP Product |
| Contributors | Elena Vasquez-Moore (Shop Floor, Parts and Purchasing), Owen Tradd (Signals, Insights), Farah Qureshi (Marketplace, Integrations), Bao Nguyen (journeys and personas) |
| Company | Tidewater Fleet Systems, Inc. (Delaware C-corp), Norfolk, Virginia |
| Product | Tidewater Fleet Platform (short form "Tidewater" or "the Platform") |
| Replaces | Tidewater Classic, the single-tenant hosted maintenance software launched in 2020 |
| Companion document | Tidewater Fleet Platform — Architecture Document, owned by Tomasz Wierzbicki, Chief Architect |
| Classification | Company confidential |

This document is the single source of product requirements for the Tidewater Fleet Platform. It defines who the product is for, what problems it solves, what it must do, how well it must do it, and in what order it ships. The architecture document defines how the Platform is built. Where the two documents touch, this one states the requirement and the architecture document states the design that satisfies it.

### Revision History

| Version | Date | Author | Summary of changes |
| --- | --- | --- | --- |
| 0.1 | 2026-05-04 | Priya Ramanathan | First outline: vision, problem statement, personas, capability areas. Scope limited to work orders, PM, inventory and mobile |
| 0.2 | 2026-05-26 | Priya Ramanathan | Added telematics ingest, fault management and the signal-to-repair flow as the product's organizing idea. Added design partner list |
| 0.3 | 2026-06-18 | Priya Ramanathan, Elena Vasquez-Moore | First complete draft of functional requirements for assets, work orders, PM, inventory and purchasing. Added release phases P0 through P3 |
| 0.4 | 2026-07-09 | Priya Ramanathan, Owen Tradd | Added fault management, compliance (DVIR, annual inspection, audit pack) and analytics requirements. Added success metrics SM-01 through SM-12 |
| 0.5 | 2026-07-30 | Priya Ramanathan, Farah Qureshi | Added marketplace, integrations and Classic migration. Added the plan and packaging model |
| 0.6 | 2026-08-14 | Priya Ramanathan | Added non-functional requirements and data requirements. First review by Marcus Lindqvist and Tomasz Wierzbicki |
| 0.7 | 2026-08-27 | Priya Ramanathan, Bao Nguyen | Added 16 user journeys. Expanded personas with day-in-the-life narratives |
| 0.8 | 2026-09-04 | Priya Ramanathan | Added release phase exit criteria, dependencies, risks, assumptions and open questions |
| 0.9 | 2026-09-16 | Priya Ramanathan | Reconciled requirement priorities with squad capacity. Added success metrics SM-13 through SM-15 and the guardrail metrics |
| 1.0 | 2026-09-23 | Priya Ramanathan | Baseline for executive review. Series B closed in March 2026; plan sizing updated to the 600-tenant, $56M ARR target |
| 1.1 | 2026-09-30 | Priya Ramanathan, Gloria Featherstone | Compliance review: added recordkeeping requirements per 49 CFR 396.3, Canadian Schedule 1 inspections and the regulatory references appendix |
| 1.2 | 2026-10-05 | Priya Ramanathan, Hamid Farzan | Security review: tightened session, API key and support-access requirements. Added SOC 2 dates to the release plan |
| 1.3 | 2026-10-08 | Priya Ramanathan, Carl Ostrowski | Moved marketplace payments (Stripe Connect) from Phase 2 to Phase 3. Phase 2 marketplace ships quotes and outside-repair work orders with no payments |
| 1.4 | 2026-10-12 | Priya Ramanathan | Moved Gannet Mobility telematics from Phase 0 to Phase 1 to protect the Phase 0 code-complete date of 2026-12-14. Final editorial pass |

### Approvals

This version was approved by the executives below. Approval covers the full document; named approvers carry particular responsibility for the sections shown.

| Name | Title | Approval scope | Status | Date |
| --- | --- | --- | --- | --- |
| Dana Okafor-Reyes | Chief Executive Officer | Whole document; PRD approver | Approved | 2026-10-14 |
| Marcus Lindqvist | Chief Technology Officer | Whole document; PRD and architecture approver | Approved | 2026-10-14 |
| Carl Ostrowski | Chief Financial Officer | Pricing, billing and commercial sections (1.5, 5.3, 13.3) | Approved | 2026-10-15 |
| Gloria Featherstone | Director of Regulatory Compliance | Compliance requirements and regulatory references (11.3, Appendix E) | Approved | 2026-10-16 |
| Hamid Farzan | Chief Information Security Officer | Security, privacy and tenant isolation requirements (section 14) | Approved | 2026-10-19 |

### Distribution

This document is distributed to the following groups. The owner publishes each approved version to the product wiki and notifies the groups by email.

| Group | Members | Use |
| --- | --- | --- |
| Executive team | CEO, CTO, CFO, VP Product, VP Customer Success, CISO | Approval, commercial and release decisions |
| Product and design | Nine product managers and designers, led by Priya Ramanathan | Authoring, refinement, acceptance of delivered work |
| Engineering | 58 engineers in eight squads: Shop Floor, Parts and Purchasing, Signals, Compliance, Marketplace, Insights, Integrations, Platform | Scope, acceptance criteria, estimates |
| Architecture | Tomasz Wierzbicki, Lena Hartmann, Isaac Boateng, Kenji Arakawa | Design traceability to requirements |
| Customer success and support | 31 staff under Rosalind Mbeki | Migration, onboarding and support readiness |
| Regulatory and security reviewers | Gloria Featherstone, Hamid Farzan | Review of compliance and security sections |
| Design partners (extract only) | Cardinal Freight Lines, City of Harlow Bay Public Works, Pinecrest Electric Cooperative, Mesa Verde Distribution, Lakeshore Waste Services | Journeys, persona and Phase 0 scope sections under NDA |

### How to Read This Document

The document has 22 numbered sections and five appendices. Sections 1 through 6 explain the product: what it is, why it exists, who it serves, how success is measured and what is in and out of scope. Sections 7 and 8 describe 16 user journeys and how they cover the requirements. Sections 9 through 13 hold the functional requirements, 350 in total, grouped by capability area. Section 14 holds the non-functional requirements. Sections 15 and 16 hold data requirements and integration interface requirements. Sections 17 through 22 cover release phasing, dependencies, risks, assumptions, open questions and launch readiness. The appendices hold the traceability matrix, the acceptance criteria catalog, the data dictionary, the glossary and the regulatory references.

Readers with limited time should use these routes.

| If you are | Read first | Then |
| --- | --- | --- |
| An executive | Section 1, then section 4 and section 17 | Section 19 (risks) |
| A product manager | Sections 2 to 6, then the section for your capability area | Appendix A (traceability) |
| An engineer or architect | Section 5 (scope), then sections 9 to 13 for your squad's area | Sections 14 to 16, then the architecture document |
| A designer | Section 6 (personas) and section 7 (journeys) | The FR entries cited in each journey step |
| Customer success | Sections 5.3, 13.5 and 17 | Section 22 (launch readiness) |
| A reviewer for compliance or security | Section 11.3 and section 14 | Appendix E |

The product vocabulary is defined in Appendix D (Glossary). Terms such as work order, PM compliance, DVIR, signal, tenant and cell have exact meanings in this document. When a sentence in a requirement seems ambiguous, the glossary definition governs.

Because the document is long and different readers enter it at different points, the same facts appear in several sections: the plan prices, the phase dates, the retention periods and the performance targets are restated where they matter. The functional and non-functional requirement entries are the authoritative statements. Summary sections quote them for convenience.

### Requirement Conventions and ID Scheme

Every requirement, goal, metric and supporting item has a stable identifier. Identifiers are uppercase, zero-padded to three digits where a number follows an area code, and are never reused. A requirement that is dropped keeps its identifier and is marked withdrawn.

**Functional requirements** use `FR-<AREA>-<NNN>`. Each is written as a level-four heading followed by labelled fields: **Statement** ("The system shall ..."), **Priority**, **Phase**, **Personas**, **Rationale**, **Acceptance criteria** (two to four Given/When/Then items labelled `AC-WO-001-1` and so on), **Dependencies** and an optional **Notes** field. Priority uses MoSCoW: Must, Should or Could. Phase is P0, P1, P2 or P3 and names the first release in which the requirement must be generally usable by tenants in scope for that release.

| Area code | Capability area | Range | Planned count | Defined in |
| --- | --- | --- | --- | --- |
| FR-AST | Asset registry | 001–099 | 18 | Section 9.2 |
| FR-WO | Work orders | 001–099 | 30 | Section 9.3 |
| FR-PM | Preventive maintenance | 001–099 | 22 | Section 9.4 |
| FR-INV | Parts inventory | 001–099 | 26 | Section 10.1 |
| FR-PUR | Purchasing | 001–099 | 20 | Section 10.2 |
| FR-MOB | Technician mobile app | 001–099 | 24 | Section 10.3 |
| FR-TEL | Telematics ingest | 001–099 | 24 | Section 11.1 |
| FR-FLT | Fault management | 001–099 | 16 | Section 11.2 |
| FR-CMP | DOT/FMCSA compliance | 001–099 | 28 | Section 11.3 |
| FR-MKT | Vendor and outside-shop marketplace | 001–099 | 22 | Section 12.1 |
| FR-ANL | Analytics and reporting | 001–099 | 24 | Section 12.2 |
| FR-INT | Integrations | 001–099 | 22 | Section 12.3 |
| FR-TEN | Tenant administration | 001–099 | 16 | Section 13.1 |
| FR-IAM | Identity and access | 001–099 | 18 | Section 13.2 |
| FR-BIL | Billing and subscription | 001–099 | 16 | Section 13.3 |
| FR-NTF | Notifications | 001–099 | 14 | Section 13.4 |
| FR-MIG | Classic migration | 001–099 | 10 | Section 13.5 |

The planned total is 350 functional requirements.

**Non-functional requirements** use `NFR-<CAT>-<NNN>` and are all defined in section 14. Each carries the labelled fields **Statement**, **Measure**, **Verification**, **Rationale** and **Related**. The categories are PERF (performance), SCAL (scalability), AVL (availability), DR (disaster recovery), SEC (security), PRIV (privacy), TEN (tenant isolation), OBS (observability), ACC (accessibility), I18N (localization), MOB (mobile and offline), RET (data retention), MAINT (maintainability and operability), CMP (regulatory record integrity) and USE (usability).

**Other identifier families** are listed below.

| Family | Format | Defined in |
| --- | --- | --- |
| Business goals | G-01 to G-07 | Section 4.1 |
| Success metrics | SM-01 to SM-15 | Section 4.3 |
| Personas | P-01 to P-08 | Section 6 |
| User journeys | UJ-01 to UJ-16 | Section 7 |
| Data requirements | DR-001 to DR-030 used (DR-001 to DR-060 reserved) | Section 15 |
| Integration interface requirements | IR-001 to IR-025 used (IR-001 to IR-040 reserved) | Section 16 |
| Release phase exit criteria | EXIT-P0-01 through EXIT-P3-12 | Section 17 |
| Dependencies | DEP-01 to DEP-20 | Section 18 |
| Risks | RISK-01 to RISK-24 | Section 19 |
| Assumptions | ASM-01 to ASM-20 | Section 20 |
| Open questions | OQ-01 to OQ-18 | Section 21 |
| Acceptance criteria | AC-`<AREA>`-`<NNN>`-`<n>`, for example AC-WO-014-2 | Inline with each FR; catalogued in Appendix B |

Requirements are stated in the third person with "shall" for obligations. "Should" appears only in rationale and notes. A requirement describes observable behavior and does not prescribe an implementation unless an external standard or contract fixes one. Numbers in requirements are the contract: where a target says "p95 ≤ 300 ms", a release that measures 310 ms at p95 under the stated load does not meet it.

Dates are written in ISO format (2027-07-12). Currency is US dollars unless a Canadian price is stated. Distances are in miles, with kilometers in parentheses only in text about Canada.

## 1. Executive Summary

### 1.1 Purpose of This Document

This document defines the product requirements for the Tidewater Fleet Platform, the multi-tenant software-as-a-service product that replaces Tidewater Classic. It exists for four purposes. It gives the executive team a single statement of what the company is committing to build and sell, and by when. It gives each of the eight engineering squads a precise, testable description of the work they own. It gives customer success and sales a stable basis for commitments to the five design partners, to the 212 Classic customers who must migrate, and to new buyers. It gives the architecture team the requirements, quality targets and phase dates from which the architecture is derived.

The document is deliberately thorough. A product that connects vehicle telemetry, repair work, parts, purchasing, regulatory records and cost reporting touches many rules, and ambiguity in any of them becomes rework in a shop. The requirements are written so that a squad can estimate from them and a tester can write tests from them without a further meeting.

### 1.2 Product in One Page

Tidewater Fleet Platform is a multi-tenant SaaS platform for commercial fleet maintenance and telematics. It serves mid-size trucking companies, municipal fleets and utility fleets that run 50 to 5,000 powered vehicles. It connects what a vehicle reports (fault codes, odometer, engine hours, GPS) to what the shop does about it (work orders, preventive maintenance, parts, outside repairs) and to what regulators require (driver vehicle inspection reports, annual inspections, maintenance records).

The positioning statement is: "Tidewater turns every signal a vehicle sends into the right repair, done on time, with the record to prove it."

The product is organized as one continuous flow. A telematics device or a driver reports something. The Platform normalizes it into a signal. A signal that matters becomes a fault event. A fault event, a due preventive maintenance item or a DVIR defect becomes a work order. The work order draws parts from inventory, records labor from a technician's phone and, when the work is done, produces a certified record. That record feeds the compliance file and the cost analytics. Figure 1 shows the flow.

```mermaid
flowchart LR
    S["Signals<br/>vendor telematics, DVIRs,<br/>meter readings"] --> F["Faults<br/>deduplicated fault events,<br/>severity rules"]
    F --> W["Work orders<br/>fault, PM and defect sources,<br/>labor and VMRS coding"]
    S --> W
    W --> P["Parts<br/>inventory, purchasing,<br/>outside repairs"]
    P --> W
    W --> C["Compliance records<br/>DVIR certification,<br/>inspections, audit packs"]
    W --> A["Cost analytics<br/>cost per mile, PM compliance,<br/>downtime, MTTR"]
    C --> A
    A -. "better PM and fault rules" .-> F
```

*Figure 1. The Tidewater signal-to-record flow.*

The product has seventeen capability areas: asset registry, work orders, preventive maintenance, parts inventory, purchasing, technician mobile, telematics ingest, fault management, compliance, marketplace, analytics, integrations, tenant administration, identity and access, billing, notifications and Classic migration. Section 5.1 lists them with their requirement ranges.

### 1.3 Why Now

Five conditions make this the right time to replace Classic with a new platform.

First, Classic cannot grow. It runs as one Windows virtual machine and one SQL Server database per customer in a leased colocation facility in Ashburn, Virginia, on .NET Framework 4.8. Each new customer adds an operations burden and a hosting cost. At FY2026 close Classic served 212 customers and 61,400 powered vehicles, produced $18.4M in annual recurring revenue (fiscal year equals calendar year), and cost $2.85 per powered vehicle per month to host. That cost structure cannot support the margin target of 78% at scale.

Second, telematics is now standard equipment. Heavy-duty trucks ship with J1939 data buses, ELD devices are mandatory for most long-haul operations, and OEMs embed connectivity in new chassis. Fleets have the data. They lack a system that turns that data into maintenance action. Classic receives none of it.

Third, technicians carry phones. The labor-hours logged in the Classic mobile experience are 22% of hours worked, because Classic was built for desktop use. The shop floor is the weakest point of the maintenance record, and it is where the money is spent.

Fourth, regulatory expectations are rising. Auditors increasingly expect electronic, tamper-evident DVIR and inspection records with a provable link from defect to repair to certification. Only 38% of DVIRs at Classic customers using the compliance module are submitted digitally today.

Fifth, the company is funded to do it. Tidewater closed a $48M Series B in March 2026, led by Harrowgate Ventures, following a $16M Series A in 2022 (Lanyard Capital) and a $4.5M seed round in 2020. Headcount is 164, including 58 engineers in eight squads. The five design partners are signed and ready to start on 2027-01-11. Waiting a year would let competitors with cloud-native products take the customers that Classic is already losing: gross logo churn at Classic is 11% a year, and net promoter score is 31.

### 1.4 What We Are Building

The Platform is built from the following capabilities. Each is defined by requirements in sections 9 through 13.

**Assets and meters.** A registry of powered vehicles, non-powered assets (trailers, attachments, generators) and equipment, with meters (odometer, engine hours, PTO hours) fed by telematics, DVIRs, fuel transactions and manual entry, validated to reject bad readings (FR-AST-001 to FR-AST-018).

**Work orders and preventive maintenance.** A work order lifecycle with VMRS-coded lines, labor, parts, holds, downtime and cost roll-up, and a PM engine that calculates due points from miles, engine hours and days, whichever comes first, and creates work orders on its own (FR-WO-001 to FR-WO-030, FR-PM-001 to FR-PM-022).

**Parts and purchasing.** Multi-location inventory with bins, reservations, transfers, cycle counts and weighted average costing. Purchase orders with approval chains by amount and a three-way match of purchase order, receipt and invoice (FR-INV-001 to FR-INV-026, FR-PUR-001 to FR-PUR-020).

**Technician mobile app.** A React Native app for iOS 16+ and Android 11+ that works offline for 72 hours, logs labor and parts, completes PM checklists, certifies defects and doubles as the driver's DVIR app (FR-MOB-001 to FR-MOB-024).

**Telematics and faults.** Ingest from five device vendors (Keelson Telematics, Brightwater Fleet Devices, Gannet Mobility, Ridgeback Systems and Northline OEM Connect), normalized into one signal format; fault events deduplicated and ranked by severity rules; critical faults that open work orders automatically (FR-TEL-001 to FR-TEL-024, FR-FLT-001 to FR-FLT-016).

**Compliance.** Pre-trip and post-trip DVIRs, defect certification, annual inspections, a document vault, immutable record history and one-click audit packs (FR-CMP-001 to FR-CMP-028).

**Marketplace.** A vendor network where fleets post service requests, compare quotes and create outside-repair work orders. Payments through the Platform arrive in Phase 3 (FR-MKT-001 to FR-MKT-022).

**Analytics and integrations.** Standard reports, a report builder, cost per mile and per engine hour, ERP and accounting export (Ledgerline ERP, Bookwright Online, Quarry Financials), fuel card import (FuelPath, Meridian Fleet Card), OEM warranty lookup and claims, a public REST API and webhooks (FR-ANL-001 to FR-ANL-024, FR-INT-001 to FR-INT-022).

**Administration, identity, billing, notifications and migration.** Tenant provisioning and offboarding, SSO and SCIM, twelve built-in roles with custom roles, subscription billing through Stripe, multi-channel notifications, and the tooling to migrate Classic customers (FR-TEN-001 to FR-TEN-016, FR-IAM-001 to FR-IAM-018, FR-BIL-001 to FR-BIL-016, FR-NTF-001 to FR-NTF-014, FR-MIG-001 to FR-MIG-010).

The Platform runs on AWS in us-east-2 (Ohio) with a warm standby in us-west-2 (Oregon), and adds ca-central-1 for Canadian tenants in Phase 3. Tenants are hosted in cells, isolated deployment units that hold up to 150 tenants or 60,000 powered vehicles. Three cells exist at general availability.

### 1.5 Commercial Summary

**Plans and prices.** The Platform is sold in three plans, priced per billable vehicle per month on annual contracts. A billable vehicle is the highest count of active powered assets on any day of the billing period. Non-powered assets bill at 40% of the plan's vehicle rate.

| | Essentials | Professional | Enterprise |
| --- | --- | --- | --- |
| Price (USD per vehicle per month) | **$14** | **$27** | **$41** |
| Minimum | 50 vehicles | 50 vehicles | 500 vehicles |
| Availability SLA | 99.5% | 99.9% | 99.95% |
| Support | Business hours; P1 response 4 business hours | 12×5; P1 response 1 hour | 24×7; P1 response 30 minutes; named CSM |
| Planned share of tenants (2028) | 35% | 45% | 20% |

Month-to-month contracts cost 15% more. Volume discounts are 10% above 1,000 vehicles, 20% above 2,500 and up to 30% for the largest accounts by negotiation. Section 5.3 gives the full plan comparison.

**Service levels.** The platform-wide monthly availability objective is 99.9% (NFR-AVL-001), and the plan SLAs are 99.5%, 99.9% and 99.95% (NFR-AVL-002). Service credits are 10% of the monthly fee below the SLA, 25% below the SLA minus 0.5 points and 50% below 99.0% (FR-BIL-016). Recovery objectives are a recovery point of 15 minutes for transactional data (NFR-DR-001) and a recovery time of 4 hours for the loss of a full region (NFR-DR-002).

**Targets.** The company plans 260 tenants and 120,000 powered vehicles under management by 2027-12-31, and 600 tenants and 280,000 powered vehicles by 2028-12-31. The 2028 target is $56M ARR, a blended realized price of about $16.70 per powered vehicle per month after volume discounts. Hosting cost must fall from $2.85 on Classic to $1.10 or less per powered vehicle per month at full scale, which supports a gross margin of at least 78%.

**Classic.** Classic has 212 customers, 61,400 powered vehicles and $18.4M in ARR. New Classic sales stop on 2027-07-12. Classic sunsets on 2028-06-30, with read-only access until 2028-09-30 and decommissioning after that. The goal is to migrate at least 85% of Classic customers, 180 of 212, by the sunset date (G-01).

**Marketplace.** Marketplace use is free for fleets and vendor listing is free. From Phase 3, when payments run through the Platform, vendors pay a 2.5% transaction fee capped at $250 per invoice. The 2028 target is 1,200 active vendors and $30M of annualized gross merchandise value (SM-14).

### 1.6 Release Plan at a Glance

The Platform ships in four phases. Section 17 defines each phase, its scope by requirement and its exit criteria. Section 5.2 lists scope by phase.

| Phase | Name | Release date | Code complete | Headline scope | Tenants |
| --- | --- | --- | --- | --- | --- |
| P0 | Private Alpha | 2027-01-11 | 2026-12-14 | Assets, work orders, PM, single-location inventory, mobile with offline, DVIR, Keelson and Brightwater telematics, basic faults, standard reports, tenant admin, built-in roles | 5 design partners |
| P1 | Limited Availability | 2027-04-05 | 2027-03-08 | Purchasing with approvals, multi-location inventory, Gannet telematics, annual inspections, audit pack, Classic migration tooling, SSO (SAML and OIDC), Stripe billing, notifications, Ledgerline ERP and Bookwright Online export | 40 tenants, at least 25 of them Classic migrations |
| P2 | General Availability (US) | 2027-07-12 | 2027-06-14 | Marketplace (quotes and outside-repair work orders, no payments), custom roles, SCIM, public API and webhooks, report builder, Quarry Financials export, FuelPath and Meridian fuel cards, OEM warranty lookup, sandbox tenants, 99.95% Enterprise SLA | Open sale |
| P3 | Expansion | 2027-11-01 | 2027-10-04 | Canada region (ca-central-1) and French-Canadian localization, marketplace payments through Stripe Connect, Ridgeback and Northline telematics, automated OEM warranty claims, Axlewright parts punchout, FIFO costing for Enterprise, dedicated cells | Open sale, US and Canada |

Security milestones run alongside the phases: the SOC 2 Type I report is due by 2027-03-31, the Type II observation window runs from 2027-04-01 to 2027-09-30, and the Type II report is due by 2027-11-15. A third-party penetration test takes place before general availability in 2027-05.

### 1.7 Key Risks at a Glance

Section 19 holds the full risk register of 24 items. Five risks matter most to the executive team and are summarized here.

| ID | Risk | Why it matters | Principal mitigation |
| --- | --- | --- | --- |
| RISK-01 | Classic migration takes longer than planned | G-01 requires 180 of 212 customers moved by 2028-06-30. Classic customers carry $18.4M of ARR that must not lapse | Migration tooling in Phase 1 (FR-MIG-001 to FR-MIG-010), trial migrations into sandboxes, a migration squad pairing with customer success, 25 migrations inside Phase 1 |
| RISK-02 | Telematics vendor API changes | Five vendors with five transports; a silent change breaks fault-to-repair for every tenant on that vendor | Vendor adapters isolated per vendor, contract tests against vendor sandboxes, connection health shown to tenants (FR-TEL-013) |
| RISK-03 | Technician adoption of mobile is low | Labor capture, parts capture and defect certification all depend on the phone. SM-06 targets 80% of labor hours logged in the app | Design with Keisha-type technicians in Phase 0, glove-friendly interface, offline for 72 hours, shop device mode |
| RISK-04 | SOC 2 Type II slips past 2027-11-15 | Enterprise and utility buyers require it. Slippage delays Enterprise deals and the municipal pipeline | Type I by 2027-03-31, controls owner named, observation window begins 2027-04-01, readiness review in 2027-08 |
| RISK-05 | Hosting cost above $1.10 per vehicle | Gross margin of 78% (G-07) depends on it. Telematics storage and ClickHouse are the largest variable costs | Cost per vehicle tracked monthly (SM-13), retention tiering, cell sizing reviews, tenant telematics metering (FR-TEL-024) |

## 2. Product Vision

### 2.1 Vision Statement

Every commercial vehicle in a Tidewater fleet should always have one answer to the question "what needs to happen to this vehicle next, and who is doing it?" The answer should come from the vehicle itself, from the people who drive and repair it, and from the regulations that govern it, without anyone retyping any of it. When the work is done, the record of it should be complete, signed and ready for an auditor, an accountant or a board member.

The vision in one sentence: Tidewater turns every signal a vehicle sends into the right repair, done on time, with the record to prove it.

### 2.2 Positioning

Tidewater is a maintenance system that listens to vehicles. The market has two familiar kinds of product. One kind is telematics portals, which show fleets what vehicles are doing and alert on faults but stop at the alert. The other kind is computerized maintenance management systems (CMMS), which record repairs well but receive vehicle data only through manual entry or brittle file imports. Tidewater belongs to neither group. It is built on the idea that a fault code, a missed pre-trip inspection and a PM interval are the same kind of event: a reason for a shop to act, with a deadline and a cost.

The target customers are mid-size trucking companies, municipal fleets and utility fleets with 50 to 5,000 powered vehicles. This range matters. Fleets below 50 vehicles rarely have a dedicated maintenance function and are served well by lightweight tools. Fleets above 5,000 vehicles need configurability and integration depth that a first-generation product cannot yet honor. Within the range, Tidewater competes on four claims:

1. **Signals become work.** Critical faults open work orders without a person in between, and every fault ends in a repair or a recorded dismissal.
2. **The shop floor is first-class.** The mobile app is the primary tool for technicians and drivers, and it works where the network does not.
3. **Records are proof.** Compliance records are tamper-evident, linked from defect to repair to certification, and exportable as an audit pack in minutes.
4. **Cost is visible.** Cost per mile, cost per engine hour and downtime are computed from the same records that run the shop, so finance and maintenance see one number.

### 2.3 Product Principles

These principles guide trade-offs in requirements, design and prioritization. When two requirements conflict, the principle listed earlier in this table generally wins.

| # | Principle | What it means in practice |
| --- | --- | --- |
| 1 | The record is the product | No feature may weaken the integrity of a work order, DVIR, inspection or audit record. Compliance records are append-only and hash-chained (NFR-CMP-001) |
| 2 | Capture once, at the source | Data enters where it is created: a device, a driver's phone, a technician's phone, a scan. Re-entry is a defect |
| 3 | Offline is normal | The shop bay, the yard and the roadside have weak networks. Every field workflow works for 72 hours without connectivity (NFR-MOB-001) |
| 4 | Signals need an owner | A fault or a defect is never merely displayed. It is assigned, converted to a work order or dismissed with a reason |
| 5 | Defaults first, configuration second | A tenant can go live in 30 days (S and M bands) with sensible defaults for PM tolerances, fault severities and approval thresholds. Configuration refines; it does not gate |
| 6 | Tenants are isolated by construction | Every query is tenant-scoped, and cross-tenant visibility exists only where the marketplace requires it (NFR-TEN-001, NFR-TEN-005) |
| 7 | Honest numbers | Every metric shown carries its freshness and drills down to the records behind it (FR-ANL-021, FR-ANL-023) |
| 8 | Open by design | Anything a tenant can do in the product, it can eventually do through the API, and its data can always be exported (FR-TEN-009, FR-INT-015) |

### 2.4 The Three-Year Picture

The vision is staged. The first year proves the core loop with design partners and migrates Classic customers. The second year opens sale, adds the marketplace and the integration network, and expands to Canada. The third year compounds the data.

**By the end of 2027.** All four phases are released. 260 tenants and 120,000 powered vehicles are on the Platform. Roughly 60,000 vehicles are connected to telematics at general availability. Cardinal Freight Lines, City of Harlow Bay Public Works, Pinecrest Electric Cooperative, Mesa Verde Distribution and Lakeshore Waste Services are in production. Classic accepts no new sales. SOC 2 Type II is in hand. Canadian tenants operate in ca-central-1 in French and English.

**By mid-2028.** At least 180 of 212 Classic customers have migrated (G-01) and Classic is shut down on 2028-06-30. The marketplace carries real volume, with payments flowing through Stripe Connect.

**By the end of 2028.** 600 tenants, 280,000 powered vehicles and about 150,000 non-powered assets. 196,000 powered vehicles, 70% of the base, are connected to telematics. ARR reaches $56M (G-02). The Platform processes about 2.5 million work orders and, at full scale, 95 million DVIRs a year. Marketplace GMV is $30M annualized across 1,200 active vendors.

Beyond 2028, the accumulated fault-to-repair outcomes (FR-FLT-012) and cost data support predictive maintenance and anonymized benchmarking (FR-ANL-018). Those are future considerations (section 5.6), not commitments of this document.

### 2.5 What Tidewater Will Not Become

Naming the adjacent products Tidewater will not build protects focus. Section 5.4 lists the specific exclusions. In summary: Tidewater is not an electronic logging device or hours-of-service product, not a dispatch and routing system, not a fuel tax or payroll system, and not a general enterprise asset management system for buildings and plant equipment. It is not a consumer vehicle app and not a product for very small fleets. It integrates with the systems that do those jobs, and it will not grow into them. RISK-23 tracks the pressure to do otherwise.

## 3. Problem Statement

### 3.1 How Fleets Maintain Vehicles Today

A fleet of 500 trucks produces maintenance work from five directions at once. Time and distance trigger preventive maintenance. Drivers write up defects at the start and end of each trip. Engines and aftertreatment systems throw fault codes. Mechanics find extra work while doing the planned work. Regulators require inspections on a fixed calendar. Each stream has its own owner, its own tool and its own deadline, and a maintenance manager is expected to merge them by hand.

In the design partner interviews run between 2026-03 and 2026-08, the picture was consistent. PM due lists are rebuilt in spreadsheets every Monday from odometer exports. Fault alerts arrive in a telematics portal that someone checks when they remember to. Paper DVIR pads ride in cabs and are filed weeks later. Technicians write notes on work order printouts, and an office clerk keys labor and parts at the end of the week. Parts sit in several buildings with no shared count. Outside repairs are authorized by phone and invoiced a month later. Finance reconciles the maintenance system, fuel cards and the general ledger once a month, and the numbers never match.

The cost of this arrangement is concrete. Cardinal Freight Lines spends about $2.1M a year on outside repairs it cannot easily compare. Its cost-per-mile report takes an analyst two days every month. Pinecrest Electric Cooperative holds $3.2M of parts inventory across six service centers without a view of where a given part is. Classic customers log 22% of labor hours in the mobile experience, so the other 78% is typed in later from memory. Fleets across the Classic base average a 71% PM on-time compliance rate, which means three in ten scheduled services are late.

### 3.2 The Disconnected Signal Problem

Modern vehicles are talkative. A connected tractor sends position every 30 seconds while moving, an engine snapshot every 60 seconds and fault codes the moment they occur. A fleet using Keelson devices receives about 2,800 records per vehicle per day. Across the five supported vendors the weighted average is about 2,180 records per connected vehicle per day. About 0.4 fault records per connected vehicle per day arrive before deduplication.

The data is abundant and the action is rare. Telematics portals display faults and send emails. They do not know about the shop's work orders, so a fault that already has a repair in progress produces a new alert every time the code recurs. They do not know about parts on hand or technician availability. They do not close the loop: no one can say what fraction of critical faults led to a repair, how long that took, or whether the repair worked. Maintenance managers describe the effect as alert fatigue and, worse, as silent failure: a derate warning that sat unread for two days before the truck was towed.

Ray Delgado's quote captures it: "I have three screens telling me something is wrong and none of them tells me who is fixing it." The requirement that follows is not a better portal. It is a system in which a fault has an owner and a deadline. Goal G-05 sets the target: at least 60% of critical faults lead to a work order or a recorded dismissal within four business hours.

The signal problem has a second face. Odometer and engine-hour readings are the inputs to preventive maintenance, and they come from five sources of differing quality: telematics, DVIRs, fuel card transactions, work orders and manual entry. When they disagree, PM schedules drift. A platform that treats the meter as a first-class, validated, provenance-tagged value (FR-AST-007, FR-AST-008, FR-TEL-010) removes the largest hidden source of late PMs.

### 3.3 The Compliance Burden

Commercial motor vehicles in the United States are subject to 49 CFR Part 396. Drivers must inspect their vehicles and report defects (396.11 and 396.13). Motor carriers must repair or certify as unnecessary any defect that affects safe operation before the vehicle is dispatched again. Vehicles must receive a periodic inspection at least every 12 months (396.17), and the carrier must keep records of inspections, repairs and maintenance (396.3, 396.21). The regulatory minimums for retention are short: three months for DVIRs and 14 months for annual inspection records.

The burden is not the retention. It is proof. An auditor reviewing a carrier after a roadside violation or a crash does not accept that a defect was fixed. They ask for the DVIR that reported it, the work order that repaired it, the mechanic's certification, and the driver's acknowledgment, each with a signature and a timestamp. Anita Sorensen, Cardinal Freight Lines' Director of Safety and Compliance, puts it this way: "An auditor doesn't care that we fixed it. They care that we can prove it." Today she assembles that proof from paper pads, a spreadsheet of inspection dates and email. A single audit pack takes a week to prepare.

Only 38% of DVIRs at Classic customers that use the compliance module are submitted digitally. The rest are paper. Paper DVIRs are lost, illegible and impossible to link to a repair. Goal G-06 sets the bar: zero DOT audit findings attributable to missing platform records, and 100% traceability from DVIR defect to repair certification. Success metric SM-07 targets digital DVIR submission of at least 95%.

Fleets operating in Canada are subject to different rules, including trip inspections under the National Safety Code Schedule 1. Phase 3 addresses these (FR-CMP-025).

### 3.4 Shop Floor Friction

The technician is the person who generates the maintenance record, and the technician has the worst tools. Classic's web application does not work on a phone. Garage bays commonly have no Wi-Fi and weak cellular coverage, so a mobile tool that needs a connection loses notes at exactly the moment they are being taken. Technicians re-type the same VMRS codes on every job. They wear gloves and carry a phone in a pocket they cannot reach while under a truck.

Keisha Barnwell, Lead Diesel Technician at the City of Harlow Bay, states the consequence: "If I have to take my gloves off and find a computer, the time doesn't get logged." Unlogged time means unknown labor cost, wrong cost per mile, and PMs closed late or not at all because the paperwork lagged. The Platform must therefore treat the mobile app as a primary client, not a companion. It must work offline for 72 hours, keep up to 2,000 work orders and 20,000 parts records on the device, resolve conflicts by clear rules, and present large, high-contrast targets (FR-MOB-007, FR-MOB-008, FR-MOB-015). Success metric SM-06 sets the goal: at least 80% of labor hours logged in the app within 90 days of go-live, against 22% on Classic.

### 3.5 Cost Visibility for Fleet Leaders

Fleet leaders are asked to defend replacement cycles, maintenance budgets and vendor contracts, and they lack a trusted number. Margaret Chen-Holloway, VP Fleet Operations at Pinecrest Electric Cooperative, owns a $41M annual fleet budget covering capital and operating costs. Maintenance costs sit in one system, fuel in a card portal and invoices in the general ledger. The three do not reconcile. Cost per mile by vehicle class, a basic measure, takes manual effort and cannot be drilled into.

She asks for "one number I can defend in front of the board." The Platform meets this by computing cost per mile and cost per engine hour from the same work order, parts, outside-repair and fuel records that run the shop (FR-ANL-002, FR-ANL-003, FR-ANL-017), by showing freshness on every metric (FR-ANL-023), and by drilling from a figure to its source records (FR-ANL-021). Finance exports (FR-INT-002 to FR-INT-005) make the maintenance ledger reconcile with the general ledger instead of running in parallel.

### 3.6 Why Tidewater Classic Cannot Solve This

Classic was a sound product for 2020. It is not a base for what customers need next, for reasons of architecture, economics and product design.

| Limitation | Effect on customers and on Tidewater |
| --- | --- |
| Single-tenant architecture: one Windows VM and one SQL Server database per customer in a leased facility in Ashburn, Virginia | Provisioning takes days of manual work. Time to go-live averages 64 days. Hosting costs $2.85 per powered vehicle per month, against a $1.10 target for the Platform |
| .NET Framework 4.8 and desktop-first interface | No usable phone experience. Only 22% of labor hours are logged in the app. Hiring engineers for the stack is hard |
| No telematics ingest | Faults and meters are entered by hand. Fault-to-repair cannot be measured |
| No public API | Customers such as the City of Harlow Bay build brittle file exports. Sanjay Iyer cannot automate provisioning or cost export |
| Manual user provisioning | Accounts are created by hand and no SCIM or SSO exists. Deprovisioning is a manual task |
| Single-location inventory and basic purchasing | Cannot answer "which building has the part" |
| Availability of 99.2% | Below the 99.9% platform-wide target. Patching requires customer-by-customer downtime windows |
| Support load | 2.9 support tickets per 100 vehicles per month, against a target of 1.5 or lower |

Customer outcomes confirm the gap. Gross logo churn is 11% a year, net revenue retention is 104% and NPS is 31. The company's choice is to replace Classic rather than extend it. Classic customers receive a migration path (section 13.5), a freeze on new Classic sales on 2027-07-12, and a sunset on 2028-06-30.

### 3.7 Market Segments and Sizing

The Platform targets three segments of commercial fleet that share a need for connected maintenance and compliance records.

| Segment | Typical buyer | Design partner | Characteristics |
| --- | --- | --- | --- |
| Mid-size trucking | Fleet maintenance manager, director of safety | Cardinal Freight Lines (Columbus, Ohio): 640 tractors, 1,100 trailers, 4 shops | DOT-regulated; high telematics use; large non-powered base (1.7 per powered vehicle for trucking tenants); heavy outside-repair spend |
| Municipal | Public works director, fleet manager, city IT | City of Harlow Bay Public Works (Michigan): 380 vehicles plus 95 pieces of heavy equipment, 2 shops | Mixed vehicle classes; budget cycles; SSO and ERP integration needs; seasonal equipment |
| Utility | VP fleet operations, parts coordinator | Pinecrest Electric Cooperative (Georgia): 910 vehicles including 260 bucket and digger-derrick trucks, 6 service centers | Specialized equipment; multi-location inventory; high cost of downtime; board reporting |

Two further design partners round out the mix. Mesa Verde Distribution (Tucson, Arizona) is a private food-distribution fleet with 210 straight trucks and one shop, with heavy use of outside shops. Lakeshore Waste Services (Kenosha, Wisconsin) is a refuse and recycling fleet with 155 refuse trucks and one shop. Neither Lakeshore nor Pinecrest is a Classic customer. Cardinal, Harlow Bay and Mesa Verde are.

The planned tenant mix by size band in 2028 follows.

| Band | Powered vehicles | Share of tenants | Share of vehicles | Typical average |
| --- | --- | --- | --- | --- |
| S | 50–149 | 46% | 10% | 100 vehicles |
| M | 150–499 | 33% | 21% | 300 vehicles |
| L | 500–1,999 | 16% | 35% | 1,000 vehicles |
| XL | 2,000–5,000 | 5% | 34% | 3,200 vehicles |

The median tenant has 210 powered vehicles. Non-powered assets average 0.55 per powered vehicle across all tenants. At 600 tenants and 280,000 powered vehicles, the Platform holds about 150,000 non-powered assets. Per-tenant hard limits are 12,000 assets, 60 locations and 2,500 user accounts, drivers included (NFR-SCAL-005). The XL band is thin by count but accounts for 34% of vehicles, so the Platform is sized and priced for it even though it is only 5% of tenants.

### 3.8 Competitive Landscape

Three competitors, described here as the planning team understands them, shape buying decisions in this market. Their positions are summarized from customer interviews and public materials and are reviewed each quarter.

| Competitor | Type | Strengths | Weaknesses Tidewater exploits |
| --- | --- | --- | --- |
| Wrenchline | Cloud CMMS for fleets | Polished work order and PM experience; large installed base in small fleets; low entry price | Telematics through file imports only; no offline mobile; thin compliance module; weak above 500 vehicles |
| FleetLedger Pro | Fleet cost and telematics suite | Strong telematics portal and fuel integration; good executive dashboards | Faults stay in the portal and do not become work orders; shop-floor tools are limited; no marketplace; per-device pricing that rises with connected fleets |
| Ironclad CMMS | Enterprise maintenance system with fleet module | Deep inventory and purchasing; configurable workflows; strong in utilities | Long implementations (often over 120 days); heavy interface that technicians avoid on phones; fleet and DOT workflows are add-ons |

Tidewater differentiates on four points taken together, since each competitor matches one or two. It ingests telematics and acts on it (Wrenchline and Ironclad do not). It gives technicians an offline-capable mobile app (FleetLedger Pro and Ironclad do not). It holds DOT records with a provable defect-to-certification chain (Wrenchline is thin there). It reaches go-live in 30 days for S and M tenants, against more than 120 days for Ironclad CMMS. Pricing positions Professional at $27 per vehicle per month with telematics included, below the all-in price of a CMMS plus a telematics portal subscription.

The marketplace has no direct competitor among these three, which treat outside repairs as a data-entry task. It is also the feature most dependent on network effects (RISK-07), so it is not the basis of the initial sale.

## 4. Goals and Success Metrics

### 4.1 Business Goals

Seven goals define the commercial purpose of the Platform. Every requirement traces to at least one goal (Appendix A).

| ID | Goal | Target date | Principal capability areas |
| --- | --- | --- | --- |
| G-01 | Replace Classic: migrate at least 85% of Classic customers (180 of 212) | 2028-06-30 | MIG, PM, AST, TEN |
| G-02 | Grow to 600 tenants and $56M ARR | 2028-12-31 | TEN, BIL, MKT, INT, IAM |
| G-03 | Raise customer PM on-time compliance from a 71% baseline to at least 92% | Within 6 months of tenant go-live | PM, MOB, NTF, ANL, AST |
| G-04 | Cut unplanned downtime (vehicle-days out of service for unscheduled repair) by 20% | Within 12 months of go-live | WO, FLT, INV, TEL, MKT |
| G-05 | Turn telematics into action: at least 60% of critical faults lead to a work order or a recorded dismissal within 4 business hours | From GA | TEL, FLT, NTF, WO |
| G-06 | Zero DOT audit findings attributable to missing platform records; 100% traceability from DVIR defect to repair certification | From P1 | CMP, MOB, IAM, WO |
| G-07 | Hosting cost at or below $1.10 per powered vehicle per month at full scale; gross margin at least 78% | At full scale | TEL, INV, PUR, ANL, BIL |

**G-01 Replace Classic.** Migration of the installed base is the most certain source of early revenue and the largest source of delivery risk. Eighty-five percent is the line at which Classic can be shut down without a long tail of exceptions. The remaining 15%, 32 customers, are assumed to churn or to be handled by a managed exit. Phase 1 must prove the process with at least 25 Classic migrations among its 40 tenants.

**G-02 Grow to 600 tenants and $56M ARR.** Growth comes from Classic migrations, new sales from 2027-07-12 and Canadian expansion. The blended realized price of about $16.70 per powered vehicle per month reflects volume discounts and the Essentials share of the mix. The target is 260 tenants and 120,000 vehicles by 2027-12-31.

**G-03 PM on-time compliance.** PM compliance, the share of PMs completed on time out of those that came due, is the clearest leading indicator of reliability. A PM is on time when completed no later than its due point plus tolerance (default 5% of the meter interval or three calendar days). The baseline of 71% is the Classic customer median; the target is 92% or better within six months of go-live.

**G-04 Unplanned downtime.** Downtime is the cost the customer feels most. The target is a 20% reduction in vehicle-days out of service for unscheduled repair within 12 months of go-live, achieved through earlier fault detection, parts availability and shorter repair cycles.

**G-05 Telematics into action.** The target measures the loop, not the data. A critical fault counts as handled when it has become a work order or has been dismissed with a recorded reason. The 4-business-hour window is measured by SM-05.

**G-06 Compliance proof.** The goal has two parts. No audit finding may trace to a record the Platform should have held. Every DVIR defect must be traceable through repair to certification. Both parts depend on the immutable record history (FR-CMP-017) and on out-of-service defects blocking dispatch status (FR-CMP-005).

**G-07 Hosting cost and margin.** The Platform must cost less than half of what Classic costs to host. The target depends on multi-tenancy in cells, tiered telematics storage and efficient analytics.

### 4.2 Customer Outcome Goals

The business goals are met only if customers experience specific improvements. These outcome goals are stated from the customer's side and link to the personas in section 6.

| Outcome | For whom | Measured by |
| --- | --- | --- |
| "I know which truck is down, why and who is fixing it" | P-01 Ray Delgado | SM-05; tractor availability above 94% at Cardinal Freight Lines |
| "My time and parts are logged where I stand" | P-02 Keisha Barnwell | SM-06; mobile labor capture of 80% or more at 90 days |
| "I can see the part in whichever building it's in" | P-03 Walter Pruitt | Stock visibility across locations (FR-INV-016); parts fill rate (FR-ANL-008) |
| "I can produce the audit pack the same day" | P-04 Anita Sorensen | Audit pack export up to 500 assets and 12 months in 10 minutes or less (NFR-PERF-010); SM-07 |
| "I hear back when a defect I reported is fixed" | P-05 Luis Ortega | Driver acknowledgment of repairs (FR-CMP-008); no-defect DVIR in 3 minutes or less (NFR-USE-002) |
| "I can defend this cost per mile to the board" | P-06 Margaret Chen-Holloway | FR-ANL-002, FR-ANL-003, FR-ANL-023; SM-13 on the company side |
| "Approve in writing, pay in 30 days" | P-07 Derek Fontaine | Quote and invoice flow (FR-MKT-007, FR-MKT-011); vendor payout (FR-MKT-017) |
| "Accounts and cost export run without me" | P-08 Sanjay Iyer | SCIM (FR-IAM-005); nightly ERP export success (FR-INT-006) |

### 4.3 Success Metrics

Fifteen success metrics measure progress against the goals. Each has a baseline, a target and a source of record. Dashboards for these metrics are built into the Platform's internal reporting by the Insights squad and reviewed at the monthly product review chaired by Priya Ramanathan.

| ID | Metric | Baseline | Target | Measured by | Goal |
| --- | --- | --- | --- | --- | --- |
| SM-01 | Classic customers migrated | 0 | 180 by 2028-06-30 | migration-service records | G-01 |
| SM-02 | Active tenants | 0 | 260 by 2027-12-31; 600 by 2028-12-31 | tenant-service | G-02 |
| SM-03 | Powered vehicles under management | 0 | 120,000 by 2027-12-31; 280,000 by 2028-12-31 | billing-service usage | G-02 |
| SM-04 | PM on-time compliance, tenant median | 71% | ≥ 92% at go-live + 6 months | analytics-service | G-03 |
| SM-05 | Critical fault to work order or dismissal, P75 | none | ≤ 4 business hours | fault-service | G-05 |
| SM-06 | Labor hours logged in mobile app | 22% (Classic) | ≥ 80% at go-live + 90 days | workorder-service | G-03, G-04 |
| SM-07 | DVIRs submitted digitally (tenants using CMP) | 38% | ≥ 95% | compliance-service | G-06 |
| SM-08 | Net revenue retention | 104% (Classic) | ≥ 112% | finance | G-02 |
| SM-09 | Gross logo churn, annual | 11% (Classic) | ≤ 8% | finance | G-01, G-02 |
| SM-10 | Time to tenant go-live | 64 days (Classic) | ≤ 30 days (S/M); ≤ 75 days (L/XL) | tenant-service milestones | G-01, G-02 |
| SM-11 | NPS | 31 | ≥ 40 overall; ≥ 30 technicians | quarterly survey | G-02 |
| SM-12 | Platform availability, monthly | 99.2% (Classic) | ≥ 99.9% platform-wide | status page SLO reports | G-02 |
| SM-13 | Hosting cost per powered vehicle per month | $2.85 (Classic) | ≤ $1.10 | AWS cost and usage report | G-07 |
| SM-14 | Marketplace | none | 1,200 active vendors and $30M annualized GMV by 2028-12-31 | marketplace-service | G-02 |
| SM-15 | Support tickets per 100 vehicles per month | 2.9 | ≤ 1.5 | support desk | G-07, G-02 |

Several definitions need to be exact.

**SM-04** is the median across tenants of each tenant's PM compliance for the period, where PM compliance is PMs completed on time divided by PMs that came due. It excludes PMs skipped with an approved reason (FR-PM-010) from the numerator and denominator.

**SM-05** is the 75th percentile of elapsed business time from the opening of a critical fault event to its first resulting work order or its dismissal. A tenant's business hours are the hours configured on its locations. FR-FLT-013 measures this value.

**SM-06** divides labor hours with source `mobile` by all labor hours on closed work orders in the period.

**SM-10** counts calendar days from tenant creation to the first week in which 80% of the tenant's powered assets have a work order or a meter reading recorded. The onboarding checklist (FR-TEN-003) reports the milestones.

**SM-14** counts a vendor as active when it has quoted or been awarded at least one service request in the trailing 90 days.

### 4.4 Guardrail Metrics

Guardrail metrics detect harm that the success metrics would not catch. A release that improves a success metric while breaching a guardrail does not pass its exit review.

| Guardrail | Threshold | Why it exists |
| --- | --- | --- |
| Mobile sync failure rate | Under 0.5% of sync batches | An adoption push (SM-06) is pointless if labor entries are lost |
| Critical fault false-positive rate | Under 10% of auto-created work orders dismissed as unnecessary | Auto-creation (FR-FLT-006) must not flood shops |
| Cross-tenant data exposure incidents | Zero | Tenant isolation is non-negotiable (NFR-TEN-001) |
| Data migration discrepancies at cut-over | Zero unresolved items in the reconciliation report | Customers must trust migrated history (FR-MIG-005) |
| Notification fatigue | Under 15% of users disabling all push notifications within 30 days | Notifications drive PM and fault response (FR-NTF-006) |
| Support tickets per 100 vehicles in first 60 days of a tenant's life | No more than 3.5 | Onboarding quality, separate from steady state SM-15 |
| p95 API read latency | At or under 300 ms | The performance target (NFR-PERF-001) must survive feature growth |
| Telematics ingest lag | p95 at or under 60 s for push vendors | Fault speed (NFR-PERF-006) |

### 4.5 Measurement Plan

Measurement is built into the product rather than added afterward. Each metric has an owner, a source and a review cadence.

| Metric group | Owner | Source | Cadence |
| --- | --- | --- | --- |
| Adoption and growth (SM-01, SM-02, SM-03, SM-10) | Rosalind Mbeki (migration, onboarding); Priya Ramanathan (product) | tenant-service, migration-service, billing-service | Weekly during P1 and P2; monthly after |
| Outcome (SM-04, SM-05, SM-06, SM-07) | Elena Vasquez-Moore; Owen Tradd; Priya Ramanathan (acting for Compliance) | analytics-service, fault-service, workorder-service, compliance-service | Monthly; per-tenant at go-live + 30, 90 and 180 days |
| Financial (SM-08, SM-09, SM-13) | Carl Ostrowski | finance system, AWS cost and usage report | Monthly |
| Quality (SM-11, SM-12, SM-15) | Rosalind Mbeki; Isaac Boateng | quarterly survey, status page SLO reports, support desk | Quarterly (NPS); monthly (availability, tickets) |
| Marketplace (SM-14) | Farah Qureshi | marketplace-service | Monthly from P2 |

Baselines for SM-04, SM-06, SM-07, SM-10 and SM-15 are taken from Classic data for the 212 existing customers. For tenants new to Tidewater, such as Pinecrest Electric Cooperative and Lakeshore Waste Services, a baseline is captured in the first 30 days after go-live from imported history or a short survey, so that the improvement claim in G-03 and G-04 is measured against that tenant's own starting point.

Targets are reviewed at each phase exit (section 17). A metric that is not on track two quarters in is escalated to the executive team with a recovery proposal. The product's own telemetry uses the same pipeline as the customer-facing analytics (FR-ANL-001, FR-ANL-023), so there is one definition of PM compliance, not two.

## 5. Scope

### 5.1 In Scope by Capability Area

The Platform comprises seventeen capability areas. The table gives each area's scope in one line, its requirement range and its owning squad. Release phasing of individual requirements is in section 17.

| Code | Capability area | In-scope summary | Requirements | Squad |
| --- | --- | --- | --- | --- |
| AST | Asset registry | Powered vehicles, non-powered assets and equipment; classes and groups; meters with validation; device bindings; lifecycle and disposal | FR-AST-001 to FR-AST-018 | Platform |
| WO | Work orders | Work order lifecycle, VMRS-coded lines, labor, parts, holds, downtime, cost roll-up, outside repairs, warranty and campaign work | FR-WO-001 to FR-WO-030 | Shop Floor |
| PM | Preventive maintenance | Service programs, schedules by miles, engine hours and days, due calculation, automatic work orders, compliance measure | FR-PM-001 to FR-PM-022 | Shop Floor |
| INV | Parts inventory | Catalog, stock by location and bin, reservations, issues, transfers, counts, costing, reorder, tires and fluids | FR-INV-001 to FR-INV-026 | Parts and Purchasing |
| PUR | Purchasing | Vendors, purchase orders, approvals, receiving, invoices, three-way match, ERP export, punchout | FR-PUR-001 to FR-PUR-020 | Parts and Purchasing |
| MOB | Technician mobile | Offline-capable iOS and Android app for technicians and drivers: assignments, labor, parts, photos, PM checklists, DVIRs, sync | FR-MOB-001 to FR-MOB-024 | Shop Floor |
| TEL | Telematics ingest | Five vendor adapters, normalization, device matching, meter derivation, connection health, retention | FR-TEL-001 to FR-TEL-024 | Signals |
| FLT | Fault management | Fault catalog, deduplication, severity rules, inbox, auto-created work orders, outcomes | FR-FLT-001 to FR-FLT-016 | Signals |
| CMP | Compliance | DVIRs, defects and certification, annual inspections, document vault, audit packs, immutable history | FR-CMP-001 to FR-CMP-028 | Compliance |
| MKT | Marketplace | Vendor registration and verification, service requests, quotes, awards, vendor portal, ratings, payments from P3 | FR-MKT-001 to FR-MKT-022 | Marketplace |
| ANL | Analytics | Standard reports, dashboards, cost per mile and engine hour, report builder, scheduling, exports | FR-ANL-001 to FR-ANL-024 | Insights |
| INT | Integrations | ERP and accounting export, fuel cards, OEM warranty, punchout, public API, webhooks, CSV | FR-INT-001 to FR-INT-022 | Integrations |
| TEN | Tenant administration | Provisioning, onboarding, locations, settings, lifecycle, export, offboarding, cells, support access, audit log | FR-TEN-001 to FR-TEN-016 | Platform |
| IAM | Identity and access | Sign-in, MFA, SSO, SCIM, roles, scopes, sessions, API key permissions, vendor accounts | FR-IAM-001 to FR-IAM-018 | Platform |
| BIL | Billing | Plans, metering, annual and monthly billing, upgrades, trials, dunning, invoices, credits, CAD billing | FR-BIL-001 to FR-BIL-016 | Platform |
| NTF | Notifications | Event catalog, email, push, SMS, in-app, preferences, quiet hours, digests, delivery log, webhooks | FR-NTF-001 to FR-NTF-014 | Platform |
| MIG | Classic migration | Assessment, extraction, mapping, validation, reconciliation, trial runs, cut-over, rollback, history import | FR-MIG-001 to FR-MIG-010 | Integrations |

Across the areas, the register counts 350 functional requirements: 18 asset, 30 work order, 22 PM, 26 inventory, 20 purchasing, 24 mobile, 24 telematics, 16 fault, 28 compliance, 22 marketplace, 24 analytics, 22 integration, 16 tenant, 18 identity, 16 billing, 14 notification and 10 migration. Non-functional requirements (section 14), data requirements (section 15) and integration interface requirements (section 16) apply across all areas.

User roles in scope are the twelve built-in roles: Tenant Owner, Tenant Admin, Fleet Manager, Shop Supervisor, Technician, Parts Clerk, Purchasing Approver, Compliance Officer, Driver, Finance Viewer, Read-Only Auditor and Vendor User. Custom roles are composed from the same permissions. Role assignments are scoped to the whole tenant, one or more locations, or one or more asset groups (FR-IAM-006 to FR-IAM-008).

### 5.2 Scope by Release Phase

This section summarizes what each phase adds. Section 17 lists requirement IDs per phase and the exit criteria.

**Phase 0, Private Alpha (2027-01-11; code complete 2026-12-14).** The goal of Phase 0 is to prove the core loop with five design partners: Cardinal Freight Lines, City of Harlow Bay Public Works, Pinecrest Electric Cooperative, Mesa Verde Distribution and Lakeshore Waste Services. Scope: asset registry; work orders; PM scheduling; single-location inventory; the mobile app with 72-hour offline operation; DVIRs and defect routing; Keelson and Brightwater telematics; basic fault management with auto-created work orders for critical faults; standard reports; tenant administration with sales-led provisioning; built-in roles; email and in-app notifications. Gannet telematics is not in Phase 0; version 1.4 of this document moved it to Phase 1.

**Phase 1, Limited Availability (2027-04-05; code complete 2027-03-08).** The goal is to onboard 40 tenants, at least 25 of them Classic migrations, and to pass SOC 2 Type I (due 2027-03-31). Scope: purchasing with approvals; multi-location inventory with transfers and counts; Gannet telematics; annual inspections, document vault and audit packs; Classic migration tooling (FR-MIG-001 to FR-MIG-010); SSO through SAML and OIDC; Stripe billing; push and SMS notifications; self-serve trial signup; Ledgerline ERP and Bookwright Online export; read-only auditor access.

**Phase 2, General Availability for the US (2027-07-12; code complete 2027-06-14).** The goal is open sale. Scope: marketplace with vendor registration, service requests, quotes and outside-repair work orders, with no payments; custom roles; SCIM provisioning; the public REST API and webhooks; the analytics report builder and scheduled reports; Quarry Financials export; FuelPath and Meridian Fleet Card import; OEM warranty lookup; sandbox tenants for Enterprise; the 99.95% Enterprise SLA and SLA credits. New Classic sales stop on this date.

**Phase 3, Expansion (2027-11-01; code complete 2027-10-04).** The goal is Canada and a payments-enabled marketplace. Scope: the Canada region (ca-central-1) and French-Canadian localization; Canadian dollar billing (C$19, C$37 and C$55 per vehicle per month); Canadian Schedule 1 trip inspections; marketplace payments through Stripe Connect, with vendor payouts and the 2.5% fee capped at $250 per invoice; Ridgeback and Northline telematics; automated OEM warranty claims; Axlewright parts punchout; FIFO costing for Enterprise tenants; dedicated cells (add-on, $6,000 per month, minimum 2,000 vehicles).

| Capability | P0 | P1 | P2 | P3 |
| --- | --- | --- | --- | --- |
| Telematics vendors | Keelson, Brightwater | Gannet | — | Ridgeback, Northline |
| Inventory | Single location | Multi-location, transfers, counts | Kits, obsolete stock | FIFO costing, parts warranty |
| Purchasing | — | Approvals, receiving, invoices | Three-way match | Budgets, punchout |
| Compliance | DVIR, defect flow, record history | Annual inspections, audit packs | Roadside results | Canadian Schedule 1 |
| Identity | Password, MFA, built-in roles | SAML and OIDC SSO | SCIM, custom roles | — |
| Integrations | CSV | Ledgerline, Bookwright | Quarry, FuelPath, Meridian, API, webhooks | Warranty claims, Axlewright |
| Marketplace | — | — | Quotes, no payments | Payments, payouts |
| Regions and languages | US; English, Spanish | US | US | US and Canada; adds French (Canada) |

### 5.3 Plans and Packaging

The Platform is sold in three plans. List prices are per billable vehicle per month on annual contracts. Month-to-month contracts cost 15% more. Non-powered assets bill at 40% of the plan's vehicle rate. Volume discounts are 10% above 1,000 vehicles, 20% above 2,500 and up to 30% for XL tenants by negotiation. Canadian prices from Phase 3 are C$19, C$37 and C$55.

| | Essentials | Professional | Enterprise |
| --- | --- | --- | --- |
| Price (USD) | **$14** | **$27** | **$41** |
| Minimum | 50 vehicles | 50 vehicles | 500 vehicles |
| Office seats included (technicians and drivers always unlimited) | 5 | 25 | Unlimited |
| Extra office seat | $29 per month | $29 per month | — |
| Locations | 1 | 10 | 60 |
| Telematics | Add-on $6 per vehicle per month; 1 vendor connection | Included; up to 3 vendor connections | Included; unlimited connections |
| Purchasing approvals and three-way match | — | Yes | Yes |
| Marketplace | Browse only | Yes | Yes |
| Custom roles | — | Up to 10 | Unlimited |
| SSO (SAML, OIDC) | — | Yes | Yes |
| SCIM provisioning | — | — | Yes |
| Public API | Read-only, 120 requests per minute | Read/write, 600 per minute | Read/write, 1,200 per minute |
| Webhooks | — | 10 endpoints | 50 endpoints |
| ERP and fuel card integrations | CSV export only | 1 ERP plus 1 fuel card | Unlimited |
| OEM warranty automation | — | Lookup only | Lookup plus automated claims (P3) |
| Reports | Standard reports only | Report builder and scheduled reports | Same, plus data export to customer S3 |
| Attachment storage | 25 GB | 250 GB | 2 TB |
| Sandbox tenant | — | — | 1 included |
| Audit log retention visible in UI | 90 days | 1 year | 7 years plus export |
| Availability SLA | 99.5% | 99.9% | 99.95% |
| SLA service credit (first tier) | 10% | 10% | 10% |
| Support | Business hours; P1 response 4 business hours | 12×5; P1 response 1 hour | 24×7; P1 response 30 minutes; named CSM |
| Dedicated cell (P3) | — | — | Add-on $6,000 per month; minimum 2,000 vehicles |

Other commercial terms apply across plans. A 30-day free trial of Essentials or Professional is available for up to 100 vehicles with no card required. Billing is through Stripe Billing: annual invoices in advance with a monthly true-up for billable-vehicle growth; card or ACH for Essentials and Professional; invoice on NET 30 for Enterprise. The grace period for a failed payment is 14 days, after which the tenant becomes read-only, and suspension follows after 45 days (FR-BIL-010). SMS is included at 1,000 messages a month for Essentials, 5,000 for Professional and 25,000 for Enterprise, with overage at $0.02 per message. Section 13.3 defines the billing requirements, and section 22.4 restates the price table for launch.

### 5.4 Out of Scope

The following are out of scope for all phases of this document. The Platform integrates with systems that do these jobs where the integration is useful and does not replicate them.

| Item | Why it is out | What a tenant does instead |
| --- | --- | --- |
| Driver hours-of-service logging | ELD logs stay with the device vendors, which hold the certification and the driver duty-status data | Use the ELD vendor. Tidewater ingests vehicle data from Brightwater, Keelson and others but not driver logs |
| Fuel tax (IFTA) reporting | A tax-filing product with jurisdictional rules unrelated to maintenance | Use a fuel tax service. Fuel card import is in scope only to compute cost and derive meters (FR-INT-007 to FR-INT-010) |
| Dispatch and routing | A different buyer and a different data model; see RISK-23 | Use the existing dispatch system |
| Driver qualification files | HR-style records for drivers (medical cards, licenses, road tests) | Use a driver management system. The Platform stores only the driver account needed for DVIRs |
| Payroll | Wage, tax and time-clock processing | Export labor hours (FR-INT-019) |
| Tire retreading programs | A supplier-managed process | Track tires by position and tread depth (FR-INV-019) only |
| EV charging management | Charging operations and energy billing | Use the charger network's tools. Electric vehicles are tracked as assets with meters |
| Consumer vehicles | Different needs and no commercial compliance | Not supported |
| Fleets under 50 vehicles | The 50-vehicle minimum on every plan | Not supported at launch |
| Regions outside the US and Canada | Regulatory and language scope | Not supported |

### 5.5 Non-Goals

Non-goals are things that could look attractive, but the team has decided not to pursue within this document's horizon.

1. **Replacing the telematics device.** Tidewater does not sell or manufacture hardware. It consumes data from the supported vendors.
2. **Predictive maintenance models.** The Platform captures the data that makes prediction possible (FR-FLT-012, FR-TEL-018), but model-based predictions are not committed.
3. **Becoming a general ledger or accounts payable system.** The Platform records purchase orders, receipts and vendor invoices for matching and exports to ERPs. It does not pay vendors outside the marketplace payments of Phase 3 and does not keep the books.
4. **Custom workflow engines for tenants.** Tenants configure approval thresholds, fault rules and PM schedules, but not arbitrary workflows. This keeps support costs bounded and the data consistent.
5. **On-premises deployment.** The Platform is multi-tenant SaaS. A dedicated cell (Phase 3) offers isolated capacity inside the same cloud, not a customer-hosted installation.
6. **Feature parity with every Classic report.** Migration includes data (FR-MIG-009) and a standard report library (FR-ANL-001), but not every bespoke report built for individual Classic customers.
7. **Operating a vendor-of-record marketplace.** Tidewater verifies insurance and tax forms (FR-MKT-002) and enforces insurance expiry (FR-MKT-019) but does not warrant vendors' work.

### 5.6 Future Considerations

The following are candidates for later versions. They influence design choices now, so that they remain possible, but carry no requirement IDs.

- Predictive maintenance and remaining-useful-life estimates built on fault-to-repair outcomes.
- Anonymized benchmarks against peer fleets, once cohorts of at least 10 tenants are available (FR-ANL-018, NFR-PRIV-004).
- Additional OEM warranty connectors beyond Northline Trucks and Corvane Engines.
- Additional regions after Canada, subject to data residency choices (FR-TEN-014).
- Tire and component lifecycle programs, including retread tracking.
- A driver-facing scorecard that combines DVIR timeliness and defect quality.
- Mobile support for wearables and in-bay tablets mounted at work stations.
- A partner program for third-party integrations built on the public API.

## 6. Personas

### 6.1 Persona Summary

Eight personas represent the people who use the Platform or buy it. They are drawn from the five design partners and from interviews with their staff and vendors. Journeys in section 7 refer to them by ID and name. A persona is a composite for design purposes and does not stand for a specific individual.

| ID | Name | Role | Organization | Primary capability areas | Primary journeys |
| --- | --- | --- | --- | --- | --- |
| P-01 | Ray Delgado | Fleet Maintenance Manager | Cardinal Freight Lines | FLT, WO, PM, ANL, MKT | UJ-01, UJ-08, UJ-10, UJ-14, UJ-15, UJ-16 |
| P-02 | Keisha Barnwell | Lead Diesel Technician | City of Harlow Bay Public Works | MOB, WO, PM, INV | UJ-01, UJ-02, UJ-04 |
| P-03 | Walter Pruitt | Parts and Inventory Coordinator | Pinecrest Electric Cooperative | INV, PUR | UJ-06, UJ-07 |
| P-04 | Anita Sorensen | Director of Safety and Compliance | Cardinal Freight Lines | CMP | UJ-04, UJ-05 |
| P-05 | Luis Ortega | CDL Driver | Mesa Verde Distribution | MOB (driver mode), CMP | UJ-03, UJ-04 |
| P-06 | Margaret Chen-Holloway | VP Fleet Operations | Pinecrest Electric Cooperative | ANL | UJ-09 |
| P-07 | Derek Fontaine | Owner, outside shop | Fontaine Diesel and Tire | MKT | UJ-10, UJ-11 |
| P-08 | Sanjay Iyer | Fleet Systems Administrator | City of Harlow Bay | IAM, INT, TEN, MIG | UJ-12, UJ-13, UJ-14 |

### 6.2 P-01 Ray Delgado, Fleet Maintenance Manager

**Profile.** Ray is 52 and has spent 24 years in fleet maintenance, starting as a diesel technician. At Cardinal Freight Lines in Columbus, Ohio, he runs four shops and 38 technicians for 640 tractors and 1,100 trailers. He works at a desk and on the shop floor, with a laptop and an iPhone.

**A day in the life.** Ray arrives at 6:30 and opens the PM due list, a spreadsheet he rebuilt on Monday from odometer exports. He walks the main shop with a clipboard, assigns the day's jobs, and checks the telematics portal for faults. He finds a coolant-temperature warning on a tractor that left the yard the day before, an alert that is eight hours old. By mid-morning he is on the phone with an outside shop about a quote for a transmission, approved verbally. In the afternoon he fields a call from the safety director about a DVIR defect and asks a technician whether the repair has been done. Once a month his analyst spends two days producing cost per mile. Ray ends the day unsure which units are draining money.

**Goals.** Keep tractor availability above 94%. Hold PM compliance above 95%. Cut outside-repair spend, now about $2.1M a year. Know which units cost the most.

**Frustrations.** Fault alerts live in a separate portal and no one turns them into work orders. PM due lists are rebuilt in spreadsheets each Monday. Cost per mile reports take two days a month. In his words: "I have three screens telling me something is wrong and none of them tells me who is fixing it."

**Top tasks and the requirements that serve them.**

| Task | Requirements |
| --- | --- |
| Triage faults and see critical faults become work orders | FR-FLT-004, FR-FLT-006, FR-WO-015 |
| See what is due and plan the week's PM work | FR-PM-004, FR-PM-007, FR-PM-013, FR-PM-014, FR-WO-017 |
| Assign and close work orders | FR-WO-005, FR-WO-011 |
| Send repair work to outside shops and compare quotes | FR-MKT-004, FR-MKT-008, FR-MKT-009, FR-WO-020 |
| Review cost per mile and downtime | FR-ANL-002, FR-ANL-005 |
| Follow a telematics vendor outage | FR-TEL-013, FR-TEL-017 |

**Success measures.** Tractor availability above 94% (G-04, SM-05). PM on-time compliance at or above 92% six months after go-live (G-03, SM-04). Outside-repair spend visible by vendor and by unit (FR-ANL-009). Monthly cost per mile produced in minutes, not days.

### 6.3 P-02 Keisha Barnwell, Lead Diesel Technician

**Profile.** Keisha is 37, ASE Master certified, and has worked 11 years for the City of Harlow Bay, Michigan. She services plow trucks, refuse packers and pickups, using a city-issued rugged Android phone and gloves. The garage bays have no Wi-Fi and weak LTE.

**A day in the life.** She starts at 7:00 in a bay with a plow truck up on stands. Her work order is on a paper printout from yesterday, so she is unsure whether the supervisor has changed it. She works until the oil-filter job ends, wipes her hands, walks to a terminal across the garage to log the time, and finds it in use. She writes the hours on her glove and forgets to enter them until the afternoon. When she photographs a cracked hydraulic hose for warranty, the photo stays on her phone and does not attach to the work order. At day's end she estimates her hours from memory.

**Goals.** See her assigned jobs and the parts already pulled. Log labor and parts without walking to a terminal. Attach photos of failed parts for warranty.

**Frustrations.** The Classic web app does not work on a phone. When the network drops she loses notes. She types the same VMRS codes repeatedly. "If I have to take my gloves off and find a computer, the time doesn't get logged."

**Top tasks and the requirements that serve them.**

| Task | Requirements |
| --- | --- |
| See today's assigned work and open a work order | FR-MOB-002, FR-MOB-003 |
| Start and stop a labor timer | FR-MOB-004, FR-WO-006 |
| Log parts by scan or search | FR-MOB-005, FR-WO-007, FR-INV-005 |
| Capture photos on a work order line | FR-MOB-006, FR-WO-024 |
| Work with no signal, then sync | FR-MOB-007, FR-MOB-008, FR-MOB-009 |
| Complete a PM checklist | FR-MOB-010, FR-PM-016 |
| Certify a repaired DVIR defect | FR-MOB-011, FR-CMP-007 |

**Success measures.** Share of her labor hours logged in the app (SM-06, target 80% or more at 90 days). Zero notes lost during sync. Taps per labor entry. Technician NPS of 30 or higher (SM-11).

### 6.4 P-03 Walter Pruitt, Parts and Inventory Coordinator

**Profile.** Walter is 58 and manages parts for Pinecrest Electric Cooperative's six service centers in Georgia. He oversees about 9,400 active part numbers and $3.2M of on-hand inventory value.

**A day in the life.** Walter spends the morning on the phone with service center supervisors who need a hydraulic fitting for a digger-derrick truck. He knows the part exists. He does not know which of six buildings holds it, so he checks a spreadsheet updated last week and then calls each center. Counts are done on paper once a year. Purchase approvals go over email and some are lost. A bucket truck sits an extra day because a stock-out was not seen until the technician reached for the part.

**Goals.** Never stop a bucket truck repair for a stock-out. Cut obsolete stock. Transfer parts between service centers quickly.

**Frustrations.** Counts done on paper. No view of stock at other centers. Approvals that get lost. "I know we have the part. I just don't know which building it's in."

**Top tasks and the requirements that serve them.**

| Task | Requirements |
| --- | --- |
| See stock across all locations | FR-INV-003, FR-INV-016, FR-MOB-018 |
| Set reorder points and act on suggestions | FR-INV-009, FR-PUR-003 |
| Transfer parts between service centers | FR-INV-010 |
| Run cycle counts and approve variances | FR-INV-011 |
| Raise and route purchase orders | FR-PUR-002, FR-PUR-005, FR-PUR-006 |
| Receive and match vendor invoices | FR-PUR-008, FR-PUR-009, FR-PUR-010 |
| Find obsolete and slow-moving stock | FR-INV-017 |

**Success measures.** Stock-out delays per month. Parts fill rate and inventory turns (FR-ANL-008). Count variance rate. Approval cycle time for purchase orders over $2,500.

### 6.5 P-04 Anita Sorensen, Director of Safety and Compliance

**Profile.** Anita is 45 and responsible for the DOT and FMCSA program at Cardinal Freight Lines: driver files, DVIRs, annual inspections, roadside inspection follow-up and CSA scores.

**A day in the life.** Anita begins by asking dispatch whether any tractor with an open out-of-service defect was assigned this morning. The answer takes three calls. She reviews paper DVIR pads delivered from two terminals and finds one pad with a missing page. In the afternoon she updates the spreadsheet of annual inspection due dates and notices two units that lapse next week. When a state auditor schedules a compliance review, she knows her team will spend a week assembling records.

**Goals.** Pass a DOT compliance review with zero record findings. Prove every DVIR defect was repaired or certified as not needing repair before the next dispatch. Keep annual inspections current for every unit.

**Frustrations.** Paper DVIRs lost in cabs. Annual inspection stickers tracked in a spreadsheet. A week to assemble an audit pack. "An auditor doesn't care that we fixed it. They care that we can prove it."

**Top tasks and the requirements that serve them.**

| Task | Requirements |
| --- | --- |
| Review DVIRs and open defects | FR-CMP-009, FR-CMP-022 |
| Make sure out-of-service defects block dispatch | FR-CMP-005 |
| Track annual inspections and expiries | FR-CMP-011, FR-CMP-012, FR-CMP-014 |
| Keep documents per asset | FR-CMP-015 |
| Generate an audit pack | FR-CMP-016, FR-CMP-018 |
| Give an auditor time-boxed access | FR-CMP-026, FR-IAM-012 |
| See compliance by location | FR-CMP-021 |

**Success measures.** Zero audit findings attributable to missing platform records (G-06). Audit pack ready in under 10 minutes (NFR-PERF-010). Digital DVIR submission of 95% or more (SM-07). No lapsed annual inspections.

### 6.6 P-05 Luis Ortega, CDL Driver

**Profile.** Luis is 34 and drives a 26-foot straight truck on regional delivery routes for Mesa Verde Distribution in Tucson, Arizona. He uses an Android phone and speaks English and Spanish.

**A day in the life.** Luis arrives at 4:45 and walks around the truck before loading. He writes the pre-trip on a paper pad, noting a slow air leak at the rear brake chamber. He never hears whether the leak was fixed, and he sometimes takes the truck without knowing. He fills out the post-trip at the end of a long shift while a dispatcher waits. Another app on his phone asks for another password.

**Goals.** Finish pre-trip and post-trip DVIRs in under three minutes. Know that reported defects were fixed before he takes the truck. Avoid out-of-service violations at roadside.

**Frustrations.** Paper DVIR pads. No feedback on whether a defect was repaired. Another app with another password. "I write it up every day. I never hear back."

**Top tasks and the requirements that serve them.**

| Task | Requirements |
| --- | --- |
| Submit a no-defect DVIR quickly | FR-CMP-010, FR-CMP-002, FR-MOB-016 |
| Report a defect with a photo | FR-CMP-004 |
| Complete a DVIR in Spanish | FR-CMP-023, FR-MOB-020 |
| Complete a DVIR with no signal | FR-CMP-024 |
| Acknowledge a repair | FR-CMP-008 |
| Sign in without an email address | FR-IAM-011 |

**Success measures.** Time to complete a no-defect DVIR at or under 3 minutes (NFR-USE-002). Share of reported defects for which he receives a repair acknowledgment request. Out-of-service violations at roadside.

### 6.7 P-06 Margaret Chen-Holloway, VP Fleet Operations

**Profile.** Margaret is 49, the economic buyer at Pinecrest Electric Cooperative. She reports to the chief operating officer and owns a $41M annual fleet budget, capital plus operating.

**A day in the life.** Margaret spends the week before a board meeting reconciling three spreadsheets: maintenance costs from the CMMS, fuel from card statements and a vehicle list from finance. The three never agree to the dollar. She wants to know which vehicle classes cost the most per mile and which are due for replacement, and she receives answers that differ by who prepared them. Vendor contracts come up for renewal with no performance data.

**Goals.** Cost per mile and cost per engine hour by vehicle class. Replacement-cycle decisions backed by data. Board-ready reporting.

**Frustrations.** Numbers from maintenance, fuel cards and finance never reconcile. No single source of truth. Vendor contracts with no performance data. "Give me one number I can defend in front of the board."

**Top tasks and the requirements that serve them.**

| Task | Requirements |
| --- | --- |
| View cost per mile and per engine hour | FR-ANL-002, FR-ANL-003, FR-ANL-017 |
| See downtime and availability | FR-ANL-005 |
| Build and schedule board reports | FR-ANL-012, FR-ANL-013, FR-ANL-020 |
| Analyze replacement timing | FR-ANL-015 |
| Drill from a number to its records | FR-ANL-021, FR-ANL-023 |
| Track outside-repair spend and vendors | FR-ANL-009, FR-PUR-016 |

**Success measures.** Board report prepared in under an hour. Cost per mile that reconciles with finance. Replacement decisions supported by lifecycle analysis.

### 6.8 P-07 Derek Fontaine, Outside Shop Owner

**Profile.** Derek is 44 and owns Fontaine Diesel and Tire, an independent eight-bay heavy-duty repair shop near Tucson, Arizona. Mesa Verde Distribution is one of his larger accounts. He is an external user: he does not belong to any tenant and uses the vendor portal.

**A day in the life.** Derek's phone rings with a request from a fleet he has not worked for. He quotes by text, by phone and by email, and each fleet wants it on its own form. He starts the work on a verbal approval. Thirty-eight days later the fleet's accounts payable asks for a purchase order number that was never issued. Receivables average 47 days. He has no way to find the fleets near him that need work.

**Goals.** Steady work from nearby fleets. Faster payment than the current 47-day average. Quotes without phone tag.

**Frustrations.** Every fleet has a different PO process. Approvals come by phone and disputes surface months later. No visibility into nearby fleets. "Approve the quote in writing and pay me in 30 days. That's all I want."

**Top tasks and the requirements that serve them.**

| Task | Requirements |
| --- | --- |
| Register and be verified | FR-MKT-001, FR-MKT-002, FR-MKT-003 |
| Receive and quote service requests | FR-MKT-007, FR-MKT-014 |
| Update status on awarded work | FR-MKT-010 |
| Submit an invoice | FR-MKT-011 |
| Use the vendor portal | FR-MKT-013, FR-IAM-015 |
| Get paid through the platform | FR-MKT-016, FR-MKT-017 |

**Success measures.** Days from invoice to payment (target 30 or fewer, from Phase 3). Quote win rate. Disputes per 100 invoices. Share of quotes approved in writing.

### 6.9 P-08 Sanjay Iyer, Fleet Systems Administrator

**Profile.** Sanjay is 31 and sits in the City of Harlow Bay's IT department. He administers fleet, fuel and finance systems and owns the city's identity provider and the interface to the city ERP.

**A day in the life.** Sanjay learns that a mechanic has left the city. He deactivates the mechanic's accounts in the identity provider, the HR system and the finance system, and then remembers the Classic account, created by hand and still active. Overnight the ERP cost export fails because a new cost center was added in finance and not in the fleet system. He fixes the file by hand each morning. Classic has no API, so he cannot script any of it.

**Goals.** SSO for every city employee. Automatic deprovisioning. A nightly cost export into the city ERP with no manual fixes. A clean audit log.

**Frustrations.** Accounts created by hand. ERP export breaks on new cost centers. No API. "If it doesn't do SCIM, I'm the one disabling accounts at midnight."

**Top tasks and the requirements that serve them.**

| Task | Requirements |
| --- | --- |
| Configure SAML or OIDC single sign-on | FR-IAM-003, FR-IAM-004 |
| Provision and deprovision users by SCIM | FR-IAM-005, FR-IAM-010 |
| Assign scoped roles | FR-IAM-007, FR-IAM-008 |
| Map GL accounts and cost centers | FR-INT-005 |
| Monitor ERP sync jobs | FR-INT-006, FR-INT-020 |
| Review the audit log | FR-TEN-015 |
| Move the city from Classic | FR-MIG-001 to FR-MIG-010 |

**Success measures.** Zero accounts that remain active after offboarding. ERP export success of 100% of nightly runs without manual correction. Time to review the audit log for a given user.

### 6.10 Secondary Users and Anti-Personas

**Secondary users.** Several roles use the Platform without a dedicated persona. They matter for permissions and design, and they follow the twelve built-in roles.

| Role | Typical use | Related requirements |
| --- | --- | --- |
| Shop Supervisor | Assigns and closes work orders, certifies defects, reopens work orders within 30 days | FR-WO-005, FR-WO-011, FR-WO-012 |
| Fleet Manager | Maintenance, PM and analytics; approves purchase orders over $10,000 with Finance Viewer sign-off | FR-PUR-005 |
| Parts Clerk | Receiving, transfers, counts | FR-INV-010, FR-INV-011, FR-PUR-008 |
| Purchasing Approver | Approves purchase orders from $2,500 to $10,000 | FR-PUR-005, FR-PUR-006 |
| Finance Viewer | Cost reports and invoices; co-signs purchase orders over $10,000 | FR-ANL-002, FR-INT-002 |
| Read-Only Auditor | Time-boxed read access to compliance records and audit log | FR-CMP-026, FR-IAM-012 |
| Tenant Owner and Tenant Admin | Settings, users, roles, integrations; billing for the Owner | FR-TEN-005, FR-IAM-009 |
| Vendor User | Staff of a marketplace vendor, seeing only requests, quotes and invoices addressed to their vendor | FR-IAM-015, FR-MKT-013 |

Beyond the tenant, Tidewater's own staff are secondary users: customer success managers who run migrations and onboarding, support engineers who access a tenant with the customer's consent (FR-TEN-013), and finance staff who review billing.

**Anti-personas.** The Platform is not designed for the following people. When their needs conflict with the primary personas, the primary personas win.

| Anti-persona | Description | Why the Platform does not serve them |
| --- | --- | --- |
| The owner-operator | One to five trucks, does maintenance on weekends, wants a notebook app | Under the 50-vehicle minimum; configuration and price exceed their need |
| The dispatcher | Plans loads and routes, wants a map of every truck by delivery window | Dispatch and routing are out of scope (section 5.4). The live map (FR-TEL-011) serves maintenance, not dispatch |
| The driver-qualification clerk | Maintains CDL, medical card and road test records | Driver qualification files are out of scope |
| The tax and payroll analyst | Prepares IFTA filings and time-clock payroll | IFTA and payroll are out of scope; only exports are provided (FR-INT-019) |
| The single-site facilities manager | Maintains buildings and plant equipment, not vehicles | Tidewater is not a general enterprise asset management system |


## 7. User Journeys

This section follows the people described in section 6, Personas, through sixteen end-to-end journeys. Each journey ties a persona's goal to the functional and non-functional requirements that must work together for the goal to be met. The journeys are the bridge between the problem statement (section 3) and the requirements in sections 9 through 14: a requirement that appears in no journey is a candidate for cutting, and a journey step that names no requirement is a gap in the register.

### 7.1 How Journeys Are Written

Every journey is written from the point of view of one named persona at one of the five Phase 0 design partners (Cardinal Freight Lines, City of Harlow Bay Public Works, Pinecrest Electric Cooperative, Mesa Verde Distribution, Lakeshore Waste Services) or at a marketplace vendor. The tenant, the people and the figures are realistic composites drawn from the design-partner interviews; they are not commitments about any one customer's configuration.

Where a journey crosses several personas (for example UJ-04, which involves a technician, a driver and a compliance director), each persona keeps the title and home tenant given in section 6, and the journey describes the pattern as it would run inside a single tenant. The product behavior is the same in every tenant; only the names change.

Each journey uses the same seven sub-headings:

| Sub-heading | Content |
| --- | --- |
| Context | Who the persona is in this journey, the tenant and its setup, and the state of the world before the journey starts |
| Trigger | The event that starts the journey |
| Steps | Numbered steps. Each step names the functional requirements (FR IDs) it exercises, so a reader can trace a screen or behavior to its requirement |
| Emotional Arc | How the persona feels at the start, the low point and the end. The arc is a design input: the low point marks where the product must not add friction |
| Success Signals | The success metrics (SM IDs, defined in section 4.3) that move when the journey works, with the target values |
| Edge Cases | Variations and failure modes that the requirements must handle, with the behavior expected |
| Requirements Exercised | The consolidated list of FR and NFR IDs for the journey, which feeds the traceability matrix in Appendix A |

Conventions used in the steps:

- A step written "The system ..." is platform behavior; a step written with a persona's name is a human action.
- Time figures quoted in steps are the NFR targets (for example, NFR-PERF-007 sets 90 seconds at p95 for fault-to-work-order). A journey never invents a tighter figure than the NFR it cites.
- Phase labels (P0 to P3) follow section 17, Release Phasing. A journey's phase is the phase in which every requirement it exercises is available; where a journey spans two phases, the steps that depend on the later phase are marked.
- Journeys describe the target experience in the Platform. They do not describe Tidewater Classic behavior except in UJ-14, which is about leaving Classic.

### 7.2 Journey Index

| Journey | Title | Personas | Phase | Primary capability areas |
| --- | --- | --- | --- | --- |
| UJ-01 | Ray Turns a Critical Fault into a Repair | P-01, P-02 | P0 | TEL, FLT, WO, NTF |
| UJ-02 | Keisha Completes a PM in a Bay with No Signal | P-02 | P0 | MOB, PM, WO |
| UJ-03 | Luis Submits a Pre-Trip DVIR with a Defect | P-05 | P0 | MOB, CMP |
| UJ-04 | A Defect Is Repaired, Certified and Acknowledged | P-02, P-05, P-04 | P0 | CMP, WO, MOB |
| UJ-05 | Anita Prepares for a DOT Compliance Review | P-04 | P1 | CMP |
| UJ-06 | Walter Prevents a Stock-Out Across Service Centers | P-03 | P1 | INV, PUR, MOB |
| UJ-07 | Walter Receives a PO and Matches the Invoice | P-03 | P2 | PUR, INT |
| UJ-08 | Ray Plans Next Week's PM Work | P-01 | P1 | PM, WO |
| UJ-09 | Margaret Builds the Board Cost Report | P-06 | P2 | ANL |
| UJ-10 | Mesa Verde Sends a Job to an Outside Shop | P-01, P-07 | P2 | MKT, WO |
| UJ-11 | Derek Joins the Marketplace and Gets Paid | P-07 | P2 to P3 | MKT |
| UJ-12 | Sanjay Sets Up SSO, SCIM and Roles | P-08 | P1 to P2 | IAM, TEN |
| UJ-13 | Sanjay Connects the ERP Export | P-08 | P1 | INT |
| UJ-14 | Cardinal Freight Migrates from Classic | P-01, P-08 | P1 | MIG, PM |
| UJ-15 | Lakeshore Starts a Trial and Converts | P-01 (Lakeshore's maintenance manager) | P1 | TEN, AST, TEL, BIL |
| UJ-16 | The Platform Recovers from a Telematics Vendor Outage | P-01 | P1 | TEL, FLT |

### 7.3 UJ-01 Ray Turns a Critical Fault into a Repair

#### Context

Ray Delgado (P-01) runs maintenance for Cardinal Freight Lines: 4 shops, 38 technicians, 640 tractors and 1,100 trailers. About 400 of the tractors carry Keelson KT-400 devices and the rest report through Brightwater BWX-9 ELDs. Cardinal's fault severity rules treat engine derate, low oil pressure and aftertreatment SCR inducement as critical, and the tenant has switched on automatic work order creation for critical faults. Today Ray sees faults in a vendor portal that nobody checks until a driver calls. His own words in the design-partner interview were: "I have three screens telling me something is wrong and none of them tells me who is fixing it."

The technician in this journey, a Cardinal lead technician at the Columbus shop, works the way Keisha Barnwell (P-02) works: phone-first, gloves on, assigned jobs only.

#### Trigger

At 06:42 on a weekday a Cardinal tractor, unit `T-1042`, reports J1939 SPN 100 (engine oil pressure) at FMI 1 (data valid but below normal operating range, most severe level) while on the road near Dayton.

#### Steps

1. The Keelson KT-400 on T-1042 publishes the fault message immediately over MQTT to the Tidewater broker (FR-TEL-002). Position and engine snapshots continue on their normal cadence.
2. The ingest pipeline authenticates the device, normalizes the message into a canonical fault signal with the SPN, the FMI, the odometer and the engine hours (FR-TEL-007), and routes it to Cardinal's cell by the device binding for T-1042.
3. The fault service sees the same code repeat twice in 40 seconds because the ECU re-sends it. It folds the repeats into one fault event with an occurrence count of 3 (FR-FLT-002).
4. The fault service resolves severity. The global catalog default for SPN 100 FMI 1 is critical, and Cardinal's tenant rule confirms critical and sets the work order priority to P1 Critical (FR-FLT-003).
5. Because the rule has automatic creation enabled, the system creates a corrective work order against T-1042, links it to the fault event and pre-fills the complaint with the fault description and the engine data at the time of the fault (FR-FLT-006, FR-WO-015). The elapsed time from the fault arriving to the work order existing is no more than 90 seconds at p95 (NFR-PERF-007).
6. The notification service emails and pushes the Columbus Shop Supervisor and Ray, using the roles in the fault rule (FR-FLT-010, FR-NTF-002). The email carries the unit, the code in words, the work order number and a link.
7. Ray opens the fault inbox on his laptop. T-1042 shows as acknowledged-by-system with an open work order; he sees the oil pressure trend and the truck's last position, and he calls the driver to pull over (FR-FLT-004).
8. The Shop Supervisor assigns the work order to the lead technician at the nearest shop. The technician sees the job on her phone (FR-MOB-002) and the fault context in the work order detail.
9. After repair the technician records cause and correction. The fault stops reporting; when the vehicle has gone quiet on that code for the clearing interval, the fault event moves to cleared and links to the completed work order (FR-FLT-008).

#### Emotional Arc

Ray starts calm, expecting a normal morning. The alert produces a spike of concern, but the concern is bounded: the email already says a work order exists and who owns it. The relief comes at step 7, when he sees that the question he normally asks, "who is fixing it?", is already answered. By the end he feels in control instead of behind.

#### Success Signals

- SM-05: critical fault to work order or dismissal, P75 at or under 4 business hours; in this journey it is under 2 minutes.
- G-05 (at least 60% of critical faults lead to a work order or a recorded dismissal within 4 business hours) is the goal behind the journey.
- SM-04: faults that become work orders feed PM and repair history, which supports the PM on-time compliance target of 92% or better.

#### Edge Cases

- The same fault fires on a tractor that already has an open work order. The fault attaches to that work order rather than creating a second one (FR-FLT-007).
- The device sends a fault code for a VIN that has no asset binding. The message lands in the unmatched device queue (FR-TEL-009) and no work order is created until a person matches it.
- Ray dismisses a non-critical fault as a known nuisance code. The dismissal is recorded with a reason and counts toward SM-05 as an action (FR-FLT-005).
- The Shop Supervisor is on leave. The notification goes to every holder of the roles named in the rule, scoped to the Columbus location.

```mermaid
journey
    title UJ-01 Ray turns a critical fault into a repair
    section Fault arrives
      Tractor reports low oil pressure: 2: Ray
      Fault deduplicated and rated critical: 4: System
      Work order created within 90 seconds: 5: System
    section Triage
      Email and push reach Ray and the supervisor: 4: Ray
      Ray reviews the fault inbox and calls the driver: 4: Ray
    section Repair
      Supervisor assigns the technician: 4: Supervisor
      Technician repairs and records the cause: 4: Technician
      Fault clears and links to the work order: 5: System
```

#### Requirements Exercised

FR-TEL-002, FR-TEL-007, FR-TEL-009, FR-FLT-002, FR-FLT-003, FR-FLT-004, FR-FLT-005, FR-FLT-006, FR-FLT-007, FR-FLT-008, FR-FLT-010, FR-WO-015, FR-MOB-002, FR-NTF-002, NFR-PERF-007.

### 7.4 UJ-02 Keisha Completes a PM in a Bay with No Signal

#### Context

Keisha Barnwell (P-02) is the lead diesel technician for the City of Harlow Bay Public Works. She uses a city-issued rugged Android phone, and the main garage bays have no Wi-Fi and weak LTE. Harlow Bay's fleet of 380 vehicles and 95 pieces of heavy equipment includes snow plows whose pre-winter PM is due in the last week of October. Harlow Bay is a Phase 0 design partner and a Classic customer, so the journey is written for P0 behavior, which is the minimum the design partners validate.

She wants three things, in her words: see assigned jobs and parts already pulled, log labor and parts without walking to a terminal, and attach photos of failed parts.

#### Trigger

The PM service generates a work order for plow truck `PW-217`'s 6,000-mile service, and the Shop Supervisor assigns it to Keisha for Monday morning.

#### Steps

1. At the start of the shift, while still on Wi-Fi in the break room, Keisha opens the app. It syncs her assigned work for the day and caches the work orders, parts records and asset history she needs (FR-MOB-002, FR-MOB-008).
2. She walks to bay 3, where the signal drops. The app shows the offline state and a count of pending changes (FR-MOB-009). Nothing else about the app changes.
3. She opens the PM work order for PW-217. The detail screen shows the asset, the checklist, the parts reserved for the job and the last 12 months of history (FR-MOB-003, FR-MOB-017).
4. She taps the timer to start labor on the first line (FR-MOB-004). The entry is stored on the device with the start time (FR-WO-006).
5. She works the PM checklist item by item, marking pass or fail and adding a note and photo on the failed brake chamber boot (FR-MOB-010, FR-PM-016, FR-MOB-006).
6. She scans the barcode on a replacement filter and the app adds it to the line; the quantity and cost come from the cached catalog (FR-MOB-005, FR-WO-007).
7. She stops the timer, signs the completion on screen and marks the work order Completed (FR-MOB-024).
8. At 3:40 in the afternoon she walks out of the bay. The phone reconnects and the app syncs the queued changes in the background (FR-MOB-008). A batch of 500 queued changes would finish within 30 seconds on LTE (NFR-PERF-009).
9. The sync status screen shows zero pending changes. The Shop Supervisor sees the completed work order on the web, and the PM interval for PW-217 resets from the meter reading at completion.

#### Emotional Arc

Keisha begins skeptical: Classic lost her notes when the network dropped. The expected friction point is the walk into the bay. When the app behaves exactly as it did online, her skepticism turns to trust. The one tense moment is the reconnect; the clear pending-change count at step 9 resolves it.

#### Success Signals

- SM-06: labor hours logged in the mobile app, from 22% on Classic to at least 80% by go-live plus 90 days.
- SM-04: PM on-time compliance, from the 71% baseline to at least 92%.
- NFR-MOB-001: the app works offline for up to 72 hours, so a full day in a dead bay is well inside the window.

#### Edge Cases

- A supervisor edits the work order's status on the web while Keisha is offline. On sync, the server-authoritative status rule wins; her labor and parts entries are append-only and are kept (FR-MOB-008).
- Keisha edits the free-text correction while the supervisor edits the same field. The last writer wins at field level, and both versions stay visible in the history.
- Keisha is offline for more than 72 hours, for example after a long weekend with the phone off. On the next open the app requires re-authentication before it syncs.
- A photo is larger than the limit. The app compresses it to 4 MB or less and uploads it in the background; up to 12 photos per line are accepted.

```mermaid
journey
    title UJ-02 Keisha completes a PM in a bay with no signal
    section Start of shift
      Sync assigned work on Wi-Fi: 4: Keisha
    section In the bay, offline
      Open the PM work order: 5: Keisha
      Start the labor timer: 5: Keisha
      Work the checklist and add a photo: 4: Keisha
      Scan the filter and log the part: 4: Keisha
      Sign and complete the work order: 5: Keisha
    section Back in range
      Background sync of queued changes: 4: System
      Supervisor sees the completed PM: 5: Supervisor
```

#### Requirements Exercised

FR-MOB-002, FR-MOB-003, FR-MOB-004, FR-MOB-005, FR-MOB-006, FR-MOB-007, FR-MOB-008, FR-MOB-009, FR-MOB-010, FR-MOB-017, FR-MOB-024, FR-PM-016, FR-WO-006, FR-WO-007, NFR-MOB-001, NFR-PERF-009.

### 7.5 UJ-03 Luis Submits a Pre-Trip DVIR with a Defect

#### Context

Luis Ortega (P-05) drives a 26-foot straight truck on regional delivery routes for Mesa Verde Distribution in Tucson. He speaks English and Spanish, uses an Android phone, and fills out two DVIRs a day. Mesa Verde has 210 straight trucks, one shop and heavy use of outside shops. Today Luis writes paper DVIR pads and never hears whether a defect was fixed. His quote: "I write it up every day. I never hear back."

His tenant has configured a Spanish-language DVIR template with the standard inspection items and has set "brakes", "steering" and "tires" as items that can raise an out-of-service defect. Luis signs in with a driver account that has no email address, issued by his supervisor.

#### Trigger

At 05:10, before dispatch, Luis starts his pre-trip inspection of truck `MV-088` in the yard, where cellular coverage is patchy.

#### Steps

1. Luis opens the app, which starts in Driver DVIR mode because his only role is Driver (FR-MOB-016). He picks MV-088 by scanning the QR code on the door frame.
2. The form opens in Spanish, his saved language, with the tenant's inspection template (FR-CMP-023). Items are large, glove-friendly targets (FR-MOB-015).
3. He goes through the items. A no-defect inspection takes under 3 minutes (NFR-USE-002), and the form offers a one-tap "no defects found" path when every item is satisfactory (FR-CMP-010). Today he has a defect: the left rear tire has a bulge in the sidewall.
4. He marks the tire item defective, selects severity "out of service" because the tenant template flags tires as an item that can be critical, takes two photos and types a short note (FR-CMP-004, FR-MOB-006).
5. He signs with his finger. The system records the signature, the time and the location of the device (FR-CMP-003).
6. The signal is weak, so the DVIR is saved on the device and queued (FR-CMP-024). The app tells him the report is stored and will send when a connection returns.
7. Within a minute the phone gets a bar of LTE and the DVIR is submitted. The server stamps its own time on the record next to the device time.
8. Because the defect is out of service, the system sets MV-088 to out of service and blocks its dispatch status (FR-CMP-005). The Mesa Verde dispatcher sees the unit grayed out; the app shows Luis a message that the truck must not be driven and that a work order was opened for the defect.
9. Luis takes the spare unit `MV-102`, repeats the pre-trip, and leaves at 05:32.

#### Emotional Arc

Luis begins routine and slightly resigned; the old process was a chore with no feedback. Finding the bulge produces a flash of worry about losing time. The low point is the weak signal, and the design answer is that nothing is lost. He finishes feeling that the report counted: the truck is blocked, and he knows a work order exists. The loop closes in UJ-04.

#### Success Signals

- SM-07: DVIRs submitted digitally, from 38% to at least 95% in tenants using compliance.
- NFR-USE-002: a no-defect DVIR takes 3 minutes or less.
- G-06: zero DOT audit findings attributable to missing platform records; this DVIR is the first link in the chain from defect to repair certification.

#### Edge Cases

- Luis completes the DVIR without any connectivity for 6 hours. The submission is accepted when connectivity returns, with the device time preserved as the observed time.
- Two drivers submit DVIRs for the same unit within minutes. Both are stored; the defects are merged for display when they describe the same inspection item.
- Luis marks a minor defect, such as a cracked mirror housing. The truck stays available; the defect appears on the dispatcher's list and in the review dashboard as an open minor defect.
- A driver without a smartphone uses a shared shop tablet in kiosk mode (FR-MOB-023, P1). This is the path for Mesa Verde drivers who do not carry a device.

```mermaid
journey
    title UJ-03 Luis submits a pre-trip DVIR with a defect
    section Inspection
      Scan the truck and open the Spanish form: 5: Luis
      Walk the inspection items: 4: Luis
      Find a tire bulge and mark it out of service: 2: Luis
    section Submit
      Add photos and sign: 4: Luis
      Report queued on weak signal then sent: 3: Luis, System
    section Result
      Truck blocked from dispatch: 4: System, Dispatcher
      Luis takes the spare unit: 4: Luis
```

#### Requirements Exercised

FR-MOB-015, FR-MOB-016, FR-MOB-006, FR-CMP-002, FR-CMP-003, FR-CMP-004, FR-CMP-005, FR-CMP-010, FR-CMP-023, FR-CMP-024, NFR-USE-002.

### 7.6 UJ-04 A Defect Is Repaired, Certified and Acknowledged

#### Context

This journey continues UJ-03 across three people: the technician who repairs the defect (the P-02 role, played by Keisha Barnwell's counterpart at the tenant), the driver who reported it (P-05, Luis Ortega) and the compliance director who must later prove the defect was handled (P-04, Anita Sorensen). It follows the closed-loop principle behind goal G-06: 100% traceability from DVIR defect to repair certification.

The pattern is the same in any tenant. The tenant's rule is that no defect can be certified by the person who reported it, and that a technician can certify only if their role includes certification rights.

#### Trigger

The out-of-service tire defect on MV-088 from UJ-03 reaches the system as an open defect with severity out of service.

#### Steps

1. The system routes the defect to a work order of type inspection defect, linked to the defect, with priority P1 Critical because the unit is down for safety (FR-CMP-006, FR-WO-014). The Shop Supervisor receives a notification.
2. The Shop Supervisor assigns the work order. A mobile technician opens it, sees the defect photos and the driver's note, and replaces the tire; labor and parts are logged on the line.
3. The technician certifies the defect as repaired. The certification records the technician, the time, the work order and the correction text, and requires the technician's role to hold the qualified-technician permission (FR-CMP-007, FR-MOB-011).
4. The defect status moves to repaired. The out-of-service hold is cleared only when every out-of-service defect on the unit is certified; MV-088 returns to active status.
5. Luis opens the app the next morning. His truck's defect list shows the tire defect as repaired, with the certifying technician's name. He taps Acknowledge (FR-CMP-008).
6. The record now holds the full chain: DVIR, defect, work order, certification and driver acknowledgment. Every state change is written to the immutable history, and the records cannot be edited afterward (FR-CMP-017).
7. Weeks later Anita opens the record for MV-088 and sees the whole chain on one screen, with timestamps and signatures. She does not need to ask anyone to assemble it.

#### Emotional Arc

The technician feels the usual workload; the certification step is a short, deliberate act rather than paperwork. Luis moves from uncertainty to acknowledgment: the first time he hears back about a defect he reported. Anita's arc is the most important. She starts with the anxiety of an auditor's question, "can you prove it?", and ends with the answer sitting in one place.

#### Success Signals

- G-06 and the traceability principle: every defect resolves to a certification, which is the core evidence for a DOT review.
- SM-07: digital DVIR adoption rises when drivers see their reports acted on.
- NFR-PERF-007 and SM-05 are not involved; the relevant timing is the interval from defect to certification, which the compliance dashboard in UJ-05 reports.

#### Edge Cases

- The technician finds that no repair is needed, for example a smudged mirror wrongly reported. The certification is "no repair needed" with a reason, and it still requires a qualified role.
- The reporting driver tries to acknowledge before certification. The system rejects it.
- A work order for a defect is canceled. The defect remains open and is flagged on the review dashboard until it is certified another way.
- Luis is on leave. The acknowledgment stays pending without blocking return to service, and the compliance dashboard lists it as an open acknowledgment.

#### Requirements Exercised

FR-CMP-006, FR-WO-014, FR-CMP-007, FR-MOB-011, FR-CMP-008, FR-CMP-017, FR-WO-019, FR-CMP-005.

### 7.7 UJ-05 Anita Prepares for a DOT Compliance Review

#### Context

Anita Sorensen (P-04) is Director of Safety and Compliance at Cardinal Freight Lines, responsible for the DOT/FMCSA program, driver files, DVIRs, annual inspections and CSA scores. Her quote: "An auditor doesn't care that we fixed it. They care that we can prove it." Cardinal has 640 tractors and 1,100 trailers across 4 shops. Under the P1 release Cardinal has moved to the Platform, so DVIRs, defect certifications and annual inspections are all in the system.

#### Trigger

An FMCSA investigator notifies Cardinal that a compliance review will start in 10 business days. The review will sample 40 units across the last 12 months.

#### Steps

1. Anita opens the compliance dashboard by location and sees, for each of the 4 shops, DVIR submission rates, open defects, annual inspections due within 60 days and expired documents (FR-CMP-021, FR-CMP-009).
2. She filters for units with annual inspections due or overdue. The annual inspection tracker lists 9 units due in the next 30 days (FR-CMP-011). She assigns those to the shop supervisors.
3. She checks the missing-DVIR view for operating days with no DVIR on a unit that moved (FR-CMP-022 is a P1 capability, so this step applies when Cardinal enables it). She follows up with dispatch on the gaps.
4. For the 40 sampled units she requests an audit pack for the last 12 months (FR-CMP-016). The pack covers DVIRs, defects and certifications, annual inspection records and maintenance records under 49 CFR 396.3 (FR-CMP-018).
5. The pack generates in the background. An export of up to 500 assets and 12 months completes within 10 minutes (NFR-PERF-010). For 40 units it is faster.
6. Anita downloads a ZIP with a PDF per asset and CSV data files, both rendering records as originally submitted.
7. The investigator asks to see the system directly. Anita creates a time-boxed Read-Only Auditor account for the investigator's work week, scoped to the sampled assets (FR-CMP-026).
8. The investigator browses defect chains and the audit log. The account expires on the date set, and its activity appears in the audit log.

#### Emotional Arc

Anita starts with dread. Last time, assembling an audit pack took a week of pulling paper from cabs and spreadsheets. The dashboard turns the dread into a to-do list, and the audit pack turns the deadline into an afternoon. At the end, handing the investigator a login instead of a pile of folders makes her feel prepared.

#### Success Signals

- G-06: zero DOT audit findings attributable to missing platform records.
- SM-07: at least 95% of DVIRs digital, which is what makes the pack complete.
- NFR-PERF-010: audit pack within 10 minutes.
- Qualitatively, a week of effort drops to hours.

#### Edge Cases

- A sampled unit was disposed of last year. The records are retained after disposal and are included in the pack (FR-CMP-019 applies the 18-month minimum, never less than the 7-year work order rule).
- An annual inspection report is missing a file. The tracker flags the record as incomplete rather than hiding it.
- The investigator asks for records older than the pack range. Anita regenerates the pack with a wider date range; DVIRs and annual inspection records are retained for 3 years.
- The auditor account is requested for more than a week. The tenant admin can extend it, and each extension is logged.

#### Requirements Exercised

FR-CMP-009, FR-CMP-011, FR-CMP-016, FR-CMP-018, FR-CMP-019, FR-CMP-021, FR-CMP-022, FR-CMP-026, NFR-PERF-010.

### 7.8 UJ-06 Walter Prevents a Stock-Out Across Service Centers

#### Context

Walter Pruitt (P-03) coordinates parts for Pinecrest Electric Cooperative's 6 service centers: about 9,400 active part numbers and $3.2M of inventory. Pinecrest does not use Tidewater Classic; it comes from spreadsheets and a legacy CMMS. Counts are on paper. Walter's complaint: "I know we have the part. I just don't know which building it's in."

Pinecrest has multi-location inventory enabled, which is available from P1. Each service center is a location with bins in its parts room.

#### Trigger

A hydraulic pump for a bucket truck drops below its reorder point at the Pinecrest service center in Macon. The next morning, a bucket truck at the Rome service center needs the same pump.

#### Steps

1. The inventory service detects that on-hand plus on-order for the pump is below the reorder point and creates a replenishment suggestion (FR-INV-009).
2. Walter opens the suggestions list. For the pump, he sees stock at all 6 centers: Macon is at 0, Rome at 0, and Athens has 3 on the shelf (FR-INV-016).
3. A technician at Rome, working a bucket truck repair on her phone, checks the part's availability and sees Athens has it (FR-MOB-018). She asks Walter by message to move 1 pump.
4. Walter creates a transfer from Athens to Rome. Athens ships; Rome receives in the app, which scans the bin label (FR-INV-010).
5. For replenishment, Walter converts the suggestion into a PO to the preferred vendor with one click (FR-PUR-003). The PO value is $1,870, under $2,500, so it is auto-approved under the default thresholds (FR-PUR-005).
6. Walter has a second suggestion, a $6,400 PO of filters for all centers. It goes to a Purchasing Approver because it falls between $2,500 and $10,000. The approver gets a notification, reviews on a phone and approves (FR-PUR-005).
7. The transfer lands, the technician reserves the pump and the repair continues the same day instead of waiting a week.

#### Emotional Arc

Walter begins with the familiar worry of not knowing which building holds the part. The cross-location view is the turning point: the uncertainty of a stock-out is replaced by a decision. The closing emotion is quiet confidence; he no longer relies on memory or phone calls.

#### Success Signals

- G-04: a transfer that avoids a week of waiting directly cuts vehicle-days out of service.
- SM-13 and G-07 are indirectly served by fewer expedited purchases.
- Inventory accuracy and obsolete-stock reduction are tracked in the analytics suite (section 12.2).

#### Edge Cases

- Two centers request the same last unit. The reservation rule is first-reserved, and the second gets an alternative from the stock-visibility view.
- A transfer is in transit when a count is performed. In-transit stock is excluded from both locations' on-hand until it is received.
- The suggested PO exceeds $10,000. It needs a Fleet Manager and a Finance Viewer co-signature (FR-PUR-005).
- Stock goes negative on a location because a technician issued before receipt posted. By default negative stock is disallowed; a supervisor approval allows it where the location has been configured to permit it.

#### Requirements Exercised

FR-INV-009, FR-INV-010, FR-INV-016, FR-PUR-003, FR-PUR-005, FR-MOB-018, FR-INV-004, FR-INV-024.

### 7.9 UJ-07 Walter Receives a PO and Matches the Invoice

#### Context

Walter Pruitt (P-03) at Pinecrest Electric Cooperative has moved from email approvals to purchase orders in the Platform. It is Phase 2 (general availability), so three-way match and the match exception queue are available, and Pinecrest's Professional-plan tenant has connected its accounting system through Ledgerline ERP, the one ERP connection that plan includes. The default match tolerance is 2% or $50, whichever is smaller.

#### Trigger

A shipment of 40 brake chambers arrives at the Rome service center against a PO placed two weeks earlier. The vendor's invoice arrives by email the next day.

#### Steps

1. The Parts Clerk at Rome opens the PO on a phone and receives against it. The shipment is 38 units, not 40, so the clerk records a partial receipt of 38 (FR-PUR-008). The PO moves to partially received and inventory on hand increases.
2. The vendor ships the remaining 2 units three days later. A second receipt closes the PO lines.
3. Walter records the vendor invoice against the PO: number, date, amount, tax and freight (FR-PUR-009, FR-PUR-019). The invoice is for 40 units.
4. The system runs the three-way match across the PO, the receipts and the invoice (FR-PUR-010). Quantities match after the second receipt. The invoice total differs from the PO by $38 because freight was higher than estimated. That is within the tolerance, since the limit is the smaller of 2% and $50, and on a $2,100 PO 2% is $42, so $38 passes.
5. A second invoice from another vendor is $212 over the PO. This exceeds the tolerance and goes to the match exception queue with the variance shown (FR-PUR-011).
6. Walter opens the exception, sees that the vendor added a fuel surcharge not on the PO, and either approves the variance with a reason or sends the invoice back. He approves, and the record keeps his reason.
7. Matched and approved invoices are queued for export. The integration hub sends the invoice and PO data to Ledgerline overnight (FR-PUR-017, FR-INT-002). Walter checks the export status on the integrations page the next morning and sees the batch succeeded.

#### Emotional Arc

Walter begins with the old dread of invoice season, reconciling piles of email by hand. The match succeeding silently for the clean cases is the relief. The exception queue, which isolates the single awkward invoice, makes him feel the system is on his side.

#### Success Signals

- G-07 and SM-13 are served indirectly by reducing manual effort and overpayment.
- SM-15: support tickets per 100 vehicles per month, from 2.9 to 1.5 or fewer, because exceptions are visible in-product instead of raised by phone.
- ERP export success rate, tracked under the integration audit trail in UJ-13.

#### Edge Cases

- The vendor over-ships. The receipt is capped at the PO quantity unless the clerk records an over-receipt with a reason, which routes to an exception.
- The invoice arrives before the receipt. The invoice is held as received and matched automatically when the receipt posts.
- A credit memo reduces the invoice. It is recorded as a negative invoice against the same PO and re-run through the match.
- The Ledgerline connection has expired. The export job fails visibly, retries, and alerts the tenant admin (FR-INT-006).

#### Requirements Exercised

FR-PUR-008, FR-PUR-009, FR-PUR-010, FR-PUR-011, FR-PUR-017, FR-PUR-019, FR-INT-002, FR-INT-006.

### 7.10 UJ-08 Ray Plans Next Week's PM Work

#### Context

Ray Delgado (P-01) at Cardinal Freight Lines rebuilds the preventive maintenance due list in a spreadsheet every Monday. PM compliance at Cardinal's baseline matches the platform-wide customer baseline of 71%; the goal is at least 92% within 6 months of go-live (G-03). Ray has four shops with different capacity. PM service programs are set up by asset class: Class 8 Tractor Severe Duty, Day Cab Standard, Reefer Trailer and others. Intervals combine miles, engine hours and days, whichever comes first.

#### Trigger

It is Friday afternoon. Ray wants to know what is due next week, which shop should do it and whether he has enough technician hours.

#### Steps

1. Ray opens the PM forecast. The system has already calculated due points from the latest meter readings, from telematics and from DVIRs (FR-PM-004). It lists the next 90 days; he looks at the next 7 (FR-PM-013).
2. He sees 63 PM items due or due soon. Due soon means within 10% of the interval or 7 days by default. The calendar by location shows 22 for Columbus, 14 for Dayton and the rest in the other two shops (FR-PM-014).
3. Several tractors have an A service and a tire rotation due in the same week. Ray combines PMs due together for one unit into a single work order, so the truck is in the shop once (FR-PM-008).
4. The system has generated draft work orders for items due within the lead window (FR-PM-007). Ray reviews the drafts and opens the shop scheduling board for Columbus.
5. On the board he drags work orders onto days and bays, balanced against technician hours (FR-WO-017). He moves two tractors with no pressing schedule to Tuesday.
6. One tractor has a telematics-reported odometer jump. A meter reading of 4,200 miles in a day is rejected as an outlier (more than 1,000 miles per day), and the due point is not recalculated on it. Ray corrects the reading manually and the due point updates within 5 minutes (NFR-PERF-008).
7. Ray saves the plan. Supervisors receive their scheduled work orders, and technicians see them in the mobile app the next morning.

#### Emotional Arc

Ray begins the Friday habit with resentment about the spreadsheet he is about to build. The forecast already being there is a pleasant surprise. The moment of friction is the outlier, and the system handles it by naming the problem instead of silently using a bad number. He leaves the office on time.

#### Success Signals

- SM-04: PM on-time compliance, tenant median, from 71% to at least 92% at go-live plus 6 months.
- G-03 and G-04: fewer overdue PMs lead to fewer unplanned repairs and less downtime.
- An hour of weekly spreadsheet work disappears, which also feeds SM-11.

#### Edge Cases

- A PM is deferred because the truck is on a long haul. Ray records a skip or defer with a reason; the item stays visible and counts against compliance unless it falls within tolerance (5% of the interval or 3 calendar days).
- Two service programs both claim the same service on one asset. The more specific assignment (asset over class) wins.
- A tractor has no telematics. Its due points rely on manual readings and DVIR odometers, and the forecast marks them as estimated from the last reading.
- A work order is generated for a unit that is out of service. The work order is created and flagged, so the shop can fold the PM into the repair.

#### Requirements Exercised

FR-PM-004, FR-PM-007, FR-PM-008, FR-PM-013, FR-PM-014, FR-WO-017, FR-PM-005, FR-AST-008, NFR-PERF-008.

### 7.11 UJ-09 Margaret Builds the Board Cost Report

#### Context

Margaret Chen-Holloway (P-06) is VP Fleet Operations at Pinecrest Electric Cooperative and owns a $41M annual fleet budget, capital plus operating. The fleet has 910 vehicles, including 260 bucket and digger-derrick trucks. Her frustration is that numbers from maintenance, fuel cards and finance never reconcile. Her quote: "Give me one number I can defend in front of the board." This is a Phase 2 journey: the report builder, scheduled reports and fuel cost integration are general-availability capabilities.

#### Trigger

The board asks for a cost-per-mile and cost-per-engine-hour view by vehicle class, with a replacement recommendation for the oldest bucket trucks, at its December meeting.

#### Steps

1. Margaret opens the standard cost-per-mile report by asset, class and location (FR-ANL-002). It uses maintenance cost from work orders: labor, parts and outside repairs.
2. She turns on the option to include fuel cost. Pinecrest's FuelPath transactions are matched to assets, so fuel adds to the cost per mile (FR-ANL-017).
3. For bucket trucks, miles are misleading because the engine idles at job sites. She switches to cost per engine hour for that class (FR-ANL-003 is available alongside FR-ANL-002 in P1).
4. She builds a custom report in the report builder: class, model year, cost per mile, cost per engine hour, downtime days and age, grouped by model year (FR-ANL-012). She saves it.
5. She drills into a bar for 2014 model year digger-derricks. The metric opens the underlying work orders and fuel transactions, so she can defend any number if challenged (FR-ANL-021).
6. She opens the lifecycle cost view, which compares accumulated cost against replacement cost and projects the point at which keeping the unit costs more than replacing it (FR-ANL-015).
7. She checks downtime and availability by class (FR-ANL-005) to support the argument that old units are costing service days.
8. She schedules the report to deliver as a PDF to herself and the COO on the first business day of each month (FR-ANL-013). Financial figures are nightly and complete by 02:00 tenant local time; operational dashboards are fresh within 5 minutes.

#### Emotional Arc

Margaret starts the task with mild defensiveness, expecting a month of reconciliation. The drill-down is the turning point: she can see the work order behind any bar. By the end she moves from "I hope this is right" to "I can defend this".

#### Success Signals

- G-04: unplanned downtime down 20% within 12 months, supported by evidence from availability reports.
- SM-08 and SM-09: net revenue retention and logo churn improve when executives rely on the Platform for board reporting.
- NFR-PERF-005: a standard 12-month report for an L tenant returns in 10 seconds or less.

#### Edge Cases

- A fuel transaction cannot be matched to an asset. It stays in an unmatched list and is excluded from cost per mile until matched.
- A vehicle has no miles in the period. Cost per mile is shown as not available instead of dividing by zero.
- Data freshness differs between the operational and financial tiles. Each tile shows its freshness (FR-ANL-023), so Margaret knows which numbers are final.
- A report returns more than 100,000 rows. The export runs as a scheduled heavy report, which completes within 5 minutes.

#### Requirements Exercised

FR-ANL-002, FR-ANL-003, FR-ANL-005, FR-ANL-012, FR-ANL-013, FR-ANL-015, FR-ANL-017, FR-ANL-021, FR-ANL-023, NFR-PERF-005, NFR-PERF-012.

### 7.12 UJ-10 Mesa Verde Sends a Job to an Outside Shop

#### Context

Mesa Verde Distribution in Tucson runs 210 straight trucks from one shop and relies on outside shops for heavy work. In this journey the fleet-side persona is a Mesa Verde maintenance manager acting in the P-01 role (as Ray Delgado does at Cardinal), and the vendor-side persona is Derek Fontaine (P-07), owner of Fontaine Diesel and Tire, an independent 8-bay heavy-duty shop near Tucson. Derek's quote: "Approve the quote in writing and pay me in 30 days. That's all I want." It is a Phase 2 journey, when the marketplace opens with quotes and outside-repair work orders but without payments.

#### Trigger

A Mesa Verde truck, `MV-131`, needs a transmission rebuild that the in-house shop cannot take this month.

#### Steps

1. The maintenance manager opens the truck's work order and chooses to send it out. From the work order he posts a service request with the description, the VMRS codes and a needed-by date of five days (FR-MKT-004).
2. He invites two vendors he knows and lets the request go to vendors within the default 50-mile (80 km) radius (FR-MKT-005, FR-MKT-006). Only verified vendors with current insurance are eligible.
3. Derek receives a notification, opens the request in the vendor portal and sees the truck's make, model, symptoms and photos, but no other fleet data (FR-MKT-013, FR-MKT-022).
4. Derek submits a quote of $6,850: $4,200 labor over 28 hours and $2,650 parts, valid for seven days (FR-MKT-007). Two other vendors also quote. Derek revises his quote down after a phone call with the manager, and the revision is recorded.
5. The manager opens a side-by-side comparison of price, lead time, rating and distance (FR-MKT-008).
6. He accepts Derek's quote. The system creates an outside repair work order against MV-131, linked to the request and to the vendor, and notifies the other bidders that the request is awarded (FR-MKT-009, FR-WO-020).
7. Derek sends status updates as the job progresses, which appear on the work order (FR-MKT-010).
8. On completion, the manager enters the final cost and rates Derek 5 out of 5 with a short comment (FR-MKT-012). The vendor invoice is handled through the work order; payment is outside the platform in this phase.

```mermaid
journey
    title UJ-10 Mesa Verde sends a job to an outside shop
    section Request
      Post the service request: 4: Fleet manager
      Invite vendors and match by radius: 4: Fleet manager
    section Quote
      Vendor reviews the request in the portal: 4: Derek
      Derek submits and revises a quote: 4: Derek
      Compare quotes side by side: 5: Fleet manager
    section Award
      Accept the quote and create the outside repair work order: 5: Fleet manager
      Vendor posts progress updates: 4: Derek
      Rate the vendor after completion: 4: Fleet manager
```

#### Emotional Arc

The fleet manager starts with the usual phone tag; he expects to spend the afternoon calling shops. Seeing three comparable quotes by evening is the pivot. Derek starts hopeful but wary of yet another fleet portal; the quote request that arrives with all the information needed removes that wariness. Both end satisfied, with a written record.

#### Success Signals

- SM-14: marketplace of 1,200 active vendors and $30M annualized GMV by 2028-12-31. This journey is the unit of that flow.
- G-04: faster outside repairs reduce downtime days.
- G-02: marketplace activity is a growth driver for the tenant count and ARR goal.

#### Edge Cases

- No vendor quotes within the needed-by window. The request expires and the manager is notified; he can widen the radius or invite more vendors.
- A vendor's insurance expires mid-job. The vendor can finish awarded work but cannot receive new requests until current insurance is on file (FR-MKT-019). The platform requires a $1M general liability certificate.
- The manager wants a vendor he already uses regularly. Preferred vendor lists let him invite directly (FR-MKT-015).
- Another fleet's data must never appear in Derek's view. Every vendor query is restricted to requests, quotes and invoices addressed to his vendor.

#### Requirements Exercised

FR-MKT-004, FR-MKT-005, FR-MKT-006, FR-MKT-007, FR-MKT-008, FR-MKT-009, FR-MKT-010, FR-MKT-012, FR-MKT-013, FR-MKT-015, FR-MKT-019, FR-MKT-022, FR-WO-020.

### 7.13 UJ-11 Derek Joins the Marketplace and Gets Paid

#### Context

Derek Fontaine (P-07) runs Fontaine Diesel and Tire. He is paid, on average, 47 days after the work is done, and every fleet has its own purchase order process. His wish: "Approve the quote in writing and pay me in 30 days." The journey runs from registration in Phase 2 to payment through the platform in Phase 3, when Stripe Connect handles payouts.

#### Trigger

A Mesa Verde manager mentions that he posts outside work on Tidewater and that Derek should register to see the requests.

#### Steps

1. Derek goes to `vendors.tidewater.app` and registers with his legal name, business details and services (FR-MKT-001). He creates a profile: heavy-duty diesel, transmissions and tire service, a 60-mile service area (FR-MKT-003).
2. He uploads his insurance certificate and tax form. The platform checks that the certificate shows the $1M general liability minimum and a current expiry date. A Tidewater reviewer verifies the documents and sets the profile to verified (FR-MKT-002).
3. Derek starts to receive service requests in his radius and answers the first with a quote (as in UJ-10).
4. After the work, he submits an invoice through the portal, tied to the outside repair work order and the accepted quote (FR-MKT-011). In Phase 2 the platform records the invoice, but the fleet pays by its own process.
5. In Phase 3 (2027-11-01), Derek connects a bank account through Stripe Connect Express onboarding (FR-MKT-017). The fleet pays through the platform; funds reach Derek in his bank account.
6. Derek submits an invoice for $5,200. The fleet approves and pays through the platform (FR-MKT-016). A 2.5% transaction fee, capped at $250 per invoice, is deducted: $130 on this invoice. Derek receives $5,070.
7. If the fleet disputes an invoice, both sides see the dispute and its notes on the invoice, and payment pauses until it is resolved (FR-MKT-018).

#### Emotional Arc

Derek begins skeptical of every fleet portal. Registration that takes minutes, rather than a week of forms, moves him to optimism. The first payment arriving inside 30 days is the point at which he becomes an advocate. A low point is the verification wait; the portal shows exactly what is pending.

#### Success Signals

- SM-14: 1,200 active vendors and $30M annualized GMV by 2028-12-31.
- Vendors list for free, so vendor growth depends on getting paid faster; time to payment is the vendor's key measure.
- G-02: marketplace network effects feed tenant growth.

#### Edge Cases

- Derek's profile is suspended for expired insurance. He can re-activate by uploading a new certificate.
- A fleet is in Canada. Payment in Canadian dollars becomes available only after the Canada region launches in Phase 3.
- The invoice is above the cap threshold. The fee is $250 once the 2.5% fee exceeds that amount, so the cap applies to invoices above $10,000.
- Derek closes his profile. Financial records for the vendor profile are retained for 7 years.

#### Requirements Exercised

FR-MKT-001, FR-MKT-002, FR-MKT-003, FR-MKT-011, FR-MKT-013, FR-MKT-016, FR-MKT-017, FR-MKT-018, FR-MKT-019.

### 7.14 UJ-12 Sanjay Sets Up SSO, SCIM and Roles

#### Context

Sanjay Iyer (P-08) is a Fleet Systems Administrator in the City of Harlow Bay IT department. He owns the city's identity provider and the interface to the city ERP. In Classic, accounts were created by hand. His quote: "If it doesn't do SCIM, I'm the one disabling accounts at midnight." Harlow Bay is on the Enterprise plan, which is the plan that includes SCIM provisioning. The city also onboarded the Parks and Water departments' vehicles, which brings its powered assets above the 500-vehicle Enterprise minimum. SAML single sign-on arrives in Phase 1; SCIM, custom roles and API keys arrive in Phase 2, so the journey spans both.

#### Trigger

The city mandates that every employee system sign in through the city identity provider, and that accounts be removed within one hour of someone leaving.

#### Steps

1. As a Tenant Admin, Sanjay opens identity settings and adds a SAML 2.0 connection with the city's identity provider metadata (FR-IAM-003). He tests the connection with his own account.
2. He enforces SSO for office users. Because SSO is on, MFA is enforced by the identity provider rather than by the platform. Driver accounts without email stay on the platform's own sign-in (FR-IAM-011).
3. He turns on just-in-time provisioning so that a first sign-in creates a user with a default role (FR-IAM-018, P1).
4. In Phase 2, Sanjay enables SCIM 2.0. He copies the SCIM endpoint and token into the city identity provider and maps groups to roles (FR-IAM-005). Users in the "Fleet Shop Supervisors" group get the Shop Supervisor role scoped to their shop.
5. He designs custom roles for city needs: a "Fuel Site Clerk" role that sees fuel transactions and assets but not costs, and a "Department Fleet Liaison" role scoped to an asset group for each department (FR-IAM-007). Roles can be scoped to locations or asset groups (FR-IAM-008).
6. A technician leaves the city on a Friday. HR disables the user in the city directory. SCIM deactivates the Tidewater user within minutes, revokes the sessions and removes the mobile refresh token (FR-IAM-010).
7. Sanjay confirms the event in the audit log viewer, with actor, action, time and source (FR-TEN-015). The audit log retains 7 years of events and the Enterprise plan can export them.
8. At the quarterly review he runs an access review of who holds which roles (FR-IAM-017).

#### Emotional Arc

Sanjay starts the project expecting yet another system to babysit. Each manual task he does not have to do is a small win. The Friday departure is the test. When it passes without his involvement, his attitude changes from caution to trust.

#### Success Signals

- G-06 and G-02: identity controls help tenants pass audits and win enterprise deals.
- SM-10: time to tenant go-live, 75 days or fewer for L and XL tenants, depends on SSO being a configuration task and not a project.
- SM-15: support tickets about access fall.

#### Edge Cases

- The identity provider is down. Office users cannot sign in with SSO; a break-glass Tenant Owner account with a password and MFA remains for emergencies.
- A user is in two SCIM groups that map to roles. The union of permissions applies, and the scope of each applies to its own permissions.
- A custom role cannot exceed the permissions of the creator. A Tenant Admin cannot grant billing permissions, which belong to Tenant Owners.
- The tenant is on Professional. SSO and up to 10 custom roles work, but SCIM does not appear in settings.

#### Requirements Exercised

FR-IAM-003, FR-IAM-005, FR-IAM-007, FR-IAM-008, FR-IAM-010, FR-IAM-011, FR-IAM-017, FR-IAM-018, FR-TEN-015.

### 7.15 UJ-13 Sanjay Connects the ERP Export

#### Context

Sanjay Iyer (P-08) also owns the nightly cost export into the City of Harlow Bay's ERP. In Classic the export broke whenever a new cost center appeared, and a finance clerk fixed it by hand. The city's ERP is Ledgerline, which the Platform supports in Phase 1 through the integration hub. His goal: a nightly export with no manual fixes and a clean audit log.

#### Trigger

Finance asks that work order costs post to the general ledger every night, by department and cost center, starting at the next fiscal month.

#### Steps

1. Sanjay opens the integration catalog and starts the Ledgerline connection (FR-INT-001). He authorizes the platform using the ERP's OAuth flow and confirms the connection status.
2. He maps general ledger accounts and cost centers. Each location and asset class maps to a GL account, and each department to a cost center. The mapping tool lists every cost center found in the platform and flags any that are not mapped (FR-INT-005).
3. He runs a test export for one week of closed work orders and compares the totals to what finance expects.
4. He enables the nightly schedule. Each run creates a sync job with counts of records exported, failed and skipped (FR-INT-006).
5. In the third week the city adds a cost center for the new Water Treatment shop. The next run exports every record except the 14 for the new cost center. The failed records are held, not dropped; Sanjay gets an alert that names the unmapped cost center.
6. He adds the mapping. The failed records are retried and posted on the next run (FR-INT-006).
7. For the auditors, Sanjay opens the integration audit trail, which lists every export, who changed the mapping and when, and each record's outcome (FR-INT-020).

#### Emotional Arc

Sanjay begins wary because his last ERP integration was a source of midnight calls. The mapping tool that tells him what is missing before it breaks is the first reassurance. The new cost center in week three is the real test, and it passes with an alert instead of a failure he finds out about from finance.

#### Success Signals

- G-07 and G-02: integrations are a retention driver for municipal and utility buyers.
- SM-10: connecting the ERP is an onboarding milestone and must fit inside the 75-day L and XL go-live target.
- SM-15: fewer integration support tickets.

#### Edge Cases

- The ERP is down for maintenance. The job retries with backoff and the export resumes without duplicates, using a stable idempotency key per record.
- A work order is reopened after export. A correcting entry is exported on the next run; the original is never deleted.
- A mapping change applies from the next run onward. It does not rewrite history, but Sanjay can choose to re-export a date range.
- The tenant is on Professional, which includes one ERP and one fuel card. A second ERP connection is refused with a message about the plan.

#### Requirements Exercised

FR-INT-001, FR-INT-002, FR-INT-005, FR-INT-006, FR-INT-020.

### 7.16 UJ-14 Cardinal Freight Migrates from Classic

#### Context

Cardinal Freight Lines is a Classic customer and a design partner. Its Classic installation holds seven-plus years of work order history for 640 tractors and 1,100 trailers. Ray Delgado (P-01) leads the business side. Cardinal's IT lead plays the P-08 role, as Sanjay Iyer does at Harlow Bay. Cardinal falls in the L size band, so the target time to go-live is 75 days or fewer, against the Classic average of 64 days. Goal G-01 is to migrate at least 85% of Classic customers, 180 of 212, by 2028-06-30, when Classic is sunset. Classic will stay available read-only until 2028-09-30.

#### Trigger

Cardinal's Classic renewal approaches. Tidewater's customer success team (Rosalind Mbeki's group) offers a migration slot in the Phase 1 wave of Classic migrations, of which there must be at least 25 by 2027-04-05.

#### Steps

1. The migration service assesses Cardinal's Classic database: counts, data quality, customizations, unmapped codes and attachments. It produces an assessment with an effort estimate (FR-MIG-001).
2. The service extracts the Classic data into staging without touching production Classic (FR-MIG-002).
3. It maps Classic entities to Platform entities: units to assets, Classic PM schedules to service programs and PM schedules, work orders and lines, parts, vendors. Ray reviews the mapping decisions for codes the service could not match (FR-MIG-003, FR-PM-019).
4. It loads seven years of work order history so that per-asset history and cost-per-mile trends are continuous (FR-MIG-009).
5. Validation compares counts and sums in staging and in the target: assets, open work orders, history totals and part balances (FR-MIG-004). A reconciliation report lists each entity, source and target counts, and each discrepancy with a resolution (FR-MIG-005).
6. Before the real cut-over, the team runs a trial migration into a sandbox. Ray's shop supervisors use it for a week and flag two PM intervals imported wrongly (FR-MIG-006).
7. On cut-over weekend, Classic is frozen for writes, a final delta is loaded and the tenant goes live in the Platform (FR-MIG-007). Classic stays available read-only (FR-MIG-010).
8. Within 14 days, Cardinal can ask to roll back if a blocking problem appears; after that, the cut-over stands (FR-MIG-008). Cardinal does not need to.

#### Emotional Arc

Ray starts anxious: he has lived with Classic since 2020 and fears losing history. The reconciliation report is the confidence point, because the numbers are on a page. The trial run is the emotional hinge; seeing real data in the new system makes the cut-over feel safe. After cut-over, he feels relief.

#### Success Signals

- SM-01: 180 of 212 Classic customers migrated by 2028-06-30.
- SM-10: time to go-live of 75 days or fewer for L tenants.
- G-01 is the driver for the whole journey; SM-09 improves because migrated customers are retained.

#### Edge Cases

- Reconciliation shows 11 missing work orders. The service reports them as discrepancies and keeps cut-over blocked until each is resolved or accepted in writing.
- Classic contains free-text fields with codes that do not match VMRS. They are loaded as description text and flagged for later coding.
- Cardinal needs Classic during the first month for lookup. Read-only access remains until 2028-09-30, then Classic is decommissioned.
- A customer fails assessment because of data quality. Customer success cleans the source or reduces the scope before scheduling.

#### Requirements Exercised

FR-MIG-001, FR-MIG-002, FR-MIG-003, FR-MIG-004, FR-MIG-005, FR-MIG-006, FR-MIG-007, FR-MIG-008, FR-MIG-009, FR-MIG-010, FR-PM-019.

### 7.17 UJ-15 Lakeshore Starts a Trial and Converts

#### Context

Lakeshore Waste Services in Kenosha, Wisconsin, runs 155 refuse trucks from one shop. It is not a Classic customer. Lakeshore's maintenance manager, who plays the P-01 role as Ray Delgado does at Cardinal, wants to replace paper PMs and a telematics portal nobody uses. Lakeshore is in the M size band, whose target time to go-live is 30 days or fewer. Lakeshore is an example of the self-serve path available from Phase 1, although it is also a design partner.

#### Trigger

The manager sees Tidewater at an industry event and decides to try it on a Monday.

#### Steps

1. He signs up for a trial on `tidewater.app`: company name, email and fleet size. No card is required. The system creates a tenant and the slug `lakeshore` (FR-TEN-001). A trial lasts 30 days and covers up to 100 vehicles, on Essentials or Professional. He picks Professional.
2. The onboarding checklist appears, with steps to add locations, import assets, connect telematics, invite users and set up PM (FR-TEN-003).
3. He downloads the CSV template and imports 100 trucks for the trial (FR-AST-002). The import validates VINs and unit numbers and returns a list of rows to fix. A 10,000-asset import would finish within 15 minutes, so 100 rows takes seconds.
4. He connects the Lakeshore Keelson account with an API token, and the devices bind to trucks by VIN (FR-TEL-001). Position and engine data begin to appear.
5. In week two, a trial truck with a derate fault creates a work order, and the manager sees the value for himself (see UJ-01).
6. On day 24 the platform shows a banner with the trial end date and the cost to convert. He chooses an annual contract for all 155 trucks at the Professional list price of $27 per vehicle per month: 155 x $27 = $4,185 a month, or $50,220 a year, invoiced annually in advance. A month-to-month contract would cost 15% more (FR-BIL-008, FR-BIL-001).
7. He enters a card for payment, and the trial converts. The data entered during the trial is kept. He imports the remaining 55 trucks.
8. Had he not converted by day 30, the tenant would have moved to read-only under the tenant status lifecycle (FR-TEN-007).

#### Emotional Arc

The manager starts curious and cautious; he has been burned by software that needed a sales process before he could touch it. Seeing live data within an hour is the surprise. Converting is easy because he already trusts the data.

#### Success Signals

- G-02: 600 tenants and $56M ARR by 2028-12-31; self-serve trials are a growth channel.
- SM-10: go-live in 30 days or fewer for S and M tenants.
- SM-02: active tenants.

#### Edge Cases

- A trial needs more than 100 vehicles. The cap is a trial limit, so the import beyond 100 is held until conversion.
- Telematics from a vendor not yet supported. Ridgeback and Northline arrive in Phase 3; the manager is told which vendors connect now.
- The card is declined at conversion. The tenant keeps trial access until day 30 and then moves to read-only.
- He wants Essentials. Telematics is a $6 per vehicle per month add-on and permits one vendor connection.

#### Requirements Exercised

FR-TEN-001, FR-TEN-003, FR-AST-002, FR-TEL-001, FR-BIL-008, FR-BIL-001, FR-TEN-007.

### 7.18 UJ-16 The Platform Recovers from a Telematics Vendor Outage

#### Context

Ray Delgado (P-01) at Cardinal Freight Lines has 240 tractors on Brightwater BWX-9 ELDs. Brightwater pushes batches of up to 500 records by HTTPS webhook every 60 seconds. When the vendor's cloud has a problem, the data does not arrive. The vendor buffers and can replay. The aim is that Ray's maintenance work continues unaffected and that nothing is lost.

#### Trigger

At 09:15 on a weekday, Brightwater's cloud stops delivering webhooks to Tidewater because of an incident on the vendor's side.

#### Steps

1. The platform watches each connection for silence. After the stale threshold passes with no messages from an otherwise active device group, it marks the Brightwater connection degraded and shows it on the connection health page (FR-TEL-013).
2. A stale-device alert goes to tenant admins and to the Tidewater operations team. Ray sees a banner that Brightwater data is delayed and that work orders, PM and DVIRs are unaffected (FR-TEL-014; NFR-AVL-005).
3. During the outage, PM due points keep their last known meters. Maintenance staff continue to open and close work orders, and drivers continue to submit DVIRs.
4. After 3 hours, Brightwater recovers and starts replaying the backlog. Platform intake accepts the burst; design capacity is 25,000 messages per second sustained and 50,000 per second for 15 minutes (NFR-SCAL-002, FR-TEL-017).
5. The platform deduplicates messages that the vendor sends twice (FR-TEL-015) and accepts late and out-of-order messages, storing them with their original observed times (FR-TEL-016).
6. A fault from 10:02 that was buffered arrives at 12:20. The fault service folds it into the right fault event or creates a new one, using the original observation time as the first-seen time (FR-FLT-002). A work order is created if the severity rule says so.
7. The connection returns to healthy. Ray sees the gap filled in the position trail and in engine trends. A summary on the connection health page shows the outage window and the number of messages replayed.

#### Emotional Arc

Ray starts worried: the last vendor outage left a hole in his data he never recovered. The banner telling him which functions still work lowers the temperature. When the backlog fills the hole, he feels respected rather than surprised.

#### Success Signals

- SM-12: platform availability of at least 99.9% monthly; telematics acceptance is a separate 99.9% objective because vendors retry.
- SM-05: critical faults in the backlog still resolve to a work order or dismissal within the target after arrival.
- No data loss: the raw telematics RPO is 1 hour, and Keelson devices buffer for 72 hours.

#### Edge Cases

- The backlog exceeds the vendor's replay window. The gap is shown on the connection health page and is not filled with estimated data.
- The outage hits Gannet, which is polled rather than pushed. The poller resumes from its cursor and fetches the missed records with no replay request.
- A device has been moved to another truck during the outage. The binding that was valid at the observed time is used.
- The backlog contains an odometer that now conflicts with a manual reading. The meter validation rules decide which to keep.

#### Requirements Exercised

FR-TEL-013, FR-TEL-014, FR-TEL-015, FR-TEL-016, FR-TEL-017, FR-FLT-002, NFR-SCAL-002, NFR-AVL-005.

## 8. Journey Coverage Summary

The sixteen journeys cover all eight personas, all four release phases (P0 to P3, with P3 only in part), and every capability area in the product. This section checks that coverage and names the gaps.

### 8.1 Journeys by Persona

| Persona | Journeys | Count |
| --- | --- | --- |
| P-01 Ray Delgado, Fleet Maintenance Manager | UJ-01, UJ-08, UJ-10, UJ-14, UJ-15, UJ-16 | 6 |
| P-02 Keisha Barnwell, Lead Diesel Technician | UJ-01, UJ-02, UJ-04 | 3 |
| P-03 Walter Pruitt, Parts and Inventory Coordinator | UJ-06, UJ-07 | 2 |
| P-04 Anita Sorensen, Director of Safety and Compliance | UJ-04, UJ-05 | 2 |
| P-05 Luis Ortega, CDL Driver | UJ-03, UJ-04 | 2 |
| P-06 Margaret Chen-Holloway, VP Fleet Operations | UJ-09 | 1 |
| P-07 Derek Fontaine, Outside Shop Owner | UJ-10, UJ-11 | 2 |
| P-08 Sanjay Iyer, Fleet Systems Administrator | UJ-12, UJ-13, UJ-14 | 3 |

P-01 is the heaviest because the fleet maintenance manager touches faults, planning, outside work, migration, onboarding and recovery. In UJ-10, UJ-14 and UJ-15 a person at the named tenant plays the P-01 or P-08 role. P-06 appears once, which is intentional: the economic buyer's value is concentrated in reporting.

### 8.2 Journeys by Capability Area

| Area | Journeys | Section |
| --- | --- | --- |
| AST Asset registry | UJ-08, UJ-15 | 9.2 |
| WO Work orders | UJ-01, UJ-02, UJ-04, UJ-08, UJ-10 | 9.3 |
| PM Preventive maintenance | UJ-02, UJ-08, UJ-14 | 9.4 |
| INV Parts inventory | UJ-06 | 10.1 |
| PUR Purchasing | UJ-06, UJ-07 | 10.2 |
| MOB Technician mobile | UJ-02, UJ-03, UJ-04, UJ-06 | 10.3 |
| TEL Telematics ingest | UJ-01, UJ-15, UJ-16 | 11.1 |
| FLT Fault management | UJ-01, UJ-16 | 11.2 |
| CMP Compliance | UJ-03, UJ-04, UJ-05 | 11.3 |
| MKT Marketplace | UJ-10, UJ-11 | 12.1 |
| ANL Analytics and reporting | UJ-09 | 12.2 |
| INT Integrations | UJ-07, UJ-13 | 12.3 |
| TEN Tenant administration | UJ-12, UJ-15 | 13.1 |
| IAM Identity and access | UJ-12 | 13.2 |
| BIL Billing and subscription | UJ-15 | 13.3 |
| NTF Notifications | UJ-01 | 13.4 |
| MIG Classic migration | UJ-14 | 13.5 |

### 8.3 Journeys by Release Phase

| Phase | Date | Journeys |
| --- | --- | --- |
| P0 Private Alpha | 2027-01-11 | UJ-01, UJ-02, UJ-03, UJ-04 |
| P1 Limited Availability | 2027-04-05 | UJ-05, UJ-06, UJ-08, UJ-13, UJ-14, UJ-15, UJ-16 |
| P2 General Availability | 2027-07-12 | UJ-07, UJ-09, UJ-10 |
| Spanning phases | | UJ-11 (P2 to P3), UJ-12 (P1 to P2) |

The P0 journeys are the ones the five design partners must be able to run end to end in the alpha: a fault becomes a repair, a technician works offline, a driver files a DVIR with a defect and the defect loop closes. The P1 journeys carry the migration, compliance and onboarding work that decides whether the 40 limited-availability tenants, at least 25 of them Classic migrations, succeed. The P2 journeys depend on the marketplace, the report builder and three-way match. UJ-11 reaches into Phase 3 because marketplace payments through Stripe Connect arrive on 2027-11-01.

### 8.4 Gaps and Deferred Journeys

The sixteen journeys are a representative set and do not exercise every requirement. The following areas have no dedicated journey in this version of the document; their requirements are specified in sections 9 through 13 and tested through acceptance criteria.

- **Developer and API use.** The public REST API, API keys and webhooks (FR-INT-015, FR-INT-016, FR-INT-017) have no journey. A developer journey is planned for the next revision, after the first design-partner API consumers are known.
- **Notifications beyond email.** Push, SMS, quiet hours, digests and escalation (FR-NTF-003, FR-NTF-004, FR-NTF-008, FR-NTF-009, FR-NTF-010) appear only as a side effect in UJ-01.
- **Canada and French-Canadian.** The Canada region, Canadian Schedule 1 trip inspections and Canadian dollar billing (FR-TEN-014, FR-CMP-025, FR-BIL-014) are Phase 3 and have no journey yet.
- **Warranty and OEM.** OEM warranty lookup and automated claims (FR-INT-011, FR-INT-012, FR-INT-013) have no journey.
- **Tenant lifecycle at the end.** Tenant export and offboarding (FR-TEN-009, FR-TEN-010) and dunning to read-only (FR-BIL-010) are not shown as journeys.
- **Sandbox and dedicated cells.** Sandbox tenants and dedicated cells (FR-TEN-008, section 17.6) are Enterprise features with no journey.
- **Tire, fluid and kit inventory.** FR-INV-013, FR-INV-015, FR-INV-019 and FR-INV-020 are specialist flows covered by acceptance criteria only.

Persona and phase coverage are complete. Every Must requirement either appears in a journey or has acceptance criteria in its section; the traceability matrix in Appendix A shows which. The goals and success metrics in section 4 are each served by at least one journey: G-01 by UJ-14; G-02 by UJ-10, UJ-11, UJ-15; G-03 by UJ-02 and UJ-08; G-04 by UJ-06 and UJ-09; G-05 by UJ-01 and UJ-16; G-06 by UJ-03, UJ-04 and UJ-05; and G-07 by UJ-07 and UJ-13.


## 9. Functional Requirements: Assets, Work Orders and Preventive Maintenance

This section defines the functional requirements for the three capability areas that form the core of the maintenance system of record: the asset registry (FR-AST), work orders (FR-WO) and preventive maintenance (FR-PM). Together they cover 70 requirements. They are owned by the Shop Floor squad (work orders and PM) and the Platform squad (asset registry), and they are implemented by asset-service, workorder-service and pm-service respectively. Telematics (section 11.1), parts (section 10.1), compliance (section 11.3) and analytics (section 12.2) all depend on the records defined here.

### 9.1 Conventions for Functional Requirements

Every functional requirement (FR) in sections 9 through 13 follows the same entry format. Readers and downstream tooling can rely on it.

Each FR is a fourth-level heading of the form `#### FR-WO-001 — Create a work order manually`, followed by these bold-labelled fields in this order:

| Field | Content |
| --- | --- |
| **Statement** | One or two sentences beginning "The system shall …". The statement is the contract; everything else explains or tests it. |
| **Priority** | Must, Should or Could (MoSCoW), defined below. |
| **Phase** | P0, P1, P2 or P3, the release phase in which the requirement must be generally usable by the tenants of that phase (section 17). |
| **Personas** | The personas from section 6 who benefit most, as a list of P-NN identifiers. |
| **Rationale** | Why the requirement exists, tied to a persona need, a goal (G-NN) or a regulation. |
| **Acceptance criteria** | Two to four Given/When/Then items labelled `AC-<AREA>-<NNN>-<n>`, for example AC-WO-014-2. |
| **Dependencies** | Other requirement IDs (FR, NFR, DR, IR) that this requirement relies on or constrains. |
| **Notes** | Optional implementation guidance, defaults and limits. |

**Priority definitions.** *Must* means the phase cannot exit without it; the tenants of that phase cannot operate safely or lawfully without it, or a dependent Must requirement fails without it. *Should* means the capability is expected and is planned for the stated phase, but the phase may exit with a documented workaround if the capability slips by one phase. *Could* means the capability is desirable, is scheduled only when capacity allows, and may be removed from scope without a change request.

**Phase codes.** The four release phases are P0 Private Alpha (2027-01-11, code complete 2026-12-14), P1 Limited Availability (2027-04-05, code complete 2027-03-08), P2 General Availability for the US (2027-07-12, code complete 2027-06-14) and P3 Expansion (2027-11-01, code complete 2027-10-04). A requirement assigned to a phase is feature-flagged (NFR-MAINT-003) and ships dark before that phase if engineering is ready earlier.

**Goal annotations.** Where a requirement is called out in the register with a goal in parentheses, for example FR-WO-015 (goal G-05), that goal is the primary reason for its phase and priority. Otherwise the default trace for the area applies: FR-AST traces to G-03 and G-04; FR-WO traces to G-03, G-04 and G-05; FR-PM traces to G-03. The traceability matrix in section 19 restates these links.

**Common rules.** The following rules apply to every requirement in this section and are not repeated in each entry.

- All records are tenant-scoped (NFR-TEN-001). Identifiers are ULIDs with a type prefix, for example `ast_`, `wo_`, `pmd_` (DR-001). Human-facing numbers such as `WO-000123` come from per-tenant sequences (DR-002).
- Timestamps are stored in UTC and displayed in the time zone of the location or tenant (DR-003). Money is stored as integer minor units with an ISO 4217 currency code (DR-004).
- Every create, update and status change emits an event on the transactional outbox and is recorded in the audit log (FR-TEN-015, NFR-RET-006).
- Every list screen supports server-side search, sort and pagination, and every write operation is available through the web application, the mobile application where noted, and the public API from P2 (FR-INT-015).
- Permission checks are performed by authz-service and are identical on web, mobile and API (FR-IAM-016). Roles named in acceptance criteria refer to the twelve built-in roles in section 13.2.
- Soft-deleted records are recoverable for 30 days and then purged (DR-022).

### 9.2 Asset Registry (FR-AST)

#### 9.2.1 Overview

The asset registry is the foundation of the platform. An **asset** is any tracked unit: a powered vehicle, a non-powered asset such as a trailer, attachment or generator, or a piece of equipment. Each asset has a tenant-unique unit number (for example `T-1042`) painted on the unit and used by technicians and drivers every day. The asset-service owns assets, asset classes, asset groups, meters and meter readings, devices and device bindings.

Three design decisions shape this area. First, the asset registry carries the tenant's billing unit: powered assets are billed as billable vehicles (the highest count of active powered assets on any day of the billing period), and non-powered assets are billed at 40% of the plan's vehicle rate, so asset kind and status must be accurate and auditable (FR-BIL-002, FR-BIL-003). Second, meters are the clock for maintenance. Preventive maintenance due points are computed from odometer, engine hours and PTO hours, so every meter reading carries a source and an observation time, and bad readings are rejected before they distort PM schedules (FR-AST-008). Third, telematics devices are bound to assets over a time range rather than permanently, so device swaps and trailer moves preserve history (FR-AST-010).

The registry supports the platform limits: 12,000 assets (powered plus non-powered) per tenant, 60 locations per tenant and the tenant size bands S through XL (50 to 5,000 powered vehicles). Non-powered assets average 0.55 per powered vehicle across all tenants and 1.7 per powered vehicle for trucking tenants, so a 640-tractor trucking tenant such as Cardinal Freight Lines should expect more than 1,000 non-powered units alongside its tractors.

Asset status values are `active`, `in_shop`, `out_of_service`, `inactive` and `disposed`. The asset kind values are `powered`, `non_powered` and `equipment`. Meter types are `odometer` (miles), `engine_hours` and `pto_hours`. Meter reading sources are `telematics`, `dvir`, `fuel`, `manual` and `work_order`.

#### FR-AST-001 — Create and edit an asset

**Statement:** The system shall let an authorized user create an asset with a unit number, kind, asset class, make, model, model year, VIN (for vehicles), fuel type, home location and in-service date, and edit any of these fields later with a recorded history of changes.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-03, P-08

**Rationale:** Every other capability refers to an asset. Tenants must be able to enter a unit in under two minutes, and the record must survive edits with an audit trail because the asset history supports DOT recordkeeping (G-06) and billing.

**Acceptance criteria:**

- **AC-AST-001-1** Given a Fleet Manager on the new-asset form, When she enters a unit number that already exists in the tenant, Then the system rejects the save and names the existing asset in the error.
- **AC-AST-001-2** Given an asset of kind powered with a 17-character VIN, When the form is saved, Then the VIN is validated for length, character set and check digit, and an invalid VIN blocks the save with a specific message (DR-006).
- **AC-AST-001-3** Given an existing asset, When a user changes its model year, Then the audit log records actor, time, before value and after value (FR-TEN-015).

**Dependencies:** FR-AST-004, FR-AST-011, DR-001, DR-006, FR-IAM-006

**Notes:** Unit numbers are unique per tenant and case-insensitive, up to 20 characters. The VIN is optional for equipment and non-powered assets.

#### FR-AST-002 — Bulk import assets from CSV

**Statement:** The system shall import assets in bulk from a CSV file using a downloadable template, with a dry-run validation step that reports row-level errors before any record is created.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-08

**Rationale:** Design partners arrive with 155 to 910 vehicles in spreadsheets or a legacy system, and a Classic customer may bring thousands of units. Onboarding in 30 days or less for S and M tenants (SM-10) is not possible if assets are keyed one at a time.

**Acceptance criteria:**

- **AC-AST-002-1** Given a CSV of 10,000 valid assets, When the user confirms the import, Then all rows are created within 15 minutes (NFR-PERF-010).
- **AC-AST-002-2** Given a CSV with 40 invalid rows among 2,000, When the user runs the dry run, Then the system produces a downloadable error file listing row number, column and reason for each invalid row, and creates nothing.
- **AC-AST-002-3** Given a CSV that would take the tenant above 12,000 assets, When the dry run completes, Then the import is blocked with a message citing the tenant limit.

**Dependencies:** FR-AST-001, FR-AST-004, FR-INT-018, NFR-SCAL-005

**Notes:** Import is idempotent by unit number: a second import with an existing unit number updates the record only if the user selects "update existing".

#### FR-AST-003 — Decode VIN to populate make, model and year

**Statement:** The system shall decode a valid VIN through the VIN decoding service and pre-populate make, model, model year, GVWR and fuel type, leaving every decoded field editable.

**Priority:** Should

**Phase:** P0

**Personas:** P-01, P-02

**Rationale:** Decoding removes the most error-prone typing in onboarding and gives the OEM warranty lookup (FR-INT-011) and the fault catalog (FR-FLT-001) correct make and model data.

**Acceptance criteria:**

- **AC-AST-003-1** Given a valid VIN, When the user leaves the VIN field, Then make, model and model year are filled within 3 seconds.
- **AC-AST-003-2** Given the decoding service is unavailable, When the user saves the asset, Then the save succeeds and the asset is flagged "VIN not decoded" for a background retry.

**Dependencies:** FR-AST-001, IR-016

**Notes:** Decoded values are stored with their source so that a later manual edit is not overwritten by a retry.

#### FR-AST-004 — Define asset classes

**Statement:** The system shall let a Tenant Admin or Fleet Manager define asset classes with a name, VMRS equipment category, default service program and a DOT-regulated flag, and shall require every asset to belong to exactly one class.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-04

**Rationale:** Classes are how a fleet of 640 tractors, 1,100 trailers and mixed equipment is organized for PM programs, DVIR templates, reporting and cost analysis. The DOT-regulated flag decides which assets require DVIRs and annual inspections (FR-CMP-001, FR-CMP-011).

**Acceptance criteria:**

- **AC-AST-004-1** Given a new tenant, When provisioning completes, Then the tenant is seeded with a starter set of asset classes (for example Class 8 Tractor, Straight Truck, Pickup, Trailer, Forklift) that the tenant may rename or delete when unused.
- **AC-AST-004-2** Given a class with 30 assets, When a user tries to delete it, Then the system blocks deletion and offers to move the assets to another class.
- **AC-AST-004-3** Given a class whose default service program is set, When an asset is added to the class, Then the program is applied to the asset (FR-PM-003).

**Dependencies:** FR-PM-001, FR-PM-003, FR-CMP-001

**Notes:** Starter classes are data, not code, so tenants can change them without a release.

#### FR-AST-005 — Define static and rule-based asset groups

**Statement:** The system shall let users define asset groups either as a static list of assets or as a rule over asset fields (class, location, make, model year, status, custom fields), and shall recompute rule-based membership when asset data changes.

**Priority:** Should

**Phase:** P1

**Personas:** P-01, P-08

**Rationale:** Groups let a utility such as Pinecrest Electric Cooperative scope roles, reports and campaigns to "bucket trucks" or "units older than 8 years" without maintaining lists by hand. Groups are also an authorization scope (FR-IAM-008).

**Acceptance criteria:**

- **AC-AST-005-1** Given a rule-based group "Class 8 Tractor at Columbus North", When an asset moves to that location, Then it joins the group within 60 seconds.
- **AC-AST-005-2** Given a user whose role assignment is scoped to a group, When the group membership changes, Then that user's visible assets change on the next request.

**Dependencies:** FR-IAM-008, FR-WO-022, FR-AST-018

**Notes:** A group rule is limited to 10 conditions combined with AND/OR.

#### FR-AST-006 — Track asset lifecycle status

**Statement:** The system shall track each asset's status as active, in shop, out of service, inactive or disposed, record every change with actor, time and reason, and keep a status history per asset.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-04, P-05

**Rationale:** Status drives billing, dispatch safety and availability reporting. An out-of-service status is a safety control (G-06) and the status history is the basis for downtime measurement (FR-WO-018, G-04).

**Acceptance criteria:**

- **AC-AST-006-1** Given an active asset, When a work order is moved to In Progress, Then the asset status becomes in shop unless the asset is already out of service.
- **AC-AST-006-2** Given an asset marked out of service by a critical defect, When a user tries to set it to active, Then the system requires an open-defect certification or a Shop Supervisor override with a reason (FR-CMP-005).
- **AC-AST-006-3** Given any status change, When it is saved, Then a status history row is written with the previous status, new status, actor, source and reason (DR-010).

**Dependencies:** FR-WO-019, FR-CMP-005, DR-010, FR-BIL-002

**Notes:** Inactive assets are not billed and do not generate PM due items. Disposed assets are covered by FR-AST-015.

#### FR-AST-007 — Record manual meter readings

**Statement:** The system shall let users record a manual reading for an odometer, engine hour or PTO hour meter on an asset, with the observation date and time, and shall store the reading with source `manual`.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-02, P-05

**Rationale:** Not every unit has a telematics device (about 60,000 vehicles are connected at GA out of 120,000 planned by 2027-12-31). Tenants with trailers, equipment and older trucks depend on manual and work-order readings to keep PM schedules correct.

**Acceptance criteria:**

- **AC-AST-007-1** Given an asset with a last odometer of 118,400 miles, When a technician enters 118,950 on a work order, Then the reading is stored with source `work_order` and PM due points are recalculated (FR-PM-005).
- **AC-AST-007-2** Given a reading with an observation time in the future, When the user saves, Then the system rejects it.
- **AC-AST-007-3** Given an asset with no engine hour meter configured, When a user adds an engine hour reading, Then the system creates the meter on first use.

**Dependencies:** FR-AST-008, FR-WO-009, FR-PM-005, DR-008

**Notes:** Mobile users enter meter readings in the work order flow (FR-MOB-003).

#### FR-AST-008 — Validate meter readings and reject outliers

**Statement:** The system shall validate every incoming meter reading, from any source, and shall reject an odometer reading that is lower than the previous accepted reading, an odometer reading that implies more than 1,000 miles of travel per day, and an engine hour reading that implies more than 24 hours per day, recording each rejected reading with its rejection reason.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-02

**Rationale:** A single bad odometer reading can mark an asset overdue for every PM or hide a real due point, and PM compliance (G-03) is only trustworthy if meters are. Rejected readings are retained, not discarded, so staff can review them.

**Acceptance criteria:**

- **AC-AST-008-1** Given a last accepted odometer of 200,000 miles, When a reading of 199,000 arrives, Then the reading is stored with `is_rejected` true and reason "decreasing odometer", and no PM recalculation occurs.
- **AC-AST-008-2** Given a last accepted odometer reading 24 hours ago, When a reading arrives that is 1,400 miles higher, Then the reading is rejected with reason "exceeds 1,000 miles per day".
- **AC-AST-008-3** Given an engine hour reading that implies 30 hours in a 24-hour span, When it arrives, Then it is rejected with reason "exceeds 24 hours per day".
- **AC-AST-008-4** Given a tenant admin who confirms a rejected reading is correct after an odometer replacement, When she records a meter rollover with a reason, Then the system accepts the reading and starts a new baseline (DR-009).

**Dependencies:** FR-AST-007, FR-TEL-010, DR-009, FR-PM-005

**Notes:** The per-day limits are platform defaults and are not tenant-configurable in P0. A rejected telematics reading raises a data-quality indicator on the device (FR-TEL-013).

#### FR-AST-009 — Show consolidated meter history

**Statement:** The system shall show, per asset and meter, a consolidated history of accepted and rejected readings from all sources, with source, observed time and a chart of the value over time.

**Priority:** Should

**Phase:** P0

**Personas:** P-01, P-02

**Rationale:** When telematics, DVIR, fuel and manual readings disagree, staff need one place to see which reading was used and why. This is also the quickest way to diagnose a mis-bound device.

**Acceptance criteria:**

- **AC-AST-009-1** Given an asset with readings from telematics and a work order, When the user opens the meter history, Then readings are listed newest first with source and accepted or rejected state.
- **AC-AST-009-2** Given a date filter, When the user selects a 12-month range, Then the chart and list reflect that range.

**Dependencies:** FR-AST-008, FR-TEL-010, FR-INT-010

**Notes:** Telematics readings are summarized at one per day in the history view; the full series stays in the signal store.

#### FR-AST-010 — Bind telematics devices to assets

**Statement:** The system shall record the association between a telematics device and an asset as a device binding with a valid-from and valid-to time, shall allow only one active binding per device and one active binding per asset and vendor, and shall keep the full binding history.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-08

**Rationale:** Signals must land on the correct asset. Time-ranged bindings let a device move between assets (a trailer tracker, a replaced ELD) without corrupting historical readings, and they underpin telematics metering per tenant (FR-TEL-024).

**Acceptance criteria:**

- **AC-AST-010-1** Given a device bound to truck T-1042, When a user binds it to T-1077, Then the T-1042 binding ends at the change time and a new binding starts for T-1077.
- **AC-AST-010-2** Given a signal observed before a binding change, When it is processed late, Then it is attributed using the binding valid at the observation time.
- **AC-AST-010-3** Given an attempt to bind a device from another tenant, When the request is made, Then it is rejected (NFR-TEN-001).

**Dependencies:** FR-TEL-008, FR-TEL-009, FR-TEL-016, DR-021

**Notes:** Automatic binding by VIN is specified in FR-TEL-008. Manual binding is the fallback from the unmatched device queue.

#### FR-AST-011 — Assign assets to a home location

**Statement:** The system shall require each asset to have a home location, shall let users reassign it with an effective date, and shall use the home location for default work order location, labor rate, PM calendar and role scoping.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-03

**Rationale:** Multi-shop tenants such as Cardinal Freight Lines (4 shops) and Pinecrest Electric Cooperative (6 service centers) organize work, permissions and reports by location. A tenant may have up to 60 locations.

**Acceptance criteria:**

- **AC-AST-011-1** Given an asset homed at Columbus North, When a work order is created for it without an explicit location, Then the work order location defaults to Columbus North.
- **AC-AST-011-2** Given a location with assets, When an admin deactivates it, Then the system requires the assets to be reassigned first.

**Dependencies:** FR-TEN-004, FR-IAM-008, FR-WO-029

**Notes:** A work order may be performed at a location other than the asset's home location.

#### FR-AST-012 — Attach documents and photos to an asset

**Statement:** The system shall let users attach photos and documents (registration, insurance, manuals, warranty letters) to an asset, with a document type, optional expiry date and virus scanning on upload.

**Priority:** Should

**Phase:** P0

**Personas:** P-01, P-04

**Rationale:** Registration and insurance papers are kept in glove boxes and shared drives today. Attachments consume the tenant's storage allowance (25 GB Essentials, 250 GB Professional, 2 TB Enterprise).

**Acceptance criteria:**

- **AC-AST-012-1** Given a PDF of 12 MB, When a user uploads it, Then it is scanned, stored encrypted with the tenant's key and shown on the asset within 60 seconds (DR-018).
- **AC-AST-012-2** Given an upload that fails the virus scan, When the scan completes, Then the file is quarantined and the uploader is notified.

**Dependencies:** FR-CMP-015, DR-018, NFR-SEC-002, FR-BIL-012

**Notes:** Documents with an expiry date feed the expiry alerts in FR-CMP-014 from P1.

#### FR-AST-013 — Track non-powered assets and equipment

**Statement:** The system shall support assets of kind non-powered (trailers, attachments, generators) and equipment (forklifts, mowers, heavy equipment), each with its own classes, meters and PM programs, and shall flag non-powered assets for billing at 40% of the vehicle rate.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-02, P-08

**Rationale:** Trucking tenants average 1.7 non-powered assets per powered vehicle, and City of Harlow Bay runs 95 pieces of heavy equipment. A registry that handles only vehicles would leave a third or more of the maintenance workload outside the system.

**Acceptance criteria:**

- **AC-AST-013-1** Given a trailer, When it is created, Then it requires no engine meter and may use a time-based or mileage-by-link PM program.
- **AC-AST-013-2** Given a billing period with 500 powered and 800 non-powered assets, When usage is metered, Then the non-powered count is reported separately from the billable vehicle count (FR-BIL-003).

**Dependencies:** FR-AST-001, FR-AST-014, FR-BIL-002, FR-BIL-003

**Notes:** Equipment with engine hours (for example a forklift) is billed as powered.

#### FR-AST-014 — Link trailers and attachments to power units

**Statement:** The system shall let a user link a non-powered asset to a power unit for a time range, and shall attribute the power unit's mileage to the linked trailer for mileage-based PM and cost reporting.

**Priority:** Could

**Phase:** P2

**Personas:** P-01

**Rationale:** Trailer PM intervals and inspection costs are often defined in miles, but trailers have no odometer. Link-based mileage lets the fleet use the same PM engine for trailers.

**Acceptance criteria:**

- **AC-AST-014-1** Given trailer R-2210 linked to T-1042 for 6 days, When T-1042 travels 1,300 miles, Then R-2210 accrues 1,300 derived miles for the period.
- **AC-AST-014-2** Given two overlapping links for one trailer, When the second is saved, Then the system rejects it.

**Dependencies:** FR-AST-013, FR-AST-008, FR-PM-004

**Notes:** Derived trailer miles carry source `work_order` only when confirmed; otherwise they are stored as a derived series that is not subject to FR-AST-008.

#### FR-AST-015 — Record asset disposal

**Statement:** The system shall let a Fleet Manager dispose of an asset with a disposal date, reason and sale value, shall stop billing and PM generation for it, and shall retain its maintenance, DVIR and inspection records for at least 18 months after disposal and never less than the 7-year work order rule.

**Priority:** Must

**Phase:** P1

**Personas:** P-01, P-04

**Rationale:** 49 CFR 396.3 requires maintenance records to be kept for 1 year and 6 months after the vehicle leaves the carrier's control. The platform retains them for longer where the work order retention rule (7 years after closure) is longer.

**Acceptance criteria:**

- **AC-AST-015-1** Given an asset with open work orders, When a user attempts disposal, Then the system requires the work orders to be closed or canceled.
- **AC-AST-015-2** Given a disposed asset, When the next billing period starts, Then it is excluded from the billable vehicle high-water mark.
- **AC-AST-015-3** Given a disposed asset, When an auditor searches by VIN, Then its records remain searchable by users with compliance access (FR-CMP-019).

**Dependencies:** FR-CMP-019, NFR-RET-001, NFR-RET-009, FR-BIL-002

**Notes:** Disposal is reversible for 30 days by a Tenant Admin to correct mistakes.

#### FR-AST-016 — Show an asset health summary

**Statement:** The system shall show an asset summary page with current status, last meter readings, open work orders, open faults, open defects, PM due items, 12-month maintenance cost and a health indicator derived from these.

**Priority:** Should

**Phase:** P1

**Personas:** P-01, P-06

**Rationale:** Ray Delgado says "I have three screens telling me something is wrong." One page per unit that joins fault, work order and PM state removes that gap and supports G-04.

**Acceptance criteria:**

- **AC-AST-016-1** Given an asset with a critical open fault and an overdue PM, When the summary opens, Then the health indicator is red and lists both reasons.
- **AC-AST-016-2** Given the page loads for an asset with two years of history, When measured at p75, Then the largest contentful paint is within 2.5 seconds (NFR-PERF-003).

**Dependencies:** FR-FLT-009, FR-PM-006, FR-WO-030, FR-CMP-009

**Notes:** The health rule is documented on the page so that users can see why a unit is red or amber.

#### FR-AST-017 — Search and filter assets

**Statement:** The system shall provide asset search across unit number, VIN, make, model, plate and custom fields, with filters by class, location, status, group and kind, and shall return results within 400 ms at p95 on an index of 1M documents.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-02, P-03

**Rationale:** Technicians and managers locate units by partial unit number or the last six digits of a VIN, often on a phone.

**Acceptance criteria:**

- **AC-AST-017-1** Given a typed fragment "1042", When the user searches, Then units whose unit number contains "1042" appear first.
- **AC-AST-017-2** Given filters class=Trailer and status=in_shop, When applied, Then only matching assets are shown and the filter state is shareable by URL.

**Dependencies:** NFR-PERF-004, FR-AST-018, FR-WO-027

**Notes:** Search is served by the cell's OpenSearch `assets` index; the index is updated within 10 seconds of a change.

#### FR-AST-018 — Custom fields on assets

**Statement:** The system shall let a Tenant Admin define custom fields (text, number, date, pick list, yes/no) on assets, up to 25 per tenant, searchable and usable in reports and group rules.

**Priority:** Should

**Phase:** P2

**Personas:** P-08, P-06

**Rationale:** Utilities and municipalities track attributes such as grant funding source, cost center, radio ID or lift certification that the platform cannot anticipate.

**Acceptance criteria:**

- **AC-AST-018-1** Given a custom field "Cost center", When an admin defines it as a pick list, Then it is available on the asset form, the import template and the report builder (FR-ANL-012).
- **AC-AST-018-2** Given a custom field in use, When an admin deletes it, Then the system requires confirmation and keeps the values for 30 days.

**Dependencies:** FR-AST-005, FR-AST-017, FR-ANL-012

**Notes:** Custom fields are stored as typed JSON and are not billing-relevant.

### 9.3 Work Orders (FR-WO)

#### 9.3.1 Overview

A **work order** (WO) is the record of maintenance or repair work on one asset. It is the central record of the platform: faults, PM due items, DVIR defects, warranty claims and marketplace jobs all end in a work order, and cost, downtime and compliance reporting are all computed from it. Work orders are numbered per tenant as `WO-000123` and are owned by workorder-service.

A work order has a **type** (preventive, corrective, inspection defect, fault, campaign, outside repair, warranty), a **priority** and a **status**. Priorities are P1 Critical (unit down or safety issue), P2 High, P3 Normal and P4 Low. Each work order has one or more **lines**; a line is one task coded with VMRS system, assembly, component, reason for repair and work accomplished codes, and carries complaint, cause and correction text, labor entries and part lines. Costs roll up from lines to the work order as labor, parts and outside totals.

Three outcomes matter most to the business goals. Fault-created and defect-created work orders turn signals into action (G-05, G-06). Labor and parts logged against lines make cost per mile and downtime trustworthy (G-04). Labor logged from the mobile app, targeted at 80% of labor hours 90 days after go-live (SM-06), makes the whole record complete. Volume at full scale is about 9 work orders per powered vehicle per year, or 2.5M work orders per year at 280,000 vehicles (NFR-SCAL-004). Work orders and maintenance history are retained for 7 years after closure (NFR-RET-001).

#### 9.3.2 Work Order Status Model

A work order moves through eight statuses. Draft work orders are not visible to technicians and do not affect asset status. Open work orders are waiting to be scheduled or started. Scheduled means a date and location slot is set. In Progress means labor has started. On Hold carries a required hold reason: Waiting Parts, Waiting Vendor, Waiting Approval or Waiting Asset. Completed means the work is done and awaiting supervisor review. Closed is final for cost purposes; a closed work order may be reopened within 30 days by a Shop Supervisor or higher (FR-WO-012). Canceled work orders keep their history but accrue no cost.

Status transitions are enforced by workorder-service, which is authoritative for status, including for offline mobile clients (NFR-MOB-003). The permitted transitions are shown in Figure 9.3-1.

```mermaid
stateDiagram-v2
    [*] --> Draft
    [*] --> Open: auto-created (PM, fault, defect)
    Draft --> Open: submit
    Draft --> Canceled: discard
    Open --> Scheduled: schedule
    Open --> InProgress: start work
    Open --> OnHold: place on hold
    Open --> Canceled: cancel
    Scheduled --> InProgress: start work
    Scheduled --> Open: unschedule
    Scheduled --> OnHold: place on hold
    Scheduled --> Canceled: cancel
    InProgress --> OnHold: place on hold
    InProgress --> Completed: complete
    OnHold --> Open: hold reason cleared
    OnHold --> InProgress: resume
    OnHold --> Canceled: cancel
    Completed --> InProgress: send back for rework
    Completed --> Closed: supervisor review
    Closed --> Open: reopen within 30 days
    Canceled --> [*]
    Closed --> [*]
```

*Figure 9.3-1. Work order status model. The On Hold status requires one of four hold reasons (FR-WO-004). Closing requires supervisor review (FR-WO-011). Reopening is limited to 30 days after closure (FR-WO-012).*

The transition rules are summarized below.

| From | To | Who may perform | Conditions |
| --- | --- | --- | --- |
| Draft | Open | Technician, Shop Supervisor, Fleet Manager | Asset and at least one line or description present |
| Open or Scheduled | In Progress | Assigned Technician, Shop Supervisor | First labor timer starts, or explicit start |
| Any active status | On Hold | Technician, Shop Supervisor | Hold reason selected |
| On Hold | Open or In Progress | Technician, Shop Supervisor | Reason cleared or work resumed |
| In Progress | Completed | Technician, Shop Supervisor | All lines complete; completion meter captured |
| Completed | Closed | Shop Supervisor, Fleet Manager | Review done; cost snapshot taken |
| Closed | Open | Shop Supervisor, Fleet Manager | Within 30 days of closure; reason required |
| Any pre-completion status | Canceled | Shop Supervisor, Fleet Manager | Reason required; open labor timers stopped |

#### FR-WO-001 — Create a work order manually

**Statement:** The system shall let an authorized user create a work order by selecting an asset, type, priority and location, entering a description, and optionally adding lines, and shall assign the next per-tenant number in the form `WO-000123`.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-02

**Rationale:** Not all work arrives through automation. Walk-up repairs, driver reports and inspection findings begin as a manually created work order, and the number printed on the paper copy must be stable and unique within the tenant.

**Acceptance criteria:**

- **AC-WO-001-1** Given a Shop Supervisor creating a work order for T-1042, When she saves, Then the work order is created in Open status with the next number in the tenant sequence (DR-002).
- **AC-WO-001-2** Given two users saving work orders at the same moment, When both succeed, Then the numbers are distinct and gap-free except for rolled-back transactions.
- **AC-WO-001-3** Given an asset with status disposed, When a user selects it, Then the system blocks creation.

**Dependencies:** FR-AST-001, FR-WO-003, DR-002

**Notes:** The create form defaults location from the asset's home location (FR-AST-011).

#### FR-WO-002 — Add VMRS-coded lines to a work order

**Statement:** The system shall let users add lines to a work order, each coded with VMRS system, assembly, component, reason for repair and work accomplished codes, with a description and a status of its own.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-02

**Rationale:** VMRS coding is the industry standard for classifying maintenance and is the basis for cost analysis by system and component. Keisha Barnwell types the same codes repeatedly in Classic, so recent and favorite codes must be offered.

**Acceptance criteria:**

- **AC-WO-002-1** Given the VMRS code set, When a user types "air dryer", Then matching assemblies and components are suggested from the active code set version (DR-007).
- **AC-WO-002-2** Given a line with a reason for repair but no work accomplished code, When the work order is completed, Then the system requires the missing code.
- **AC-WO-002-3** Given a technician's last 20 codes, When she adds a line, Then those codes appear as quick picks.

**Dependencies:** DR-007, FR-WO-023, FR-INV-022

**Notes:** Lines on a PM work order are generated from the PM task list (FR-PM-007).

#### FR-WO-003 — Enforce the work order status lifecycle

**Statement:** The system shall enforce the work order status model in section 9.3.2, rejecting any transition not permitted for the user's role or the work order's state, and shall record each transition with actor, time and source.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-02

**Rationale:** Consistent statuses make cost, downtime and compliance reports comparable across shops. Server-side enforcement is also what lets offline mobile clients synchronize safely.

**Acceptance criteria:**

- **AC-WO-003-1** Given a Closed work order, When a Technician tries to set it to In Progress, Then the system rejects the change with a message naming the allowed path (reopen).
- **AC-WO-003-2** Given an offline technician who completed a work order that a supervisor canceled in the meantime, When the device syncs, Then the server status wins and the device shows the work order as Canceled with the technician's entries preserved.
- **AC-WO-003-3** Given any accepted transition, When it is saved, Then a `tw.workorder.status-changed.v1` event is published.

**Dependencies:** NFR-MOB-003, FR-MOB-008, FR-IAM-016

**Notes:** Status transitions are the only fields that are server-authoritative in conflict handling; free text fields use field-level last-writer-wins.

#### FR-WO-004 — Record hold reasons

**Statement:** The system shall require a hold reason when a work order is placed On Hold, limited to Waiting Parts, Waiting Vendor, Waiting Approval or Waiting Asset, and shall record the time spent in each hold reason.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-03

**Rationale:** Time on hold is the largest uncontrolled part of downtime. Walter Pruitt cannot cut stock-outs unless he can see how many repairs wait on parts; Ray Delgado needs the same for vendors.

**Acceptance criteria:**

- **AC-WO-004-1** Given a work order, When a user chooses On Hold without a reason, Then the transition is rejected.
- **AC-WO-004-2** Given a work order held for Waiting Parts for 18 hours, When it resumes, Then the hold duration is stored against that reason for downtime reporting (FR-ANL-005).
- **AC-WO-004-3** Given a work order with a part line short on stock, When the technician requests the part, Then the system proposes Waiting Parts as the hold reason.

**Dependencies:** FR-WO-018, FR-INV-004, FR-ANL-005

**Notes:** Waiting Asset is used when the asset is not available to the shop.

#### FR-WO-005 — Assign technicians to work order lines

**Statement:** The system shall let a Shop Supervisor assign one or more technicians to each work order line, and shall show each technician only the lines assigned to them in the assigned-work view unless they hold supervisor permissions.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-02

**Rationale:** Assignment drives each technician's day on mobile (FR-MOB-002) and produces labor-by-technician data for productivity reporting.

**Acceptance criteria:**

- **AC-WO-005-1** Given a line assigned to Keisha, When she opens her assigned work, Then the line appears; a different technician does not see it unless assigned.
- **AC-WO-005-2** Given a newly assigned technician, When the assignment is saved, Then a notification is queued (FR-NTF-001).
- **AC-WO-005-3** Given a technician without the required qualification tag on a regulated task, When assigned, Then the system warns the supervisor.

**Dependencies:** FR-MOB-002, FR-NTF-001, FR-IAM-008

**Notes:** Qualification tags are optional in P0 and mandatory only for tasks that tenants mark as requiring them.

#### FR-WO-006 — Log labor on a work order line

**Statement:** The system shall record labor entries on a line with technician, start time, end time or hours, and rate, from a timer, manual entry or import, and shall support overlapping entries by different technicians on the same line.

**Priority:** Must

**Phase:** P0

**Personas:** P-02, P-01

**Rationale:** Labor is the main cost and productivity measure. Today only 22% of labor hours are logged in the mobile app on Classic; the target is 80% at go-live plus 90 days (SM-06).

**Acceptance criteria:**

- **AC-WO-006-1** Given a running timer started on mobile, When the technician stops it, Then a labor entry with source `mobile` is saved with start, end and hours rounded per tenant setting.
- **AC-WO-006-2** Given a technician who works two lines simultaneously, When entries overlap, Then the system warns but allows the entry if the supervisor setting permits.
- **AC-WO-006-3** Given an offline labor entry, When the device syncs, Then it is appended without conflict, since labor entries are append-only (NFR-MOB-003).

**Dependencies:** FR-MOB-004, FR-WO-029, NFR-MOB-003

**Notes:** Hours are stored with two decimals. The default rounding is to the nearest 0.1 hour and is tenant-configurable.

#### FR-WO-007 — Issue parts to a work order line

**Statement:** The system shall let users issue parts from inventory to a work order line by scan or search, shall record quantity, location and unit cost at issue, and shall reduce stock at the issuing location.

**Priority:** Must

**Phase:** P0

**Personas:** P-02, P-03

**Rationale:** Parts cost is the second major component of repair cost. Issuing from the work order is how stock and cost stay accurate without a separate step.

**Acceptance criteria:**

- **AC-WO-007-1** Given a part with 4 on hand at Shop 2, When a technician issues 2 to a line, Then on hand is 2 and a part line with the weighted average cost at that moment is created (FR-INV-007).
- **AC-WO-007-2** Given a part with no stock and negative stock disallowed, When the technician tries to issue it, Then the system blocks the issue and offers the Waiting Parts hold (FR-INV-024).
- **AC-WO-007-3** Given a non-stock part, When a technician enters it by description and cost, Then it is recorded as a non-inventory part line.

**Dependencies:** FR-INV-004, FR-INV-005, FR-INV-024, FR-MOB-005

**Notes:** Return of unused parts is handled by FR-INV-006.

#### FR-WO-008 — Record complaint, cause and correction

**Statement:** The system shall capture complaint, cause and correction text on every work order line, and shall require all three before a line is marked complete on corrective work orders.

**Priority:** Must

**Phase:** P0

**Personas:** P-02, P-04

**Rationale:** The three-C narrative is the maintenance story a future technician, a warranty reviewer or a DOT auditor reads. It also supports repeat-repair analysis (FR-FLT-011).

**Acceptance criteria:**

- **AC-WO-008-1** Given a corrective line with an empty cause, When the technician marks it complete, Then the system blocks completion and highlights the field.
- **AC-WO-008-2** Given a PM line, When it is completed, Then complaint and cause are optional.
- **AC-WO-008-3** Given a line created from a fault event, When it opens, Then the complaint is prefilled from the fault description.

**Dependencies:** FR-WO-015, FR-MOB-003, FR-FLT-014

**Notes:** Voice-to-text entry is planned for mobile in P2 (FR-MOB-014).

#### FR-WO-009 — Capture meter readings at open and completion

**Statement:** The system shall capture odometer and engine hour readings when a work order is opened and when it is completed, store them as meter readings with source `work_order`, and submit them to meter validation.

**Priority:** Must

**Phase:** P0

**Personas:** P-02, P-01

**Rationale:** Work order readings keep meters current for assets without telematics and give PM completion a reliable meter value (FR-PM-011).

**Acceptance criteria:**

- **AC-WO-009-1** Given an asset with telematics, When a work order is opened, Then the latest telematics reading is prefilled and may be overwritten.
- **AC-WO-009-2** Given a completion reading lower than the opening reading, When the technician saves, Then validation rejects it (FR-AST-008).
- **AC-WO-009-3** Given a work order for a trailer, When it is opened, Then meter capture is skipped if the trailer has no meters.

**Dependencies:** FR-AST-007, FR-AST-008, FR-PM-011

**Notes:** The WorkOrder entity stores odometer and engine hours at open as fields for fast retrieval.

#### FR-WO-010 — Roll up work order cost

**Statement:** The system shall compute total labor, total parts and total outside cost for each work order from its lines, labor entries, part lines and vendor invoices, and shall update the totals within 5 seconds of any change.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-06

**Rationale:** Work order cost is the input to cost per mile, lifecycle analysis and budget control (G-04, G-07). Cost must be visible while the work is still in progress.

**Acceptance criteria:**

- **AC-WO-010-1** Given 3.5 hours at $92 and two parts at $41.10 and $18.60, When the totals are computed, Then labor is $322.00 and parts $59.70.
- **AC-WO-010-2** Given an outside repair line with a vendor invoice of $1,840, When the invoice is recorded, Then total outside cost shows $1,840.
- **AC-WO-010-3** Given a closed work order, When a price changes in the catalog, Then closed totals do not change.

**Dependencies:** FR-WO-006, FR-WO-007, FR-WO-020, FR-INV-007, DR-004

**Notes:** All amounts are integer cents with a currency code.

#### FR-WO-011 — Close a work order after supervisor review

**Statement:** The system shall require a Shop Supervisor or higher to review and close a Completed work order, shall snapshot labor, parts and outside cost at close, and shall make the work order read-only except for reopening.

**Priority:** Must

**Phase:** P0

**Personas:** P-01

**Rationale:** Closing makes the record final for accounting and compliance. The cost snapshot lets historical reports stay stable (DR-011).

**Acceptance criteria:**

- **AC-WO-011-1** Given a Completed work order with an open labor timer, When a supervisor tries to close, Then the system blocks closing until the timer is stopped.
- **AC-WO-011-2** Given a close action, When it succeeds, Then `closed_at` is recorded, a cost snapshot is stored and a `tw.workorder.closed.v1` event is published.
- **AC-WO-011-3** Given a tenant that sets "auto-close after 7 days", When a Completed work order passes 7 days, Then it is closed automatically without a supervisor review.

**Dependencies:** FR-WO-010, DR-011, FR-WO-012

**Notes:** Auto-close is off by default.

#### FR-WO-012 — Reopen a closed work order

**Statement:** The system shall let a Shop Supervisor or higher reopen a Closed work order within 30 days of closure with a mandatory reason, and shall retain the prior cost snapshot and the reopen event in history.

**Priority:** Should

**Phase:** P1

**Personas:** P-01

**Rationale:** Late invoices, missed parts and mistakes happen. A bounded reopen window keeps corrections possible without letting closed financial records drift.

**Acceptance criteria:**

- **AC-WO-012-1** Given a work order closed 29 days ago, When a Shop Supervisor reopens it with a reason, Then it returns to Open and the reopen is recorded.
- **AC-WO-012-2** Given a work order closed 31 days ago, When any user tries to reopen it, Then the system refuses and suggests creating a follow-up work order.
- **AC-WO-012-3** Given a Technician, When she tries to reopen, Then the action is not available.

**Dependencies:** FR-WO-011, FR-IAM-006

**Notes:** The 30-day window is a platform default and is not tenant-configurable.

#### FR-WO-013 — Create work orders from PM due items

**Statement:** The system shall create a work order from a PM due item, with lines and checklists from the PM task list, either automatically at the due-soon threshold or on demand by a user, and shall link the work order to the due item.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-02

**Rationale:** Automatic work orders remove the Monday spreadsheet rebuild of PM due lists described by Ray Delgado and move PM compliance toward 92% (G-03).

**Acceptance criteria:**

- **AC-WO-013-1** Given a PM due item that enters due soon, When auto-generation is on, Then a work order of type preventive is created with `source_ref` pm_due.
- **AC-WO-013-2** Given an existing open work order for the same due item, When generation runs again, Then no duplicate is created.
- **AC-WO-013-3** Given a created work order, When the technician opens it, Then the PM checklist appears as lines (FR-PM-016).

**Dependencies:** FR-PM-007, FR-PM-016, FR-WO-016

**Notes:** Generation rules are in FR-PM-007.

#### FR-WO-014 — Create work orders from DVIR defects

**Statement:** The system shall create or attach a work order for every reported DVIR defect that is major or out of service, link the work order to the defect, and set its priority from the defect severity.

**Priority:** Must

**Phase:** P0

**Personas:** P-04, P-05, P-02

**Rationale:** Anita Sorensen must prove every defect was repaired or certified as not needing repair before the next dispatch. A work order link on each defect is the chain of evidence (G-06).

**Acceptance criteria:**

- **AC-WO-014-1** Given a DVIR defect with severity out_of_service, When the DVIR is submitted, Then a P1 Critical work order of type inspection_defect is created within 60 seconds and linked to the defect.
- **AC-WO-014-2** Given an open work order for the same asset, When a major defect is reported, Then the system offers to attach the defect to that work order instead of creating a new one.
- **AC-WO-014-3** Given a minor defect, When the DVIR is submitted, Then no work order is created automatically and the defect appears in the review queue (FR-CMP-006).

**Dependencies:** FR-CMP-004, FR-CMP-006, FR-CMP-007, FR-WO-019

**Notes:** Routing rules for defects are specified in FR-CMP-006.

#### FR-WO-015 — Create work orders from fault events

**Statement:** The system shall create a work order from a fault event, automatically for critical faults where the tenant rule sets auto-create, within 90 seconds at p95 of the fault being classified, and shall link the work order and fault event in both directions.

**Priority:** Must

**Phase:** P0 (goal G-05)

**Personas:** P-01, P-02

**Rationale:** At least 60% of critical faults must lead to a work order or recorded dismissal within 4 business hours (G-05, SM-05). Automatic creation is the shortest path.

**Acceptance criteria:**

- **AC-WO-015-1** Given a critical fault on T-1042 and a rule with auto-create enabled, When the fault event opens, Then a work order of type fault is created at the rule's priority within 90 seconds (NFR-PERF-007).
- **AC-WO-015-2** Given a fault event that is already linked to a work order, When further occurrences arrive, Then no new work order is created and the occurrence count increases.
- **AC-WO-015-3** Given a fault dismissed by a user, When the dismissal is recorded, Then any auto-created Draft work order is canceled.

**Dependencies:** FR-FLT-003, FR-FLT-006, FR-FLT-007, NFR-PERF-007

**Notes:** Fault event handling and rule logic belong to fault-service (section 11.2).

#### FR-WO-016 — Merge open work orders for the same asset

**Statement:** The system shall let a Shop Supervisor merge two or more open work orders for the same asset into one, moving lines, labor, parts and attachments to the surviving work order and keeping the merged numbers as references.

**Priority:** Should

**Phase:** P1

**Personas:** P-01

**Rationale:** An asset in the shop for a PM may also have a fault and a defect. One visit should be one work order to avoid duplicate downtime and cost.

**Acceptance criteria:**

- **AC-WO-016-1** Given three open work orders on one asset, When a supervisor merges two into the first, Then all lines are on the surviving work order and the merged ones show status Canceled with a merge reference.
- **AC-WO-016-2** Given work orders on different assets, When a supervisor attempts a merge, Then the system refuses.

**Dependencies:** FR-PM-008, FR-WO-013, FR-WO-014, FR-WO-015

**Notes:** Merging is not allowed when labor has been logged against more than one of the work orders.

#### FR-WO-017 — Shop scheduling board

**Statement:** The system shall provide a scheduling board per location showing work orders by day and bay or technician, with drag-and-drop scheduling, capacity indicators and unscheduled work in a side list.

**Priority:** Should

**Phase:** P1

**Personas:** P-01

**Rationale:** Shop supervisors plan the day from a whiteboard or a spreadsheet. A board connected to work orders and PM forecasts closes the loop between PM planning and execution.

**Acceptance criteria:**

- **AC-WO-017-1** Given an unscheduled work order, When a supervisor drags it to Tuesday in Bay 3, Then the status becomes Scheduled with `scheduled_for` set.
- **AC-WO-017-2** Given a technician with 8 hours of capacity and 11 hours assigned for the day, When the board renders, Then the day is flagged over capacity.

**Dependencies:** FR-PM-014, FR-PM-013, FR-WO-005

**Notes:** Capacity uses the technician's shift hours defined at the location.

#### FR-WO-018 — Track downtime per work order

**Statement:** The system shall record asset downtime for each work order, from the time the asset becomes unavailable to the time it is returned to service, split by hold reason and in-shop time.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-06

**Rationale:** Downtime is the key outcome measure behind G-04, a 20% cut in unplanned downtime within 12 months of go-live. It must be measured from the work order, not estimated.

**Acceptance criteria:**

- **AC-WO-018-1** Given a P1 work order that sets the asset out of service at 08:10 and is completed at 16:40, When the asset returns to active, Then 8 hours 30 minutes of downtime is recorded.
- **AC-WO-018-2** Given a preventive work order scheduled in advance, When the downtime is recorded, Then it is labeled planned; corrective downtime is labeled unplanned.
- **AC-WO-018-3** Given a hold of 6 hours for Waiting Parts, When downtime is reported, Then the 6 hours appear under that reason.

**Dependencies:** FR-WO-004, FR-WO-019, FR-AST-006, FR-ANL-005

**Notes:** Downtime uses asset status history (DR-010) and hold history together.

#### FR-WO-019 — Set an asset out of service from a work order

**Statement:** The system shall let a Technician, Shop Supervisor or Fleet Manager mark an asset out of service from a work order with a reason, shall block dispatch status for that asset, and shall require an explicit return-to-service action that records who authorized it.

**Priority:** Must

**Phase:** P0 (goal G-06)

**Personas:** P-04, P-05, P-01

**Rationale:** Out-of-service control is a safety obligation. Luis Ortega must not take a truck with a critical defect, and Anita Sorensen must be able to show who released it.

**Acceptance criteria:**

- **AC-WO-019-1** Given an asset set out of service from a work order, When a driver opens it for a DVIR, Then the app warns that the unit is out of service.
- **AC-WO-019-2** Given an out-of-service asset with a linked critical defect, When the work order is completed, Then return to service requires a recorded defect certification (FR-CMP-007).
- **AC-WO-019-3** Given a return to service, When it is confirmed, Then actor, time and reason are stored in the status history.

**Dependencies:** FR-AST-006, FR-CMP-005, FR-CMP-007, FR-WO-018

**Notes:** The out-of-service flag is also set by FR-CMP-005.

#### FR-WO-020 — Outside repair work orders

**Statement:** The system shall support work orders of type outside repair that record the vendor, a purchase order or quote reference, vendor invoice and outside cost, and shall track the work from sent to returned.

**Priority:** Must

**Phase:** P1

**Personas:** P-01, P-07

**Rationale:** Cardinal Freight Lines spends about $2.1M a year on outside repairs. These jobs must be tracked in the same record as in-house work, so cost and downtime for a unit are complete.

**Acceptance criteria:**

- **AC-WO-020-1** Given an outside repair work order with vendor Fontaine Diesel and Tire, When the vendor invoice is recorded for $1,840, Then outside cost is $1,840 and the work order total includes it.
- **AC-WO-020-2** Given an outside repair work order, When the asset is sent out, Then the hold reason Waiting Vendor is set automatically.
- **AC-WO-020-3** Given a PO linked to the work order, When goods or services are received, Then the receipt appears on the work order.

**Dependencies:** FR-PUR-002, FR-PUR-009, FR-MKT-009, FR-WO-010

**Notes:** From P2, work orders created by accepting a marketplace quote use this type (FR-MKT-009).

#### FR-WO-021 — Warranty work orders and recovery tracking

**Statement:** The system shall let users mark a work order as warranty work, record the warranty source (OEM, component supplier, extended plan), the claim amount and the recovered amount, and report on unrecovered warranty cost.

**Priority:** Should

**Phase:** P2

**Personas:** P-02, P-06

**Rationale:** Warranty recovery is money tenants leave unclaimed when notes and photos are not tied to a claim. Keisha Barnwell wants to attach photos of failed parts for warranty.

**Acceptance criteria:**

- **AC-WO-021-1** Given a work order marked warranty, When the user saves, Then claim fields and a recovery status (not filed, filed, approved, denied, paid) are available.
- **AC-WO-021-2** Given a work order with photos of a failed part, When a claim is prepared, Then the photos are available to attach.

**Dependencies:** FR-INT-011, FR-INT-012, FR-ANL-024, FR-WO-024

**Notes:** Automated claim submission to OEM portals is specified in FR-INT-012 and FR-INT-013 at P3.

#### FR-WO-022 — Campaign and recall work orders across many assets

**Statement:** The system shall let a Fleet Manager create a campaign that generates one work order per selected asset or asset group from a shared template, and shall show campaign progress as completed over total.

**Priority:** Should

**Phase:** P2

**Personas:** P-01, P-03

**Rationale:** Recalls and fleet-wide retrofits (a software update, a lift certification, a seasonal conversion) otherwise rely on spreadsheets and are easy to miss.

**Acceptance criteria:**

- **AC-WO-022-1** Given a recall affecting 84 units selected by rule, When the campaign is launched, Then 84 work orders of type campaign are created.
- **AC-WO-022-2** Given a campaign in progress, When the manager opens it, Then it shows counts by status and units not yet started.

**Dependencies:** FR-AST-005, FR-WO-023, FR-ANL-001

**Notes:** Campaign work orders may be generated in batches of 500 to avoid flooding the shop board.

#### FR-WO-023 — Work order templates and standard jobs

**Statement:** The system shall let a Tenant Admin or Fleet Manager define templates for common jobs with pre-coded lines, estimated hours, standard parts and checklists, and apply them when creating or editing a work order.

**Priority:** Should

**Phase:** P1

**Personas:** P-01, P-02

**Rationale:** Standard jobs speed entry, improve coding consistency and give a baseline for labor time comparison.

**Acceptance criteria:**

- **AC-WO-023-1** Given a template "Brake chamber replacement", When applied, Then the lines, standard hours and part suggestions are added.
- **AC-WO-023-2** Given a template change, When saved, Then existing work orders created from it are unchanged.

**Dependencies:** FR-WO-002, FR-INV-015, FR-PM-016

**Notes:** Kits of parts are specified in FR-INV-015.

#### FR-WO-024 — Attach photos and files to work orders

**Statement:** The system shall let users attach photos and files to a work order or a work order line, up to 12 photos per line compressed to no more than 4 MB each, uploaded in the background, and shall store them encrypted with the tenant's key.

**Priority:** Must

**Phase:** P0

**Personas:** P-02, P-01

**Rationale:** Photos prove condition and support warranty. Limits match the mobile offline design (NFR-MOB-004).

**Acceptance criteria:**

- **AC-WO-024-1** Given a technician offline in a bay, When she adds three photos to a line, Then they are held on the device and uploaded when connectivity returns.
- **AC-WO-024-2** Given a 13th photo on one line, When she attempts to add it, Then the system refuses with the limit message.
- **AC-WO-024-3** Given a file above 25 MB on web, When uploaded, Then it is rejected with a size message.

**Dependencies:** FR-MOB-006, NFR-MOB-004, DR-018, NFR-SEC-002

**Notes:** Storage counts toward the plan's attachment allowance.

#### FR-WO-025 — Comments and mentions on work orders

**Statement:** The system shall provide a threaded comment stream on each work order, with @mentions that notify the mentioned users and with comments retained in the audit history.

**Priority:** Should

**Phase:** P1

**Personas:** P-01, P-02, P-03

**Rationale:** Parts coordinators and technicians coordinate by phone and text today. Keeping that conversation on the work order preserves context.

**Acceptance criteria:**

- **AC-WO-025-1** Given a comment that mentions @walter, When it is posted, Then Walter receives an in-app notification (FR-NTF-005).
- **AC-WO-025-2** Given a comment posted, When a user tries to edit it after 15 minutes, Then the edit is disallowed; a correction must be a new comment.

**Dependencies:** FR-NTF-005, FR-NTF-001

**Notes:** Comments are visible to all users who can view the work order.

#### FR-WO-026 — Print a work order or save it as PDF

**Statement:** The system shall render a work order as a printable document and PDF, including header, asset, lines, labor, parts, complaint, cause and correction, signatures and totals, with tenant branding where configured.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-04

**Rationale:** Many shops still need paper in the bay, and auditors ask for printed records.

**Acceptance criteria:**

- **AC-WO-026-1** Given a work order with 12 lines, When printed, Then all lines appear and the layout fits Letter paper.
- **AC-WO-026-2** Given a Spanish-language tenant user, When she prints, Then fixed labels print in Spanish (NFR-I18N-001).

**Dependencies:** FR-TEN-006, NFR-I18N-001, FR-MOB-024

**Notes:** Rendering is on the server and is the same on web and API.

#### FR-WO-027 — Search, filter and save work order views

**Statement:** The system shall provide work order search by number, asset, description, VMRS code and technician, filters by status, type, priority, location and date range, and saved views that can be shared with a role or location.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-03

**Rationale:** A fleet of 640 tractors can have thousands of open and recent work orders. Supervisors work from saved views such as "P1 and P2 open at Columbus North".

**Acceptance criteria:**

- **AC-WO-027-1** Given an index of 1M documents, When a user searches, Then results return within 400 ms at p95 (NFR-PERF-004).
- **AC-WO-027-2** Given a saved view shared with the Shop Supervisor role, When a supervisor opens it, Then it shows only work orders within her location scope.

**Dependencies:** NFR-PERF-004, FR-AST-017, FR-IAM-008

**Notes:** Search is served by the cell's `workorders` index.

#### FR-WO-028 — Bulk update work orders

**Statement:** The system shall let a Shop Supervisor select up to 200 work orders in a list and apply a bulk change to priority, assignee, scheduled date or status where the transition is permitted, and shall report which items succeeded and which failed.

**Priority:** Could

**Phase:** P2

**Personas:** P-01

**Rationale:** Seasonal conversions and campaign cleanups require repetitive changes.

**Acceptance criteria:**

- **AC-WO-028-1** Given 50 selected work orders, When the supervisor reassigns them, Then the result lists 50 successes or the specific failures.
- **AC-WO-028-2** Given a selection including a Closed work order, When a priority change is applied, Then the closed item is skipped and reported.

**Dependencies:** FR-WO-003, FR-WO-027

**Notes:** Bulk actions are audited as individual changes.

#### FR-WO-029 — Labor rates by location and technician

**Statement:** The system shall let a Tenant Admin define labor rates by location, with optional overrides by technician, and shall apply the rate in effect when labor is logged, preserving the rate on the entry.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-06

**Rationale:** Shops charge different internal rates, and outside labor (vendors) differs again. A rate captured at log time keeps historical cost stable when rates change.

**Acceptance criteria:**

- **AC-WO-029-1** Given a location rate of $92 per hour, When a labor entry is saved, Then `rate_cents` equals 9200 on the entry.
- **AC-WO-029-2** Given a technician override of $105, When that technician logs labor, Then the override applies.
- **AC-WO-029-3** Given a rate change on 2027-03-01, When viewing a labor entry from 2027-02-20, Then the rate remains the old value.

**Dependencies:** FR-TEN-004, FR-WO-006, FR-WO-010, DR-004

**Notes:** Location labor rate is a field on the Location entity.

#### FR-WO-030 — Work order history per asset

**Statement:** The system shall show a complete work order history for each asset, including closed and canceled work orders and migrated Classic history, filterable by type, VMRS system and date, and exportable.

**Priority:** Must

**Phase:** P0 (goal G-06)

**Personas:** P-04, P-01, P-02

**Rationale:** Maintenance records for regulated assets must be producible on demand. Technicians use history to avoid repeating a repair and to spot repeat failures.

**Acceptance criteria:**

- **AC-WO-030-1** Given an asset with 120 work orders over 5 years, When the history opens, Then the first page renders within the web performance target (NFR-PERF-003).
- **AC-WO-030-2** Given a Read-Only Auditor with time-boxed access, When she opens an asset history, Then she can view but not edit it.
- **AC-WO-030-3** Given migrated Classic work orders, When viewed, Then they are labeled as migrated and show their original numbers (FR-MIG-009).

**Dependencies:** FR-CMP-018, FR-MOB-017, FR-MIG-009, NFR-RET-001

**Notes:** Mobile shows 12 months of history for assigned assets offline (NFR-MOB-002).

### 9.4 Preventive Maintenance (FR-PM)

#### 9.4.1 Overview

Preventive maintenance (PM) is scheduled service by meter, time or both. pm-service owns service programs, PM schedules and PM due items, calculates due points from meter readings and dates, and generates work orders through Temporal workflows. A **service program** is a set of PM schedules applied to an asset class (for example "Class 8 Tractor — Severe Duty"). A **PM schedule** is one recurring service with its interval in miles, engine hours and days and its task list. A **PM due item** is the instance of a schedule for one asset, with status upcoming, due soon, due, overdue, completed or skipped.

PM is the primary lever on goal G-03: raising tenant PM on-time compliance from a 71% baseline to at least 92% within 6 months of go-live (SM-04). It also reduces unplanned downtime (G-04) because a missed PM becomes a corrective repair. PM compliance is the number of PMs completed on time divided by the number that came due in the period, and the platform computes it identically everywhere it is shown (FR-PM-012, FR-ANL-004).

Intervals can be set by miles, engine hours, PTO hours and days. When more than one interval is defined, the PM is due at whichever comes first. PM due points are recalculated within 5 minutes of a new meter reading (NFR-PERF-008).

#### 9.4.2 Due Calculation Rules

The following rules apply to every PM due item. They are normative for FR-PM-004 through FR-PM-012 and for the PM compliance report.

| Rule | Definition |
| --- | --- |
| Due point | For each interval, the meter value or date at last completion plus the interval. The due point of the PM is the earliest of its interval due points ("whichever comes first"). |
| Baseline | The meter values and date recorded when the PM was last completed. For a new asset, the in-service meter values and date, or a baseline entered at onboarding. |
| Projected due date | For a meter-based due point, the date on which the meter is projected to reach it, using the average daily usage over the previous 30 days. Recomputed on each accepted meter reading. |
| Due-soon threshold | Default 10% of the interval or 7 days before the due point, whichever is larger in distance. Configurable per schedule (`due_soon_pct`). |
| Tolerance | Default 5% of the meter interval or 3 calendar days past the due point. Configurable per schedule (`tolerance_pct`). |
| Status: upcoming | Before the due-soon threshold. |
| Status: due soon | Within the due-soon threshold and before the due point. |
| Status: due | At or past the due point and within tolerance. |
| Status: overdue | Past the due point plus tolerance. |
| On time | Completed no later than the due point plus tolerance. Completion after that is late and counts against compliance. |
| Compliance | PMs completed on time divided by PMs that came due in the period, where a PM came due if its due point fell in the period. Skipped PMs with an approved reason are excluded; skipped PMs without one count as not on time. |

For example, a 25,000-mile tractor PM completed at 100,000 miles has a due point of 125,000 miles. With default values the due-soon threshold begins at 122,500 miles (10% of the interval), tolerance is 1,250 miles (5%), and the PM is overdue after 126,250 miles. If the schedule also has a 180-day interval and 180 days pass first, the date interval controls.

#### FR-PM-001 — Define service programs

**Statement:** The system shall let a Fleet Manager or Tenant Admin define service programs with a name, description and a set of PM schedules, and shall version programs so that changes apply to future due items without altering completed ones.

**Priority:** Must

**Phase:** P0

**Personas:** P-01

**Rationale:** Programs encode a fleet's maintenance policy by class and duty cycle. Versioning protects compliance history when the policy changes.

**Acceptance criteria:**

- **AC-PM-001-1** Given a program "Class 8 Tractor — Severe Duty" with three schedules, When saved, Then it is available for assignment to asset classes.
- **AC-PM-001-2** Given a program edited after assets have completed PMs, When the edit is saved, Then completed due items keep the version under which they were done.

**Dependencies:** FR-AST-004, FR-PM-002, FR-PM-018

**Notes:** New tenants may start from an OEM-recommended library from P2 (FR-PM-018).

#### FR-PM-002 — Define PM schedules with meter and time intervals

**Statement:** The system shall let users define a PM schedule with an interval in miles, engine hours, PTO hours and days (any combination), a due-soon percentage, a tolerance percentage and a task list, and shall apply "whichever comes first" when several intervals are set.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-02

**Rationale:** Real fleets mix mileage and hour intervals: a refuse truck by engine hours and days, a tractor by miles and days.

**Acceptance criteria:**

- **AC-PM-002-1** Given a schedule of 25,000 miles or 180 days, When the asset reaches 180 days first, Then the PM is due on day 180.
- **AC-PM-002-2** Given a schedule with no interval set, When saved, Then the system rejects it.
- **AC-PM-002-3** Given defaults left blank, When saved, Then due-soon is 10% or 7 days and tolerance is 5% or 3 days.

**Dependencies:** FR-PM-001, FR-PM-004, FR-PM-006

**Notes:** The PmSchedule entity stores intervals as `interval_miles`, `interval_engine_hours` and `interval_days`.

#### FR-PM-003 — Apply service programs to asset classes and assets

**Statement:** The system shall apply a service program to an asset class, shall let a user override the program on a single asset, and shall create PM due items for every asset the program covers.

**Priority:** Must

**Phase:** P0

**Personas:** P-01

**Rationale:** Programs apply to hundreds of assets, but exceptions are common (a unit under warranty, a spare).

**Acceptance criteria:**

- **AC-PM-003-1** Given a program applied to 300 tractors, When confirmed, Then 300 sets of due items are created within 5 minutes.
- **AC-PM-003-2** Given an asset with an override, When the class program changes, Then the override remains.
- **AC-PM-003-3** Given an asset moved to a new class, When saved, Then due items from the old program are closed as not applicable and the new program applies.

**Dependencies:** FR-AST-004, FR-PM-001, FR-PM-004

**Notes:** Baselines for new due items come from the last known completion, or the asset's current meters.

#### FR-PM-004 — Calculate PM due points

**Statement:** The system shall calculate for each PM due item a due point per interval and an overall due point and projected due date, according to the rules in section 9.4.2.

**Priority:** Must

**Phase:** P0

**Personas:** P-01

**Rationale:** Correct due points are the foundation of PM compliance. The rules must be explicit and consistent across web, mobile and reports.

**Acceptance criteria:**

- **AC-PM-004-1** Given a last completion at 100,000 miles and a 25,000-mile interval, When due is calculated, Then the meter due point is 125,000 miles.
- **AC-PM-004-2** Given an asset averaging 200 miles per day over 30 days, When the PM has 4,000 miles left, Then the projected due date is 20 days out.
- **AC-PM-004-3** Given an asset with no usage history, When projection is requested, Then the projected date is blank and the date interval alone controls.

**Dependencies:** FR-PM-002, FR-AST-007, FR-PM-005

**Notes:** Projections do not affect status; status uses actual meters and dates.

#### FR-PM-005 — Recalculate due points on new meter readings

**Statement:** The system shall recalculate PM due points and statuses for an asset within 5 minutes of each accepted meter reading from any source, and shall ignore rejected readings.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-02

**Rationale:** Telematics readings arrive continuously. Without prompt recalculation, due lists lag behind the vehicle and notifications fire late (NFR-PERF-008).

**Acceptance criteria:**

- **AC-PM-005-1** Given a telematics reading that moves a tractor within the due-soon threshold, When processed, Then its status becomes due soon within 5 minutes.
- **AC-PM-005-2** Given a rejected reading, When it arrives, Then no recalculation occurs (FR-AST-008).
- **AC-PM-005-3** Given 5,000 readings arriving in one minute, When processed, Then each asset is recalculated at most once per minute.

**Dependencies:** FR-AST-008, FR-TEL-010, NFR-PERF-008

**Notes:** pm-service consumes `tw.asset.meter-recorded.v1`.

#### FR-PM-006 — Apply due-soon and overdue thresholds

**Statement:** The system shall set PM due item statuses to upcoming, due soon, due and overdue from the thresholds in section 9.4.2, and shall let a schedule override the default due-soon and tolerance values.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-04

**Rationale:** Thresholds create the planning window and the grace period that PM compliance depends on.

**Acceptance criteria:**

- **AC-PM-006-1** Given default thresholds and a 10,000-mile interval, When the asset is 900 miles from the due point, Then the status is due soon.
- **AC-PM-006-2** Given a due point passed by 300 miles with tolerance 500 miles, When evaluated, Then the status is due, not overdue.
- **AC-PM-006-3** Given a schedule override of 15% due-soon, When saved, Then new evaluations use it.

**Dependencies:** FR-PM-004, FR-PM-020

**Notes:** Status changes publish `tw.pm.due-soon.v1`, `tw.pm.due.v1` and `tw.pm.overdue.v1`.

#### FR-PM-007 — Generate PM work orders automatically

**Statement:** The system shall generate a work order for a PM due item when it reaches due soon, unless the tenant has chosen generation at due, with lines and checklist from the schedule's task list, and shall prevent duplicate generation.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-02

**Rationale:** Work order generation removes the weekly spreadsheet work and is the largest single contributor to higher PM compliance (G-03).

**Acceptance criteria:**

- **AC-PM-007-1** Given auto-generation at due soon, When an item reaches that status, Then a preventive work order is created linked to the item.
- **AC-PM-007-2** Given a generated work order that is later canceled, When the item remains due, Then a new work order is generated at the next evaluation only if the user chooses.
- **AC-PM-007-3** Given a tenant with manual generation, When a user selects items in the PM list, Then work orders are created on demand (FR-WO-013).

**Dependencies:** FR-WO-013, FR-PM-016, FR-PM-006

**Notes:** Generation runs as a Temporal workflow and is retried on failure.

#### FR-PM-008 — Combine PMs due together into one work order

**Statement:** The system shall offer to combine PM due items for the same asset that come due within a configurable window (default 14 days) into one work order with all their lines.

**Priority:** Should

**Phase:** P1

**Personas:** P-01

**Rationale:** An oil service and a brake inspection that are a week apart should be one shop visit to reduce downtime (G-04).

**Acceptance criteria:**

- **AC-PM-008-1** Given two items due 6 days apart, When generation runs, Then one work order contains both sets of lines.
- **AC-PM-008-2** Given the combined work order is completed, When it closes, Then both items are completed with the same meter and date.

**Dependencies:** FR-WO-016, FR-PM-009, FR-PM-011

**Notes:** Combining uses the earlier due date as the work order target.

#### FR-PM-009 — Nested PM services (A, B and C services)

**Statement:** The system shall support nested services, where a higher service includes the tasks of lower ones (for example a C service includes B and A), and completing a higher service shall reset the intervals of the lower services it includes.

**Priority:** Should

**Phase:** P1

**Personas:** P-01, P-02

**Rationale:** Trucking and municipal fleets run A, B and C services at multiples of a base interval. Without nesting, both the A and the C service come due at the same time.

**Acceptance criteria:**

- **AC-PM-009-1** Given an A service every 12,500 miles and a C service every 50,000 miles, When the unit reaches 50,000, Then a single work order for the C service is generated that includes the A tasks.
- **AC-PM-009-2** Given the C service is completed, When complete, Then the A service due point resets.

**Dependencies:** FR-PM-002, FR-PM-008, FR-PM-011

**Notes:** Nesting is defined on the schedule as "includes" relationships.

#### FR-PM-010 — Skip or defer a PM with a reason

**Statement:** The system shall let a Shop Supervisor skip or defer a PM due item with a mandatory reason, a new target (for deferral), and an optional approval, and shall report skips and deferrals separately in PM compliance.

**Priority:** Must

**Phase:** P0

**Personas:** P-01

**Rationale:** Units sold, parked for the season or in extended repair should not hurt compliance. Unexplained skips must remain visible.

**Acceptance criteria:**

- **AC-PM-010-1** Given an asset parked for winter, When a supervisor skips the item with reason "seasonal storage", Then it is excluded from the compliance count.
- **AC-PM-010-2** Given a deferral by 500 miles, When saved, Then the due point is shifted for that item only and the deferral is recorded.
- **AC-PM-010-3** Given a tenant that requires Fleet Manager approval for deferral, When a supervisor defers, Then the item shows pending approval until approved.

**Dependencies:** FR-PM-012, FR-IAM-006

**Notes:** A deferral cannot exceed one full tolerance window without approval.

#### FR-PM-011 — Record PM completion and reset the interval

**Statement:** The system shall record PM completion when its work order is completed, using the meters and date at completion, mark the due item completed as on time or late, and create the next due item from the new baseline.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-02

**Rationale:** Completion resets the clock. The on-time flag is the numerator of PM compliance (G-03).

**Acceptance criteria:**

- **AC-PM-011-1** Given a PM done at 125,100 miles with a due point of 125,000 and tolerance 1,250, When the work order completes, Then the item is completed on time and the next due point is 150,100.
- **AC-PM-011-2** Given a PM completed 6 days after the due date with a 3-day tolerance, When recorded, Then it is marked late.
- **AC-PM-011-3** Given a PM whose checklist has a failed item, When the PM completes, Then the completion is recorded and a follow-up corrective work order is offered (FR-PM-016).

**Dependencies:** FR-WO-009, FR-PM-004, FR-PM-016

**Notes:** `completed_on_time` is stored on the PmDueItem and published in `tw.pm.completed.v1`.

#### FR-PM-012 — Calculate PM on-time compliance

**Statement:** The system shall calculate PM compliance as PMs completed on time divided by PMs that came due in the period, for any asset, class, group, location or tenant, and shall use a single calculation for all dashboards and reports.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-06

**Rationale:** The goal of raising compliance from 71% to at least 92% (G-03) is measured by this calculation (SM-04). One definition prevents disputes between reports.

**Acceptance criteria:**

- **AC-PM-012-1** Given 100 PMs that came due in March, 88 completed on time, 6 late and 6 open, When compliance is computed, Then it is 88%.
- **AC-PM-012-2** Given 4 PMs skipped with an approved reason, When compliance is computed, Then they are excluded from the 100.
- **AC-PM-012-3** Given a drill-down request from the compliance figure, When clicked, Then the list of contributing due items is shown (FR-ANL-021).

**Dependencies:** FR-ANL-004, FR-PM-010, FR-PM-011, FR-ANL-021

**Notes:** Computed in analytics-service from pm-service events; dashboards refresh within 5 minutes.

#### FR-PM-013 — Forecast PMs for the next 90 days

**Statement:** The system shall forecast PMs expected to come due in the next 90 days by asset, location and week, using projected due dates, with the labor hours and parts expected from the schedule's task list.

**Priority:** Should

**Phase:** P1

**Personas:** P-01, P-03

**Rationale:** Ray Delgado plans PM work a week ahead; Walter Pruitt needs the parts forecast to avoid stock-outs.

**Acceptance criteria:**

- **AC-PM-013-1** Given a forecast request, When opened, Then due items are grouped by week with total estimated hours.
- **AC-PM-013-2** Given a schedule with standard parts, When the forecast runs, Then total part quantities by location are available for reorder planning.

**Dependencies:** FR-PM-004, FR-INV-009, FR-PM-014

**Notes:** Forecasts include only assets with enough history for a projection.

#### FR-PM-014 — PM calendar by location

**Statement:** The system shall show a calendar of PM due items and PM work orders by location, with month, week and day views and the ability to schedule from the calendar.

**Priority:** Should

**Phase:** P1

**Personas:** P-01

**Rationale:** A visible calendar helps balance load across bays and avoid peaks.

**Acceptance criteria:**

- **AC-PM-014-1** Given a location with 40 due items this month, When the month view opens, Then each day's count is shown.
- **AC-PM-014-2** Given an item dragged to a new day, When dropped, Then a work order is scheduled for that day (FR-WO-017).

**Dependencies:** FR-WO-017, FR-PM-013

**Notes:** The calendar uses the location's time zone.

#### FR-PM-015 — Seasonal PM schedules

**Statement:** The system shall let a schedule be active only in defined months or date ranges, and shall create its due items at the start of the season.

**Priority:** Could

**Phase:** P2

**Personas:** P-02, P-08

**Rationale:** Municipal fleets service plow trucks before winter and mowers before spring.

**Acceptance criteria:**

- **AC-PM-015-1** Given a schedule active October through March, When April begins, Then no due items are generated for it.
- **AC-PM-015-2** Given a schedule that becomes active on 1 October, When the date arrives, Then due items appear for the assets covered.

**Dependencies:** FR-PM-002, FR-PM-003

**Notes:** Seasonal items count toward compliance only in the active season.

#### FR-PM-016 — PM task checklists with pass and fail results

**Statement:** The system shall attach a checklist of tasks to each PM schedule, let technicians mark each task pass, fail or not applicable with notes and photos, and offer follow-up work orders for failed tasks.

**Priority:** Must

**Phase:** P0

**Personas:** P-02, P-01

**Rationale:** The checklist is the inspection record (PMI). Pass and fail results tell the shop what else to repair while the unit is in the bay.

**Acceptance criteria:**

- **AC-PM-016-1** Given a checklist with 30 tasks, When a technician completes it on mobile offline, Then results are saved locally and synchronized (FR-MOB-010).
- **AC-PM-016-2** Given a failed brake task, When the checklist is submitted, Then the system offers to create a corrective line or work order.
- **AC-PM-016-3** Given a required task left unanswered, When the technician completes the PM, Then completion is blocked.

**Dependencies:** FR-MOB-010, FR-PM-011, FR-PM-017

**Notes:** Tenants may mark tasks required or optional.

#### FR-PM-017 — Capture measurements in checklists (brake lining, tire tread)

**Statement:** The system shall let a checklist task capture a numeric measurement with a unit, a pass range and a trend against prior measurements, and shall flag values outside the range as fails.

**Priority:** Should

**Phase:** P1

**Personas:** P-02, P-01

**Rationale:** Measured wear (brake lining in millimeters, tread depth in 32nds) enables predictive replacement and supports tire tracking (FR-INV-019).

**Acceptance criteria:**

- **AC-PM-017-1** Given a task "Steer tire tread" with a minimum of 4/32, When a technician enters 3, Then the task is a fail.
- **AC-PM-017-2** Given repeated measurements, When viewed on the asset, Then a trend chart is shown.

**Dependencies:** FR-PM-016, FR-INV-019

**Notes:** Measurements are stored on the PM completion record.

#### FR-PM-018 — OEM-recommended service program library

**Statement:** The system shall provide a library of recommended service programs by make, model and duty cycle that a tenant can copy and edit.

**Priority:** Could

**Phase:** P2

**Personas:** P-01

**Rationale:** New tenants, such as Lakeshore Waste Services, shorten setup by starting from a template.

**Acceptance criteria:**

- **AC-PM-018-1** Given a library program for a refuse truck, When a tenant copies it, Then it becomes a tenant program that can be edited.
- **AC-PM-018-2** Given a library update, When published, Then tenant copies are not changed.

**Dependencies:** FR-PM-001, FR-TEN-003

**Notes:** The library is global reference data owned by the platform (DR-025).

#### FR-PM-019 — Import PM schedules from Classic and spreadsheets

**Statement:** The system shall import service programs, PM schedules and the last-completed baselines from Tidewater Classic and from CSV, validating intervals and mapping them to asset classes.

**Priority:** Must

**Phase:** P1 (goal G-01)

**Personas:** P-01, P-08

**Rationale:** Migrating 180 of 212 Classic customers by 2028-06-30 (G-01) is not feasible if PM programs must be rebuilt by hand.

**Acceptance criteria:**

- **AC-PM-019-1** Given a Classic customer with 40 PM schedules, When migrated, Then all appear as schedules with intervals and baselines intact (FR-MIG-003).
- **AC-PM-019-2** Given a CSV with an interval of zero for all measures, When imported, Then the row is rejected with an error.

**Dependencies:** FR-MIG-003, FR-INT-018, DR-024

**Notes:** Last-completed baselines come from the 7 years of work order history where available (FR-MIG-009).

#### FR-PM-020 — Notify on PM due and overdue

**Statement:** The system shall publish notification events when a PM reaches due soon, due and overdue, and shall deliver them to subscribed users according to their notification preferences.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-02

**Rationale:** Notification closes the gap between a computed status and a human acting on it.

**Acceptance criteria:**

- **AC-PM-020-1** Given a PM that becomes overdue, When the status changes, Then the Fleet Manager and Shop Supervisor for the location receive an email by default.
- **AC-PM-020-2** Given a daily digest preference, When PMs became due soon today, Then they appear in the digest (FR-NTF-009).

**Dependencies:** FR-NTF-001, FR-NTF-002, FR-PM-006

**Notes:** Push and SMS channels arrive in P1 (FR-NTF-003, FR-NTF-004).

#### FR-PM-021 — Keep PM schedule change history

**Statement:** The system shall record every change to a service program or PM schedule with actor, time and before and after values, and shall let a user view the history.

**Priority:** Should

**Phase:** P1

**Personas:** P-01, P-04

**Rationale:** Auditors ask why an interval changed. History supports compliance reviews.

**Acceptance criteria:**

- **AC-PM-021-1** Given a change from 25,000 to 30,000 miles, When saved, Then the history shows both values and the actor.
- **AC-PM-021-2** Given a history view, When filtered by date, Then only changes in that range appear.

**Dependencies:** FR-PM-001, FR-TEN-015

**Notes:** History is part of the audit log and retained for 7 years (NFR-RET-006).

#### FR-PM-022 — Estimate engine hours when no meter is reported

**Statement:** The system shall estimate engine hours for assets that report only odometer or no meter, using average speed and utilization factors configured per class, and shall label estimated values as estimates.

**Priority:** Could

**Phase:** P3

**Personas:** P-01, P-08

**Rationale:** Many refuse and utility trucks have idle and PTO time that an odometer does not capture. Estimates let hour-based PMs work until a device is installed.

**Acceptance criteria:**

- **AC-PM-022-1** Given a class factor of 18 miles per engine hour, When 360 miles accrue, Then 20 estimated hours are added.
- **AC-PM-022-2** Given an actual engine hour reading, When it arrives, Then it replaces the estimate as baseline.

**Dependencies:** FR-AST-007, FR-TEL-010, FR-PM-004

**Notes:** Estimated hours are stored with source `manual` and an estimate flag, and are exempt from the per-day validation rule.


## 10. Functional Requirements: Parts, Purchasing and Technician Mobile

This section defines three capability areas that carry a work order from "the technician needs a part" to "the part is on the shelf, paid for and logged against the repair": parts inventory (FR-INV), purchasing (FR-PUR) and the technician mobile app (FR-MOB). Together they hold 70 functional requirements. Entry format, priority codes and phase codes follow section 9.1, Conventions for Functional Requirements. Inventory serves goals G-04 (cut unplanned downtime by 20%) and G-07 (hosting cost and gross margin) by keeping parts available and costs exact. Purchasing serves the same goals by removing approval delays and lost paperwork. The mobile app serves G-03 and G-04 and is the main lever on success metric SM-06 (labor hours logged in the mobile app, from 22% on Classic to at least 80% at go-live plus 90 days).

### 10.1 Parts Inventory (FR-INV)

#### 10.1.1 Overview

Parts inventory is owned by the Parts and Purchasing squad and implemented in inventory-service, a cell service backed by the cell's Aurora PostgreSQL cluster with the `parts` index in OpenSearch. It manages the parts catalog (`prt_`), stock by location and bin (`stk_`), the immutable transaction ledger (`itx_`) and cycle counts (`cyc_`). Work order part lines (`prl_`) belong to workorder-service; inventory-service reserves and issues stock in response to them and publishes `tw.inventory.part-reserved.v1`, `tw.inventory.part-issued.v1`, `tw.inventory.stock-adjusted.v1` and `tw.inventory.below-reorder-point.v1`.

The area has 26 requirements. Eleven are Must at P0: the catalog, bin-level stock, reservation, issue, return, weighted average costing, adjustments, bulk import, search, the negative stock policy and the ledger. Phase 0 is deliberately single-location: each design partner runs one parts room per shop, and cross-location behavior (transfers, stock visibility, replenishment across locations) arrives in Phase 1 with multi-location inventory, ahead of the Pinecrest Electric Cooperative expansion to six service centers. Walter Pruitt (P-03) is the reference user: about 9,400 active part numbers, $3.2M on-hand value, six service centers, counts done on paper.

Design rules that apply to every requirement in this section:

- Quantities are stored as decimals to three places; unit of measure (`uom`) is per part. Fluids and bulk items use volume units (see FR-INV-020).
- Money is stored as integer minor units with an ISO 4217 currency code (DR-004). Unit costs on ledger rows are immutable once written (DR-012).
- Every stock-changing action writes exactly one `InventoryTransaction`. Stock levels are a derived view of the ledger and can be rebuilt from it (FR-INV-025).
- The default costing method is weighted average cost (WAC). FIFO is an Enterprise option in Phase 3 (FR-INV-008).
- Location scoping follows role assignments (FR-IAM-008): a Parts Clerk scoped to one location sees and changes stock only there.

#### 10.1.2 Inventory Transaction Types

Every change to stock is recorded as one of the transaction types below. The type determines the sign of the quantity, whether cost is taken from the current WAC or supplied by the source document, and which reference the row points to.

| Type | Quantity effect | Cost basis | Reference (`ref_type`) | Defined by |
| --- | --- | --- | --- | --- |
| receipt | increases on hand at the receiving location | PO line unit price (landed cost where freight is allocated) | purchase order receipt (`rcp_`) | FR-PUR-008, FR-INV-007 |
| issue | decreases on hand; consumes any reservation | current WAC at the location | work order part line (`prl_`) | FR-INV-005, FR-WO-007 |
| return | increases on hand; reverses an issue | original issue cost | work order part line | FR-INV-006 |
| transfer_out | decreases on hand at the source location | current WAC at the source | transfer document | FR-INV-010 |
| transfer_in | increases on hand at the destination | the transfer_out cost | transfer document | FR-INV-010 |
| adjustment | increases or decreases on hand | current WAC, or a supplied cost for opening balances | adjustment with reason code | FR-INV-012, FR-INV-021 |
| count | sets on hand to the counted quantity; stored as the signed variance | current WAC | cycle count (`cyc_`) | FR-INV-011 |

Reservations are not ledger rows. They raise the `reserved` column on `stk_` and lower availability (available equals on hand minus reserved) without changing on-hand quantity or value. The ledger is append-only: a mistaken transaction is corrected by a reversing transaction, never by an edit.

#### FR-INV-001 — Maintain the parts catalog

**Statement**: The system shall let authorized users create, edit, deactivate and view parts with part number, manufacturer, description, VMRS component code, unit of measure, core flag and optional attributes, enforcing a tenant-unique combination of part number and manufacturer.
**Priority**: Must
**Phase**: P0
**Personas**: P-03, P-02
**Rationale**: Every other inventory, purchasing and work order behavior depends on a clean catalog. Pinecrest alone brings about 9,400 active part numbers; duplicates are the leading cause of phantom stock-outs.
**Acceptance criteria**:
- AC-INV-001-1: Given a Parts Clerk on the catalog screen, when they save a part whose part number and manufacturer match an existing part, then the save is rejected with a link to the existing part.
- AC-INV-001-2: Given a part with stock on hand, when a clerk deactivates it, then it no longer appears in part search for new issues but remains visible in history and reports.
- AC-INV-001-3: Given a part saved without a unit of measure, when the clerk submits, then validation fails and names the missing field.
**Dependencies**: DR-001, DR-007, FR-IAM-006
**Notes**: Parts are tenant-owned; there is no shared global catalog in Phase 0.

#### FR-INV-002 — Cross-references and supersessions for part numbers

**Statement**: The system shall store alternate and cross-reference part numbers for a part and record a supersession (old part replaced by new part) so that searches, work order part lines and purchase orders resolve to the current part.
**Priority**: Should
**Phase**: P1
**Personas**: P-03
**Rationale**: Manufacturers renumber parts constantly. Without supersession a technician searches for a number that no longer exists and the clerk reports a stock-out on a part that sits on the shelf under its replacement.
**Acceptance criteria**:
- AC-INV-002-1: Given part A is marked superseded by part B, when a user searches for A, then both A and B are returned with B flagged as the current part.
- AC-INV-002-2: Given part A has on-hand stock and is superseded, when a work order requests A, then the system offers to issue A's stock first and then B.
**Dependencies**: FR-INV-001, FR-INV-022
**Notes**: Supersession chains are followed up to five links to avoid loops.

#### FR-INV-003 — Track stock by location and bin

**Statement**: The system shall track on-hand, reserved, on-order, reorder point and reorder maximum quantities for each part at each location, with an optional bin position within the location's parts room.
**Priority**: Must
**Phase**: P0
**Personas**: P-03, P-01
**Rationale**: The core promise to a parts coordinator is knowing which building and which bin holds a part. Phase 0 operates one parts room per tenant location; a part may sit in several bins in the same room.
**Acceptance criteria**:
- AC-INV-003-1: Given a part stocked in bins A-04 and B-11 at one location, when the clerk opens the part, then the stock view shows on-hand per bin and the total for the location.
- AC-INV-003-2: Given a location of type shop or parts_room, when a stock row is created, then it is accepted; given a location of type yard, then the system warns that no parts room is defined.
**Dependencies**: FR-TEN-004, DR-001
**Notes**: Stock across multiple locations is shown together in FR-INV-016.

#### FR-INV-004 — Reserve parts for a work order

**Statement**: The system shall reserve a requested quantity of a part against a work order line, reduce available quantity by the reserved amount, and release the reservation when the work order is canceled or the line no longer needs the part.
**Priority**: Must
**Phase**: P0
**Personas**: P-02, P-03
**Rationale**: Reservations stop two technicians from planning around the same last unit and let the parts room pull and stage parts before the vehicle enters the bay, which shortens time in the shop (G-04).
**Acceptance criteria**:
- AC-INV-004-1: Given 3 units on hand and 0 reserved, when a work order line reserves 2, then available shows 1 and on hand still shows 3.
- AC-INV-004-2: Given a reservation of 2, when the work order is canceled, then the reservation is released within one minute and available returns to 3.
- AC-INV-004-3: Given a reservation request exceeding available quantity, when the user submits, then the system reserves what is available and marks the shortfall as backordered with a "Waiting Parts" suggestion (see FR-WO-004).
**Dependencies**: FR-WO-007, FR-INV-003, FR-INV-024
**Notes**: Reservation expires after 14 days of inactivity unless the work order is still open; the Parts Clerk is notified before release.

#### FR-INV-005 — Issue parts to work orders

**Statement**: The system shall issue a reserved or available part from a location to a work order line, decrease on-hand quantity, consume any matching reservation, write an issue transaction at the current WAC and publish the cost to the work order part line.
**Priority**: Must
**Phase**: P0
**Personas**: P-02, P-03
**Rationale**: Issuing is the moment inventory value becomes repair cost. It must be one atomic operation, otherwise work order cost (FR-WO-010) and inventory valuation drift apart.
**Acceptance criteria**:
- AC-INV-005-1: Given a part with WAC $41.20 and 5 on hand, when a technician issues 2 to a work order line, then on hand becomes 3 and the part line records unit cost $41.20 and extended cost $82.40.
- AC-INV-005-2: Given the issue succeeds, when the work order total is read, then total_parts_cents includes the issued amount within 5 seconds.
- AC-INV-005-3: Given two simultaneous issues that together exceed on-hand stock, when both are submitted, then exactly one succeeds in full and the other is handled by the negative stock policy in FR-INV-024.
**Dependencies**: FR-WO-007, FR-INV-007, FR-INV-025, FR-MOB-005
**Notes**: Issue from a mobile device while offline is queued and applied on sync; see FR-MOB-005 and section 10.3.2.

#### FR-INV-006 — Return parts from work orders

**Statement**: The system shall let a user return all or part of an issued quantity from a work order line to stock, writing a return transaction at the original issue cost and updating the work order cost.
**Priority**: Must
**Phase**: P0
**Personas**: P-02, P-03
**Rationale**: Technicians over-pull parts. Without a return path they either keep the extra parts in a toolbox (invisible stock) or the shop absorbs the cost.
**Acceptance criteria**:
- AC-INV-006-1: Given 4 units issued at $12.50, when 1 is returned, then on hand increases by 1, the part line quantity becomes 3, and the work order parts cost drops by $12.50.
- AC-INV-006-2: Given a return larger than the issued quantity, when submitted, then it is rejected with the issued quantity shown.
**Dependencies**: FR-INV-005, FR-WO-010
**Notes**: Returns of a core part to the supplier are handled in FR-INV-013.

#### FR-INV-007 — Weighted average costing

**Statement**: The system shall value inventory using weighted average cost per part per location by default, recalculating WAC on each receipt, return from a purchase and positive adjustment with a supplied cost, and leaving WAC unchanged on issues, transfers and counts.
**Priority**: Must
**Phase**: P0
**Personas**: P-03, P-06
**Rationale**: WAC is the default costing method for the platform (glossary: weighted average cost). It gives stable repair costs and is acceptable to the ERPs in the Phase 1 integration set.
**Acceptance criteria**:
- AC-INV-007-1: Given 10 units at WAC $20.00, when 10 more are received at $30.00, then WAC becomes $25.00 and on-hand value is $500.00.
- AC-INV-007-2: Given WAC $25.00, when 4 units are issued, then WAC remains $25.00 and value decreases by $100.00.
- AC-INV-007-3: Given a transfer between two locations, when it completes, then the destination WAC is recalculated using the transfer cost and the source WAC is unchanged.
**Dependencies**: DR-013, DR-004, FR-INV-025
**Notes**: Rounding is to the nearest cent per transaction; residual cents are carried in a per-part rounding balance, not discarded.

#### FR-INV-008 — FIFO costing for Enterprise tenants

**Statement**: The system shall let an Enterprise tenant choose first-in first-out costing per tenant, tracking cost layers from receipts and consuming the oldest layer first on issue.
**Priority**: Could
**Phase**: P3
**Personas**: P-06, P-03
**Rationale**: A handful of large utility and municipal fleets must follow FIFO for audit or procurement rules. It is a Phase 3 Enterprise feature because it requires cost layers and a one-way revaluation at switch-over.
**Acceptance criteria**:
- AC-INV-008-1: Given a tenant on FIFO with layers of 5 at $10 and 5 at $12, when 6 units are issued, then 5 are costed at $10 and 1 at $12.
- AC-INV-008-2: Given a Professional tenant, when an administrator opens costing settings, then FIFO is not offered and the entitlement message names the Enterprise plan.
**Dependencies**: FR-INV-007, FR-TEN-011, DR-013
**Notes**: Switching method creates a dated revaluation entry and cannot be reversed in the same fiscal year.

#### FR-INV-009 — Reorder points and replenishment suggestions

**Statement**: The system shall let users set a reorder point and reorder maximum per part per location and shall generate a replenishment suggestion, with a proposed quantity of reorder maximum minus available minus on-order, whenever available quantity falls to or below the reorder point.
**Priority**: Must
**Phase**: P1
**Personas**: P-03
**Rationale**: Stock-outs on a bucket truck repair idle a revenue vehicle. Suggestions replace the Monday spreadsheet and feed purchase orders (FR-PUR-003).
**Acceptance criteria**:
- AC-INV-009-1: Given a reorder point of 4, a maximum of 12, 3 available and 0 on order, when stock is evaluated, then a suggestion for 9 units appears and `tw.inventory.below-reorder-point.v1` is published.
- AC-INV-009-2: Given an open purchase order already covers the shortfall, when stock is evaluated, then no new suggestion is created.
- AC-INV-009-3: Given a user dismisses a suggestion with a reason, when the next evaluation runs with no change, then the suggestion is not recreated for 7 days.
**Dependencies**: FR-INV-003, FR-PUR-003, FR-NTF-001
**Notes**: Suggestions are evaluated on every stock-changing event and nightly.

#### FR-INV-010 — Transfer parts between locations

**Statement**: The system shall let a Parts Clerk create a transfer of a quantity from one location to another, record it as a transfer_out and transfer_in pair with an in-transit state, and complete it when the destination confirms receipt.
**Priority**: Must
**Phase**: P1
**Personas**: P-03
**Rationale**: Pinecrest's central pain point: moving parts between six service centers quickly. In-transit stock must remain visible so it is not double-counted or lost.
**Acceptance criteria**:
- AC-INV-010-1: Given 6 units at center A, when a clerk transfers 2 to center B, then A shows 4 on hand, B shows 2 in transit, and the pair of ledger rows shares one transfer reference.
- AC-INV-010-2: Given a transfer in transit for more than 5 days, when the nightly job runs, then the source and destination clerks are notified.
- AC-INV-010-3: Given the destination confirms 1 of 2 units received, when saved, then 1 unit is added at B and the remainder stays in transit until resolved or written off with a reason code.
**Dependencies**: FR-INV-016, FR-INV-012, FR-IAM-008
**Notes**: Transfers require a Parts Clerk with access to both locations or an approval from one holding both.

#### FR-INV-011 — Cycle counts with variance approval

**Statement**: The system shall let users schedule and perform cycle counts by location, bin or part category, compare counted to expected quantity, and post variances as count transactions only after approval when the variance value exceeds a tenant-defined limit.
**Priority**: Must
**Phase**: P1
**Personas**: P-03
**Rationale**: Walter Pruitt counts on paper today. Digital counts with an approval step for large variances give finance confidence in the valuation (FR-INV-018).
**Acceptance criteria**:
- AC-INV-011-1: Given a count line with expected 10 and counted 8 and a variance limit of $100, when the extended variance is $64, then the count posts without approval.
- AC-INV-011-2: Given a variance of $400 over the $100 limit, when the clerk submits the count, then the count enters "Pending approval" and stock is unchanged until a Fleet Manager approves.
- AC-INV-011-3: Given a count in progress, when issues occur for counted parts, then the count reconciles the activity that happened after the count snapshot and does not double-apply it.
**Dependencies**: FR-INV-012, FR-INV-014, FR-MOB-005
**Notes**: Default variance limit is $250 per line until the tenant sets its own.

#### FR-INV-012 — Inventory adjustments with reason codes

**Statement**: The system shall let authorized users post adjustment transactions to correct stock, requiring a reason code from a tenant-configurable list (default list: damaged, lost, found, expired, scrap, correction) and a free-text note for reasons marked as requiring one.
**Priority**: Must
**Phase**: P0
**Personas**: P-03
**Rationale**: Reason codes make shrinkage measurable and defensible and are a prerequisite for the obsolete stock and valuation reports.
**Acceptance criteria**:
- AC-INV-012-1: Given a clerk adjusts quantity by -2 without a reason code, when submitted, then the adjustment is rejected.
- AC-INV-012-2: Given an adjustment is posted, when the audit log is queried, then it shows the user, reason code, before and after on-hand and the transaction ID.
**Dependencies**: FR-INV-025, FR-TEN-015
**Notes**: Adjustments above a tenant threshold follow the same approval path as count variances.

#### FR-INV-013 — Core charges and core returns

**Statement**: The system shall record a core charge on parts flagged as cores, track the cores held awaiting return to the supplier by vendor, and record the refund or credit when the core is returned.
**Priority**: Should
**Phase**: P1
**Personas**: P-03, P-02
**Rationale**: Remanufactured alternators, turbochargers and transmissions carry deposits that fleets routinely forget to claim. Utilities and municipalities hold six-figure core balances.
**Acceptance criteria**:
- AC-INV-013-1: Given a core part is received with a $180 core charge, when the receipt posts, then a core liability of $180 is recorded against the vendor.
- AC-INV-013-2: Given a removed old part is returned to the vendor, when the clerk records the return, then the liability is cleared and the credit is matched to the vendor invoice if present.
**Dependencies**: FR-INV-001, FR-PUR-008, FR-PUR-009
**Notes**: Core charges flow to work orders as `core_charge_cents` on the part line.

#### FR-INV-014 — Barcode labels and scanning

**Statement**: The system shall generate printable barcode and QR labels for parts and bins and shall accept scans from the mobile app and Bluetooth scanners to identify a part, bin or location in receiving, issue, transfer and count workflows.
**Priority**: Must
**Phase**: P1
**Personas**: P-03, P-02
**Rationale**: Scanning removes keying errors on 9,400-part catalogs and makes counts practical. Labels are the physical anchor for bins.
**Acceptance criteria**:
- AC-INV-014-1: Given a bin label is scanned during a count, when the app resolves it, then the count screen lists the parts expected in that bin.
- AC-INV-014-2: Given a scanned code matches no part, when scanned, then the user is offered a search and a "create part" option if permitted.
**Dependencies**: FR-INV-001, FR-MOB-005, FR-MOB-013
**Notes**: Supported symbologies are Code 128, Code 39, EAN-13, UPC-A and QR.

#### FR-INV-015 — Kits of parts for standard jobs

**Statement**: The system shall let users define a kit as a named list of parts and quantities and add the whole kit to a work order line, reserving each component.
**Priority**: Should
**Phase**: P2
**Personas**: P-03, P-02
**Rationale**: A brake job or an A-service uses the same filters, fluids and fasteners every time. Kits speed staging and keep costs consistent with work order templates (FR-WO-023).
**Acceptance criteria**:
- AC-INV-015-1: Given a kit of 4 parts, when added to a line, then four reservations are created and any short component is flagged individually.
- AC-INV-015-2: Given a kit is edited, when existing work orders already hold it, then those work orders are unchanged.
**Dependencies**: FR-INV-004, FR-WO-023
**Notes**: Kits are not stocked items; only their components carry stock.

#### FR-INV-016 — Stock visibility across locations

**Statement**: The system shall show, for any part, on-hand and available quantity at every location the user may see, with location, bin and last count date, and shall let the user start a transfer request from that view.
**Priority**: Must
**Phase**: P1
**Personas**: P-03, P-01
**Rationale**: "I know we have the part. I just don't know which building it's in." This requirement answers that quote directly and underlies journey UJ-06.
**Acceptance criteria**:
- AC-INV-016-1: Given a part stocked at three locations, when a clerk with tenant-wide scope searches it, then all three are listed with available quantity, ranked by distance to the requesting location.
- AC-INV-016-2: Given a user scoped to one location, when they view the part, then other locations show only an available/unavailable flag if the tenant allows it, otherwise no data.
**Dependencies**: FR-INV-003, FR-INV-010, FR-IAM-008
**Notes**: The same data powers FR-MOB-018.

#### FR-INV-017 — Obsolete and slow-moving stock report

**Statement**: The system shall report parts with no issue in a configurable period (default 12 months), showing on-hand quantity, value, last issue date and a suggested action (keep, transfer, return to vendor, scrap).
**Priority**: Should
**Phase**: P2
**Personas**: P-03, P-06
**Rationale**: Cutting obsolete stock is a stated goal for Pinecrest and frees working capital.
**Acceptance criteria**:
- AC-INV-017-1: Given a part last issued 14 months ago, when the report runs with a 12-month window, then the part appears with its value.
- AC-INV-017-2: Given a part has an open reservation, when the report runs, then the part is excluded.
**Dependencies**: FR-INV-018, FR-ANL-008
**Notes**: Exportable through FR-ANL-014.

#### FR-INV-018 — Inventory valuation report

**Statement**: The system shall produce an inventory valuation report by location, category and part as of any past date, reconciling to the sum of ledger transactions, and shall export it for finance.
**Priority**: Must
**Phase**: P1
**Personas**: P-03, P-06
**Rationale**: Finance needs a defensible figure; Pinecrest carries $3.2M on hand. An as-of date requires the ledger, not the live stock table.
**Acceptance criteria**:
- AC-INV-018-1: Given a report requested as of the last day of the prior month, when generated, then the total equals ledger quantity times cost through that date, to the cent.
- AC-INV-018-2: Given the report is exported, when opened, then it carries the as-of date, costing method and generation time.
**Dependencies**: FR-INV-025, FR-INV-007, FR-ANL-014
**Notes**: Financial reports are complete by 02:00 tenant local time (NFR-PERF-012).

#### FR-INV-019 — Tire tracking by position and tread depth

**Statement**: The system shall track individual tires by serial number, record mounting position, tread depth readings and removal reason, and report tire cost per mile.
**Priority**: Could
**Phase**: P2
**Personas**: P-01, P-03
**Rationale**: Tires are a top-three maintenance cost in trucking fleets. Cardinal Freight runs 640 tractors and 1,100 trailers.
**Acceptance criteria**:
- AC-INV-019-1: Given a tire is mounted on position 2L of a tractor, when recorded, then the asset view shows it at that position with the mount odometer.
- AC-INV-019-2: Given a tread reading below the tenant minimum, when saved, then a work order suggestion is raised.
**Dependencies**: FR-AST-001, FR-PM-017
**Notes**: Retreading programs are out of scope (section 5.4).

#### FR-INV-020 — Fluids and bulk inventory by volume

**Statement**: The system shall hold bulk fluids (engine oil, coolant, DEF, grease) as volume-based parts with tank or drum locations, accept metered issues in decimal quantities, and record top-offs and bulk deliveries.
**Priority**: Should
**Phase**: P1
**Personas**: P-03, P-02
**Rationale**: Bulk oil and DEF are consumed in fractions of a gallon and cannot be tracked as each-based parts.
**Acceptance criteria**:
- AC-INV-020-1: Given a 275-gallon tote at 120 gallons, when 2.5 gallons are issued, then 117.5 gallons remain.
- AC-INV-020-2: Given a tenant uses liters, when a user views the part, then volume shows in liters and is stored in the canonical unit (DR-005).
**Dependencies**: DR-005, FR-INV-005
**Notes**: Fuel dispensing is not in scope; fuel arrives only through fuel card integrations (FR-INT-007).

#### FR-INV-021 — Bulk import parts and opening balances

**Statement**: The system shall import parts, bins, stock levels, reorder points and opening balances with unit cost from CSV, validating every row before commit and reporting row-level errors.
**Priority**: Must
**Phase**: P0
**Personas**: P-03
**Rationale**: Onboarding speed (SM-10) depends on loading thousands of parts without support involvement. Opening balances create ledger adjustments with reason code "opening balance".
**Acceptance criteria**:
- AC-INV-021-1: Given a CSV of 9,400 parts with 12 invalid rows, when validated, then the user sees 12 errors by row and can fix and re-upload without committing partial data.
- AC-INV-021-2: Given a valid file is committed, when complete, then each opening balance is a single adjustment transaction.
**Dependencies**: FR-INT-018, FR-INV-012
**Notes**: Template files are provided in English and Spanish.

#### FR-INV-022 — Search parts by number, description and VMRS code

**Statement**: The system shall provide search across part number, cross-references, description, manufacturer and VMRS component code, with type-ahead, filters for location and stock status, and p95 response of 400 ms on an index of one million documents.
**Priority**: Must
**Phase**: P0
**Personas**: P-02, P-03
**Rationale**: Technicians search parts with gloves on, on a phone. Speed and tolerance of typos decide whether parts are logged at all.
**Acceptance criteria**:
- AC-INV-022-1: Given the query "oil fltr 15w", when searched, then parts with "oil filter" in the description rank in the first page.
- AC-INV-022-2: Given a tenant index of one million documents, when 100 concurrent searches run, then p95 latency is at most 400 ms (NFR-PERF-004).
**Dependencies**: NFR-PERF-004, FR-INV-002
**Notes**: Backed by the OpenSearch `parts` index; indexing lag under 10 seconds.

#### FR-INV-023 — Preferred vendor and last price per part

**Statement**: The system shall store preferred vendors per part, with vendor part number and lead time, and show the last paid price and date from received purchase orders.
**Priority**: Should
**Phase**: P1
**Personas**: P-03
**Rationale**: Pre-filling vendor and price speeds PO creation and exposes price creep.
**Acceptance criteria**:
- AC-INV-023-1: Given a part with a preferred vendor, when a PO line is added for the part, then vendor, vendor part number and last price are pre-filled.
- AC-INV-023-2: Given a part has been received twice at different prices, when the part is opened, then the last price and the date of the later receipt are shown.
**Dependencies**: FR-PUR-001, FR-PUR-018
**Notes**: None.

#### FR-INV-024 — Negative stock policy

**Statement**: The system shall disallow issues that would take on-hand quantity below zero by default, and shall let a Tenant Admin allow negative stock per location, in which case an issue below zero requires Shop Supervisor approval and is flagged for reconciliation.
**Priority**: Must
**Phase**: P0
**Personas**: P-03, P-02
**Rationale**: A vehicle waiting on a part that is physically on the shelf should not be blocked by a missed receipt. The policy puts the choice with the tenant and keeps the exception visible.
**Acceptance criteria**:
- AC-INV-024-1: Given a location with the default policy and 1 on hand, when a technician issues 2, then the issue is rejected and the user is offered a partial issue of 1.
- AC-INV-024-2: Given negative stock is allowed at the location, when a supervisor approves an issue of 2 against 1 on hand, then on hand shows -1 and the part appears on the reconciliation list.
**Dependencies**: FR-INV-005, FR-IAM-006
**Notes**: Negative quantities are costed at current WAC.

#### FR-INV-025 — Inventory transaction ledger

**Statement**: The system shall record every stock change as an immutable ledger row containing part, location, type, quantity, unit cost, reference, user and timestamp, shall permit corrections only through reversing rows, and shall rebuild stock levels from the ledger on demand.
**Priority**: Must
**Phase**: P0
**Personas**: P-03, P-06
**Rationale**: The ledger is the source of truth for valuation, audits and dispute resolution (DR-012). Retention is seven years, matching work order history (NFR-RET-001).
**Acceptance criteria**:
- AC-INV-025-1: Given any ledger row, when a user tries to edit or delete it through any API, then the operation is refused.
- AC-INV-025-2: Given the stock table is rebuilt from the ledger for a location, when compared to live stock, then all quantities and values match.
**Dependencies**: DR-012, NFR-RET-001
**Notes**: See section 10.1.2 for transaction types.

#### FR-INV-026 — Parts warranty tracking

**Statement**: The system shall record warranty terms (months, miles, vendor) on received parts, link installed parts to the asset and work order, and flag a repeat failure inside the warranty term as a potential vendor claim.
**Priority**: Could
**Phase**: P3
**Personas**: P-02, P-03
**Rationale**: Part-level warranty recovery supplements OEM claim automation (FR-INT-012, FR-INT-013) and gives Keisha Barnwell the photo evidence trail she needs for failed parts.
**Acceptance criteria**:
- AC-INV-026-1: Given a part with a 12-month warranty installed 5 months ago fails again, when a new work order issues the same part number to the asset, then the system flags a possible claim.
- AC-INV-026-2: Given a claim is flagged, when the user opens it, then installation date, work order and photos are attached.
**Dependencies**: FR-WO-021, FR-MOB-006
**Notes**: Claim submission to vendors remains manual in Phase 3.

### 10.2 Purchasing (FR-PUR)

#### 10.2.1 Overview

Purchasing is owned by the Parts and Purchasing squad and implemented in purchasing-service (cell). It manages tenant vendors (`vnd_`), purchase orders (`po_`) and lines (`pol_`), receipts (`rcp_`) and vendor invoices (`vin_`), and publishes `tw.purchasing.po-submitted.v1`, `tw.purchasing.po-approved.v1`, `tw.purchasing.po-received.v1` and `tw.purchasing.invoice-matched.v1`. Purchasing begins in Phase 1 because Phase 0 design partners buy through their existing processes; the Professional and Enterprise plans include purchasing approvals and three-way match, and Essentials excludes them (section 5.3, Plans and Packaging).

Purchase order lifecycle states are draft, submitted, approved, rejected, sent, partially_received, received, closed and canceled. Purchase orders are numbered per tenant as `PO-000123`. A vendor invoice moves through received, matched, exception, approved, exported and paid. Walter Pruitt (P-03) says approvals "happen over email and get lost"; Derek Fontaine (P-07) experiences the other side of the same problem, with every fleet having a different PO process. The marketplace in section 12.1 connects to this area: an accepted quote creates an outside repair work order (FR-MKT-009, FR-WO-020), while parts purchases flow through the requirements below.

#### 10.2.2 Approval Thresholds

Approval chains are driven by PO total and by the defaults below, which a Tenant Admin may change within entitlement limits. Amounts are in the tenant's currency.

| PO total (default) | Approval required | Role that can approve | Notes |
| --- | --- | --- | --- |
| Under $2,500 | None; auto-approved on submit | n/a | Requester must still hold create permission |
| $2,500 to $10,000 | One approval | Purchasing Approver | Approver within the PO's location scope |
| Over $10,000 | Two approvals, in order | Fleet Manager, then Finance Viewer sign-off | The Finance Viewer co-signs; both are recorded in the approval chain |

Rules: a user cannot approve a PO they requested; a PO edited upward across a threshold re-enters approval; thresholds apply to the PO total including tax and freight (FR-PUR-019); and delegation is permitted for up to 30 days with the delegate recorded in the audit log. Thresholds are tenant-configurable but the three-tier structure is the default for all new tenants. See FR-PUR-005 for the full statement and FR-PUR-006 for approvals from phone and email.

#### FR-PUR-001 — Maintain the tenant vendor list

**Statement**: The system shall let authorized users create and maintain tenant vendors with name, type (outside shop, parts supplier, towing, mobile repair), contacts, payment terms, tax identifier reference and status, and shall prevent duplicate vendors by name and tax identifier.
**Priority**: Must
**Phase**: P1
**Personas**: P-03, P-06
**Rationale**: Every PO, receipt and invoice references a vendor. A clean vendor list is the basis for spend analysis and ERP export.
**Acceptance criteria**:
- AC-PUR-001-1: Given a vendor exists with tax identifier reference X, when a user creates another vendor with X, then the system warns and links to the existing record.
- AC-PUR-001-2: Given a vendor is deactivated, when a user creates a PO, then the vendor is not selectable but existing POs remain unchanged.
**Dependencies**: FR-IAM-006, DR-001
**Notes**: Marketplace vendor profiles are separate global records; a tenant vendor can link to one (FR-MKT-015).

#### FR-PUR-002 — Create purchase orders

**Statement**: The system shall let a user with permission create a purchase order for a vendor and location with part lines or free-text service lines, quantities, unit prices, expected date and notes, assigning the next per-tenant PO number.
**Priority**: Must
**Phase**: P1
**Personas**: P-03
**Rationale**: The PO is the control document for buying; every other purchasing requirement builds on it.
**Acceptance criteria**:
- AC-PUR-002-1: Given a draft with two lines, when submitted, then it receives the next number (for example PO-000045) and status submitted or approved per the approval rules.
- AC-PUR-002-2: Given two users submit POs at the same moment, when both complete, then they receive distinct, gap-tolerant sequential numbers (DR-002).
**Dependencies**: FR-PUR-001, FR-INV-001, DR-002
**Notes**: Number sequences are per tenant and never reused.

#### FR-PUR-003 — Create POs from replenishment suggestions

**Statement**: The system shall let a user select replenishment suggestions (FR-INV-009) and create one draft PO per preferred vendor, pre-filling parts, quantities, vendor part numbers and last prices.
**Priority**: Should
**Phase**: P1
**Personas**: P-03
**Rationale**: Closing the loop from low stock to order removes the weekly spreadsheet rebuild.
**Acceptance criteria**:
- AC-PUR-003-1: Given 12 suggestions across 3 preferred vendors, when the user selects all, then 3 draft POs are created.
- AC-PUR-003-2: Given a suggestion has no preferred vendor, when selected, then the user is asked to choose a vendor before the draft is created.
**Dependencies**: FR-INV-009, FR-INV-023
**Notes**: Used in journey UJ-06.

#### FR-PUR-004 — Create POs from work order part needs

**Statement**: The system shall let a user raise a draft PO from a work order line whose parts are short, linking the PO line to the work order line and updating the work order hold reason to Waiting Parts when the PO is submitted.
**Priority**: Should
**Phase**: P1
**Personas**: P-02, P-03
**Rationale**: Special-order parts for a specific repair need traceability from the work order to the PO and back.
**Acceptance criteria**:
- AC-PUR-004-1: Given a short part on a work order line, when the user selects "Order part", then a draft PO is created with the part and quantity and linked to the line.
- AC-PUR-004-2: Given the PO is received, when stock posts, then the reservation to the originating line is fulfilled and the work order may leave hold.
**Dependencies**: FR-WO-004, FR-WO-007, FR-INV-004
**Notes**: Landed cost can be charged directly to the work order for non-stock parts.

#### FR-PUR-005 — Route POs through approval chains by amount

**Statement**: The system shall route a submitted PO through the approval chain defined by its total as in section 10.2.2: auto-approval under $2,500, a Purchasing Approver for $2,500 to $10,000, and a Fleet Manager followed by Finance Viewer sign-off over $10,000, recording each decision with user, time and comment.
**Priority**: Must
**Phase**: P1
**Personas**: P-03, P-06, P-01
**Rationale**: Controlled spending without email chains. Professional and Enterprise plans include approvals; the chain is stored on the PO (`approval_chain[]`).
**Acceptance criteria**:
- AC-PUR-005-1: Given a PO of $1,800, when submitted, then it is approved automatically and may be sent.
- AC-PUR-005-2: Given a PO of $12,400, when submitted, then it requires Fleet Manager approval and then Finance Viewer sign-off, in that order.
- AC-PUR-005-3: Given a requester holds the Purchasing Approver role, when they submit a $5,000 PO, then they cannot approve it and the next eligible approver is assigned.
**Dependencies**: FR-IAM-006, FR-IAM-008, FR-TEN-011, FR-NTF-001
**Notes**: Essentials tenants have no approval chain; POs are limited to creation and sending.

#### FR-PUR-006 — Approve or reject POs from mobile and email

**Statement**: The system shall deliver approval requests by push notification and email with a signed single-use link, and shall let approvers approve or reject with a comment from the mobile app or a mobile browser without a full sign-in session.
**Priority**: Should
**Phase**: P1
**Personas**: P-03, P-06
**Rationale**: Approvers are often away from a desk. Today approvals are lost in email.
**Acceptance criteria**:
- AC-PUR-006-1: Given an approver receives a request, when they open the signed link, then they see the PO summary and can decide after re-confirming identity with MFA where the role requires it.
- AC-PUR-006-2: Given a link was used or is older than 72 hours, when opened, then it is rejected.
**Dependencies**: FR-PUR-005, FR-NTF-002, FR-NTF-003, FR-IAM-002
**Notes**: Approver identity follows NFR-SEC-003 for MFA-bound roles.

#### FR-PUR-007 — Send POs to vendors as email and PDF

**Statement**: The system shall render an approved PO as a PDF with tenant branding and send it by email to vendor contacts, recording delivery status and allowing resend.
**Priority**: Must
**Phase**: P1
**Personas**: P-03
**Rationale**: Most small vendors accept email POs; a record of what was sent and when resolves later disputes.
**Acceptance criteria**:
- AC-PUR-007-1: Given an approved PO, when the user selects Send, then the vendor receives an email with the PDF and the PO moves to sent.
- AC-PUR-007-2: Given the email bounces, when SES reports it, then the user is notified and the PO shows the delivery failure.
**Dependencies**: FR-PUR-005, FR-NTF-002, FR-NTF-012
**Notes**: Email goes through Amazon SES.

#### FR-PUR-008 — Receive against POs, in full or in part

**Statement**: The system shall record receipts against PO lines in full or in part, capturing quantity, bin, packing slip number and received-by, update on-hand stock through receipt transactions, and keep the PO partially_received until all lines are complete or closed.
**Priority**: Must
**Phase**: P1
**Personas**: P-03
**Rationale**: Receiving drives stock accuracy and the receipt leg of the three-way match.
**Acceptance criteria**:
- AC-PUR-008-1: Given a PO line of 10, when 6 are received, then on hand increases by 6, the line shows 6 of 10, and the PO is partially_received.
- AC-PUR-008-2: Given a receipt exceeding the ordered quantity by more than a tenant tolerance (default 5%), when saved, then the receipt requires a supervisor override.
**Dependencies**: FR-PUR-002, FR-INV-005, FR-INV-007, FR-INV-014
**Notes**: Receipts can be recorded from the mobile app by scanning.

#### FR-PUR-009 — Record vendor invoices

**Statement**: The system shall record a vendor invoice with number, date, amount, tax, freight and lines, linked to a PO or a work order, with an attached document, and flag duplicate invoice numbers per vendor.
**Priority**: Must
**Phase**: P1
**Personas**: P-03, P-06
**Rationale**: Invoice capture is the entry point for matching, ERP export and vendor payment reporting.
**Acceptance criteria**:
- AC-PUR-009-1: Given an invoice number already recorded for the vendor, when saved again, then the system warns and blocks it unless overridden with a reason.
- AC-PUR-009-2: Given an invoice is linked to a PO, when saved, then PO status and lines show the invoiced amount.
**Dependencies**: FR-PUR-002, FR-PUR-008
**Notes**: Automated extraction from invoice images is not in scope.

#### FR-PUR-010 — Three-way match within tolerance

**Statement**: The system shall compare each vendor invoice to its PO and receipts, and shall mark the invoice matched when quantity and amount are within tolerance of 2% or $50, whichever is smaller, and as an exception otherwise.
**Priority**: Must
**Phase**: P2
**Personas**: P-03, P-06
**Rationale**: Three-way match prevents paying for what was not ordered or received. It requires receipts and invoices to be in production use first, which is why it follows in Phase 2.
**Acceptance criteria**:
- AC-PUR-010-1: Given a PO line of $1,000 received in full and an invoice of $1,015, when matched, then the invoice is matched because the variance of $15 is within the $20 (2%) and $50 limits.
- AC-PUR-010-2: Given a PO line of $5,000 and an invoice of $5,080, when matched, then it is an exception because the variance of $80 exceeds the lower of 2% ($100) and $50, which is $50.
- AC-PUR-010-3: Given an exception, when the variance is shown, then `match_variance_cents` is stored on the invoice.
**Dependencies**: FR-PUR-008, FR-PUR-009, FR-TEN-011
**Notes**: Available on Professional and Enterprise plans.

#### FR-PUR-011 — Match exception queue

**Statement**: The system shall list all invoice exceptions in a queue with variance, reason (price, quantity, missing receipt, duplicate), age and owner, and shall let users accept, dispute, request credit or adjust with a recorded decision.
**Priority**: Must
**Phase**: P2
**Personas**: P-03
**Rationale**: Exceptions are where money is lost or recovered; they need an owner and an age.
**Acceptance criteria**:
- AC-PUR-011-1: Given three exceptions, when the queue is opened, then it is sortable by age and variance and filterable by vendor.
- AC-PUR-011-2: Given a user accepts a variance, when saved, then the invoice is approved and the decision and reason appear in the audit log.
**Dependencies**: FR-PUR-010, FR-TEN-015
**Notes**: Exceptions older than 14 days notify the Purchasing Approver.

#### FR-PUR-012 — Blanket POs with spending limits

**Statement**: The system shall support blanket POs with a vendor, validity dates and a total spending limit, against which releases can be drawn until the limit or end date is reached.
**Priority**: Could
**Phase**: P2
**Personas**: P-03, P-06
**Rationale**: Municipal and utility procurement rules often require annual blanket agreements with a not-to-exceed amount.
**Acceptance criteria**:
- AC-PUR-012-1: Given a blanket limit of $20,000 with $19,000 released, when a release of $2,500 is created, then it is blocked or sent for override.
- AC-PUR-012-2: Given the end date passes, when a release is attempted, then it is rejected.
**Dependencies**: FR-PUR-002, FR-PUR-005
**Notes**: Releases follow the normal thresholds for their own totals.

#### FR-PUR-013 — Purchase requisitions from technicians

**Statement**: The system shall let a technician request a part or service that is not in stock as a requisition, routed to the purchasing group for conversion into a PO or rejection.
**Priority**: Should
**Phase**: P2
**Personas**: P-02, P-03
**Rationale**: Gives technicians a path to request a part without calling the parts room.
**Acceptance criteria**:
- AC-PUR-013-1: Given a requisition from the mobile app, when submitted, then the Parts Clerk receives a notification.
- AC-PUR-013-2: Given a requisition is converted, when the PO is created, then the requester is notified with the PO number.
**Dependencies**: FR-PUR-002, FR-MOB-005, FR-NTF-001
**Notes**: Requisitions do not consume approvals.

#### FR-PUR-014 — Change and cancel POs

**Statement**: The system shall let users revise a PO that has not been fully received or cancel it with a reason, re-routing approvals when a change crosses a threshold and keeping a revision history.
**Priority**: Must
**Phase**: P1
**Personas**: P-03
**Rationale**: Prices and quantities change after ordering. Silent edits to an approved PO are an audit finding.
**Acceptance criteria**:
- AC-PUR-014-1: Given an approved PO of $2,000, when edited to $3,000, then it returns to the Purchasing Approver.
- AC-PUR-014-2: Given a PO with receipts, when canceled, then only the unreceived remainder is canceled and received lines remain.
**Dependencies**: FR-PUR-005, FR-PUR-008
**Notes**: A revised PO is re-sent to the vendor with the revision number.

#### FR-PUR-015 — Purchasing budgets by location and cost center

**Statement**: The system shall let administrators set monthly or annual purchasing budgets by location and cost center and warn or block PO submission when a budget would be exceeded, per tenant setting.
**Priority**: Could
**Phase**: P3
**Personas**: P-06
**Rationale**: Utilities and cities allocate parts budgets to specific service centers and need real-time visibility.
**Acceptance criteria**:
- AC-PUR-015-1: Given a budget remaining of $1,000, when a $1,500 PO is submitted, then the user sees a warning or a block per the tenant setting.
- AC-PUR-015-2: Given a PO is canceled, when budgets are recalculated, then committed spend decreases.
**Dependencies**: FR-INT-005, FR-ANL-016
**Notes**: Related to budget versus actual reporting.

#### FR-PUR-016 — Vendor performance metrics

**Statement**: The system shall calculate on-time delivery, fill rate, price variance and invoice accuracy per vendor from POs, receipts and invoices, and show them on the vendor record.
**Priority**: Should
**Phase**: P2
**Personas**: P-06, P-03
**Rationale**: Margaret Chen-Holloway cites "vendor contracts with no performance data". These measures use data the platform already holds.
**Acceptance criteria**:
- AC-PUR-016-1: Given 20 POs for a vendor, when 17 arrive by the expected date, then on-time delivery shows 85%.
- AC-PUR-016-2: Given fewer than 5 POs in the period, when displayed, then the metrics show "insufficient data".
**Dependencies**: FR-PUR-008, FR-PUR-010
**Notes**: Distinct from marketplace ratings (FR-MKT-012).

#### FR-PUR-017 — Export POs and vendor invoices to ERP

**Statement**: The system shall export approved POs and matched or approved vendor invoices to the connected ERP or accounting system with GL account, cost center and location mapping, through integration-hub.
**Priority**: Must
**Phase**: P1
**Personas**: P-08, P-06
**Rationale**: Sanjay Iyer needs "nightly cost export into the city ERP with no manual fixes". Phase 1 targets Ledgerline ERP and Bookwright Online; Quarry Financials follows in Phase 2.
**Acceptance criteria**:
- AC-PUR-017-1: Given an approved invoice, when the nightly sync runs, then it is exported once with its mapped GL account and its status becomes exported.
- AC-PUR-017-2: Given the ERP rejects a record, when the job completes, then the invoice stays approved, the error is shown on the sync job and a retry is possible (FR-INT-006).
**Dependencies**: FR-INT-002, FR-INT-003, FR-INT-005, FR-INT-006
**Notes**: Exports are idempotent on invoice ID.

#### FR-PUR-018 — Purchase history by part and vendor

**Statement**: The system shall show purchase history by part and by vendor, with dates, quantities, prices and PO references, and chart price trends over time.
**Priority**: Should
**Phase**: P1
**Personas**: P-03
**Rationale**: Supports negotiation and informs preferred vendor selection (FR-INV-023).
**Acceptance criteria**:
- AC-PUR-018-1: Given a part purchased 14 times, when its history is opened, then all 14 appear and a price trend chart is shown.
- AC-PUR-018-2: Given the user filters by vendor and date, when applied, then totals update.
**Dependencies**: FR-PUR-008
**Notes**: Read-only view.

#### FR-PUR-019 — Tax and freight on POs

**Statement**: The system shall let users enter tax and freight on a PO by line or total, allocate freight across lines for landed cost, and include both in the PO total used for approval thresholds.
**Priority**: Must
**Phase**: P1
**Personas**: P-03, P-06
**Rationale**: Thresholds and WAC both need the real cost; a $9,900 order plus $400 freight is a $10,300 order.
**Acceptance criteria**:
- AC-PUR-019-1: Given parts of $9,900 and freight of $400, when submitted, then the total is $10,300 and the over-$10,000 approval chain applies.
- AC-PUR-019-2: Given freight is allocated by value, when received, then each receipt transaction's unit cost includes its share.
**Dependencies**: FR-PUR-005, FR-INV-007
**Notes**: Sales tax rules are tenant-configured rates, not a tax engine.

#### FR-PUR-020 — Punchout ordering from parts suppliers

**Statement**: The system shall support cXML punchout to supplier catalogs, starting with Axlewright Parts Supply, so that users can browse a supplier catalog, return a cart to a draft PO and receive price and availability.
**Priority**: Could
**Phase**: P3
**Personas**: P-03
**Rationale**: Enterprise tenants want supplier catalogs inside the PO flow. It depends on the integration framework in section 12.3.
**Acceptance criteria**:
- AC-PUR-020-1: Given an Enterprise tenant with Axlewright connected, when the user starts punchout, then the supplier catalog opens and returns the cart to a draft PO.
- AC-PUR-020-2: Given the supplier price changes before submit, when the PO is submitted, then the user is shown the difference.
**Dependencies**: FR-INT-014, IR-015, FR-PUR-002
**Notes**: Phase 3 and Could; a connection to Axlewright is the only supported punchout.

### 10.3 Technician Mobile App (FR-MOB)

#### 10.3.1 Overview

The technician mobile app is the field surface of the platform. It is a React Native 0.76 application with a WatermelonDB (SQLite) offline store, background sync and Expo modules for camera and barcode scanning, and it talks to mobile-sync-service, which implements the pull and push sync protocol, the change log, conflict resolution and attachment upload URLs. The app is owned by the Shop Floor squad. It supports iOS 16 and later and Android 11 and later (NFR-MOB-005), in English and US Spanish at launch with French (Canada) in Phase 3.

The app serves three kinds of user in one install. Technicians (P-02, Keisha Barnwell) work assigned jobs, log labor and parts, complete PM checklists and certify defects. Drivers (P-05, Luis Ortega) submit pre-trip and post-trip DVIRs in a driver mode that shows only what a driver needs (FR-MOB-016). Shop supervisors and parts clerks use scanning, availability and approval functions. What a user sees follows role and scope (FR-IAM-016).

The business case is measured by SM-06: labor hours logged in the mobile app should rise from 22% on Classic to at least 80% by go-live plus 90 days. Classic's web app does not work on a phone, and Keisha Barnwell's quote sets the bar: "If I have to take my gloves off and find a computer, the time doesn't get logged." The design therefore assumes gloves, weak LTE, no Wi-Fi in the bays and shared devices. The reference device for performance is a mid-tier rugged Android phone with 6 GB RAM: cold start in 3 seconds or less, and a sync of 500 queued changes in 30 seconds or less on LTE (NFR-PERF-009). Touch targets are at least 48 dp (NFR-ACC-003).

Release phasing: Phase 0 delivers the working core, online and offline, including DVIR driver mode, PM checklists and Spanish. Phase 1 adds scanning, parts availability, push notifications and shared shop devices. Phase 2 adds voice-to-text and MDM managed configuration. Phase 3 adds French-Canadian.

#### 10.3.2 Offline Behavior Summary

The table restates the offline contract. Individual requirements below (notably FR-MOB-007, FR-MOB-008 and FR-MOB-009) test it. The authoritative non-functional statements are NFR-MOB-001 through NFR-MOB-004.

| Topic | Behavior |
| --- | --- |
| Offline operation window | 72 hours without connectivity. After 72 hours the app requires re-authentication before further sync |
| Offline authorization | Valid for the 72-hour window; refresh token life is 30 days, rotated on use |
| Local cache per technician | Up to 2,000 work orders, 20,000 parts records and 12 months of history for assigned assets |
| Photos | Up to 12 per work order line; compressed to 4 MB or less each; uploaded in the background |
| Status transitions | Server-authoritative: the server decides whether a transition is valid when the change arrives |
| Free-text and coded fields | Field-level last-writer-wins |
| Labor and parts entries | Append-only; never conflict |
| Sync of 500 queued changes | 30 seconds or less on LTE |
| DVIRs | Can be created and signed offline and are submitted with the device time and, when available, the location (FR-CMP-024) |
| Visible state | Sync status and pending-change count always visible (FR-MOB-009) |

What works offline: viewing assigned work, logging labor and parts, photos, PM checklists, DVIRs, asset history within the cache, and scanning. What needs a connection: sign-in the first time, searching beyond the cache, availability across locations (FR-MOB-018), push approvals and creating records that require server-issued numbers beyond a temporary local identifier. Work orders created in the field offline receive a temporary local identifier and a tenant number (`WO-000123`) when they sync.

#### FR-MOB-001 — Sign in on mobile with SSO or password

**Statement**: The system shall let users sign in to the mobile app with email and password or with their organization's SSO provider, shall store refresh tokens for 30 days with rotation on every use, and shall support biometric unlock of a stored session on the device.
**Priority**: Must
**Phase**: P0
**Personas**: P-02, P-05, P-08
**Rationale**: Luis Ortega does not want another password; Sanjay Iyer wants SSO for every employee. Phase 0 offers password sign-in and, for design partners that use it, OIDC through the tenant's Auth0 connection, with SAML SSO generally arriving in Phase 1 (FR-IAM-003).
**Acceptance criteria**:
- AC-MOB-001-1: Given a valid user, when they sign in with email and password on a device with network access, then they reach the Today screen and a refresh token valid for 30 days is stored securely on the device.
- AC-MOB-001-2: Given a user signed in 29 days ago, when the app uses the refresh token, then a new token is issued and the old one is invalidated.
- AC-MOB-001-3: Given a user deactivated in the tenant, when the app next syncs, then the session is revoked and local data for that tenant is wiped.
**Dependencies**: FR-IAM-001, FR-IAM-003, FR-IAM-004, FR-IAM-010, FR-IAM-011
**Notes**: Driver accounts without email are covered by FR-IAM-011 and sign in with a username and PIN or badge code.

#### FR-MOB-002 — Show my assigned work for today

**Statement**: The system shall show a technician a Today screen listing work order lines assigned to them for the current day ordered by priority and scheduled time, with asset, location, status, hold reason and any parts shortage, and shall refresh it from the local store without a network.
**Priority**: Must
**Phase**: P0
**Personas**: P-02
**Rationale**: The first screen should answer "what do I work on next" in one glance and in a bay with no signal.
**Acceptance criteria**:
- AC-MOB-002-1: Given three assigned lines (P2, P1, P3), when the Today screen loads, then the P1 line is first and each row shows unit number, description and status.
- AC-MOB-002-2: Given the device is offline, when the technician opens the app, then the Today screen renders from the local store in under 3 seconds from cold start on the reference device.
**Dependencies**: FR-WO-005, NFR-PERF-009
**Notes**: Supervisors can switch to a location-wide list if their scope allows.

#### FR-MOB-003 — Work order detail on mobile

**Statement**: The system shall display work order detail on mobile, including asset summary, lines with complaint, cause and correction, assigned technicians, labor and parts totals, attachments, comments and status, and shall allow permitted edits and status changes within the lifecycle rules of FR-WO-003.
**Priority**: Must
**Phase**: P0
**Personas**: P-02, P-01
**Rationale**: Technicians should not need a computer to see or update the job.
**Acceptance criteria**:
- AC-MOB-003-1: Given an assigned work order, when opened, then lines, labor, parts and photos are visible and the status control shows only valid next states.
- AC-MOB-003-2: Given a technician without the right to close work orders, when viewing a completed work order, then the Close action is absent.
**Dependencies**: FR-WO-002, FR-WO-003, FR-WO-008, FR-IAM-016
**Notes**: Costs are hidden from roles without cost visibility.

#### FR-MOB-004 — Start and stop a labor timer

**Statement**: The system shall let a technician start, pause and stop a labor timer against a work order line, record the entry as a LaborEntry with start, end, hours and rate, and allow manual entry or correction with an audit note.
**Priority**: Must
**Phase**: P0
**Personas**: P-02, P-01
**Rationale**: Timers are the lowest-effort way to capture labor, and labor capture is the core of SM-06.
**Acceptance criteria**:
- AC-MOB-004-1: Given a technician starts a timer at 08:00 and stops at 09:30, when saved, then a LaborEntry of 1.5 hours is created with the rate from FR-WO-029.
- AC-MOB-004-2: Given the app is closed or the phone restarts while a timer runs, when the app reopens, then the timer continues from the original start time.
- AC-MOB-004-3: Given a technician starts a second timer on a different line, when started, then they are asked whether to stop the first.
**Dependencies**: FR-WO-006, FR-WO-029
**Notes**: Labor entries are append-only (NFR-MOB-003).

#### FR-MOB-005 — Log parts used by scan or search

**Statement**: The system shall let a technician add parts to a work order line by scanning a part or bin barcode or searching the cached parts list, entering a quantity, and issuing the parts through the inventory service when connected or queuing the issue when offline.
**Priority**: Must
**Phase**: P0
**Personas**: P-02, P-03
**Rationale**: Parts on work orders are the other half of repair cost. Phase 0 supports search; barcode scanning arrives in Phase 1 (FR-MOB-013, FR-INV-014).
**Acceptance criteria**:
- AC-MOB-005-1: Given a technician types "air filter", when results show, then they come from the local cache of up to 20,000 parts records and display on-hand at the technician's location.
- AC-MOB-005-2: Given the device is offline, when the technician adds 2 filters, then the entry shows as pending and is applied to inventory on sync with the issue cost determined at that time (FR-INV-005).
**Dependencies**: FR-INV-005, FR-INV-022, FR-WO-007, NFR-MOB-002
**Notes**: If sync fails because stock is insufficient, FR-INV-024 applies and the technician is told which entries need attention.

#### FR-MOB-006 — Capture photos and attach them to lines

**Statement**: The system shall let a technician take or choose up to 12 photos per work order line, compress each to 4 MB or less, store them locally, and upload them in the background with a progress indicator and automatic retry.
**Priority**: Must
**Phase**: P0
**Personas**: P-02
**Rationale**: Photos of failed parts are the evidence for warranty claims and the proof for audits. Large uploads must not block the technician.
**Acceptance criteria**:
- AC-MOB-006-1: Given a 9 MB photo, when attached, then it is compressed to 4 MB or less before upload.
- AC-MOB-006-2: Given a line already has 12 photos, when the technician tries to add another, then the app explains the limit and suggests attaching to the work order instead.
- AC-MOB-006-3: Given the connection drops during upload, when connectivity returns, then upload resumes without technician action.
**Dependencies**: FR-WO-024, NFR-MOB-004
**Notes**: Photos upload through presigned S3 URLs from mobile-sync-service.

#### FR-MOB-007 — Work offline for up to 72 hours

**Statement**: The system shall let a signed-in technician use the app without connectivity for up to 72 hours, keeping a local cache of up to 2,000 work orders, 20,000 parts records and 12 months of history for assigned assets, and shall require re-authentication before further sync after 72 hours.
**Priority**: Must
**Phase**: P0
**Personas**: P-02, P-05
**Rationale**: The garage bays at Harlow Bay have no Wi-Fi coverage and weak LTE. The 72-hour window covers a long weekend outage and matches the offline authorization lifetime.
**Acceptance criteria**:
- AC-MOB-007-1: Given a device offline for 71 hours, when the technician logs labor and parts, then entries are accepted and stored locally.
- AC-MOB-007-2: Given a device offline for 73 hours, when the app is opened, then it requires re-authentication before it syncs, and unsynced local work is retained and not discarded.
- AC-MOB-007-3: Given a cache that would exceed 2,000 work orders, when the cache refreshes, then the oldest closed work orders are evicted first and open assigned work is always kept.
**Dependencies**: NFR-MOB-001, NFR-MOB-002, FR-MOB-008
**Notes**: Re-authentication after the window never deletes pending changes.

#### FR-MOB-008 — Sync in the background and resolve conflicts

**Statement**: The system shall synchronize local changes and server changes in the background whenever connectivity is available, apply server-authoritative status transitions, field-level last-writer-wins for free-text and coded fields, and append-only handling for labor and parts entries, and shall show the user any change that lost a conflict.
**Priority**: Must
**Phase**: P0
**Personas**: P-02, P-01
**Rationale**: Predictable conflict rules let several technicians and a supervisor touch the same work order without data loss or support calls. Status is controlled by the server because lifecycle rules (FR-WO-003) and compliance depend on it.
**Acceptance criteria**:
- AC-MOB-008-1: Given a technician sets a work order to Completed offline while a supervisor placed it On Hold, when the device syncs, then the server rejects the transition and the app displays the current status with an explanation.
- AC-MOB-008-2: Given two users edit different fields of one line, when both sync, then both edits are kept; given the same field, then the later change wins and the other user sees a conflict notice.
- AC-MOB-008-3: Given 500 queued changes on LTE, when sync runs, then it completes within 30 seconds.
**Dependencies**: NFR-MOB-003, NFR-PERF-009, FR-WO-003
**Notes**: Labor and parts entries never conflict because each entry is its own row.

#### FR-MOB-009 — Show sync status and pending changes

**Statement**: The system shall display connectivity and sync state on every main screen, the number of pending changes, the time of the last successful sync and any items needing attention, and shall let the user trigger a manual sync.
**Priority**: Must
**Phase**: P0
**Personas**: P-02, P-05
**Rationale**: When the network drops, Keisha Barnwell loses trust in the app. Visible state makes offline predictable.
**Acceptance criteria**:
- AC-MOB-009-1: Given the device is offline with 7 unsynced changes, when any main screen is shown, then an indicator shows "Offline" and "7 pending".
- AC-MOB-009-2: Given a change was rejected by the server, when sync completes, then the item appears in a "Needs attention" list with the reason.
**Dependencies**: FR-MOB-008, NFR-ACC-004
**Notes**: Indicator uses an icon and text, never color alone.

#### FR-MOB-010 — Complete PM checklists on mobile

**Statement**: The system shall present the PM task checklist for a PM work order, record pass, fail or not applicable on each item with an optional note and photo, and create a follow-up work order line for failed items.
**Priority**: Must
**Phase**: P0
**Personas**: P-02
**Rationale**: PM compliance (G-03) rises when checklists are completed at the vehicle, not retyped at a desk.
**Acceptance criteria**:
- AC-MOB-010-1: Given a PM checklist of 20 items, when the technician marks 19 pass and 1 fail, then a new line for the failed item is added to the work order.
- AC-MOB-010-2: Given the device is offline, when the checklist is completed, then results are stored locally and synced without loss.
**Dependencies**: FR-PM-016, FR-PM-011, FR-WO-002
**Notes**: Measurement items (FR-PM-017) are P1.

#### FR-MOB-011 — Certify DVIR defects on mobile

**Statement**: The system shall let a qualified technician or mechanic review a reported DVIR defect, record whether it was repaired or repair is unnecessary, add a note, sign, and submit the defect certification with timestamp and device identifier.
**Priority**: Must
**Phase**: P0
**Personas**: P-02, P-04
**Rationale**: 49 CFR 396.11 requires a certification that the defect was repaired or that repair was unnecessary before the vehicle is dispatched. This is the repair-side link in the chain demanded by goal G-06 (100% traceability from DVIR defect to repair certification).
**Acceptance criteria**:
- AC-MOB-011-1: Given a technician with the qualification to certify, when they certify a defect as repaired, then the defect status becomes repaired with certifier, time and signature recorded (FR-CMP-007).
- AC-MOB-011-2: Given a technician without that qualification, when they open the defect, then the certify action is unavailable.
**Dependencies**: FR-CMP-007, FR-CMP-017, FR-IAM-016, NFR-CMP-002
**Notes**: Used in journey UJ-04.

#### FR-MOB-012 — Create a work order from the field

**Statement**: The system shall let a technician or supervisor create a work order from the mobile app for an asset found by scan or search, with priority, complaint and optional photos, and shall assign it a local identifier until it syncs.
**Priority**: Should
**Phase**: P0
**Personas**: P-02, P-01
**Rationale**: Problems are found in the yard and on the road. Creating the record there prevents lost work.
**Acceptance criteria**:
- AC-MOB-012-1: Given an offline technician creates a work order for T-1042, when it syncs, then the platform issues the next work order number and replaces the local identifier.
- AC-MOB-012-2: Given the asset already has an open work order, when the technician starts a new one, then the app shows the existing order and offers to add a line instead.
**Dependencies**: FR-WO-001, FR-AST-017, FR-WO-016
**Notes**: Priority P1 Critical requires a note.

#### FR-MOB-013 — Scan an asset barcode or QR code

**Statement**: The system shall let a user scan an asset's barcode or QR label to open the asset, its open work orders and history, or to select the asset when creating work or a DVIR.
**Priority**: Should
**Phase**: P1
**Personas**: P-02, P-05
**Rationale**: Scanning is faster and more accurate than typing a unit number such as T-1042 with gloves on.
**Acceptance criteria**:
- AC-MOB-013-1: Given a QR label on a trailer, when scanned, then the asset detail opens within 2 seconds from the local cache.
- AC-MOB-013-2: Given an unknown code, when scanned, then the app says so and offers search.
**Dependencies**: FR-AST-001, FR-INV-014
**Notes**: Label printing uses the same service as FR-INV-014.

#### FR-MOB-014 — Voice-to-text notes

**Statement**: The system shall let users dictate notes for complaint, cause, correction and comments using the device's speech recognition in English and Spanish, with the text editable before saving.
**Priority**: Could
**Phase**: P2
**Personas**: P-02
**Rationale**: Dictation helps technicians who dislike typing on a phone. It relies on the device's own speech service, so no audio leaves the device through the platform.
**Acceptance criteria**:
- AC-MOB-014-1: Given a technician dictates a note, when recognition finishes, then the text appears in the field for review.
- AC-MOB-014-2: Given speech recognition is unavailable on the device, when the user taps the microphone, then the app shows a message and keeps the keyboard.
**Dependencies**: FR-WO-008, FR-MOB-020
**Notes**: No server-side audio storage.

#### FR-MOB-015 — Glove-friendly targets and high-contrast mode

**Statement**: The system shall render mobile controls with touch targets of at least 48 dp, spacing that prevents mis-taps, and a high-contrast mode usable in sunlight, and shall support screen readers and dynamic type.
**Priority**: Must
**Phase**: P0
**Personas**: P-02, P-05
**Rationale**: Technicians wear gloves, work in glare and under bright bay lights. This requirement implements NFR-ACC-002, NFR-ACC-003 and NFR-ACC-004 for the app.
**Acceptance criteria**:
- AC-MOB-015-1: Given any interactive control, when measured, then its touch target is at least 48 dp by 48 dp.
- AC-MOB-015-2: Given high-contrast mode is on, when the main screens render, then text meets a contrast ratio of at least 7:1 and no meaning depends on color alone.
**Dependencies**: NFR-ACC-002, NFR-ACC-003, NFR-ACC-004
**Notes**: Verified on gloved-hand tests with the reference rugged device.

#### FR-MOB-016 — Driver DVIR mode in the same app

**Statement**: The system shall present users with the Driver role a simplified mode in the same app that shows their assigned vehicles, starts a pre-trip or post-trip DVIR, lets them report defects with photos, and shows the repair status of defects they reported.
**Priority**: Must
**Phase**: P0
**Personas**: P-05, P-04
**Rationale**: Luis Ortega writes up defects daily and "never hears back". A second app with a second password would not be used. The target for a no-defect DVIR is three minutes or less (NFR-USE-002).
**Acceptance criteria**:
- AC-MOB-016-1: Given a user with only the Driver role signs in, when the app opens, then it shows the Driver mode and does not show work order costs, parts or other drivers' vehicles.
- AC-MOB-016-2: Given a driver completes a no-defect DVIR, when timed, then the median completion time is no more than 3 minutes (FR-CMP-010).
- AC-MOB-016-3: Given a defect the driver reported has been certified, when the driver opens the app, then the defect shows its repair status and a request to acknowledge (FR-CMP-008).
**Dependencies**: FR-CMP-002, FR-CMP-003, FR-CMP-004, FR-CMP-008, FR-CMP-024, FR-IAM-011, NFR-USE-002
**Notes**: Offline DVIR submission is specified in FR-CMP-024; in-app language switching in FR-MOB-020 and FR-CMP-023.

#### FR-MOB-017 — Look up asset history on mobile

**Statement**: The system shall let a technician view an asset's work order history, meter readings, open faults, PM status and open defects from the mobile app, using the local cache for 12 months of history of assigned assets and the server for older data.
**Priority**: Must
**Phase**: P0
**Personas**: P-02, P-01
**Rationale**: Knowing what was done last time speeds diagnosis and avoids repeated repairs.
**Acceptance criteria**:
- AC-MOB-017-1: Given an assigned asset, when the technician opens its history offline, then work orders from the last 12 months are listed.
- AC-MOB-017-2: Given a request for history older than 12 months while online, when opened, then the app retrieves it from the server; while offline, it explains that older history needs a connection.
**Dependencies**: FR-WO-030, FR-AST-009, NFR-MOB-002
**Notes**: Fault summary is read-only and refreshed on sync.

#### FR-MOB-018 — Check parts availability across locations

**Statement**: The system shall let a technician look up the availability of a part at other locations in the tenant, including quantity and bin, and start a transfer request or a hold at the nearest location holding stock.
**Priority**: Should
**Phase**: P1
**Personas**: P-02, P-03
**Rationale**: A technician at a satellite shop can tell the repair is not blocked, or knows where to send a driver, without calling.
**Acceptance criteria**:
- AC-MOB-018-1: Given a part is out of stock locally, when the technician searches availability, then locations with stock are listed by distance.
- AC-MOB-018-2: Given the device is offline, when the user opens availability, then the app says live data requires a connection and shows the last synced value with its age.
**Dependencies**: FR-INV-016, FR-INV-010
**Notes**: Used in journey UJ-06.

#### FR-MOB-019 — Push notifications for assignments

**Statement**: The system shall send a push notification to a technician when a work order line is assigned, reassigned or its priority becomes P1 Critical, and shall open the relevant work order when tapped.
**Priority**: Must
**Phase**: P1
**Personas**: P-02, P-01
**Rationale**: Assignments should reach technicians without polling. Push dispatch is within 30 seconds at p95 (NFR-PERF-011).
**Acceptance criteria**:
- AC-MOB-019-1: Given a supervisor assigns a line, when the assignment saves, then the technician's device receives a push within 30 seconds at p95.
- AC-MOB-019-2: Given the technician has muted assignments in preferences, when an assignment occurs, then no push is sent but the in-app notification center records it.
**Dependencies**: FR-NTF-003, FR-NTF-006, FR-WO-005
**Notes**: Delivery goes through FCM and APNs.

#### FR-MOB-020 — Spanish language

**Statement**: The system shall provide the full mobile user interface, validation messages and notification text in US Spanish, selectable per user and defaulting from the device language.
**Priority**: Must
**Phase**: P0
**Personas**: P-05, P-02
**Rationale**: Luis Ortega is bilingual, and many technicians and drivers prefer Spanish. NFR-I18N-001 sets English and Spanish at P0.
**Acceptance criteria**:
- AC-MOB-020-1: Given a user selects Spanish, when any mobile screen renders, then all interface text is in Spanish with no untranslated strings on core screens.
- AC-MOB-020-2: Given a Spanish-language user submits a DVIR, when a reviewer views it, then the record keeps the inspection item identifiers and shows both languages (FR-CMP-023).
**Dependencies**: NFR-I18N-001, FR-CMP-023, FR-NTF-014
**Notes**: User-entered free text is not translated.

#### FR-MOB-021 — French-Canadian language

**Statement**: The system shall provide the full mobile user interface, validation messages and notifications in French (Canada) for tenants in the Canada region.
**Priority**: Must
**Phase**: P3
**Personas**: P-02, P-05
**Rationale**: Quebec and bilingual Canadian operations require French; it ships with the Canada region.
**Acceptance criteria**:
- AC-MOB-021-1: Given a user selects French (Canada), when core screens render, then all interface text is in French with no English fallbacks.
- AC-MOB-021-2: Given a Canadian trip inspection (FR-CMP-025), when displayed, then it uses Canadian terminology.
**Dependencies**: NFR-I18N-002, FR-CMP-025, FR-TEN-014
**Notes**: Distances show in kilometers according to tenant unit settings.

#### FR-MOB-022 — Managed configuration for MDM-deployed devices

**Statement**: The system shall support managed app configuration through standard MDM channels to preset tenant, SSO connection, default language and shop device mode, and shall allow remote wipe of app data by an MDM command.
**Priority**: Should
**Phase**: P2
**Personas**: P-08, P-02
**Rationale**: City and utility IT teams deploy rugged phones with MDM and do not want technicians to enter tenant codes.
**Acceptance criteria**:
- AC-MOB-022-1: Given an MDM profile with tenant slug and SSO connection, when the app is installed, then it opens directly at that tenant's sign-in.
- AC-MOB-022-2: Given an MDM wipe command, when received, then local data and tokens are removed.
**Dependencies**: FR-MOB-001, FR-IAM-004
**Notes**: Compatible with Apple managed app configuration and Android Enterprise.

#### FR-MOB-023 — Shared shop device mode with quick user switch

**Statement**: The system shall provide a shared device mode in which several technicians use one device, switching users by PIN or badge within 5 seconds, with each user's changes and labor attributed to them.
**Priority**: Should
**Phase**: P1
**Personas**: P-02, P-01
**Rationale**: Some shops keep a few devices for a crew. Correct attribution matters for labor reporting and for certifications.
**Acceptance criteria**:
- AC-MOB-023-1: Given shared mode, when a technician enters a valid PIN, then the device switches to that user's Today screen and previous user data is hidden.
- AC-MOB-023-2: Given a labor timer started by user A, when user B takes over the device, then user A's timer remains attributed to user A.
**Dependencies**: FR-MOB-001, FR-IAM-011
**Notes**: Shared mode is configured by a Tenant Admin.

#### FR-MOB-024 — Capture technician signature on completion

**Statement**: The system shall capture a technician's signature on the device when completing a work order line or a PM, store it with the user, time, device and location, and attach it to the work order record.
**Priority**: Must
**Phase**: P0
**Personas**: P-02, P-04
**Rationale**: Signatures on completion support certification and audit traceability (NFR-CMP-002).
**Acceptance criteria**:
- AC-MOB-024-1: Given a technician completes a line, when they sign, then the signature image, user, timestamp and device identifier are stored with the line.
- AC-MOB-024-2: Given the device is offline, when the technician signs, then the signature is stored locally and syncs with the original device timestamp preserved (NFR-CMP-005).
**Dependencies**: NFR-CMP-002, NFR-CMP-005, FR-WO-011
**Notes**: Signatures are immutable once synced.


## 11. Functional Requirements: Telematics, Faults and Compliance

This section defines the three capability areas that connect what a vehicle reports to what the shop does and what regulators require: telematics ingest (FR-TEL, 24 requirements), fault management (FR-FLT, 16 requirements) and compliance (FR-CMP, 28 requirements). Together they carry business goals G-04 (cut unplanned downtime), G-05 (turn telematics into action) and G-06 (zero DOT audit findings attributable to missing platform records). The requirement format, priority codes and phase codes follow section 9.1, Conventions for Functional Requirements. Work order, asset and notification behavior that these requirements depend on is defined in section 9 and section 13.4 and is cited by ID.

### 11.1 Telematics Ingest (FR-TEL)

#### 11.1.1 Overview

Telematics ingest is the front door for everything a connected vehicle reports. It is owned by the Signals squad and implemented by two regional services: telematics-ingest, which authenticates, deduplicates and lands vendor deliveries, and telematics-normalizer, which decodes vendor payloads into canonical signals, resolves the device-to-asset binding, routes each signal to the correct cell and extracts meter readings and fault observations. The services are described in the architecture document; this section states what the product must do.

The platform supports five device vendors across three phases. Keelson Telematics and Brightwater Fleet Devices are live at Phase 0 (Private Alpha, 2027-01-11). Gannet Mobility joins at Phase 1 (Limited Availability, 2027-04-05). Ridgeback Systems and Northline OEM Connect join at Phase 3 (Expansion, 2027-11-01). At General Availability (2027-07-12) about 60,000 powered vehicles are expected to be connected; by 2028-12-31 the target is 196,000 connected vehicles, which is 70% of the 280,000 powered vehicles under management. The weighted average across vendors is about 2,180 records per connected vehicle per day, which produces about 1,500 messages per second on average at GA and about 4,950 per second at 196,000 connected vehicles. The weekday-morning peak factor is 3.5, or about 17,300 messages per second at full scale. The ingest path is designed for 25,000 messages per second sustained and 50,000 per second for 15 minutes during backlog replay after a vendor outage (see NFR-SCAL-002).

Three rules govern the whole area. First, no vendor delivery is acknowledged until it is durably landed, so that vendors which retry lose no data during a short platform outage; the acceptance objective is 99.9% of vendor deliveries (NFR-AVL-004). Second, the raw message is always kept exactly as received and the normalized signal is always reproducible from it. Raw telematics messages are retained for 18 months in total: 90 days in the hot store, then a cold archive until 18 months after receipt, after which they are deleted (FR-TEL-021). Normalized hourly rollups are retained for 7 years. Third, telematics is never on the critical path of maintenance: work orders, preventive maintenance and DVIRs keep working when telematics is degraded (NFR-AVL-005).

Latency targets are measured from vendor delivery to signal visible in the tenant's view: p95 of 60 seconds for push vendors (Keelson, Brightwater, Northline, Ridgeback) and p95 of 180 seconds for Gannet, which is polled every 120 seconds (NFR-PERF-006). A critical fault must reach an auto-created work order within p95 of 90 seconds (NFR-PERF-007, FR-FLT-006). The vendor interface contracts are specified in IR-001 through IR-007 in section 16.

Telematics is an add-on for Essentials tenants at $6 per connected vehicle per month with one vendor connection; Professional includes up to three vendor connections and Enterprise includes unlimited connections (FR-BIL-006). Connection counts are enforced at connection time by FR-TEN-011.

#### 11.1.2 Supported Device Vendors

| Vendor | Device or service | Transport | Cadence | Records per vehicle per day | Share of connected base (2028) | Phase |
| --- | --- | --- | --- | --- | --- | --- |
| Keelson Telematics | KT-400 J1939/OBD-II device | MQTT 3.1.1 over TLS direct to Tidewater's EMQX broker | Position every 30 s when moving and every 15 minutes parked; engine snapshot every 60 s; faults immediately | about 2,800 | 40% | P0 |
| Brightwater Fleet Devices | BWX-9 ELD | HTTPS webhook push from Brightwater cloud, batches up to 500 records | Every 60 s | about 1,400 | 30% | P0 |
| Gannet Mobility | Gannet Cloud API | REST pull, cursor-based; Tidewater polls each tenant account | Every 120 s | about 700 | 15% | P1 |
| Ridgeback Systems | RB-ELD Pro | Proprietary binary protocol RBP v3 over TLS TCP to Tidewater's ingest edge | Every 10 s when moving | about 5,200 | 10% | P3 |
| Northline OEM Connect | OEM-embedded telematics for Northline Trucks | HTTPS webhook JSON | Faults immediately; position every 5 minutes; odometer and engine hours daily | about 350 | 5% | P3 |

Keelson devices buffer up to 72 hours of data on the device and replay it when connectivity returns, which sets the raw-telematics recovery point objective of 1 hour (NFR-DR-003). Brightwater, Gannet, Ridgeback and Northline buffer in their own clouds and replay on request. The ingest design therefore treats vendors as the system of record for the most recent buffering window.

#### 11.1.3 Signal Types

Every vendor message is normalized into one or more signals in Tidewater's canonical format (see DR-019). The signal types are listed below. All signals carry `tenant_id`, `asset_id`, `device_id`, `vendor`, `observed_at` (device time, UTC) and `received_at` (platform time, UTC).

| Signal type | Content | Primary consumers |
| --- | --- | --- |
| position | Latitude, longitude, speed in mph, heading | Live map (FR-TEL-011), location trail (FR-TEL-012), geofences (FR-TEL-020) |
| meter | Odometer in miles, engine hours, PTO hours | Meter derivation (FR-TEL-010), PM due calculation (FR-PM-005) |
| engine | Coolant temperature (F), oil pressure (psi), fuel level (%), DEF level (%) | Engine trends (FR-TEL-018), fault context |
| fault | J1939 SPN/FMI, OBD-II DTC or OEM code, active or inactive flag | Fault management (section 11.2) |
| ignition | Ignition on or off, with idle detection | Utilization (FR-TEL-019), fault clearing (FR-FLT-008) |

#### FR-TEL-001 — Connect a Keelson account

**Statement:** The system shall let a Tenant Admin connect the tenant's Keelson Telematics account, provision the tenant's KT-400 devices with MQTT credentials scoped to that tenant, and show the connection in a connected state once the first message is received.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-08

**Rationale:** Keelson is the largest vendor in the connected base (40% by 2028) and is used by the Phase 0 design partners. Self-service connection removes a support-led step from onboarding and supports SM-10 (time to tenant go-live).

**Acceptance criteria:**
- AC-TEL-001-1: Given a Tenant Admin with the Keelson vendor entitlement, when the admin enters the Keelson account identifier and confirms the device list, then a TelematicsConnection is created with status `pending` and per-device MQTT credentials are issued once.
- AC-TEL-001-2: Given a pending Keelson connection, when the first message from a provisioned device is received, then the connection status becomes `connected` and `last_message_at` is set.
- AC-TEL-001-3: Given a tenant on Essentials that already has one vendor connection, when the admin tries to add a second, then the system refuses and points to the Professional plan (FR-TEN-011).

**Dependencies:** FR-AST-010, FR-TEN-011, FR-BIL-006, IR-002

#### FR-TEL-002 — Receive Keelson MQTT messages

**Statement:** The system shall accept MQTT 3.1.1 messages over TLS from Keelson KT-400 devices on Tidewater's EMQX broker, authenticate each device against its tenant-scoped credentials, and land every accepted message durably before acknowledging it.

**Priority:** Must

**Phase:** P0

**Personas:** P-01

**Rationale:** Direct device connection is the lowest-latency path in the platform and is the first leg of the critical fault journey (UJ-01). Acknowledging only after durable landing is what lets devices replay safely after any outage.

**Acceptance criteria:**
- AC-TEL-002-1: Given a provisioned KT-400 device, when it publishes a position message on its topic, then the message is acknowledged only after it is written to the raw landing store.
- AC-TEL-002-2: Given a device presenting credentials for tenant A, when it publishes to a topic belonging to tenant B, then the publish is rejected and an authentication event is recorded.
- AC-TEL-002-3: Given a Keelson push, when the signal is normalized, then it is visible to the tenant within 60 seconds at p95 (NFR-PERF-006).

**Dependencies:** FR-TEL-001, FR-TEL-015, IR-001, NFR-PERF-006

#### FR-TEL-003 — Receive Brightwater webhook deliveries

**Statement:** The system shall expose a signed HTTPS webhook receiver for Brightwater Fleet Devices that accepts batches of up to 500 records, verifies the batch signature, maps the delivery to a tenant connection and acknowledges the batch only after durable landing.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-05

**Rationale:** Brightwater BWX-9 ELD units carry the driver-facing hardware at several design partners and represent 30% of the connected base. Batch acknowledgment semantics keep Brightwater's own retry logic correct.

**Acceptance criteria:**
- AC-TEL-003-1: Given a batch of 500 records with a valid signature, when it is delivered, then the receiver returns success only after all records are landed.
- AC-TEL-003-2: Given a batch with an invalid signature, when it is delivered, then the receiver rejects it, lands nothing and records a security event.
- AC-TEL-003-3: Given a vendor retry of a batch already landed, when it arrives, then no duplicate signals result (FR-TEL-015).

**Dependencies:** FR-TEL-015, FR-TEL-016, IR-003, IR-004

#### FR-TEL-004 — Connect and poll a Gannet account

**Statement:** The system shall let a Tenant Admin authorize a Gannet Cloud API account and shall poll that account every 120 seconds using the vendor's cursor, respecting the vendor's rate limits and resuming from the last committed cursor after any failure.

**Priority:** Must

**Phase:** P1

**Personas:** P-01, P-08

**Rationale:** Gannet is used by 15% of the projected connected base and by several Classic customers who must migrate (G-01). Because Gannet is polled, its freshness target is wider (p95 of 180 seconds) and the cursor discipline matters more than for push vendors.

**Acceptance criteria:**
- AC-TEL-004-1: Given an authorized Gannet connection, when 120 seconds elapse, then the poller requests records after the stored cursor and advances the cursor only after the records are landed.
- AC-TEL-004-2: Given the vendor returns a rate-limit response, when the poller retries, then it backs off within the published limits and no cursor position is skipped.
- AC-TEL-004-3: Given a Gannet record, when it is normalized, then it is visible to the tenant within 180 seconds at p95.

**Dependencies:** FR-TEL-001, FR-TEL-023, IR-005, NFR-PERF-006

**Notes:** Gannet moved from Phase 0 to Phase 1 in version 1.4 of this document.

#### FR-TEL-005 — Connect Ridgeback devices

**Statement:** The system shall accept Ridgeback RB-ELD Pro connections using the proprietary RBP v3 binary protocol over TLS TCP at the Tidewater ingest edge, authenticate each device, decode RBP v3 frames and acknowledge frames only after durable landing.

**Priority:** Must

**Phase:** P3

**Personas:** P-01

**Rationale:** Ridgeback devices report every 10 seconds when moving and produce about 5,200 records per vehicle per day, the highest density of any vendor. They are needed for the Phase 3 expansion segment and drive the 50,000 messages per second backlog-replay design capacity.

**Acceptance criteria:**
- AC-TEL-005-1: Given a valid RBP v3 frame stream, when frames arrive, then each frame is decoded and acknowledged only after landing.
- AC-TEL-005-2: Given a malformed or truncated frame, when it is received, then it is rejected without closing healthy device sessions on the same edge node.
- AC-TEL-005-3: Given a Ridgeback fleet of 1,000 vehicles reporting while moving, when the load is sustained, then ingest keeps up with no growing backlog.

**Dependencies:** FR-TEL-007, FR-TEL-017, IR-006, NFR-SCAL-002

#### FR-TEL-006 — Connect Northline OEM Connect

**Statement:** The system shall receive Northline OEM Connect HTTPS webhook deliveries in JSON, map each delivery to the tenant that owns the vehicle by VIN, and normalize faults, position, odometer and engine hours.

**Priority:** Must

**Phase:** P3

**Personas:** P-01, P-06

**Rationale:** Northline OEM-embedded telematics lets fleets of Northline Trucks report without installing a device, and is the data source behind automated Northline warranty claims (FR-INT-012). It is 5% of the connected base.

**Acceptance criteria:**
- AC-TEL-006-1: Given a Northline delivery for a VIN that belongs to a tenant, when it is received, then the signals are attributed to that tenant's asset.
- AC-TEL-006-2: Given a delivery for a VIN that matches no tenant, when it is received, then it is held in the unmatched device queue and not shared across tenants (FR-TEL-009).
- AC-TEL-006-3: Given a Northline fault delivery, when it is normalized, then it is available to fault management within 60 seconds at p95.

**Dependencies:** FR-TEL-008, FR-TEL-009, FR-INT-012, IR-007

#### FR-TEL-007 — Normalize vendor messages into signals

**Statement:** The system shall decode every accepted vendor message into one or more canonical signals, convert units to miles, mph, degrees Fahrenheit, psi and percent, preserve the original device timestamp, and keep a reference from each signal to its raw message.

**Priority:** Must

**Phase:** P0

**Personas:** P-01

**Rationale:** A single canonical format is what lets faults, meters, maps and analytics work the same way for every vendor. The raw reference makes any signal explainable and reproducible, which is needed for dispute handling and for replay after a normalizer fix.

**Acceptance criteria:**
- AC-TEL-007-1: Given a Keelson engine snapshot in metric units, when it is normalized, then the stored coolant temperature is in degrees Fahrenheit and oil pressure in psi.
- AC-TEL-007-2: Given any normalized signal, when an operator inspects it, then the originating raw message can be retrieved while it is within retention.
- AC-TEL-007-3: Given a message with an unknown field, when it is normalized, then the known fields are processed and the unknown field is preserved in the raw record without failing the message.

**Dependencies:** FR-TEL-002, FR-TEL-003, DR-019

#### FR-TEL-008 — Match devices to assets by VIN

**Statement:** The system shall bind each incoming device to an asset by matching the device-reported VIN to the tenant's asset registry, create a device binding with a start date on a unique match, and decline to bind on an ambiguous or missing match.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-08

**Rationale:** Signals are useful only when attributed to the right asset. VIN matching removes manual mapping for most vehicles and keeps tenants from hand-keying device serials. Device-binding history (DR-021) preserves correct attribution when devices move between vehicles.

**Acceptance criteria:**
- AC-TEL-008-1: Given a device reporting a VIN that matches exactly one active asset in the tenant, when the first message is processed, then a device binding is created with `valid_from` set to the first observation.
- AC-TEL-008-2: Given a VIN matching no asset, when the message is processed, then the device is sent to the unmatched device queue (FR-TEL-009).
- AC-TEL-008-3: Given a device whose VIN now matches a different asset, when the change is confirmed, then the old binding is closed with `valid_to` and a new binding opens.

**Dependencies:** FR-AST-010, FR-AST-003, FR-TEL-009, DR-021

#### FR-TEL-009 — Unmatched device queue

**Statement:** The system shall hold devices that cannot be matched to an asset in a queue visible to Tenant Admins and Fleet Managers, retain their incoming signals while unmatched, and let a user match each device to an asset or ignore it.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-08

**Rationale:** Unmatched devices are the most common onboarding defect. Holding their data, rather than dropping it, means no history is lost while the tenant fixes the asset record.

**Acceptance criteria:**
- AC-TEL-009-1: Given an unmatched device, when a user opens the queue, then the device appears with vendor, serial, reported VIN, first and last seen times and a message count.
- AC-TEL-009-2: Given an unmatched device, when a user matches it to an asset, then the held signals are replayed against that asset with their original timestamps.
- AC-TEL-009-3: Given an ignored device, when it continues to report, then its messages are discarded after the raw record is landed and the queue does not reappear for it.

**Dependencies:** FR-TEL-008, FR-AST-010, FR-TEN-005

#### FR-TEL-010 — Derive odometer and engine hour readings

**Statement:** The system shall derive odometer and engine-hour meter readings from meter and engine signals, write them as meter readings with source `telematics`, apply the outlier rules of FR-AST-008 before acceptance, and prefer the most recent valid reading when sources disagree.

**Priority:** Must

**Phase:** P0 (goal G-03)

**Personas:** P-01, P-03

**Rationale:** Preventive maintenance is driven by meters. Automatic readings are the main reason PM on-time compliance can rise from the 71% baseline to at least 92% (G-03), because due points no longer wait for a manual odometer entry.

**Acceptance criteria:**
- AC-TEL-010-1: Given a valid odometer signal, when it is processed, then a meter reading with source `telematics` is recorded for the asset.
- AC-TEL-010-2: Given an odometer signal lower than the last accepted value, when it is processed, then the reading is flagged rejected with a reason and is not used for PM (FR-AST-008).
- AC-TEL-010-3: Given an accepted reading, when it is recorded, then PM due points for that asset are recalculated within 5 minutes (FR-PM-005, NFR-PERF-008).

**Dependencies:** FR-AST-007, FR-AST-008, FR-PM-005, NFR-PERF-008

#### FR-TEL-011 — Live map of last known positions

**Statement:** The system shall show a live map of the last known position of every connected asset the user is permitted to see, filterable by location, asset group and status, with position age shown and stale positions marked.

**Priority:** Should

**Phase:** P1

**Personas:** P-01, P-06

**Rationale:** Shop managers and operations leaders ask where a unit is before they schedule repair or send a mobile technician. The map reuses position signals already ingested for meters, so it adds little ingest cost.

**Acceptance criteria:**
- AC-TEL-011-1: Given a tenant with connected assets, when a Fleet Manager opens the map, then each asset appears at its last known position with the age of that position.
- AC-TEL-011-2: Given a position older than the tenant's stale threshold, when displayed, then the marker is visually distinct and not shown by color alone (NFR-ACC-004).
- AC-TEL-011-3: Given a user whose role is scoped to one location, when the map loads, then only assets in that scope appear (NFR-PRIV-001).

**Dependencies:** FR-TEL-014, FR-IAM-008, NFR-PRIV-001

#### FR-TEL-012 — Location history trail per asset

**Statement:** The system shall show a trail of an asset's recorded positions over a selected period of up to 30 days, restricted to roles with location permission, and shall not render trails for assets assigned to Driver users outside their own vehicles.

**Priority:** Should

**Phase:** P1

**Personas:** P-01

**Rationale:** Trails help diagnose roadside breakdowns and verify that a unit visited a yard or shop. Location is personal data about drivers, so access is limited and the period is bounded.

**Acceptance criteria:**
- AC-TEL-012-1: Given an asset with position signals, when a permitted user selects a date range of 7 days, then the trail renders from stored position signals.
- AC-TEL-012-2: Given a range longer than 30 days, when requested, then the system limits the display and explains the limit.
- AC-TEL-012-3: Given a user without location permission, when the trail is requested, then the request is denied and audited.

**Dependencies:** FR-TEL-011, FR-IAM-016, NFR-PRIV-001

#### FR-TEL-013 — Show telematics connection health

**Statement:** The system shall show Tenant Admins, per vendor connection, the status, last message time, message rate, count of connected, silent and unmatched devices, and the most recent error.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-08

**Rationale:** Tenants cannot act on faults they do not receive. Health visibility lets an administrator tell a vendor outage from a platform problem without opening a support ticket (UJ-16, NFR-OBS-004).

**Acceptance criteria:**
- AC-TEL-013-1: Given a connected vendor, when an admin opens connection health, then status, last message time and device counts are shown and refreshed at least every 60 seconds.
- AC-TEL-013-2: Given a vendor that has delivered nothing for 15 minutes, when the page is viewed, then the connection shows a degraded state and the time of the last delivery.

**Dependencies:** FR-TEL-001, FR-TEL-014, NFR-OBS-004

#### FR-TEL-014 — Alert on stale devices

**Statement:** The system shall detect devices that have sent no signal for longer than a configurable threshold (default 24 hours for parked assets) and notify the tenant's subscribed roles through the notification event catalog.

**Priority:** Should

**Phase:** P1

**Personas:** P-01

**Rationale:** A silent device looks identical to a healthy vehicle with no faults. Stale-device alerts prevent false assurance and support G-05.

**Acceptance criteria:**
- AC-TEL-014-1: Given a device silent past the threshold, when the check runs, then a stale-device notification is queued once per silence episode.
- AC-TEL-014-2: Given a device that resumes reporting, when the next signal arrives, then the stale state clears and a recovery event is recorded.
- AC-TEL-014-3: Given an asset with status `inactive` or `disposed`, when the check runs, then no alert is raised.

**Dependencies:** FR-NTF-001, FR-TEL-013, FR-AST-006

#### FR-TEL-015 — Deduplicate repeated vendor messages

**Statement:** The system shall detect and discard repeated deliveries of the same vendor message using a vendor message identifier or a content key, with a deduplication window of 24 hours, while keeping the first raw copy.

**Priority:** Must

**Phase:** P0

**Personas:** P-01

**Rationale:** Vendors retry on timeouts and replay buffers after outages, so duplicates are normal. Without deduplication, meter and fault counts inflate and PM and fault logic misfire.

**Acceptance criteria:**
- AC-TEL-015-1: Given the same message delivered twice within 24 hours, when processed, then exactly one signal results.
- AC-TEL-015-2: Given two distinct messages with identical timestamps but different identifiers, when processed, then both are retained.
- AC-TEL-015-3: Given a duplicate, when discarded, then a counter for the vendor is incremented for health reporting.

**Dependencies:** FR-TEL-002, FR-TEL-003, FR-TEL-016

#### FR-TEL-016 — Accept late and out-of-order messages

**Statement:** The system shall accept messages that arrive late or out of order, order signals by device observation time, and apply a later-arriving older reading to history without overwriting a newer last-known state.

**Priority:** Must

**Phase:** P0

**Personas:** P-01

**Rationale:** Keelson devices buffer up to 72 hours and replay after loss of coverage. History must be correct after replay, and last-known position and meters must not move backwards.

**Acceptance criteria:**
- AC-TEL-016-1: Given a 20-hour-old buffered message arriving now, when processed, then it is stored at its observed time and the last-known position is unchanged.
- AC-TEL-016-2: Given a buffered odometer reading older than the current accepted reading, when processed, then it is kept in meter history and does not regress the current value.
- AC-TEL-016-3: Given a message with an observed time more than 5 minutes in the future, when processed, then it is accepted, flagged for clock skew and shown with its received time.

**Dependencies:** FR-TEL-010, FR-TEL-015, NFR-DR-003

#### FR-TEL-017 — Replay backlog after a vendor outage

**Statement:** The system shall let Tidewater operators request replay from a vendor for a stated period after an outage, ingest the backlog at up to 50,000 messages per second for 15 minutes without degrading live ingest, and report the recovered range to affected tenants.

**Priority:** Must

**Phase:** P1

**Personas:** P-01

**Rationale:** Vendor outages occur and the vendor buffer is the recovery source for raw telematics (recovery point of 1 hour). Journey UJ-16 depends on replay being safe, idempotent and visible.

**Acceptance criteria:**
- AC-TEL-017-1: Given a vendor outage of 3 hours, when replay is run, then backlog signals are stored at their observed times and no duplicates result.
- AC-TEL-017-2: Given replay at the design rate, when live traffic continues, then live signals still meet the p95 freshness target (NFR-PERF-006).
- AC-TEL-017-3: Given a completed replay, when a Tenant Admin views connection health, then the recovered period is shown.

**Dependencies:** FR-TEL-015, FR-TEL-016, FR-TEL-013, NFR-SCAL-002, IR-004

#### FR-TEL-018 — Engine data trends per asset

**Statement:** The system shall chart engine signals for an asset over time, including coolant temperature, oil pressure, fuel level and DEF level, with fault occurrences overlaid.

**Priority:** Should

**Phase:** P2

**Personas:** P-01, P-02

**Rationale:** A trend lets a technician see whether a fault came with a gradual change or a sudden one, and shortens diagnosis time (G-04).

**Acceptance criteria:**
- AC-TEL-018-1: Given an asset with engine signals, when a user selects 7 days, then the series are charted with fault markers.
- AC-TEL-018-2: Given a period beyond the hot window, when selected, then hourly rollups are used and the chart states the resolution.

**Dependencies:** FR-TEL-007, FR-FLT-009

#### FR-TEL-019 — Idle time and utilization signals

**Statement:** The system shall compute idle time and utilization per asset per day from ignition, speed and engine-hour signals, and expose them to analytics.

**Priority:** Should

**Phase:** P2

**Personas:** P-06, P-01

**Rationale:** Idle time and utilization inform replacement decisions and fuel cost (FR-ANL-015) and are the basis for engine-hour estimation where meters are missing.

**Acceptance criteria:**
- AC-TEL-019-1: Given a day of ignition and speed signals, when computed, then idle minutes equal the time with ignition on and speed zero.
- AC-TEL-019-2: Given an asset with no telematics, when queried, then utilization is shown as unavailable rather than zero.

**Dependencies:** FR-TEL-007, FR-ANL-015

#### FR-TEL-020 — Geofences for yards and shops

**Statement:** The system shall let a Tenant Admin define circular or polygon geofences for locations and record entry and exit events for connected assets.

**Priority:** Could

**Phase:** P2

**Personas:** P-01

**Rationale:** Entry and exit events show when units arrive for service and can later start downtime clocks automatically. The need is real but not yet a launch blocker.

**Acceptance criteria:**
- AC-TEL-020-1: Given a geofence on a shop, when an asset's positions cross the boundary, then an entry event is recorded with the observed time.
- AC-TEL-020-2: Given overlapping geofences, when an asset enters, then each geofence records its own event.

**Dependencies:** FR-TEN-004, FR-TEL-011

#### FR-TEL-021 — Retain raw telematics messages

**Statement:** The system shall retain every raw telematics message exactly as received for 18 months in total: 90 days in the hot store, then a cold archive in object storage until 18 months after receipt, after which the message is deleted.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-04

**Rationale:** Raw messages are the evidence behind every derived signal, meter reading and fault event, and they allow signals to be rebuilt after a normalizer correction. Keeping them in cold storage after 90 days holds cost within the hosting target of $1.10 per powered vehicle per month (G-07).

**Acceptance criteria:**
- AC-TEL-021-1: Given a raw message received today, when 90 days have passed, then it is no longer in the hot store and is available from the cold archive.
- AC-TEL-021-2: Given a raw message older than 18 months after receipt, when the retention job runs, then the message is deleted from the cold archive and is not recoverable by tenants.
- AC-TEL-021-3: Given a tenant that has been offboarded, when its purge completes, then its raw messages are removed from both stores (FR-TEN-010).

**Dependencies:** FR-TEL-007, FR-TEN-010, DR-022

**Notes:** Normalized hourly rollups (7 years) and fault events (7 years) are retained independently of raw messages.

#### FR-TEL-022 — Export telematics data per tenant

**Statement:** The system shall let a Tenant Admin request an export of the tenant's normalized signals for a date range and selected assets as Parquet or CSV, delivered to a download link or the tenant's S3 bucket.

**Priority:** Should

**Phase:** P2

**Personas:** P-06, P-08

**Rationale:** Customers want to analyze their own telematics in their own tools. The export complements the Enterprise data-export entitlement (FR-ANL-019).

**Acceptance criteria:**
- AC-TEL-022-1: Given a request for 30 days of signals for 100 assets, when it completes, then a file with only that tenant's data is delivered.
- AC-TEL-022-2: Given an export in progress, when the requester leaves the page, then completion is notified through the notification center.

**Dependencies:** FR-ANL-019, FR-IAM-016, FR-NTF-001

#### FR-TEL-023 — Rotate vendor credentials

**Statement:** The system shall let a Tenant Admin rotate the credentials of a vendor connection without data loss, accepting old and new credentials for an overlap period of 24 hours, and shall warn before stored credentials expire.

**Priority:** Must

**Phase:** P1

**Personas:** P-08

**Rationale:** Credentials that cannot be rotated invite security findings (NFR-SEC-012) and silent outages when they expire unnoticed.

**Acceptance criteria:**
- AC-TEL-023-1: Given a Gannet connection, when the admin submits new credentials, then the poller switches without a gap in polling.
- AC-TEL-023-2: Given credentials expiring in 14 days, when the check runs, then the admin is notified.
- AC-TEL-023-3: Given a rotation, when completed, then an audit event records who rotated which connection.

**Dependencies:** FR-TEL-001, FR-TEL-004, FR-TEN-015, NFR-SEC-012

#### FR-TEL-024 — Meter telematics usage per tenant

**Statement:** The system shall count connected vehicles and messages per vendor per tenant per day and send the connected-vehicle count to billing as the basis for the Essentials telematics add-on.

**Priority:** Must

**Phase:** P1

**Personas:** P-06

**Rationale:** The $6 per vehicle per month Essentials add-on and the hosting cost target both require accurate per-tenant usage (SM-13).

**Acceptance criteria:**
- AC-TEL-024-1: Given a vehicle that reported on any day of the month, when usage is computed, then it counts as connected for that day.
- AC-TEL-024-2: Given the end of a billing period, when usage is sent, then billing receives the high-water mark of connected vehicles.

**Dependencies:** FR-BIL-002, FR-BIL-006, FR-TEN-016

### 11.2 Fault Management (FR-FLT)

#### 11.2.1 Overview

Fault management turns diagnostic trouble codes reported by vehicles into decisions. It is owned by the Signals squad and implemented by fault-service, which consumes `tw.telematics.fault-observed.v1`, matches each observation to the fault code catalog, collapses repeats into fault events and applies tenant rules to decide whether to alert, create a work order or wait. Fault management carries goal G-05: at least 60% of critical faults lead to a work order or a recorded dismissal within 4 business hours. Success metric SM-05 targets a P75 of 4 business hours or less from critical fault to work order or dismissal.

Volumes drive the design. Before deduplication a connected vehicle produces about 0.4 fault records per day; after deduplication about 0.06 fault events per vehicle per day. At 196,000 connected vehicles that is about 11,800 fault events per day across the platform. Fault codes follow two public standards: J1939 for heavy-duty vehicles (identified by SPN and FMI) and OBD-II for light and medium duty (P, B, C and U codes), plus OEM-specific codes in the catalog. The product must serve a technician who wants a plain description and a likely cause, and a manager who wants to know which faults are costing downtime.

A critical fault must reach an auto-created work order within p95 of 90 seconds from vendor delivery (NFR-PERF-007). Work orders created from faults are defined in FR-WO-015; the fault-to-WO link is carried on the fault event.

#### 11.2.2 Fault Event Lifecycle

A fault event is a deduplicated occurrence of one fault code on one asset. Observations of the same asset and code within 24 hours extend the existing event; an observation after 24 hours of silence opens a new event. Events move through five states: open, acknowledged, in repair, cleared and dismissed.

```mermaid
stateDiagram-v2
    [*] --> Open: first observation
    Open --> Acknowledged: user acknowledges
    Open --> InRepair: work order created or attached
    Acknowledged --> InRepair: work order created or attached
    Open --> Dismissed: dismissed with reason
    Acknowledged --> Dismissed: dismissed with reason
    Open --> Cleared: inactive flag or 72 engine-on hours without report
    Acknowledged --> Cleared: inactive flag or 72 engine-on hours without report
    InRepair --> Cleared: vehicle stops reporting after repair
    Cleared --> Open: same code reported again after 24 hours
    Dismissed --> Open: snooze expires and code is still active
    Cleared --> [*]
    Dismissed --> [*]
```

*Figure 11-1. Fault event lifecycle.*

A fault is cleared when the vehicle has not reported it for 72 hours of engine-on time or when the vendor sends an inactive flag (FR-FLT-008). A dismissal always records the user and a reason (FR-FLT-005). Fault events are retained for 7 years.

#### 11.2.3 Default Severity Rules

Every fault code in the global catalog carries a default severity of info, warning or critical. Tenants can override severity by code or by asset class (FR-FLT-003). The platform defaults treat the following as critical:

| Condition | Typical identification | Default action |
| --- | --- | --- |
| Engine derate | J1939 derate indicator, OEM derate codes | Critical; auto-create P1 Critical work order; notify Fleet Manager and Shop Supervisor |
| Low oil pressure | SPN 100 with low-severity FMI | Critical; auto-create P1 Critical work order; notify |
| High coolant temperature | SPN 110 with high-severity FMI | Critical; auto-create P1 Critical work order; notify |
| SCR inducement | SPN 5246 and OEM inducement codes | Critical; escalate per FR-FLT-015 |
| ABS warning on a tractor | SPN 563, tractor asset classes only | Critical; auto-create P2 High work order; notify |

Warning-level faults (for example an amber DPF regeneration request) appear in the fault inbox but do not create work orders by default. Info-level codes are logged and shown in asset fault history only.

#### FR-FLT-001 — Maintain the fault code catalog

**Statement:** The system shall maintain a global, versioned catalog of fault codes covering J1939 SPN/FMI pairs, OBD-II codes and OEM codes, each with a description, default severity, VMRS system code and protocol, and shall allow Tidewater staff to publish catalog updates without redeploying services.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-02

**Rationale:** Raw codes are meaningless to most users. A versioned catalog gives fault events stable meanings and makes later severity changes traceable (DR-020).

**Acceptance criteria:**
- AC-FLT-001-1: Given a J1939 fault with SPN 100 and a low-pressure FMI, when matched, then the event shows the catalog description and default severity.
- AC-FLT-001-2: Given a catalog update, when published, then existing events keep the catalog version they were opened under.
- AC-FLT-001-3: Given an unknown code, when received, then the event opens with severity warning and the code is queued for catalog review.

**Dependencies:** DR-020, FR-TEL-007

#### FR-FLT-002 — Deduplicate occurrences into fault events

**Statement:** The system shall collapse repeated observations of the same fault code on the same asset within 24 hours into one fault event, updating first-seen time, last-seen time and occurrence count.

**Priority:** Must

**Phase:** P0

**Personas:** P-01

**Rationale:** Vehicles can report one fault every few seconds. Without deduplication the inbox floods and users stop trusting it, which defeats G-05. Reduction from about 0.4 records to about 0.06 events per vehicle per day is the design assumption.

**Acceptance criteria:**
- AC-FLT-002-1: Given 50 observations of one code in 2 hours, when processed, then one fault event with occurrence count 50 exists.
- AC-FLT-002-2: Given an observation 25 hours after the last, when processed, then a new event opens.
- AC-FLT-002-3: Given two different codes on the same asset, when processed, then two separate events exist.

**Dependencies:** FR-TEL-015, FR-FLT-001

#### FR-FLT-003 — Tenant fault severity rules

**Statement:** The system shall let a Fleet Manager or Tenant Admin define fault rules that match by code or asset class and set a severity override, whether a work order is auto-created, the work order priority and the roles to notify.

**Priority:** Must

**Phase:** P0

**Personas:** P-01

**Rationale:** Tolerance for a fault differs by use. A refuse truck and a sedan need different treatment of the same code. Tenant rules put that judgment with the tenant and not in code.

**Acceptance criteria:**
- AC-FLT-003-1: Given a rule that sets a code to critical for asset class "Class 8 Tractor", when that code occurs on a tractor, then the event severity is critical.
- AC-FLT-003-2: Given a code-level rule and a class-level rule that both match, when evaluated, then the code-level rule wins.
- AC-FLT-003-3: Given a rule change, when saved, then an audit event records the old and new values.

**Dependencies:** FR-FLT-001, FR-AST-004, FR-TEN-015

#### FR-FLT-004 — Fault inbox for triage

**Statement:** The system shall provide a fault inbox listing open and acknowledged fault events sorted by severity and age, with filters for location, asset class, code and status, and with actions to acknowledge, dismiss, snooze and create or attach a work order.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-02

**Rationale:** The inbox answers Ray Delgado's complaint that fault alerts live in a separate portal that nobody turns into work orders. It is the single triage surface.

**Acceptance criteria:**
- AC-FLT-004-1: Given open faults of mixed severity, when the inbox loads, then critical faults appear first, oldest first.
- AC-FLT-004-2: Given a selection of events, when a user chooses "Create work order", then the work order is created from FR-WO-015 and the events move to in repair.
- AC-FLT-004-3: Given a user scoped to one location, when the inbox loads, then only faults for that scope appear.

**Dependencies:** FR-WO-015, FR-IAM-008, FR-FLT-005

#### FR-FLT-005 — Acknowledge, dismiss and snooze faults

**Statement:** The system shall let permitted users acknowledge a fault event, dismiss it with a required reason, or snooze it for a period of up to 30 days, and shall record the user and time of each action.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-02

**Rationale:** Some faults are known and accepted. A recorded dismissal counts toward the G-05 measure and gives an audit trail for the decision.

**Acceptance criteria:**
- AC-FLT-005-1: Given an open event, when a user dismisses it without a reason, then the action is refused.
- AC-FLT-005-2: Given a snoozed event, when the snooze expires and the code is still active, then the event returns to open and notifies again.
- AC-FLT-005-3: Given a dismissal, when completed, then `dismissed_by` and `dismissal_reason` are stored.

**Dependencies:** FR-FLT-004, FR-IAM-016

#### FR-FLT-006 — Auto-create work orders for critical faults

**Statement:** The system shall create a work order automatically when a fault event resolves to critical severity and the matching rule has auto-create enabled, link the work order to the event, and complete the creation within p95 of 90 seconds of vendor delivery.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-02

**Rationale:** This is the core of G-05. Without automatic creation, critical faults wait for a person to notice them.

**Acceptance criteria:**
- AC-FLT-006-1: Given a critical engine derate fault with auto-create enabled, when the event opens, then a P1 Critical work order of type `fault` exists and the event is in repair.
- AC-FLT-006-2: Given an open work order already exists on the asset for the same system, when a critical fault arrives, then the fault is attached instead of creating a second order (FR-FLT-007).
- AC-FLT-006-3: Given 1,000 critical faults in an hour across tenants, when processed, then 95% of work orders exist within 90 seconds (NFR-PERF-007).

**Dependencies:** FR-WO-015, FR-FLT-003, FR-FLT-007, NFR-PERF-007

#### FR-FLT-007 — Attach fault events to an existing work order

**Statement:** The system shall let a user, or the auto-create rule, attach one or more fault events to an existing open work order for the same asset instead of creating a new one.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-02

**Rationale:** Technicians often already have a unit in the bay. A second work order for the same repair splits cost and history.

**Acceptance criteria:**
- AC-FLT-007-1: Given an open work order on the asset, when a user attaches a fault event, then the event shows the work order number and moves to in repair.
- AC-FLT-007-2: Given a work order on a different asset, when attach is attempted, then it is refused.

**Dependencies:** FR-WO-015, FR-WO-003

#### FR-FLT-008 — Clear faults when the vehicle stops reporting them

**Statement:** The system shall mark a fault event cleared when the code has not been reported for 72 hours of engine-on time or when the vendor sends an inactive flag for the code, and shall record the clearing basis.

**Priority:** Must

**Phase:** P0

**Personas:** P-01

**Rationale:** Intermittent faults should not stay open forever, and a parked truck should not clear a fault just by sitting still. Engine-on time is the fair measure.

**Acceptance criteria:**
- AC-FLT-008-1: Given an open event and a vendor inactive flag, when received, then the event is cleared with basis `vendor_inactive`.
- AC-FLT-008-2: Given 72 hours of calendar time with only 5 engine-on hours, when evaluated, then the event is not cleared.
- AC-FLT-008-3: Given 72 engine-on hours without a report, when evaluated, then the event is cleared with basis `engine_hours`.

**Dependencies:** FR-TEL-007, FR-FLT-002

#### FR-FLT-009 — Fault history per asset

**Statement:** The system shall show every fault event for an asset with status, severity, durations, linked work order and the user who acted, filterable by period and code, for the full 7-year retention period.

**Priority:** Must

**Phase:** P0

**Personas:** P-01, P-02

**Rationale:** Technicians ask what the unit has been doing before they open the hood. History supports recurrence detection and warranty claims.

**Acceptance criteria:**
- AC-FLT-009-1: Given an asset with 12 events, when the history tab opens, then all 12 are listed newest first.
- AC-FLT-009-2: Given a fault event, when opened, then the linked work order and the dismissal reason, if any, are shown.

**Dependencies:** FR-FLT-002, FR-WO-030

#### FR-FLT-010 — Notify on critical faults

**Statement:** The system shall publish a notification event when a fault event opens or escalates to critical, deliverable by push, SMS, email and in-app to the roles in the matching rule, and exempt from quiet hours.

**Priority:** Must

**Phase:** P0

**Personas:** P-01

**Rationale:** Notification is how a critical fault reaches a person who is not looking at the inbox. Critical faults are exempt from the default 21:00 to 06:00 quiet hours.

**Acceptance criteria:**
- AC-FLT-010-1: Given a critical event, when opened, then subscribed Fleet Managers and Shop Supervisors receive a notification (FR-NTF-001).
- AC-FLT-010-2: Given a critical event at 02:00 tenant local time, when opened, then notification is sent despite quiet hours.
- AC-FLT-010-3: Given an event extended by a repeat observation, when processed, then no duplicate notification is sent.

**Dependencies:** FR-NTF-001, FR-NTF-008, FR-FLT-003

#### FR-FLT-011 — Detect recurring faults

**Statement:** The system shall flag an asset when the same fault code opens three or more events within 30 days, and show the flag in the inbox and on the asset.

**Priority:** Should

**Phase:** P1

**Personas:** P-01, P-02

**Rationale:** A fault that returns after repair signals a misdiagnosis or a failing part. Flagging it prevents repeated shallow fixes.

**Acceptance criteria:**
- AC-FLT-011-1: Given three events for one code in 30 days, when the third opens, then the recurrence flag is set.
- AC-FLT-011-2: Given a flagged asset, when a work order is created for the code, then the work order shows the prior repairs.

**Dependencies:** FR-FLT-002, FR-FLT-009

#### FR-FLT-012 — Track fault-to-repair outcomes

**Statement:** The system shall record, for each fault event closed through a work order, the correction and VMRS work accomplished, and report how often a given code led to a repair, a part replacement or no fault found.

**Priority:** Should

**Phase:** P2

**Personas:** P-01, P-06

**Rationale:** Outcome data teaches tenants which alerts deserve auto-creation and which are noise.

**Acceptance criteria:**
- AC-FLT-012-1: Given a closed work order linked to a fault, when the report runs, then the outcome is counted by code.
- AC-FLT-012-2: Given a fault dismissed without repair, when the report runs, then it is counted as dismissed.

**Dependencies:** FR-WO-008, FR-WO-011, FR-ANL-010

#### FR-FLT-013 — Measure time from fault to action

**Statement:** The system shall record, for each critical fault event, the elapsed business time from first seen to the first work order creation or dismissal, and expose the P75 and the share within 4 business hours.

**Priority:** Must

**Phase:** P1 (SM-05)

**Personas:** P-01

**Rationale:** SM-05 and G-05 cannot be proven without a defined clock. The clock uses tenant business hours.

**Acceptance criteria:**
- AC-FLT-013-1: Given a critical event opened Friday 16:00 and acted on Monday 08:00, when measured and the shop opens 08:00 to 17:00, then elapsed business time is 1 hour.
- AC-FLT-013-2: Given a month of events, when queried, then P75 and the percentage within 4 business hours are returned per tenant.

**Dependencies:** FR-TEN-005, FR-ANL-010, SM-05

#### FR-FLT-014 — Fault descriptions and repair hints

**Statement:** The system shall show, with each fault, a plain-language description, probable causes and a repair hint drawn from the catalog and from the tenant's own past corrections for the same code on the same asset class.

**Priority:** Should

**Phase:** P1

**Personas:** P-02

**Rationale:** Keisha Barnwell should not need a second website to learn what SPN 3251 means.

**Acceptance criteria:**
- AC-FLT-014-1: Given a cataloged code, when the fault is opened, then description and probable causes are shown on web and mobile.
- AC-FLT-014-2: Given past tenant corrections for the code, when shown, then up to three recent ones are listed with dates.

**Dependencies:** FR-FLT-001, FR-FLT-012, FR-MOB-003

#### FR-FLT-015 — Escalate aftertreatment derate faults

**Statement:** The system shall escalate an SCR inducement or aftertreatment derate fault that stays unacknowledged for 30 minutes by raising its work order to P1 Critical, notifying the escalation roles, and marking the asset as at risk of out-of-service.

**Priority:** Must

**Phase:** P1

**Personas:** P-01

**Rationale:** Inducement progressively limits speed and finally prevents restart. Time is short and the failure is common on current diesel fleets.

**Acceptance criteria:**
- AC-FLT-015-1: Given an unacknowledged SCR inducement fault, when 30 minutes pass, then the work order is P1 Critical and the escalation notification is sent.
- AC-FLT-015-2: Given an acknowledged fault, when 30 minutes pass, then no escalation occurs.

**Dependencies:** FR-FLT-006, FR-NTF-010, FR-WO-019

#### FR-FLT-016 — Fleet-wide fault trends

**Statement:** The system shall show fleet-wide fault counts and rates by code, asset class, make, model and model year over selectable periods.

**Priority:** Should

**Phase:** P2

**Personas:** P-06, P-01

**Rationale:** Patterns across a class of vehicles inform recall-type campaigns (FR-WO-022) and purchase decisions.

**Acceptance criteria:**
- AC-FLT-016-1: Given 12 months of events, when grouped by model year, then rates per 100 vehicles are shown.
- AC-FLT-016-2: Given a click on a count, when selected, then the underlying events are listed.

**Dependencies:** FR-ANL-010, FR-ANL-021

### 11.3 Compliance (FR-CMP)

#### 11.3.1 Overview

Compliance covers the records a US motor carrier or public fleet must keep and be able to prove: driver vehicle inspection reports (DVIRs), repair certifications, annual inspections and maintenance records. It is owned by the Compliance squad and implemented by compliance-service, with Priya Ramanathan acting as product manager. The area carries goal G-06: zero DOT audit findings attributable to missing platform records, and 100% traceability from DVIR defect to repair certification. Success metric SM-07 targets at least 95% of DVIRs submitted digitally in tenants using compliance, from a 38% baseline.

Scale is large. At full scale the platform expects about 95 million DVIRs per year, about 1.6 DVIRs per CDL vehicle per operating day. A no-defect DVIR must take no more than 3 minutes (NFR-USE-002) and should be possible in under 1 minute on the fast path (FR-CMP-010). The requirements share a principle: a compliance record is immutable once submitted. Corrections are new records linked to the original, never edits (FR-CMP-017, NFR-CMP-001).

The area depends on mobile (the driver DVIR mode, FR-MOB-016, and mechanic certification, FR-MOB-011), on work orders (defects become work orders, FR-WO-014) and on notifications. DVIR retention in the platform is 3 years, longer than the regulatory minimum of 3 months. Annual inspection records are retained for 3 years against a regulatory minimum of 14 months.

#### 11.3.2 Regulatory Basis

| Citation | Subject | How the platform responds |
| --- | --- | --- |
| 49 CFR 396.3 | Inspection, repair and maintenance records for each vehicle | Maintenance recordkeeping per asset (FR-CMP-018); work order history (FR-WO-030) |
| 49 CFR 396.11 | Driver vehicle inspection report, post-trip | Post-trip DVIR with defects and signature (FR-CMP-002, FR-CMP-003) |
| 49 CFR 396.13 | Driver inspection before operating the vehicle; review of the last DVIR | Pre-trip DVIR; driver acknowledgment of repairs (FR-CMP-008) |
| 49 CFR 396.17 | Periodic (annual) inspection | Tracking and records (FR-CMP-011, FR-CMP-012) |
| 49 CFR 396.21 | Periodic inspection report and record retention | Report content and 3-year retention (FR-CMP-012, FR-CMP-019) |
| Canada, National Safety Code Schedule 1 | Trip inspections | Phase 3 only (FR-CMP-025) |

Retention in the platform: DVIRs and defect certifications 3 years (regulatory minimum 3 months); annual inspection records 3 years (regulatory minimum 14 months); asset maintenance records 18 months after the asset leaves the tenant's control, never less than the 7-year work order rule. The platform provides tooling; compliance with the regulations remains the tenant's responsibility, and Gloria Featherstone reviews this section for regulatory accuracy.

#### 11.3.3 DVIR and Defect Lifecycle

A DVIR moves through: submitted; defects open; defects certified; reviewed. A defect moves through: open, in repair, repaired or no repair needed. A defect with severity out of service sets the asset out of service until a mechanic certifies it. A DVIR with no defects goes directly from submitted to reviewed on the fast path.

```mermaid
flowchart LR
    A[Driver submits DVIR] --> B{Defects?}
    B -- No --> C[Reviewed automatically]
    B -- Yes --> D[Defect recorded with severity]
    D --> E{Out of service?}
    E -- Yes --> F[Asset set out of service]
    E -- No --> G[Defect open]
    F --> H[Work order created]
    G --> H
    H --> I[Mechanic repairs]
    I --> J[Mechanic certifies repaired or no repair needed]
    J --> K[Driver acknowledges]
    K --> L[Compliance Officer reviews]
```

*Figure 11-2. DVIR and defect lifecycle.*

#### FR-CMP-001 — Configure DVIR inspection templates

**Statement:** The system shall let a Compliance Officer or Tenant Admin configure DVIR inspection templates by asset class, with ordered inspection items grouped by vehicle system, required and optional items, and separate pre-trip and post-trip variants, starting from a platform default that covers the items in 49 CFR 396.11.

**Priority:** Must

**Phase:** P0

**Personas:** P-04, P-05

**Rationale:** A tractor, a straight truck and a trailer do not share a checklist. Starting from a default shortens onboarding.

**Acceptance criteria:**
- AC-CMP-001-1: Given a new tenant, when a template is created for an asset class, then it begins with the platform default items.
- AC-CMP-001-2: Given a template edit, when saved, then it applies to DVIRs started after the save and earlier DVIRs keep the version they were submitted under (NFR-CMP-003).
- AC-CMP-001-3: Given an asset class not marked DOT regulated, when no template exists, then no DVIR is required.

**Dependencies:** FR-AST-004, FR-CMP-023, DR-014

#### FR-CMP-002 — Submit pre-trip and post-trip DVIRs

**Statement:** The system shall let a driver submit a pre-trip or post-trip DVIR for an assigned or selected asset from the mobile app, walking the template for the asset class and recording each item as satisfactory or defective.

**Priority:** Must

**Phase:** P0

**Personas:** P-05

**Rationale:** Digital submission replaces paper pads and is the basis of SM-07. Luis Ortega needs to finish in under 3 minutes.

**Acceptance criteria:**
- AC-CMP-002-1: Given a driver and a tractor, when the driver opens a pre-trip DVIR, then the template for the tractor's class is shown.
- AC-CMP-002-2: Given a completed DVIR, when submitted, then it is stored immutably with a submission time and the asset's meter reading.
- AC-CMP-002-3: Given a no-defect DVIR, when timed in usability testing, then median completion is no more than 3 minutes (NFR-USE-002).

**Dependencies:** FR-MOB-016, FR-CMP-001, FR-CMP-024, NFR-USE-002

#### FR-CMP-003 — Capture driver signature, time and location

**Statement:** The system shall capture on every DVIR the driver's signature, the device time, the server time and the device location, and bind them to the record with a hash.

**Priority:** Must

**Phase:** P0

**Personas:** P-04, P-05

**Rationale:** Regulators require a signed report. Capturing device time and server time protects against both honest clock drift and falsification (NFR-CMP-005).

**Acceptance criteria:**
- AC-CMP-003-1: Given a submitted DVIR, when viewed, then signer, device time, server time and location are shown.
- AC-CMP-003-2: Given a device with location disabled, when the driver submits, then submission succeeds with the location marked unavailable.
- AC-CMP-003-3: Given a stored DVIR, when its hash is re-computed, then it matches the stored hash.

**Dependencies:** FR-CMP-017, NFR-CMP-002, NFR-CMP-005, DR-017

#### FR-CMP-004 — Report defects with severity and photos

**Statement:** The system shall let a driver mark an item defective, choose a severity of minor, major or out of service, add notes and attach up to 12 photos of at most 4 MB each.

**Priority:** Must

**Phase:** P0

**Personas:** P-05, P-02

**Rationale:** Photos and severity let the shop prioritize without calling the driver.

**Acceptance criteria:**
- AC-CMP-004-1: Given a defective item, when the driver selects a severity and adds two photos, then both are stored with the defect.
- AC-CMP-004-2: Given a photo above 4 MB, when added, then it is compressed to the limit before upload.

**Dependencies:** FR-MOB-006, NFR-MOB-004

#### FR-CMP-005 — Out-of-service defects block dispatch status

**Statement:** The system shall set an asset to out of service when a defect of severity out of service is reported, display that status on all asset views, and keep it until a mechanic certification clears it or a Shop Supervisor overrides it with a recorded reason.

**Priority:** Must

**Phase:** P0

**Personas:** P-04, P-05

**Rationale:** A vehicle with a safety defect must not be dispatched. The platform does not dispatch, but it publishes the status for other systems (FR-INT-017) and warns drivers who select the unit.

**Acceptance criteria:**
- AC-CMP-005-1: Given an out-of-service defect, when the DVIR is submitted, then the asset status becomes `out_of_service` within 30 seconds.
- AC-CMP-005-2: Given an out-of-service asset, when a driver starts a DVIR for it, then a warning states the unit must not be operated.
- AC-CMP-005-3: Given an override, when applied, then the user, role and reason are recorded in the audit log.

**Dependencies:** FR-AST-006, FR-WO-019, FR-INT-017

#### FR-CMP-006 — Route defects to work orders

**Statement:** The system shall create a work order of type `inspection_defect` for each reported defect, or attach the defect to an open work order on the same asset, with the work order priority derived from defect severity.

**Priority:** Must

**Phase:** P0

**Personas:** P-02, P-04

**Rationale:** Traceability from defect to repair (G-06) starts with a link at creation time. See also FR-WO-014.

**Acceptance criteria:**
- AC-CMP-006-1: Given an out-of-service defect, when reported, then a P1 Critical work order is created and linked.
- AC-CMP-006-2: Given a minor defect, when reported, then a P3 Normal work order is created or the defect is attached to an open one.
- AC-CMP-006-3: Given any defect, when viewed, then its work order number is shown.

**Dependencies:** FR-WO-014, FR-CMP-004

#### FR-CMP-007 — Mechanic certification of defects

**Statement:** The system shall let a qualified Technician or Shop Supervisor certify each defect as repaired or as not needing repair, with notes, a signature, a timestamp and the certifier's identity.

**Priority:** Must

**Phase:** P0

**Personas:** P-02, P-04

**Rationale:** 49 CFR 396.11 requires certification that defects were repaired or that repair is unnecessary. Anita Sorensen needs to prove it.

**Acceptance criteria:**
- AC-CMP-007-1: Given a repaired defect, when a qualified technician certifies, then the defect status becomes `repaired` and certifier and time are stored.
- AC-CMP-007-2: Given a technician not marked qualified, when attempting to certify, then the action is refused.
- AC-CMP-007-3: Given an out-of-service defect, when certified, then the asset returns to its prior status unless other holds remain.

**Dependencies:** FR-MOB-011, FR-IAM-006, DR-015

#### FR-CMP-008 — Driver acknowledgment of repairs

**Statement:** The system shall notify the reporting driver when a defect is certified and let the next driver of the asset acknowledge the repair status before submitting a pre-trip DVIR.

**Priority:** Must

**Phase:** P0

**Personas:** P-05

**Rationale:** Luis Ortega's frustration is "I never hear back". Acknowledgment closes the loop and meets the review requirement in 49 CFR 396.13.

**Acceptance criteria:**
- AC-CMP-008-1: Given a certified defect, when certification is saved, then the reporting driver receives a notification.
- AC-CMP-008-2: Given a prior DVIR with certified defects, when the next driver opens a pre-trip, then the certified repairs are displayed for acknowledgment.

**Dependencies:** FR-CMP-007, FR-NTF-001

#### FR-CMP-009 — DVIR review dashboard

**Statement:** The system shall provide a dashboard for Compliance Officers showing DVIRs by status, defects awaiting certification, defects open longer than a threshold, and unreviewed DVIRs, with drill-down to records.

**Priority:** Must

**Phase:** P0

**Personas:** P-04

**Rationale:** The dashboard replaces a manual review of paper stacks.

**Acceptance criteria:**
- AC-CMP-009-1: Given DVIRs in several states, when the dashboard loads, then counts per state are shown and each count opens its records.
- AC-CMP-009-2: Given defects open longer than 24 hours, when displayed, then they are highlighted with age.

**Dependencies:** FR-CMP-006, FR-CMP-021

#### FR-CMP-010 — No-defect DVIR fast path

**Statement:** The system shall let a driver submit a DVIR with no defects through one confirmation after reviewing the asset, mark it reviewed automatically and not require supervisor review.

**Priority:** Must

**Phase:** P0

**Personas:** P-05

**Rationale:** About 95 million DVIRs per year, most with no defect, would swamp reviewers if each needed manual review.

**Acceptance criteria:**
- AC-CMP-010-1: Given a driver who marks all items satisfactory, when the driver confirms once, then the DVIR is stored as reviewed.
- AC-CMP-010-2: Given a fast-path DVIR, when audited, then it carries the same signature, time and location as any other DVIR.

**Dependencies:** FR-CMP-002, NFR-USE-002

#### FR-CMP-011 — Track annual inspections

**Statement:** The system shall track the annual inspection status of every DOT-regulated asset, calculate expiry 12 months after the last passed inspection, and show assets as current, due soon (within 30 days) or expired.

**Priority:** Must

**Phase:** P1

**Personas:** P-04

**Rationale:** Annual inspection stickers tracked in a spreadsheet are a common audit finding.

**Acceptance criteria:**
- AC-CMP-011-1: Given an inspection passed on 2027-05-10, when evaluated, then expiry is 2028-05-10.
- AC-CMP-011-2: Given a fleet view, when filtered to expired, then non-compliant assets are listed with days overdue.

**Dependencies:** FR-AST-004, FR-CMP-012

#### FR-CMP-012 — Record annual inspection reports

**Statement:** The system shall record an annual inspection with the inspector, qualification, date, result, findings by item and the attached report, and retain it for 3 years.

**Priority:** Must

**Phase:** P1

**Personas:** P-04, P-02

**Rationale:** 49 CFR 396.21 sets the report content and retention (regulatory minimum 14 months). The platform keeps 3 years.

**Acceptance criteria:**
- AC-CMP-012-1: Given an inspection, when saved, then inspector name, qualification, date and result are required.
- AC-CMP-012-2: Given a failed inspection, when saved, then the asset is set out of service and a work order is created.
- AC-CMP-012-3: Given a record older than 3 years, when purge runs, then it is deleted.

**Dependencies:** FR-CMP-013, FR-WO-019, DR-016

#### FR-CMP-013 — Inspector qualification records

**Statement:** The system shall keep qualification records for inspectors, including credential, issue date, expiry and supporting documents, and block recording an inspection by an inspector whose qualification is expired.

**Priority:** Should

**Phase:** P1

**Personas:** P-04

**Rationale:** An inspection by an unqualified inspector is invalid.

**Acceptance criteria:**
- AC-CMP-013-1: Given an expired qualification, when the inspector is selected, then the system refuses to record the inspection.
- AC-CMP-013-2: Given a qualification expiring in 30 days, when evaluated, then the Compliance Officer is notified.

**Dependencies:** FR-CMP-014, FR-CMP-015

#### FR-CMP-014 — Expiry alerts for inspections and documents

**Statement:** The system shall alert subscribed roles at 60, 30 and 7 days before expiry of an annual inspection, registration, permit, insurance or other compliance document, and again on expiry.

**Priority:** Must

**Phase:** P1

**Personas:** P-04

**Rationale:** Expiries are missed in the gap between spreadsheets.

**Acceptance criteria:**
- AC-CMP-014-1: Given a document expiring in 60 days, when evaluated, then one alert is sent.
- AC-CMP-014-2: Given a renewed document, when the new expiry is recorded, then pending alerts for the old expiry are cancelled.

**Dependencies:** FR-NTF-001, FR-CMP-015

#### FR-CMP-015 — Compliance document vault per asset

**Statement:** The system shall store compliance documents by asset and type with expiry date and version history, including registration, insurance, inspection report and permit, and shall allow only permitted roles to view or replace them.

**Priority:** Must

**Phase:** P1

**Personas:** P-04

**Rationale:** An audit asks for the registration and the last inspection report in one place.

**Acceptance criteria:**
- AC-CMP-015-1: Given an uploaded registration, when stored, then type, expiry and uploader are recorded.
- AC-CMP-015-2: Given a replaced document, when saved, then the previous version remains in history.

**Dependencies:** FR-AST-012, FR-IAM-016

#### FR-CMP-016 — Generate audit packs

**Statement:** The system shall generate an audit pack, a ZIP of PDF and CSV files, for selected assets and a date range, containing DVIRs, defect certifications, annual inspections, maintenance records and compliance documents, for up to 500 assets and 12 months within 10 minutes.

**Priority:** Must

**Phase:** P1

**Personas:** P-04

**Rationale:** Assembling an audit pack takes a week today. A generated pack answers the main question an auditor asks and supports G-06.

**Acceptance criteria:**
- AC-CMP-016-1: Given 500 assets and 12 months, when a pack is requested, then it completes in 10 minutes or less (NFR-PERF-010).
- AC-CMP-016-2: Given a completed pack, when opened, then each record renders as originally submitted (NFR-CMP-003).
- AC-CMP-016-3: Given a pack download, when it occurs, then the requester and contents are written to the audit log.

**Dependencies:** FR-CMP-017, FR-CMP-018, NFR-CMP-004, NFR-PERF-010

#### FR-CMP-017 — Keep immutable record history

**Statement:** The system shall store compliance records so that none can be modified or deleted by a user after submission, record corrections as new linked entries, and chain record hashes so that tampering is detectable.

**Priority:** Must

**Phase:** P0

**Personas:** P-04

**Rationale:** An auditor trusts only records that cannot have been rewritten. Hash chaining supports NFR-CMP-001.

**Acceptance criteria:**
- AC-CMP-017-1: Given a submitted DVIR, when any user attempts to edit it, then no edit is possible and a correction entry can be added.
- AC-CMP-017-2: Given a record chain, when verified, then every hash validates or the first broken link is reported.

**Dependencies:** NFR-CMP-001, NFR-CMP-003, DR-017

#### FR-CMP-018 — Maintenance recordkeeping per 49 CFR 396.3

**Statement:** The system shall produce, for each DOT-regulated asset, a maintenance record that includes the vehicle identification, the nature and date of every inspection, repair and maintenance action, and the schedule of inspections and maintenance, drawn from work orders and PM history.

**Priority:** Must

**Phase:** P0

**Personas:** P-04

**Rationale:** 49 CFR 396.3 requires these records to be available for the vehicle. Work orders are retained for 7 years after closure.

**Acceptance criteria:**
- AC-CMP-018-1: Given an asset, when the maintenance record is requested, then all closed work orders and PM completions are listed with dates.
- AC-CMP-018-2: Given a PM schedule, when displayed, then the inspection and maintenance schedule appears in the record.

**Dependencies:** FR-WO-030, FR-PM-011, NFR-RET-001

#### FR-CMP-019 — Retain records after asset disposal

**Statement:** The system shall keep an asset's compliance and maintenance records for 18 months after the asset leaves the tenant's control, and never less than the 7-year work order rule, and shall make them available read-only.

**Priority:** Must

**Phase:** P1

**Personas:** P-04

**Rationale:** The regulatory minimum is 1 year and 6 months after the vehicle leaves control. A sold truck still produces audit questions.

**Acceptance criteria:**
- AC-CMP-019-1: Given a disposed asset, when searched, then its records remain viewable read-only.
- AC-CMP-019-2: Given a disposed asset with work orders closed 2 years ago, when purge runs, then work orders are kept to 7 years after closure.

**Dependencies:** FR-AST-015, NFR-RET-009

#### FR-CMP-020 — Enter roadside inspection results

**Statement:** The system shall let a Compliance Officer record roadside inspection results, including violations and out-of-service orders, link them to the asset and driver, and create work orders for violations.

**Priority:** Should

**Phase:** P2

**Personas:** P-04

**Rationale:** Roadside inspections feed CSA scores and follow-up repairs.

**Acceptance criteria:**
- AC-CMP-020-1: Given a roadside inspection with a brake violation, when saved, then a work order is created and linked.
- AC-CMP-020-2: Given an out-of-service order, when saved, then the asset is set out of service.

**Dependencies:** FR-WO-019, FR-CMP-005

#### FR-CMP-021 — Compliance dashboard by location

**Statement:** The system shall show current and expired annual inspections, open defects, missing DVIRs and expiring documents by location, with drill-down.

**Priority:** Must

**Phase:** P1

**Personas:** P-04, P-01

**Rationale:** Directors need a one-page answer on where compliance is weak.

**Acceptance criteria:**
- AC-CMP-021-1: Given four shops, when the dashboard loads, then each shows its compliance counts.
- AC-CMP-021-2: Given a user scoped to one location, when it loads, then only that location appears.

**Dependencies:** FR-CMP-009, FR-CMP-011, FR-CMP-022

#### FR-CMP-022 — Detect missing DVIRs

**Statement:** The system shall flag operating days on which an asset moved according to telematics but has no DVIR, and list them for review.

**Priority:** Should

**Phase:** P1

**Personas:** P-04

**Rationale:** A missing DVIR is a finding even if nothing was wrong.

**Acceptance criteria:**
- AC-CMP-022-1: Given movement on a day with no DVIR, when evaluated, then the day is flagged.
- AC-CMP-022-2: Given an asset without telematics, when evaluated, then no flag is raised.

**Dependencies:** FR-TEL-007, FR-CMP-021

#### FR-CMP-023 — Bilingual DVIR forms

**Statement:** The system shall present DVIR forms and defect text in English or Spanish according to the driver's language, store the language used, and render the original text in audit packs.

**Priority:** Must

**Phase:** P0

**Personas:** P-05

**Rationale:** Luis Ortega works in English and Spanish. Records must show what the driver saw.

**Acceptance criteria:**
- AC-CMP-023-1: Given a driver set to Spanish, when a DVIR is opened, then items are in Spanish.
- AC-CMP-023-2: Given a Spanish DVIR, when exported, then the Spanish text appears with an English reference.

**Dependencies:** FR-MOB-020, NFR-I18N-001

#### FR-CMP-024 — Submit DVIRs offline

**Statement:** The system shall let a driver complete and sign a DVIR with no connectivity, store it on the device, mark it pending, and submit it in order when connectivity returns, keeping the device time.

**Priority:** Must

**Phase:** P0

**Personas:** P-05

**Rationale:** Yards and rural routes lack coverage. The offline window is 72 hours (NFR-MOB-001).

**Acceptance criteria:**
- AC-CMP-024-1: Given no network, when a driver submits, then the DVIR is accepted locally and marked pending.
- AC-CMP-024-2: Given connectivity returns, when sync runs, then the DVIR is stored with both device and server times.

**Dependencies:** FR-MOB-007, FR-MOB-008, NFR-MOB-001

#### FR-CMP-025 — Canadian Schedule 1 trip inspections

**Statement:** The system shall provide trip inspection forms that follow Canada's National Safety Code Schedule 1 for tenants in the Canada region, in English and French (Canada).

**Priority:** Must

**Phase:** P3

**Personas:** P-05, P-04

**Rationale:** Canadian expansion requires local inspection content.

**Acceptance criteria:**
- AC-CMP-025-1: Given a Canadian tenant, when a driver starts a trip inspection, then the Schedule 1 form is used.
- AC-CMP-025-2: Given a French-Canadian driver, when opened, then labels are in French.

**Dependencies:** FR-MOB-021, FR-TEN-014, NFR-I18N-002

#### FR-CMP-026 — Read-only auditor access

**Statement:** The system shall let a Tenant Admin grant a time-boxed Read-Only Auditor role that can read compliance records and the audit log, and shall revoke access at expiry.

**Priority:** Must

**Phase:** P1

**Personas:** P-04, P-08

**Rationale:** Auditors need records without running accounts that could change them.

**Acceptance criteria:**
- AC-CMP-026-1: Given an auditor assigned for 14 days, when day 15 starts, then access ends.
- AC-CMP-026-2: Given an auditor session, when records are viewed, then each access is logged.

**Dependencies:** FR-IAM-012, FR-TEN-015

#### FR-CMP-027 — Export DVIR data

**Statement:** The system shall export DVIRs and defects for a filtered set as CSV or PDF.

**Priority:** Should

**Phase:** P1

**Personas:** P-04

**Rationale:** Carriers send DVIR extracts to insurers and consultants.

**Acceptance criteria:**
- AC-CMP-027-1: Given a filter, when exported, then rows match the filter.
- AC-CMP-027-2: Given a large set, when requested, then the export runs in the background.

**Dependencies:** FR-ANL-014

#### FR-CMP-028 — Inspections for non-DOT assets

**Statement:** The system shall support configurable inspection forms for assets not regulated by DOT, such as generators, plow attachments and heavy equipment.

**Priority:** Should

**Phase:** P2

**Personas:** P-02, P-06

**Rationale:** Municipal and utility fleets inspect equipment that falls outside FMCSA rules.

**Acceptance criteria:**
- AC-CMP-028-1: Given an equipment class, when a template is assigned, then inspections can be submitted.
- AC-CMP-028-2: Given a failed item, when submitted, then a work order is created.

**Dependencies:** FR-CMP-001, FR-AST-013


## 12. Functional Requirements: Marketplace, Analytics and Integrations

This section defines three capability areas that connect the maintenance core (sections 9 and 10) to the outside world: the vendor marketplace (FR-MKT), cost analytics and reporting (FR-ANL), and integrations with accounting, fuel card, OEM warranty and parts supplier systems plus the public API (FR-INT). The requirement format, MoSCoW priorities and phase codes follow section 9.1, Conventions for Functional Requirements. Every requirement below carries the priority and phase fixed in the requirement register, and every acceptance criterion is labelled `AC-<AREA>-<NNN>-<n>`.

### 12.1 Vendor Marketplace (FR-MKT)

#### 12.1.1 Overview

The marketplace lets a fleet send a job it cannot do in its own shops to an outside vendor, compare priced quotes, award the work and keep the record inside the same work order history as every other repair. It is owned by the Marketplace squad (product manager Farah Qureshi) and implemented in marketplace-service, a control-plane service, because vendor profiles are shared across tenants. Vendors list for free and fleets use the marketplace for free. The marketplace supports goals G-02 (grow to 600 tenants and $56M ARR by 2028-12-31) and G-04 (cut unplanned downtime by 20% within 12 months of go-live), and its headline metric is SM-14: 1,200 active vendors and $30M annualized gross merchandise value by 2028-12-31.

Phase 2 (General Availability, 2027-07-12) delivers vendor registration and verification, vendor profiles, service requests, quotes, awards, outside-repair work orders, vendor invoices and ratings. Phase 2 does not move money: the fleet pays the vendor outside the platform, and the platform records the invoice and its status. Phase 3 (Expansion, 2027-11-01) adds payment through the platform using Stripe Connect Express accounts for vendors (FR-MKT-016, FR-MKT-017), invoice disputes (FR-MKT-018) and the vendor performance scorecard (FR-MKT-021).

Plan availability follows section 5.3: Essentials tenants can browse the marketplace only (FR-MKT-020); Professional and Enterprise tenants can post service requests, receive quotes and award work. Marketplace data is the one place where information is deliberately visible across tenants, and FR-MKT-022 limits exactly what is visible; NFR-TEN-005 requires that no other cross-tenant visibility exists. Vendor staff sign in to the vendor portal at `vendors.tidewater.app` with the Vendor User role (FR-IAM-015).

The primary personas are P-07 Derek Fontaine, who runs Fontaine Diesel and Tire and wants written quote approval and payment in 30 days instead of the current 47-day average, and P-01 Ray Delgado, whose outside-repair spend runs about $2.1M a year. Journeys UJ-10 (Mesa Verde sends a job to an outside shop) and UJ-11 (Derek joins the marketplace and gets paid) exercise this area end to end.

#### 12.1.2 Service Request and Quote Lifecycle

A service request (`srq_`) moves through five statuses: posted, quoting, awarded, canceled and expired. A quote (`qte_`) moves through five statuses of its own: submitted, revised, accepted, declined and withdrawn. The two lifecycles are coupled: accepting one quote awards the request and declines every other open quote on it.

```mermaid
stateDiagram-v2
    [*] --> Posted: fleet posts request (FR-MKT-004)
    Posted --> Quoting: first quote submitted (FR-MKT-007)
    Posted --> Expired: needed-by date passes with no quote
    Posted --> Canceled: fleet cancels
    Quoting --> Quoting: quote submitted, revised or withdrawn
    Quoting --> Awarded: fleet accepts a quote (FR-MKT-009)
    Quoting --> Expired: needed-by date passes with no acceptance
    Quoting --> Canceled: fleet cancels
    Awarded --> [*]: outside repair WO created (FR-WO-020)
    Expired --> [*]
    Canceled --> [*]
```

*Figure 12-1. Service request lifecycle. Quote statuses: submitted, revised, accepted (exactly one per awarded request), declined (automatic for all other open quotes on award) and withdrawn (vendor-initiated).*

The system publishes `tw.marketplace.service-request-posted.v1` when a request is posted, `tw.marketplace.quote-submitted.v1` for each new or revised quote, and `tw.marketplace.quote-accepted.v1` on award. workorder-service consumes the accepted-quote event to create the outside-repair work order (FR-MKT-009, FR-WO-020). A request that is awarded cannot be canceled; the fleet cancels the resulting work order instead, which notifies the vendor.

Request visibility is either `invited` (only the vendors the fleet named, FR-MKT-005) or `radius` (every verified vendor whose service area covers the asset location, FR-MKT-006). The default search radius is 50 miles (80 km). A request carries a needed-by date; unless the fleet sets another value, a request with no acceptance expires at the end of the needed-by date.

#### 12.1.3 Marketplace Economics

| Item | Rule |
| --- | --- |
| Fleet fees | None. Marketplace use is free for fleets on every plan that includes it |
| Vendor listing | Free. No subscription or listing fee |
| Transaction fee | Phase 2: none, because no payment runs through the platform. From Phase 3, when payment runs through the platform, vendors pay 2.5% of the invoice, capped at $250 per invoice |
| Default search radius | 50 miles (80 km) |
| Insurance minimum | $1M general liability certificate on file and unexpired |
| Payout processor | Stripe Connect Express accounts, from Phase 3 |
| Fleet plan access | Essentials browse only; Professional and Enterprise full use |
| Target | SM-14: 1,200 active vendors and $30M annualized GMV by 2028-12-31 |

For a $3,000 invoice the Phase 3 fee is $75; the $250 cap applies to invoices above $10,000. Fees are deducted from the vendor payout, never charged to the fleet (FR-MKT-017). Fees are not a gate on vendor registration: a vendor that never uses payments through the platform pays nothing.

#### FR-MKT-001 — Vendor self-registration

**Statement:** The system shall let an outside shop, parts supplier, towing company or mobile repair provider create a marketplace vendor account at `vendors.tidewater.app` by supplying legal name, business type, contact person, address, phone and email, and shall create a vendor profile (`vpr_`) in status `pending`.
**Priority:** Must
**Phase:** P2
**Personas:** P-07
**Rationale:** Supply-side growth is the constraint on SM-14. A vendor who has to wait for a sales call will not register; self-service registration is how the platform reaches 1,200 active vendors.
**Acceptance criteria:**
- AC-MKT-001-1: Given a visitor on the vendor portal, When they submit a valid registration form with a verified email address, Then a vendor profile is created in status `pending` and a Vendor User account is created for the registrant.
- AC-MKT-001-2: Given a registration whose email already belongs to a vendor user, When it is submitted, Then the system shows the existing account and does not create a duplicate profile.
**Dependencies:** FR-IAM-015, FR-MKT-002
**Notes:** A pending vendor can complete its profile but cannot receive requests or submit quotes until verified.

#### FR-MKT-002 — Verify vendors (insurance, tax form)

**Statement:** The system shall require each vendor to upload a general liability insurance certificate with limits of at least $1M and a completed tax form, and shall move the profile from `pending` to `verified` only after a Tidewater marketplace operator approves both documents.
**Priority:** Must
**Phase:** P2
**Personas:** P-07, P-01
**Rationale:** Fleets award work on the assumption that a listed vendor is insured and can be paid. Verification is the trust basis of the marketplace and protects the tenant from uninsured outside work.
**Acceptance criteria:**
- AC-MKT-002-1: Given a pending vendor with both documents uploaded, When an operator approves them, Then the profile status becomes `verified`, the insurance expiry date is recorded, and `tw.marketplace.vendor-verified.v1` is published.
- AC-MKT-002-2: Given an insurance certificate showing less than $1M general liability, When an operator reviews it, Then the operator can reject it with a reason and the vendor is notified.
- AC-MKT-002-3: Given a verified vendor, When it replaces a document, Then the profile remains verified until an operator reviews the replacement and the previous document is retained as history.
**Dependencies:** FR-MKT-001, FR-MKT-019, FR-NTF-001
**Notes:** The tax identifier is stored by reference (`tax_id_ref`), never in clear text in the profile record.

#### FR-MKT-003 — Vendor profile with services and service area

**Statement:** The system shall let a verified vendor maintain a profile containing its services (using VMRS system categories and free-text descriptions), certifications, hours, photographs and a service area defined either as a radius around a base address or as a polygon.
**Priority:** Must
**Phase:** P2
**Personas:** P-07, P-01
**Rationale:** Fleets choose vendors by what they repair and where they are. A structured service area is also the input to radius matching in FR-MKT-006.
**Acceptance criteria:**
- AC-MKT-003-1: Given a verified vendor, When it saves a service area of 40 miles around its shop address, Then the profile is indexed in the OpenSearch `vendors` index and appears in radius searches that fall inside that area.
- AC-MKT-003-2: Given a profile with no services selected, When the vendor tries to publish it, Then the system blocks publication and names the missing field.
**Dependencies:** FR-MKT-002
**Notes:** Service radius is stored as `service_radius_mi`; polygon areas are stored as GeoJSON.

#### FR-MKT-004 — Post a service request

**Statement:** The system shall let a Fleet Manager or Shop Supervisor post a service request for one asset, stating the description, VMRS codes, needed-by date, work location and visibility (`invited` or `radius`), and shall copy the asset's make, model, year and current meter readings into the request.
**Priority:** Must
**Phase:** P2
**Personas:** P-01
**Rationale:** Ray Delgado spends about $2.1M a year on outside repair, mostly arranged by phone. A structured request replaces phone tag and gives every vendor the same facts to price.
**Acceptance criteria:**
- AC-MKT-004-1: Given a Professional tenant and an active asset, When the user posts a request with visibility `radius`, Then a request is created in status `posted` and `tw.marketplace.service-request-posted.v1` is published.
- AC-MKT-004-2: Given an Essentials tenant, When a user attempts to post a request, Then the system explains that posting requires the Professional plan and offers the upgrade path in FR-BIL-005.
- AC-MKT-004-3: Given a request with a needed-by date in the past, When the user submits it, Then the system rejects it.
**Dependencies:** FR-AST-001, FR-TEN-011, FR-WO-020
**Notes:** A request may be started from a work order of any type; the originating work order is linked on award.

#### FR-MKT-005 — Invite specific vendors to quote

**Statement:** The system shall let the requester select one or more vendors from the tenant's preferred list (FR-MKT-015) or from verified marketplace vendors and invite them to quote, and shall make an invite-only request visible to those vendors alone.
**Priority:** Must
**Phase:** P2
**Personas:** P-01, P-07
**Rationale:** Fleets have relationships with trusted shops. Invitation keeps those relationships on the platform without exposing the job to everyone.
**Acceptance criteria:**
- AC-MKT-005-1: Given a request with visibility `invited` and three invited vendors, When another verified vendor searches the portal, Then the request does not appear to that vendor.
- AC-MKT-005-2: Given an invited vendor, When the request is posted, Then the vendor receives a notification under FR-NTF-001 within the targets of NFR-PERF-011.
**Dependencies:** FR-MKT-004, FR-MKT-015, FR-NTF-001

#### FR-MKT-006 — Match vendors by radius

**Statement:** The system shall, for requests with visibility `radius`, notify every verified vendor with unexpired insurance whose service area covers the work location and who offers a matching service, using a default search radius of 50 miles (80 km) that the requester may narrow or widen per request.
**Priority:** Should
**Phase:** P2
**Personas:** P-07, P-01
**Rationale:** Derek Fontaine has no visibility into which nearby fleets need work. Radius matching gives vendors steady demand and gives fleets a wider field than the shops they already know.
**Acceptance criteria:**
- AC-MKT-006-1: Given a work location in Tucson and a default radius, When the request is posted, Then only vendors whose service area covers the location within 50 miles are notified.
- AC-MKT-006-2: Given a vendor whose insurance expired yesterday, When a matching request is posted, Then that vendor is not notified and does not see the request.
**Dependencies:** FR-MKT-003, FR-MKT-019
**Notes:** Matching uses the OpenSearch `vendors` index.

#### FR-MKT-007 — Submit and revise quotes

**Statement:** The system shall let a vendor user submit a quote on a request it can see, stating amount, labor hours, parts estimate, validity date and notes, shall let the vendor revise the quote until the request is awarded, and shall keep every revision in the quote history.
**Priority:** Must
**Phase:** P2
**Personas:** P-07
**Rationale:** Written, priced quotes are what Derek wants in place of phone approvals. Retained revisions prevent later disputes over what was quoted.
**Acceptance criteria:**
- AC-MKT-007-1: Given a visible request in status `posted`, When a vendor submits a quote, Then the quote is stored with status `submitted`, the request moves to `quoting` and `tw.marketplace.quote-submitted.v1` is published.
- AC-MKT-007-2: Given a submitted quote, When the vendor revises the amount, Then the quote status becomes `revised`, the requester is notified, and both versions remain viewable.
- AC-MKT-007-3: Given an awarded request, When a vendor attempts to revise its quote, Then the system rejects the change.
**Dependencies:** FR-MKT-004, FR-MKT-013

#### FR-MKT-008 — Compare quotes side by side

**Statement:** The system shall present all open quotes on a request in a side-by-side comparison showing total amount, labor hours, parts estimate, validity date, vendor rating, distance from the work location and insurance expiry, and shall let the user sort and filter the comparison.
**Priority:** Must
**Phase:** P2
**Personas:** P-01
**Rationale:** A fleet manager needs to see price against track record and distance in one view to choose with confidence.
**Acceptance criteria:**
- AC-MKT-008-1: Given a request with four open quotes, When the requester opens the comparison, Then all four appear with the listed columns and can be sorted by amount, rating or distance.
- AC-MKT-008-2: Given a quote whose validity date has passed, When the comparison loads, Then the quote is marked expired and cannot be accepted.
**Dependencies:** FR-MKT-007, FR-MKT-012

#### FR-MKT-009 — Accept a quote and create an outside repair work order

**Statement:** The system shall let a user with award permission accept one quote, shall set the request to `awarded`, mark the chosen quote `accepted` and all other open quotes `declined`, and shall create a work order of type Outside Repair for the asset, carrying the vendor, the quoted amount and the request description.
**Priority:** Must
**Phase:** P2
**Personas:** P-01, P-07
**Rationale:** Acceptance in writing is the moment the fleet commits. Creating the work order at the same moment keeps the repair, its cost and its history on the asset without re-entry.
**Acceptance criteria:**
- AC-MKT-009-1: Given a request in status `quoting`, When the requester accepts a quote, Then `tw.marketplace.quote-accepted.v1` is published and an outside repair work order referencing the request is created within 60 seconds.
- AC-MKT-009-2: Given a quote above the tenant's purchase approval threshold of $2,500, When the requester accepts it, Then the award follows the approval chain in FR-PUR-005 before the work order is released to the vendor.
- AC-MKT-009-3: Given two users accepting different quotes at the same moment, When both submissions arrive, Then exactly one succeeds and the other receives a message that the request is already awarded.
**Dependencies:** FR-WO-020, FR-PUR-005, FR-MKT-007
**Notes:** The default approval thresholds are under $2,500 auto-approved, $2,500 to $10,000 Purchasing Approver, and over $10,000 Fleet Manager plus Finance Viewer sign-off.

#### FR-MKT-010 — Vendor status updates on awarded work

**Statement:** The system shall let the awarded vendor post status updates (received, diagnosing, waiting parts, in progress, ready for pickup) with optional notes and photos, and shall mirror them as hold reasons and progress notes on the outside repair work order.
**Priority:** Should
**Phase:** P2
**Personas:** P-07, P-01
**Rationale:** Outside repair is where fleets lose track of a unit. Visible status keeps downtime measurable and removes follow-up calls.
**Acceptance criteria:**
- AC-MKT-010-1: Given an awarded request, When the vendor sets status "waiting parts", Then the work order shows hold reason Waiting Vendor and the requester is notified.
- AC-MKT-010-2: Given a vendor update with photos, When it is saved, Then the photos attach to the work order under FR-WO-024.
**Dependencies:** FR-MKT-009, FR-WO-004, FR-WO-024

#### FR-MKT-011 — Vendor invoice submission

**Statement:** The system shall let the awarded vendor submit an invoice against the outside repair work order, with invoice number, amount, line detail and attachment, and shall record it as a vendor invoice (`vin_`) in status `received` in purchasing-service.
**Priority:** Must
**Phase:** P2
**Personas:** P-07, P-03
**Rationale:** Invoices that arrive by email get lost and disputed months later. Submitting against the work order ties the invoice to the approved quote.
**Acceptance criteria:**
- AC-MKT-011-1: Given an awarded request, When the vendor submits an invoice, Then the invoice is linked to the work order and the fleet's Finance Viewer role can see it.
- AC-MKT-011-2: Given an invoice more than 10% above the accepted quote, When it is submitted, Then the system flags it as a variance for review before approval.
**Dependencies:** FR-MKT-009, FR-PUR-009, FR-PUR-010
**Notes:** In Phase 2 the platform records and exports the invoice; payment happens outside the platform until FR-MKT-016.

#### FR-MKT-012 — Rate vendors after completion

**Statement:** The system shall prompt the requester to rate the vendor from 1 to 5 with an optional comment when the outside repair work order is completed, shall store the rating (`rat_`) against the vendor profile and work order, and shall update the vendor's average rating and rating count.
**Priority:** Should
**Phase:** P2
**Personas:** P-01
**Rationale:** Ratings give fleets a record of vendor quality that no vendor contract currently provides.
**Acceptance criteria:**
- AC-MKT-012-1: Given a completed outside repair work order, When the requester submits a score of 4, Then the vendor's `rating_avg` and `rating_count` are recalculated.
- AC-MKT-012-2: Given a rating already submitted for a work order, When the user tries to submit a second, Then the system allows an edit within 30 days and no more than one rating per work order.
**Dependencies:** FR-WO-020, FR-MKT-008

#### FR-MKT-013 — Vendor portal

**Statement:** The system shall provide a vendor portal at `vendors.tidewater.app` where Vendor Users see only the service requests, quotes, awarded work and invoices addressed to their vendor, and manage their profile, documents and staff.
**Priority:** Must
**Phase:** P2
**Personas:** P-07
**Rationale:** Vendors are not tenants and should not need a Tidewater subscription. A separate portal keeps their experience simple and their access narrow.
**Acceptance criteria:**
- AC-MKT-013-1: Given a signed-in Vendor User, When they open the portal, Then they see a dashboard of open requests, pending quotes, awarded jobs and unpaid invoices.
- AC-MKT-013-2: Given a Vendor User, When they attempt to reach a tenant web app route, Then access is denied.
**Dependencies:** FR-IAM-015, FR-IAM-016
**Notes:** The portal meets WCAG 2.2 AA under NFR-ACC-001.

#### FR-MKT-014 — Messaging between fleet and vendor

**Statement:** The system shall provide a message thread on each service request and awarded work order, visible only to the requester's tenant and the addressed vendor, with attachments, email notification of new messages and a retained history.
**Priority:** Should
**Phase:** P2
**Personas:** P-01, P-07
**Rationale:** Clarifying questions are part of quoting. Keeping them in the request record removes phone and text messages from the audit trail.
**Acceptance criteria:**
- AC-MKT-014-1: Given a request with two quoting vendors, When a vendor asks a question, Then the answer is visible only to that vendor unless the requester chooses to share it with all.
- AC-MKT-014-2: Given a new message, When it is posted, Then the recipient is notified by email within the 2-minute email target of NFR-PERF-011.
**Dependencies:** FR-MKT-004, FR-NTF-002

#### FR-MKT-015 — Preferred vendor lists per tenant

**Statement:** The system shall let a tenant mark marketplace vendors as preferred, group them by service type and location, and use the list for invitations and for ranking in quote comparison.
**Priority:** Should
**Phase:** P2
**Personas:** P-01
**Rationale:** Most fleets have a short list of shops they trust. The list speeds invitations and preserves existing relationships.
**Acceptance criteria:**
- AC-MKT-015-1: Given a tenant with a preferred list of five vendors, When the user starts an invitation, Then the five vendors are preselectable.
- AC-MKT-015-2: Given a vendor removed from the list, When a later invitation is created, Then the vendor is not preselected and past requests keep their history.
**Dependencies:** FR-MKT-005, FR-PUR-001

#### FR-MKT-016 — Pay vendors through the platform

**Statement:** The system shall let a fleet pay an approved vendor invoice by ACH or card through the platform using Stripe Connect, shall record the payment against the invoice and work order, and shall make the vendor's payout available according to the Stripe Connect schedule.
**Priority:** Must
**Phase:** P3
**Personas:** P-07, P-06
**Rationale:** Faster payment than the current 47-day average is the strongest reason for a vendor to join. Fleets gain one payment flow and one reconciled record.
**Acceptance criteria:**
- AC-MKT-016-1: Given an approved invoice, When an authorized user pays it, Then the payment is recorded, the invoice status becomes `paid` and the vendor is notified.
- AC-MKT-016-2: Given a payment that fails, When Stripe reports the failure, Then the invoice returns to `approved` with the failure reason shown and the user is notified.
**Dependencies:** FR-MKT-011, FR-MKT-017, FR-PUR-009, IR-018
**Notes:** No card data is held by Tidewater; Stripe holds it, so the platform has no PCI scope.

#### FR-MKT-017 — Vendor payouts and fee collection

**Statement:** The system shall pay vendors through Stripe Connect Express accounts, shall deduct the transaction fee of 2.5% of the invoice capped at $250 per invoice from the vendor payout, and shall show vendors a payout statement with invoice, fee and net amount.
**Priority:** Must
**Phase:** P3
**Personas:** P-07
**Rationale:** The fee is the marketplace's revenue. Showing it plainly on each statement keeps vendors informed and avoids disputes.
**Acceptance criteria:**
- AC-MKT-017-1: Given an invoice of $3,000, When it is paid, Then the fee is $75 and the vendor net is $2,925.
- AC-MKT-017-2: Given an invoice of $14,000, When it is paid, Then the fee is $250, not 2.5%.
- AC-MKT-017-3: Given a vendor without a completed Connect onboarding, When a fleet tries to pay it through the platform, Then the system asks the vendor to finish onboarding first.
**Dependencies:** FR-MKT-016, FR-MKT-013, IR-018

#### FR-MKT-018 — Dispute a vendor invoice

**Statement:** The system shall let a fleet dispute a vendor invoice with a reason and evidence, shall hold payment while the dispute is open, and shall let both parties exchange messages and resolve the dispute by credit, adjusted invoice or withdrawal.
**Priority:** Should
**Phase:** P3
**Personas:** P-01, P-07
**Rationale:** Disputes today surface months later. A bounded process with held payment protects both sides and keeps evidence together.
**Acceptance criteria:**
- AC-MKT-018-1: Given an invoice awaiting payment, When the fleet opens a dispute, Then the payment is blocked and the vendor is notified.
- AC-MKT-018-2: Given a resolved dispute with a credit, When it is closed, Then the invoice amount is adjusted and the history shows both amounts.
**Dependencies:** FR-MKT-014, FR-MKT-016

#### FR-MKT-019 — Enforce vendor insurance expiry

**Statement:** The system shall track each vendor's insurance expiry date, shall warn the vendor 30 days and 7 days before expiry, and shall suspend the vendor from new requests and invitations on the expiry date until an operator verifies a replacement certificate.
**Priority:** Must
**Phase:** P2
**Personas:** P-01, P-07
**Rationale:** The $1M general liability minimum is only meaningful if it is current. Fleets must be able to trust that any listed vendor is insured today.
**Acceptance criteria:**
- AC-MKT-019-1: Given a vendor whose certificate expires on 2027-09-15, When that date arrives, Then the vendor no longer appears in searches or invitations and open quotes remain valid only for already-awarded work.
- AC-MKT-019-2: Given a vendor 7 days from expiry, When the nightly job runs, Then the vendor receives an expiry notice.
**Dependencies:** FR-MKT-002, FR-NTF-001
**Notes:** The Marketplace squad reviews expiries nightly.

#### FR-MKT-020 — Browse the marketplace

**Statement:** The system shall let any tenant user with marketplace access search and browse verified vendor profiles by service, location, rating and distance, and shall let Essentials tenants browse without posting service requests.
**Priority:** Should
**Phase:** P2
**Personas:** P-01
**Rationale:** Browse-only access lets Essentials tenants see the value of the marketplace and creates an upgrade path to Professional.
**Acceptance criteria:**
- AC-MKT-020-1: Given an Essentials tenant, When a user searches for tire shops within 50 miles, Then results appear and the post-request action is disabled with an upgrade prompt.
- AC-MKT-020-2: Given a search, When it runs on the OpenSearch `vendors` index, Then results return within the search target in NFR-PERF-004.
**Dependencies:** FR-MKT-003, FR-TEN-011

#### FR-MKT-021 — Vendor performance scorecard

**Statement:** The system shall compute for each vendor a scorecard showing on-time completion rate, quote-to-invoice variance, average rating and repeat-award rate, and shall show a tenant its own history with a vendor.
**Priority:** Could
**Phase:** P3
**Personas:** P-06, P-01
**Rationale:** Margaret Chen-Holloway has vendor contracts with no performance data. A scorecard turns award history into one.
**Acceptance criteria:**
- AC-MKT-021-1: Given a vendor with at least five completed awards for a tenant, When the tenant opens the scorecard, Then all four measures are shown.
- AC-MKT-021-2: Given a scorecard, When another tenant views the vendor, Then only aggregated platform-wide ratings are shown and no other tenant's individual data is visible.
**Dependencies:** FR-MKT-012, FR-ANL-009, NFR-PRIV-004

#### FR-MKT-022 — Isolate tenant data in the marketplace

**Statement:** The system shall limit what a vendor sees of a tenant to the facts needed to quote (fleet display name, work city, asset class, make, model, year, the request description and photos), shall withhold unit numbers, VINs and other tenant data until award, and shall never expose one tenant's requests, quotes or vendors to another tenant.
**Priority:** Must
**Phase:** P2
**Personas:** P-01, P-08
**Rationale:** The marketplace is the only cross-tenant surface in the platform. Leaking one fleet's repair spend or vehicle details to a competitor would break the tenant trust the whole product depends on.
**Acceptance criteria:**
- AC-MKT-022-1: Given a posted request, When a non-invited vendor views it, Then the VIN, unit number and tenant contact are not returned by the API.
- AC-MKT-022-2: Given cross-tenant isolation tests in CI, When they request another tenant's service request, quote or message by ID, Then each returns not found.
**Dependencies:** FR-IAM-016, FR-IAM-015, NFR-TEN-001, NFR-TEN-005

### 12.2 Cost Analytics and Reporting (FR-ANL)

#### 12.2.1 Overview

Analytics turns the records produced by work orders, PM, parts, purchasing, telematics and compliance into answers: what each vehicle costs, which units drain money, whether PM is on time, and how much time vehicles lose to repairs. It is owned by the Insights squad (product manager Owen Tradd) and implemented in analytics-service, a regional service that reads domain events from the cell topics into ClickHouse marts. The area serves goals G-03 (PM on-time compliance from a 71% baseline to at least 92%), G-04 (20% less unplanned downtime) and G-07 (hosting cost at or below $1.10 per powered vehicle per month), because the same marts feed the metrics SM-04, SM-13 and SM-15.

Phase 0 ships the standard reports library, the fleet overview dashboard, the PM compliance report and file exports. Phase 1 adds cost per mile, cost per engine hour, downtime, MTTR, technician, parts and compliance analytics, drill-down and freshness indicators. Phase 2 adds the report builder, scheduled delivery, lifecycle analysis, fuel-inclusive costs, S3 export, shared dashboards and outside-repair and fault analytics. Phase 3 adds budget versus actual, anonymized benchmarks and the warranty recovery report.

Freshness and speed targets come from the performance register. Operational dashboards are at most 5 minutes behind the source (NFR-PERF-012). Financial reports are rebuilt nightly and complete by 02:00 tenant local time. A standard report over 12 months of data for an L tenant completes in 10 seconds or less; a scheduled heavy report completes in 5 minutes or less (NFR-PERF-005). Plan limits are in section 5.3: Essentials has standard reports only; Professional and Enterprise have the report builder and scheduled reports; Enterprise adds data export to a customer S3 bucket.

The primary persona is P-06 Margaret Chen-Holloway, who wants "one number I can defend in front of the board"; P-01 Ray Delgado, whose analyst spends two days a month building cost-per-mile reports, is the second. Journey UJ-09 (Margaret builds the board cost report) exercises most of this area.

#### 12.2.2 Metric Definitions

All metrics use the definitions in Appendix D, Glossary, and are computed in tenant local time. A metric shown anywhere in the product, including exports, must use the definition below so that the number matches wherever it appears.

| Metric | Definition | Notes |
| --- | --- | --- |
| Cost per mile (CPM) | Maintenance cost (labor, parts, outside repairs, optionally fuel) divided by miles driven in the period | Fuel is excluded by default and included when FR-ANL-017 is enabled |
| Cost per engine hour | The same maintenance cost divided by engine hours accrued in the period | Used for equipment and vocational vehicles |
| PM compliance | PMs completed on time divided by PMs that came due in the period | On time means completed no later than the due point plus tolerance (default 5% of the meter interval or 3 calendar days) |
| Availability | Share of scheduled hours an asset is not out of service | Scheduled hours default to 24 per day, configurable per asset class |
| Downtime | Vehicle-days out of service for unscheduled repair | Basis of goal G-04 |
| MTTR | Mean time from work order open to work order completed, for corrective work | Preventive work is excluded |
| Parts fill rate | Parts requested by work orders that were available from stock at the time of request, divided by parts requested | Counted per part line |
| Inventory turns | Annual cost of parts issued divided by average inventory value | Using weighted average cost by default |
| Technician utilization | Billable labor hours logged divided by available hours | Available hours come from shift calendars; productivity is labor hours against standard hours |

Cost components come from the work order cost roll-up (FR-WO-010): total labor cents, total parts cents and total outside cents. Each metric stores a lineage reference to its source marts, as required by DR-029.

#### 12.2.3 Standard Reports Library

The standard library ships with the platform and is available on every plan. Reports marked with a phase appear when that phase ships.

| Report | Phase | Requirement |
| --- | --- | --- |
| Open work orders by status, priority and age | P0 | FR-ANL-001 |
| PM due and overdue list | P0 | FR-ANL-001, FR-ANL-004 |
| PM compliance by location, class and technician | P0 | FR-ANL-004 |
| Fleet overview dashboard | P0 | FR-ANL-011 |
| Work order history by asset | P0 | FR-ANL-001 |
| Cost per mile and per engine hour | P1 | FR-ANL-002, FR-ANL-003 |
| Downtime and availability | P1 | FR-ANL-005 |
| MTTR | P1 | FR-ANL-006 |
| Technician productivity | P1 | FR-ANL-007 |
| Parts fill rate and inventory turns | P1 | FR-ANL-008 |
| Compliance summary | P1 | FR-ANL-022 |
| Outside repair spend | P2 | FR-ANL-009 |
| Fault analytics | P2 | FR-ANL-010 |
| Warranty recovery | P3 | FR-ANL-024 |

#### FR-ANL-001 — Standard reports library

**Statement:** The system shall provide a library of standard reports (open work orders, PM due and overdue, work order history by asset, and the reports listed in section 12.2.3 as each phase ships) available to every plan, with filters for location, asset class, asset group and date range.
**Priority:** Must
**Phase:** P0
**Personas:** P-01, P-06
**Rationale:** Ray Delgado rebuilds PM due lists in spreadsheets every Monday. A standard library removes that work from day one.
**Acceptance criteria:**
- AC-ANL-001-1: Given an Essentials tenant, When a user opens Reports, Then every standard report available in the current phase is listed and runs.
- AC-ANL-001-2: Given a standard report over 12 months of data for an L tenant, When it runs, Then it completes in 10 seconds or less (NFR-PERF-005).
**Dependencies:** FR-ANL-014, FR-WO-027, NFR-PERF-005

#### FR-ANL-002 — Cost per mile by asset, class and location

**Statement:** The system shall report cost per mile for each asset, asset class and location over a selectable period, broken down into labor, parts and outside repair, using miles from meter readings.
**Priority:** Must
**Phase:** P1
**Personas:** P-06, P-01
**Rationale:** Cost per mile is the number leaders use to decide which units to replace. Today it takes Ray's analyst two days a month.
**Acceptance criteria:**
- AC-ANL-002-1: Given a tractor with $4,200 of maintenance cost and 6,000 miles in the period, When the report runs, Then it shows $0.70 per mile.
- AC-ANL-002-2: Given an asset with no valid meter readings in the period, When the report runs, Then cost per mile shows as not available rather than zero.
**Dependencies:** FR-WO-010, FR-AST-007, FR-ANL-017

#### FR-ANL-003 — Cost per engine hour

**Statement:** The system shall report cost per engine hour for assets that report engine hours, by asset, class and location, with the same cost breakdown as FR-ANL-002.
**Priority:** Must
**Phase:** P1
**Personas:** P-06, P-02
**Rationale:** Heavy equipment and PTO-driven trucks are better measured by hours than miles; Harlow Bay's 95 pieces of heavy equipment need it.
**Acceptance criteria:**
- AC-ANL-003-1: Given a loader with $1,800 of cost and 90 engine hours, When the report runs, Then it shows $20.00 per engine hour.
- AC-ANL-003-2: Given an asset without an engine-hours meter, When the report runs, Then the asset is excluded and listed as excluded.
**Dependencies:** FR-WO-010, FR-AST-007

#### FR-ANL-004 — PM compliance report

**Statement:** The system shall report PM compliance, being PMs completed on time divided by PMs that came due in the period, by location, asset class, service program and technician, and shall show the tenant's trend against the 92% target of goal G-03.
**Priority:** Must
**Phase:** P0 (goal G-03)
**Personas:** P-01
**Rationale:** PM compliance is the main outcome measure for the maintenance team; the baseline is 71% and the target is at least 92% within 6 months of go-live (SM-04).
**Acceptance criteria:**
- AC-ANL-004-1: Given 50 PMs that came due in a month of which 45 were completed within tolerance, When the report runs, Then compliance is 90%.
- AC-ANL-004-2: Given a skipped PM with a recorded reason (FR-PM-010), When the report runs, Then the PM counts as not completed on time unless the tenant setting excludes approved skips.
**Dependencies:** FR-PM-012, FR-PM-010, SM-04

#### FR-ANL-005 — Downtime and availability report

**Statement:** The system shall report downtime in vehicle-days out of service for unscheduled repair and availability by asset, class and location, using work order downtime (FR-WO-018) and out-of-service holds.
**Priority:** Must
**Phase:** P1 (goal G-04)
**Personas:** P-01, P-06
**Rationale:** Goal G-04 is a 20% cut in unplanned downtime within 12 months; the platform must measure it the same way for every tenant.
**Acceptance criteria:**
- AC-ANL-005-1: Given an asset out of service for 3 days for corrective work, When the report runs, Then downtime is 3 vehicle-days and availability is reduced accordingly.
- AC-ANL-005-2: Given downtime for preventive work, When the report runs, Then it appears in total downtime but not in unplanned downtime.
**Dependencies:** FR-WO-018, FR-WO-019

#### FR-ANL-006 — MTTR report

**Statement:** The system shall report mean time to repair, measured from work order open to work order completed for corrective work, by asset class, location, priority and technician.
**Priority:** Should
**Phase:** P1
**Personas:** P-01
**Rationale:** MTTR shows whether the shop is getting faster and where jobs wait.
**Acceptance criteria:**
- AC-ANL-006-1: Given three corrective work orders with durations of 4, 6 and 8 hours, When the report runs, Then MTTR is 6 hours.
- AC-ANL-006-2: Given a work order with hold time, When the report runs, Then it offers MTTR with and without hold time.
**Dependencies:** FR-WO-003, FR-WO-004

#### FR-ANL-007 — Technician productivity and utilization

**Statement:** The system shall report logged labor hours, utilization and productivity by technician and shop, using labor entries and shift calendars, with access limited to roles holding the technician-productivity permission.
**Priority:** Should
**Phase:** P1
**Personas:** P-01, P-02
**Rationale:** SM-06 targets at least 80% of labor hours logged in the mobile app at 90 days; this report shows adoption and shop load.
**Acceptance criteria:**
- AC-ANL-007-1: Given a technician with 30 logged hours against 40 available, When the report runs, Then utilization is 75%.
- AC-ANL-007-2: Given a user without the permission, When they open the report, Then technician-level rows are hidden.
**Dependencies:** FR-WO-006, FR-MOB-004

#### FR-ANL-008 — Parts fill rate and inventory turns

**Statement:** The system shall report parts fill rate and inventory turns by location and part category, using inventory transactions and weighted average cost.
**Priority:** Should
**Phase:** P1
**Personas:** P-03
**Rationale:** Walter Pruitt needs to see stock-outs and slow stock in numbers across six service centers.
**Acceptance criteria:**
- AC-ANL-008-1: Given 200 part requests of which 188 were filled from stock, When the report runs, Then fill rate is 94%.
- AC-ANL-008-2: Given a location with no issues in the period, When the report runs, Then turns are zero and the location is flagged.
**Dependencies:** FR-INV-025, FR-INV-007

#### FR-ANL-009 — Outside repair spend analysis

**Statement:** The system shall report outside repair spend by vendor, asset class, location and repair type, including quote-to-invoice variance, using outside repair work orders.
**Priority:** Should
**Phase:** P2
**Personas:** P-01, P-06
**Rationale:** Ray's outside-repair spend runs about $2.1M a year; this report shows where it goes and which vendors drive it.
**Acceptance criteria:**
- AC-ANL-009-1: Given outside repair work orders from three vendors, When the report runs, Then spend is totaled per vendor with vendor share of total.
- AC-ANL-009-2: Given a work order that came from a marketplace award, When the report runs, Then the quoted and invoiced amounts both appear.
**Dependencies:** FR-WO-020, FR-MKT-009, FR-MKT-011

#### FR-ANL-010 — Fault analytics

**Statement:** The system shall report fault volume, critical fault share, time from fault to action and dismissal rates by fault code, asset class and make.
**Priority:** Should
**Phase:** P2
**Personas:** P-01
**Rationale:** Goal G-05 and SM-05 require evidence that faults lead to action; this report supplies it.
**Acceptance criteria:**
- AC-ANL-010-1: Given a month of fault events, When the report runs, Then the share of critical faults converted to a work order or recorded dismissal within 4 business hours is shown.
- AC-ANL-010-2: Given a fault code with high dismissal, When it appears, Then it is highlighted as a candidate for a severity rule change.
**Dependencies:** FR-FLT-013, FR-FLT-003

#### FR-ANL-011 — Fleet overview dashboard

**Statement:** The system shall provide a fleet overview dashboard showing open work orders, PMs due and overdue, assets out of service, open critical faults and open DVIR defects, refreshed at most 5 minutes behind the source.
**Priority:** Must
**Phase:** P0
**Personas:** P-01, P-04
**Rationale:** This is the first screen of the web app for managers and must answer "what needs attention now" without running a report.
**Acceptance criteria:**
- AC-ANL-011-1: Given a new work order, When 5 minutes have passed, Then the dashboard counts include it.
- AC-ANL-011-2: Given a user scoped to one location, When they open the dashboard, Then figures cover only that location.
**Dependencies:** FR-ANL-023, FR-IAM-008, NFR-PERF-012

#### FR-ANL-012 — Report builder

**Statement:** The system shall let Professional and Enterprise users build their own reports by choosing a subject, fields, filters, grouping, sorting and a chart type, and save, name and reuse them.
**Priority:** Must
**Phase:** P2
**Personas:** P-06, P-01
**Rationale:** No standard library covers every board question; Margaret needs to build her own view without a ticket to Tidewater.
**Acceptance criteria:**
- AC-ANL-012-1: Given a Professional tenant, When a user builds a report grouped by asset class with a cost sum, Then it runs and can be saved.
- AC-ANL-012-2: Given an Essentials tenant, When a user opens the builder, Then it is unavailable with an upgrade prompt.
**Dependencies:** FR-ANL-014, FR-TEN-011

#### FR-ANL-013 — Scheduled report delivery

**Statement:** The system shall let users schedule any saved or standard report for delivery by email at a chosen frequency and time in tenant local time, in CSV, XLSX or PDF, and shall complete scheduled heavy reports in 5 minutes or less.
**Priority:** Must
**Phase:** P2
**Personas:** P-06, P-01
**Rationale:** Board and finance reports repeat monthly; scheduling removes the manual run.
**Acceptance criteria:**
- AC-ANL-013-1: Given a schedule for the first of each month at 06:00, When the time arrives, Then the report is generated and emailed.
- AC-ANL-013-2: Given a report that fails, When the run ends, Then the owner is notified and the failure is shown in the schedule history.
**Dependencies:** FR-ANL-014, FR-NTF-002, NFR-PERF-005

#### FR-ANL-014 — Export to CSV, XLSX and PDF

**Statement:** The system shall export any report or table view to CSV, XLSX or PDF, preserving filters, column order and units, and shall record the export in the audit log.
**Priority:** Must
**Phase:** P0
**Personas:** P-01, P-06
**Rationale:** Every fleet still uses spreadsheets and printed packs; exports must be available from the first release.
**Acceptance criteria:**
- AC-ANL-014-1: Given a filtered report, When a user exports to XLSX, Then the file contains the filtered rows and column headings.
- AC-ANL-014-2: Given an export, When it completes, Then an audit event records the user, report and time.
**Dependencies:** FR-INT-018, FR-TEN-015

#### FR-ANL-015 — Lifecycle cost and replacement analysis

**Statement:** The system shall show for each asset its cumulative cost of ownership, cost per mile trend and age against the class median, and shall flag assets whose cumulative maintenance cost exceeds a tenant-configured share of replacement value.
**Priority:** Should
**Phase:** P2
**Personas:** P-06
**Rationale:** Replacement decisions backed by data are a stated goal of Margaret Chen-Holloway.
**Acceptance criteria:**
- AC-ANL-015-1: Given an asset with a configured replacement value of $100,000 and a 60% threshold, When maintenance cost passes $60,000, Then the asset is flagged.
- AC-ANL-015-2: Given a flagged asset, When opened, Then the trend and class comparison are shown.
**Dependencies:** FR-ANL-002, FR-AST-016

#### FR-ANL-016 — Budget versus actual

**Statement:** The system shall let a tenant enter maintenance budgets by location and cost center and shall report actual cost against budget by period, with variance.
**Priority:** Could
**Phase:** P3
**Personas:** P-06
**Rationale:** Margaret owns a $41M fleet budget and needs maintenance variance in the same view as cost.
**Acceptance criteria:**
- AC-ANL-016-1: Given a monthly budget of $50,000, When actual cost is $55,000, Then the report shows a $5,000 (10%) overage.
- AC-ANL-016-2: Given a location with no budget, When the report runs, Then it shows actual cost only.
**Dependencies:** FR-INT-005, FR-PUR-015

#### FR-ANL-017 — Include fuel cost in cost per mile

**Statement:** The system shall let a tenant include fuel cost, imported from fuel card transactions (FR-INT-009), in cost per mile and shall show the result with and without fuel.
**Priority:** Should
**Phase:** P2
**Personas:** P-06
**Rationale:** Maintenance, fuel card and finance numbers do not reconcile for Margaret; one definition across them is the point.
**Acceptance criteria:**
- AC-ANL-017-1: Given fuel enabled and $1,000 of fuel on a $4,200 maintenance cost over 6,000 miles, When the report runs, Then cost per mile is about $0.87 with fuel and $0.70 without.
- AC-ANL-017-2: Given a tenant with no fuel card connection, When the option is opened, Then the system explains the missing connection.
**Dependencies:** FR-INT-007, FR-INT-008, FR-INT-009, FR-ANL-002

#### FR-ANL-018 — Benchmarks against anonymized peer fleets

**Statement:** The system shall let a tenant compare its cost per mile, PM compliance and availability with anonymized peer cohorts of at least 10 tenants, and shall suppress any benchmark whose cohort is smaller.
**Priority:** Could
**Phase:** P3
**Personas:** P-06
**Rationale:** Peer comparison helps leaders judge their numbers, and a minimum cohort protects tenants from re-identification (NFR-PRIV-004).
**Acceptance criteria:**
- AC-ANL-018-1: Given a peer cohort of 8 tenants, When the benchmark is requested, Then no benchmark is shown.
- AC-ANL-018-2: Given a cohort of 12 tenants, When shown, Then only cohort medians and quartiles appear.
**Dependencies:** NFR-PRIV-004, FR-ANL-002

#### FR-ANL-019 — Export data to a customer S3 bucket

**Statement:** The system shall let Enterprise tenants configure a scheduled export of selected datasets to an S3 bucket they own, in Parquet or CSV, using a cross-account role they create.
**Priority:** Should
**Phase:** P2
**Personas:** P-06, P-08
**Rationale:** Large tenants run their own warehouses and want raw data without building an API client.
**Acceptance criteria:**
- AC-ANL-019-1: Given a configured bucket and role, When the schedule runs, Then files are written under a dated prefix and the run is logged.
- AC-ANL-019-2: Given a Professional tenant, When the option is opened, Then it is unavailable with an upgrade prompt.
**Dependencies:** FR-TEN-011, FR-TEN-009

#### FR-ANL-020 — Share dashboards by role

**Statement:** The system shall let users save dashboards and share them with roles, locations or named users, with the viewer's own data scope applied to every tile.
**Priority:** Should
**Phase:** P2
**Personas:** P-06, P-01
**Rationale:** Executives want a shared view that still respects what each viewer may see.
**Acceptance criteria:**
- AC-ANL-020-1: Given a dashboard shared with the Fleet Manager role, When a manager scoped to one location opens it, Then tiles show only that location.
- AC-ANL-020-2: Given a revoked share, When the user opens the link, Then access is denied.
**Dependencies:** FR-IAM-016, FR-IAM-008

#### FR-ANL-021 — Drill down from metric to records

**Statement:** The system shall let a user click any figure in a report or dashboard and open the underlying work orders, assets, parts transactions or events that produced it.
**Priority:** Must
**Phase:** P1
**Personas:** P-06, P-01
**Rationale:** "A number I can defend" requires showing where it came from.
**Acceptance criteria:**
- AC-ANL-021-1: Given a cost per mile figure, When clicked, Then the contributing work orders and meter readings are listed.
- AC-ANL-021-2: Given a drill-down list, When its total is summed, Then it equals the clicked figure.
**Dependencies:** DR-029, FR-WO-027

#### FR-ANL-022 — Compliance analytics

**Statement:** The system shall report DVIR submission rates, open defects by age, annual inspection currency and time from defect report to certification by location and asset class.
**Priority:** Should
**Phase:** P1 (goal G-06)
**Personas:** P-04
**Rationale:** Anita Sorensen must prove that every defect was repaired or certified before dispatch; this report shows where that is at risk (SM-07).
**Acceptance criteria:**
- AC-ANL-022-1: Given a month of DVIRs, When the report runs, Then the digital submission share and missing-DVIR count are shown.
- AC-ANL-022-2: Given an open defect older than 24 hours, When the report runs, Then it appears in the aged defects list.
**Dependencies:** FR-CMP-009, FR-CMP-011, FR-CMP-022

#### FR-ANL-023 — Data freshness indicators

**Statement:** The system shall show on every report and dashboard the time of the latest data it includes, and shall flag any source more than 15 minutes behind for operational reports.
**Priority:** Must
**Phase:** P1
**Personas:** P-01, P-06
**Rationale:** Users trust numbers more when they know how old they are, and operations can see a lagging pipeline before customers do.
**Acceptance criteria:**
- AC-ANL-023-1: Given any report, When displayed, Then "data as of" shows a timestamp in tenant local time.
- AC-ANL-023-2: Given the financial nightly build not complete by 02:00, When a financial report is opened, Then the previous build time is shown with a warning.
**Dependencies:** NFR-PERF-012, NFR-OBS-004

#### FR-ANL-024 — Warranty recovery report

**Statement:** The system shall report warranty claims submitted, approved, rejected and paid, amounts claimed and recovered, and unclaimed eligible repairs, by OEM, asset class and period.
**Priority:** Should
**Phase:** P3
**Personas:** P-01, P-06
**Rationale:** Automated claims in Phase 3 need a report that shows recovery and missed opportunities.
**Acceptance criteria:**
- AC-ANL-024-1: Given $20,000 claimed and $17,000 paid, When the report runs, Then recovery is 85%.
- AC-ANL-024-2: Given an eligible repair with no claim, When the report runs, Then it appears in the unclaimed list.
**Dependencies:** FR-WO-021, FR-INT-012, FR-INT-013

### 12.3 Integrations (FR-INT)

#### 12.3.1 Overview

Integrations connect Tidewater to the systems that fleets already run: ERP and accounting for cost export, fuel card providers for fuel transactions, OEM warranty portals for coverage and claims, and parts suppliers for punchout ordering. The same area defines the public REST API and outbound webhooks that let customers build their own connections. It is owned by the Integrations squad (product manager Farah Qureshi) and implemented in integration-hub, a cell service that runs connectors as scheduled Temporal workflows and records each run as a sync job (`syj_`). The area serves goals G-02 and G-07: integrations are a purchase condition for Enterprise tenants, and the nightly cost export is the main reason Sanjay Iyer (P-08) will sign off on a rollout at the City of Harlow Bay.

Plan entitlements: Essentials has CSV export only (FR-INT-018); Professional has one ERP and one fuel card connection; Enterprise has unlimited connections. Interface contracts are in section 16, IR-008 through IR-025. Connections hold credentials by reference in AWS Secrets Manager (`auth_ref`), never in the database (NFR-SEC-012).

Phase 1 delivers the connection framework, the Ledgerline ERP and Bookwright Online exports, GL and cost center mapping, job monitoring and the audit trail. Phase 2 delivers Quarry Financials, fuel cards, OEM warranty lookup, the public API, API keys, webhooks, payroll labor export and sandbox testing. Phase 3 delivers automated warranty claims and Axlewright punchout.

#### 12.3.2 Integration Catalog

| System | Type | Mechanism | Cadence | Phase | Requirements | Interface |
| --- | --- | --- | --- | --- | --- | --- |
| Ledgerline ERP | ERP and accounting | REST API, OAuth 2.0 | Nightly plus on-demand | P1 | FR-INT-002 | IR-008 |
| Bookwright Online | Accounting | OAuth REST | Hourly | P1 | FR-INT-003 | IR-009 |
| Quarry Financials | ERP and accounting | SFTP CSV file export | Nightly | P2 | FR-INT-004 | IR-010 |
| FuelPath | Fuel card | SFTP daily file import | Daily | P2 | FR-INT-007 | IR-011 |
| Meridian Fleet Card | Fuel card | REST API | Every 4 hours | P2 | FR-INT-008 | IR-012 |
| Northline Trucks warranty | OEM warranty | Portal API | Lookup P2, claims P3 | P2 / P3 | FR-INT-011, FR-INT-012 | IR-013 |
| Corvane Engines warranty | OEM warranty | Claim API | Lookup P2, claims P3 | P2 / P3 | FR-INT-011, FR-INT-013 | IR-014 |
| Axlewright Parts Supply | Parts supplier | cXML punchout | On demand | P3 | FR-INT-014 | IR-015 |
| Tidewater public API | Customer-built | REST, OpenAPI 3.1 | Real time | P2 | FR-INT-015 to FR-INT-017 | IR-024, IR-025 |

#### FR-INT-001 — Integration catalog and connection management

**Statement:** The system shall provide an integration catalog listing available connectors with their plan entitlement and phase, and shall let a Tenant Admin create, configure, test, pause and remove integration connections (`icn_`) within the limits of the plan.
**Priority:** Must
**Phase:** P1
**Personas:** P-08
**Rationale:** Sanjay Iyer administers fleet, fuel and finance systems and needs one place to see and control every connection.
**Acceptance criteria:**
- AC-INT-001-1: Given a Professional tenant with one ERP connected, When an admin adds a second ERP, Then the system blocks it and names the plan limit of 1 ERP plus 1 fuel card.
- AC-INT-001-2: Given a new connection, When the admin runs Test connection, Then the result and any error are shown before the connection is activated.
**Dependencies:** FR-TEN-011, FR-IAM-016

#### FR-INT-002 — Export to Ledgerline ERP

**Statement:** The system shall export work order costs, purchase orders, vendor invoices and inventory adjustments to Ledgerline ERP through its REST API using OAuth 2.0, nightly and on demand, with each exported record carrying its GL account and cost center.
**Priority:** Must
**Phase:** P1
**Personas:** P-08, P-03
**Rationale:** Cost export into the ERP with no manual fixes is the central integration requirement of Harlow Bay and most Enterprise prospects.
**Acceptance criteria:**
- AC-INT-002-1: Given closed work orders since the last run, When the nightly job runs, Then each is exported once and marked exported.
- AC-INT-002-2: Given an on-demand export request, When submitted, Then a sync job starts within one minute and reports record counts.
- AC-INT-002-3: Given a record rejected by Ledgerline, When the job finishes, Then the record is listed as failed with the reason and does not block other records.
**Dependencies:** FR-INT-005, FR-INT-006, FR-PUR-017, IR-008

#### FR-INT-003 — Export to Bookwright Online

**Statement:** The system shall export work order costs and vendor invoices to Bookwright Online through its OAuth REST API every hour, using the tenant's GL account mapping.
**Priority:** Must
**Phase:** P1
**Personas:** P-08
**Rationale:** Smaller tenants use hosted accounting instead of an ERP and expect near-current costs.
**Acceptance criteria:**
- AC-INT-003-1: Given a connected Bookwright company, When an hour passes, Then new closed work orders are posted as journal entries.
- AC-INT-003-2: Given an expired OAuth token, When a job runs, Then the connection shows "reauthorization needed" and admins are notified.
**Dependencies:** FR-INT-005, FR-INT-006, IR-009

#### FR-INT-004 — File export to Quarry Financials

**Statement:** The system shall generate a nightly CSV file in the Quarry Financials layout and deliver it to the tenant's SFTP location, with a manifest of record counts and a checksum.
**Priority:** Must
**Phase:** P2
**Personas:** P-08
**Rationale:** Quarry Financials accepts file import only; a delivered file with a checksum is the dependable path.
**Acceptance criteria:**
- AC-INT-004-1: Given a configured SFTP target, When the nightly job runs, Then a dated file and manifest are delivered.
- AC-INT-004-2: Given an unreachable SFTP host, When the job runs, Then it retries and then fails with a notification to admins.
**Dependencies:** FR-INT-005, FR-INT-006, IR-010

#### FR-INT-005 — Map GL accounts and cost centers

**Statement:** The system shall let a Tenant Admin or Finance Viewer map cost types, asset classes, locations and vendors to GL accounts and cost centers, version each mapping and warn when an export record has no mapping.
**Priority:** Must
**Phase:** P1
**Personas:** P-08
**Rationale:** Sanjay's ERP export "breaks on new cost centers"; explicit mapping with warnings prevents silent failures.
**Acceptance criteria:**
- AC-INT-005-1: Given a new location with no mapping, When the next export runs, Then the affected records are held and listed as unmapped.
- AC-INT-005-2: Given a changed mapping, When saved, Then `mapping_version` increments and earlier exports keep their original version reference.
**Dependencies:** FR-INT-001, FR-TEN-004

#### FR-INT-006 — Monitor and retry sync jobs

**Statement:** The system shall list every sync job with status, counts, duration and errors, shall retry transient failures automatically, and shall let an admin retry failed records manually.
**Priority:** Must
**Phase:** P1
**Personas:** P-08
**Rationale:** Integration health must be visible to the customer without a support ticket (NFR-OBS-004).
**Acceptance criteria:**
- AC-INT-006-1: Given a job with 3 failed records of 200, When it finishes, Then it is shown as partially failed with the 3 listed.
- AC-INT-006-2: Given a failed record, When the admin retries it after fixing the cause, Then it is exported and its status updates.
**Dependencies:** FR-INT-001, NFR-OBS-004

#### FR-INT-007 — Import FuelPath fuel card transactions

**Statement:** The system shall import the daily FuelPath transaction file from SFTP, create fuel transaction records (`fue_`) and report unmatched cards.
**Priority:** Must
**Phase:** P2
**Personas:** P-06, P-08
**Rationale:** Fuel is a large share of fleet cost and is required for cost per mile with fuel (FR-ANL-017).
**Acceptance criteria:**
- AC-INT-007-1: Given a daily file, When it is retrieved, Then each transaction is stored once; re-reading the same file creates no duplicates.
- AC-INT-007-2: Given a malformed row, When the file is processed, Then that row fails with a reason and other rows load.
**Dependencies:** FR-INT-009, IR-011

#### FR-INT-008 — Import Meridian Fleet Card transactions

**Statement:** The system shall pull new Meridian Fleet Card transactions through its REST API every 4 hours and create fuel transaction records.
**Priority:** Must
**Phase:** P2
**Personas:** P-06, P-08
**Rationale:** Meridian offers an API; a 4-hour pull keeps fuel and meter data current.
**Acceptance criteria:**
- AC-INT-008-1: Given a connected account, When 4 hours pass, Then new transactions are imported using the last cursor.
- AC-INT-008-2: Given a rate-limited response, When received, Then the job backs off and resumes without loss.
**Dependencies:** FR-INT-009, IR-012

#### FR-INT-009 — Match fuel transactions to assets

**Statement:** The system shall match each fuel transaction to an asset by card assignment or by unit number and vehicle identifier on the transaction, and place unmatched transactions in a queue for manual match.
**Priority:** Must
**Phase:** P2
**Personas:** P-08, P-06
**Rationale:** Fuel cost is useful only if attached to the right asset.
**Acceptance criteria:**
- AC-INT-009-1: Given a transaction with a card assigned to asset T-1042, When imported, Then it attaches to T-1042.
- AC-INT-009-2: Given an unmatched transaction, When a user assigns it, Then the assignment is saved as a rule for the card.
**Dependencies:** FR-INT-007, FR-INT-008, FR-AST-001

#### FR-INT-010 — Derive meter readings from fuel transactions

**Statement:** The system shall create a meter reading with source `fuel` from the odometer recorded on a fuel transaction, subject to the outlier checks in FR-AST-008.
**Priority:** Should
**Phase:** P2
**Personas:** P-01
**Rationale:** Fuel stops are an extra source of odometer values for assets without telematics.
**Acceptance criteria:**
- AC-INT-010-1: Given a transaction with a plausible odometer, When imported, Then a meter reading with source `fuel` is created.
- AC-INT-010-2: Given a reading lower than the current odometer, When imported, Then it is rejected with a rejection reason.
**Dependencies:** FR-AST-007, FR-AST-008, FR-INT-009

#### FR-INT-011 — Look up OEM warranty coverage by VIN

**Statement:** The system shall look up warranty coverage for an asset by VIN with Northline Trucks and Corvane Engines, and shall show coverage terms and expiry on the asset and on work orders.
**Priority:** Must
**Phase:** P2
**Personas:** P-02, P-01
**Rationale:** Technicians need to know before repair whether an OEM pays, which Keisha Barnwell tracks with photos of failed parts.
**Acceptance criteria:**
- AC-INT-011-1: Given a Northline VIN, When a work order is opened, Then coverage status is shown within the read latency target of NFR-PERF-001.
- AC-INT-011-2: Given an unavailable OEM service, When lookup is attempted, Then the work order opens normally and shows "coverage unknown".
**Dependencies:** FR-AST-003, FR-WO-021, IR-013, IR-014

#### FR-INT-012 — Submit warranty claims to Northline Trucks

**Statement:** The system shall build and submit warranty claims to Northline Trucks from eligible work orders, track claim status and record amounts claimed and paid.
**Priority:** Should
**Phase:** P3
**Personas:** P-01
**Rationale:** Automated claims raise recovery and are an Enterprise differentiator (plan table, section 5.3).
**Acceptance criteria:**
- AC-INT-012-1: Given an eligible work order, When the user submits a claim, Then a claim (`wcl_`) is created with status `submitted`.
- AC-INT-012-2: Given an OEM status change, When polled, Then the claim updates and the owner is notified.
**Dependencies:** FR-INT-011, FR-WO-021, IR-013

#### FR-INT-013 — Submit warranty claims to Corvane Engines

**Statement:** The system shall submit engine warranty claims to Corvane Engines through its claim API with attached photos and failure descriptions and track the status.
**Priority:** Should
**Phase:** P3
**Personas:** P-01, P-02
**Rationale:** Engine claims carry high value and documentation requirements that photos support.
**Acceptance criteria:**
- AC-INT-013-1: Given work order photos, When a claim is submitted, Then they accompany it.
- AC-INT-013-2: Given a rejected claim, When status updates, Then the rejection reason is stored.
**Dependencies:** FR-INT-011, FR-WO-024, IR-014

#### FR-INT-014 — Punchout ordering with Axlewright Parts Supply

**Statement:** The system shall let a purchaser open the Axlewright catalog through cXML punchout from a purchase order, return selected items to the order and receive order confirmations.
**Priority:** Could
**Phase:** P3
**Personas:** P-03
**Rationale:** Walter Pruitt orders heavily from a few suppliers; punchout removes re-keying.
**Acceptance criteria:**
- AC-INT-014-1: Given an open purchase order, When the user returns from punchout, Then the lines and prices are added.
- AC-INT-014-2: Given a returned cart, When the order is sent, Then the order confirmation updates the PO.
**Dependencies:** FR-PUR-020, FR-PUR-002, IR-015

#### FR-INT-015 — Public REST API

**Statement:** The system shall provide a public REST API at `api.tidewater.app/v1`, described by OpenAPI 3.1, with cursor-based pagination (default page size 50, maximum 500), an `Idempotency-Key` header honored for 24 hours on POST, and rate limits of 120 requests per minute (Essentials, read-only), 600 (Professional) and 1,200 (Enterprise).
**Priority:** Must
**Phase:** P2
**Personas:** P-08
**Rationale:** Sanjay's complaint about Classic is "no API". A documented, versioned API lets customers integrate without Tidewater work.
**Acceptance criteria:**
- AC-INT-015-1: Given a Professional tenant, When it exceeds 600 requests in a minute, Then further requests return 429 with a retry-after header.
- AC-INT-015-2: Given a POST repeated with the same `Idempotency-Key` within 24 hours, When received, Then the original response is returned and no duplicate is created.
**Dependencies:** FR-INT-016, FR-INT-022, NFR-PERF-001, NFR-MAINT-001, IR-024

#### FR-INT-016 — API keys and OAuth clients

**Statement:** The system shall let a Tenant Admin create scoped, tenant-bound API keys that expire after 365 days at most and are shown once at creation, and OAuth 2.0 client-credentials clients with the same scopes.
**Priority:** Must
**Phase:** P2
**Personas:** P-08
**Rationale:** Scoped, expiring credentials limit the damage of a leaked key.
**Acceptance criteria:**
- AC-INT-016-1: Given a new key, When created, Then the secret is displayed once and only its hash is stored.
- AC-INT-016-2: Given a key past its expiry, When used, Then the request is rejected.
**Dependencies:** FR-IAM-014, NFR-SEC-005

#### FR-INT-017 — Outbound webhooks

**Statement:** The system shall deliver selected events to customer endpoints (10 per Professional tenant, 50 per Enterprise tenant) signed with HMAC-SHA256, retrying with exponential backoff for 12 attempts over 24 hours and then disabling the endpoint and notifying admins.
**Priority:** Must
**Phase:** P2
**Personas:** P-08
**Rationale:** Event delivery avoids polling and lets customers react in real time.
**Acceptance criteria:**
- AC-INT-017-1: Given an endpoint that returns errors, When an event is sent, Then 12 attempts are made over 24 hours before the endpoint is disabled.
- AC-INT-017-2: Given a delivered event, When received, Then its signature verifies with the endpoint secret.
**Dependencies:** FR-NTF-013, NFR-SEC-011, IR-025

#### FR-INT-018 — Generic CSV import and export

**Statement:** The system shall let users import and export core records (assets, parts, work orders, vendors) as CSV with templates, validation previews and error files.
**Priority:** Must
**Phase:** P0
**Personas:** P-01, P-03
**Rationale:** CSV is available on all plans and is how design partners load data in Phase 0.
**Acceptance criteria:**
- AC-INT-018-1: Given a CSV of 10,000 assets, When imported, Then it completes in 15 minutes or less (NFR-PERF-010).
- AC-INT-018-2: Given invalid rows, When previewed, Then errors are listed by row and no records are created until confirmed.
**Dependencies:** FR-AST-002, FR-INV-021

#### FR-INT-019 — Labor export for payroll

**Statement:** The system shall export labor entries by technician and period as a file for payroll systems.
**Priority:** Should
**Phase:** P2
**Personas:** P-08
**Rationale:** Payroll is out of scope, but labor hours are the input to it.
**Acceptance criteria:**
- AC-INT-019-1: Given a pay period, When exported, Then totals per technician match the labor entries.
- AC-INT-019-2: Given an edited entry after export, When re-exported, Then the change is marked.
**Dependencies:** FR-WO-006, FR-WO-029

#### FR-INT-020 — Integration audit trail

**Statement:** The system shall record in the audit log every change to an integration connection, mapping or credential and every sync job's start, result and record counts.
**Priority:** Must
**Phase:** P1
**Personas:** P-08
**Rationale:** Sanjay wants a clean audit log for every system that moves cost data.
**Acceptance criteria:**
- AC-INT-020-1: Given a mapping change, When saved, Then an audit event records user, before and after.
- AC-INT-020-2: Given a completed job, When finished, Then an audit event holds its counts.
**Dependencies:** FR-TEN-015, FR-INT-006

#### FR-INT-021 — Test integrations against the sandbox tenant

**Statement:** The system shall let Enterprise tenants connect integrations and API keys to their sandbox tenant and run exports there without affecting production data or external systems unless a test endpoint is configured.
**Priority:** Should
**Phase:** P2
**Personas:** P-08
**Rationale:** Customers must test mappings before production.
**Acceptance criteria:**
- AC-INT-021-1: Given a sandbox connection, When an export runs, Then records go to the configured test endpoint only.
- AC-INT-021-2: Given sandbox data, When production exports run, Then sandbox data is excluded.
**Dependencies:** FR-TEN-008, FR-INT-001

#### FR-INT-022 — Show API rate limits and usage

**Statement:** The system shall return rate-limit headers on every API response and show administrators request counts, throttled requests and errors per key over time.
**Priority:** Must
**Phase:** P2
**Personas:** P-08
**Rationale:** Customers need to tune integrations to the limits of their plan.
**Acceptance criteria:**
- AC-INT-022-1: Given any API response, When returned, Then it includes limit, remaining and reset headers.
- AC-INT-022-2: Given a key throttled today, When an admin opens usage, Then the throttle count is visible.
**Dependencies:** FR-INT-015, FR-TEN-016


## 13. Functional Requirements: Administration, Access, Billing, Notifications and Migration

This section defines the functional requirements for the five capability areas that make the Tidewater Fleet Platform a manageable multi-tenant product rather than a collection of maintenance features: tenant administration (FR-TEN), identity and access (FR-IAM), billing and subscription (FR-BIL), notifications (FR-NTF) and migration from Tidewater Classic (FR-MIG). Together these areas contain 74 requirements. They are owned by the Platform squad (tenant-service, identity-service, authz-service, billing-service, notification-service), the Integrations squad (migration-service) and, for migration cut-over decisions, Customer Success. The format, priority scale (Must, Should, Could) and phase codes (P0 to P3) follow section 9.1, Conventions for Functional Requirements. Release dates for the phases are in section 17, Release Plan.

Three business goals drive this section. G-01 (migrate at least 85% of Classic customers, 180 of 212, by 2028-06-30) is carried by FR-MIG and by the tenant provisioning and cell placement requirements in FR-TEN. G-02 (600 tenants and $56M ARR by 2028-12-31) is carried by self-serve signup, plan entitlements, billing and SSO. G-06 (zero DOT audit findings attributable to missing platform records) depends on the access controls, session policies and audit log defined here. G-03 and G-05 reach this section through notifications, which turn PM due items and critical faults into messages people act on within minutes.

### 13.1 Tenant Administration (FR-TEN)

#### 13.1.1 Overview

A tenant is one customer organization and is the unit of data isolation and billing. Every tenant-owned record carries `tenant_id` as the first column of its primary key, and every query is tenant-scoped with row-level security enforced in the database (NFR-TEN-001). The tenant registry lives in the control plane and is owned by tenant-service. It records the tenant slug (which becomes `{tenant-slug}.tidewater.app`), legal name, plan code, status, cell, region, time zone and default currency. The routing table that maps a tenant to its cell is replicated globally so that every request is directed to the right cell within a few milliseconds.

Tenant administration has four jobs. It creates tenants, by self-serve trial signup or by sales-led provisioning. It describes the tenant's physical and organizational structure through locations, settings and branding. It governs the tenant's lifetime through the status lifecycle, exports, offboarding and deletion. And it exposes the controls that let Tidewater staff and tenant administrators operate the account safely: entitlements, cell placement, consented support access, the audit log viewer and the usage dashboard.

Hard per-tenant limits apply to every plan: 12,000 assets (powered plus non-powered), 60 locations and 2,500 user accounts (drivers included). These limits are enforced by tenant-service and surfaced to administrators before they are reached (see FR-TEN-016 and NFR-SCAL-005). Cell capacity is 150 tenants or 60,000 powered vehicles, whichever is reached first; three cells (`use2-c01`, `use2-c02`, `use2-c03`) are live in us-east-2 at General Availability.

The primary personas for this area are P-08 Sanjay Iyer (the administrator who configures the tenant), P-01 Ray Delgado (who owns locations and operational settings in practice) and, on the Tidewater side, Customer Success and Platform engineering staff. The journeys that exercise these requirements are UJ-14 (Cardinal Freight migrates from Classic) and UJ-15 (Lakeshore starts a trial and converts), described in section 7.

#### 13.1.2 Tenant Status Lifecycle

A tenant is always in exactly one of six statuses: `trial`, `active`, `read_only`, `suspended`, `offboarding` and `deleted`. The status controls what the tenant's users can do and what the platform does with the tenant's data. Transitions are performed only by tenant-service, are recorded in the audit log, and publish `tw.tenant.status-changed.v1` so that other services can react (for example, billing-service stops metering when a tenant is `deleted`).

| Status | Meaning | Who can use the tenant | Data handling |
| --- | --- | --- | --- |
| trial | 30-day free trial of Essentials or Professional, up to 100 vehicles, no card required | All users, within trial limits | Retained; deleted 30 days after trial end if not converted |
| active | Paid or contracted tenant in good standing | All users per role | Normal |
| read_only | Payment failed beyond the 14-day grace period, or contract expired pending renewal | All users may view and export; no creates, edits or transitions | Retained; integrations and telematics ingest continue to land data in a holding state |
| suspended | Payment failed for 45 days, or a security or terms hold | Only Tenant Owners may sign in, to view the account and pay | Retained; ingest paused; integrations paused |
| offboarding | Contract ended or cancellation confirmed | Tenant Owners and Tenant Admins for export only | 90-day export window, then hard delete within 30 days |
| deleted | Data purged | No one | Backups containing the tenant age out within 35 more days |

Figure 13-1 shows the permitted transitions.

```mermaid
stateDiagram-v2
    [*] --> trial: Self-serve signup (FR-TEN-001)
    [*] --> active: Sales-led provisioning (FR-TEN-002)
    trial --> active: Convert to paid plan (FR-BIL-008)
    trial --> deleted: Trial expires unconverted, 30 days after end
    active --> read_only: Payment failed, 14-day grace elapsed (FR-BIL-010)
    read_only --> active: Payment received
    read_only --> suspended: Unpaid at 45 days
    suspended --> active: Payment received
    suspended --> offboarding: Cancellation or termination
    active --> offboarding: Contract ended or cancelled
    read_only --> offboarding: Contract ended
    offboarding --> active: Reinstated within export window
    offboarding --> deleted: 90-day window ended, purge within 30 days (FR-TEN-010)
    deleted --> [*]
```

*Figure 13-1. Tenant status lifecycle.*

Two rules apply to every transition. First, a transition out of `active` never happens silently: the Tenant Owners receive a notification (FR-NTF-001, events `tenant.read_only`, `tenant.suspended` and `tenant.offboarding`) and the status is shown on a banner in the web app. Second, `deleted` is irreversible once the purge job has completed; the transition is guarded by a four-eyes approval by two Tidewater staff members, described in FR-TEN-010.

#### FR-TEN-001 — Self-serve trial signup

**Statement:** The system shall let a prospective customer create a trial tenant from the public website without contacting sales, by providing a work email, an organization name, an approximate fleet size and a tenant slug, and shall provision the tenant in the `trial` status with a 30-day free trial of Essentials or Professional for up to 100 vehicles and no payment card.

**Priority:** Must
**Phase:** P1
**Personas:** P-01, P-08
**Rationale:** Self-serve trials are the main top-of-funnel path to the 600-tenant target (G-02) and let small and mid-size fleets evaluate the product without a sales cycle. Tenants in the S band (50 to 149 vehicles) are 46% of the 2028 plan and are unlikely to accept a sales-led process.

**Acceptance criteria:**
- AC-TEN-001-1: Given a visitor submits a valid work email and an unused slug, when the signup is confirmed through the emailed link, then a tenant in status `trial` exists at `{slug}.tidewater.app` with the visitor as its first Tenant Owner and a trial end date 30 days ahead.
- AC-TEN-001-2: Given a visitor chooses a slug that is reserved or already in use, when the form is submitted, then the system rejects it and suggests three available alternatives.
- AC-TEN-001-3: Given a trial tenant, when its active powered vehicles would exceed 100, then the system blocks the addition and explains the limit and the path to a paid plan.

**Dependencies:** FR-TEN-007, FR-TEN-011, FR-BIL-008, FR-IAM-001, FR-NTF-002
**Notes:** Free email domains are accepted for signup but flagged for review. Signup is rate limited per IP address and per email domain.

#### FR-TEN-002 — Sales-led tenant provisioning

**Statement:** The system shall let authorized Tidewater staff provision a tenant directly in the `active` status for a contracted customer, selecting plan, billing terms, cell, region, time zone, default currency and the initial Tenant Owner, and shall complete provisioning, including the cell database partitions, search indexes and default roles, within 15 minutes.

**Priority:** Must
**Phase:** P0
**Personas:** P-08
**Rationale:** The five Phase 0 design partners and the first Classic migrations are provisioned by Tidewater staff, before self-serve exists. Enterprise and L/XL tenants will continue to be provisioned this way after launch.

**Acceptance criteria:**
- AC-TEN-002-1: Given a staff user with the provisioning permission, when they submit a complete provisioning request, then a tenant is created, a cell is assigned under FR-TEN-012, the invited Tenant Owner receives an invitation, and the entire operation is recorded in the audit log.
- AC-TEN-002-2: Given a provisioning request that fails partway, when the workflow is retried, then it resumes idempotently without creating a duplicate tenant.

**Dependencies:** FR-TEN-012, FR-IAM-009, FR-IAM-006, FR-BIL-001
**Notes:** Provisioning runs as a Temporal workflow in tenant-service.

#### FR-TEN-003 — Onboarding checklist

**Statement:** The system shall show each new tenant an onboarding checklist covering, at minimum, locations, users, assets, telematics connection, PM service programs and the first work order, shall track completion of each step, and shall record the milestone timestamps used to measure time to tenant go-live.

**Priority:** Should
**Phase:** P1 (SM-10)
**Personas:** P-01, P-08
**Rationale:** SM-10 targets time to tenant go-live of 30 days or less for S and M tenants and 75 days or less for L and XL tenants, against a Classic baseline of 64 days. The checklist makes progress visible to the customer and to Customer Success.

**Acceptance criteria:**
- AC-TEN-003-1: Given a newly provisioned tenant, when a Tenant Admin opens the home page, then the checklist shows each step with its status and a link to the page that completes it.
- AC-TEN-003-2: Given a step is completed in the product, when tenant-service receives the triggering event, then the step is marked complete and its timestamp stored without manual action.
- AC-TEN-003-3: Given a Customer Success manager views the tenant list, when they filter by onboarding stage, then tenants are listed with days since provisioning.

**Dependencies:** FR-TEN-004, FR-AST-002, FR-TEL-001, FR-PM-003, FR-IAM-009
**Notes:** Go-live is defined as the first date on which at least 80% of the tenant's contracted vehicles are active in the registry and at least one work order has been closed.

#### FR-TEN-004 — Manage locations

**Statement:** The system shall let a Tenant Admin create, edit and deactivate locations of type shop, yard, service center or parts room, each with a name, address, IANA time zone and labor rate, up to 60 locations per tenant and within the location limit of the tenant's plan.

**Priority:** Must
**Phase:** P0
**Personas:** P-01, P-03, P-08
**Rationale:** Locations scope inventory, work orders, labor rates and role assignments. Pinecrest Electric Cooperative runs six service centers and Cardinal Freight Lines runs four shops, so multi-location operation is a launch requirement even though plan limits differ (Essentials 1, Professional 10, Enterprise 60).

**Acceptance criteria:**
- AC-TEN-004-1: Given a tenant on Essentials with one location, when an administrator tries to add a second, then the system blocks the action and shows the entitlement message from FR-TEN-011.
- AC-TEN-004-2: Given a location with open work orders or stock on hand, when an administrator deactivates it, then the system requires a destination for open work and displays remaining stock before confirming.
- AC-TEN-004-3: Given a location is created, when it has no time zone supplied, then it inherits the tenant time zone and shows it explicitly.

**Dependencies:** FR-TEN-011, FR-WO-029, FR-INV-003, FR-IAM-008
**Notes:** A location is never hard-deleted while any record references it.

#### FR-TEN-005 — Tenant settings (time zone, units, currency)

**Statement:** The system shall let a Tenant Admin set the tenant's default time zone, distance units (miles or kilometers), volume units (gallons or liters), temperature units, default currency, fiscal-year start, work week and number and date formats, and shall apply these settings consistently in the web app, mobile app, reports and notifications.

**Priority:** Must
**Phase:** P0
**Personas:** P-08, P-06
**Rationale:** Reports, due calculations and scheduled notifications all depend on the tenant's time zone and units. Canadian tenants arrive in Phase 3 and need kilometers and liters (NFR-I18N-003).

**Acceptance criteria:**
- AC-TEN-005-1: Given a tenant that selects kilometers, when an odometer reading is entered, then it is stored in the canonical unit and displayed in kilometers everywhere.
- AC-TEN-005-2: Given a tenant changes its default time zone, when quiet hours or report schedules are evaluated, then they use the new zone from the next evaluation.

**Dependencies:** FR-TEN-004, FR-NTF-008, DR-003, DR-005
**Notes:** Currency can be changed only before the first invoice; afterwards it requires Tidewater staff action (see FR-BIL-014).

#### FR-TEN-006 — Tenant branding

**Statement:** The system shall let a Tenant Admin upload a logo and choose an accent color that appear on the tenant's sign-in page, printed work orders, PDF exports, purchase orders and email notifications.

**Priority:** Could
**Phase:** P2
**Personas:** P-08
**Rationale:** Municipal and utility customers send purchase orders and printed work orders to external parties and want them to carry the organization's identity. It is not required for operation.

**Acceptance criteria:**
- AC-TEN-006-1: Given an uploaded PNG or SVG logo under 2 MB, when a work order is printed, then the logo appears in the header at the configured size.
- AC-TEN-006-2: Given an accent color with insufficient contrast against white, when saved, then the system warns and proposes the nearest compliant color (NFR-ACC-004).

**Dependencies:** FR-WO-026, FR-PUR-007, FR-NTF-002
**Notes:** Branding never changes the Tidewater-operated sender domain for email.

#### FR-TEN-007 — Tenant status lifecycle

**Statement:** The system shall maintain each tenant in exactly one of the statuses `trial`, `active`, `read_only`, `suspended`, `offboarding` and `deleted`, shall permit only the transitions shown in Figure 13-1, shall enforce the access and data handling rules for each status, and shall record every transition with actor, reason and timestamp.

**Priority:** Must
**Phase:** P1
**Personas:** P-08
**Rationale:** Billing failures, trials, contract endings and deletions all need deterministic behavior. Without an explicit lifecycle, support staff would improvise, and the record needed for G-06 would be incomplete.

**Acceptance criteria:**
- AC-TEN-007-1: Given a tenant in `read_only`, when a user attempts to create a work order, then the request is rejected with a message that names the status and the way to restore access, while viewing and exporting continue to work.
- AC-TEN-007-2: Given a transition that is not permitted by Figure 13-1, when staff attempt it, then tenant-service refuses it and logs the attempt.
- AC-TEN-007-3: Given any permitted transition, when it completes, then `tw.tenant.status-changed.v1` is published and the Tenant Owners are notified.

**Dependencies:** FR-BIL-010, FR-TEN-010, FR-NTF-001, FR-TEN-015
**Notes:** Telematics messages received while a tenant is `read_only` are retained; they are not discarded.

#### FR-TEN-008 — Sandbox tenant for Enterprise

**Statement:** The system shall provide each Enterprise tenant with one sandbox tenant, a non-production copy of the tenant's configuration with synthetic or optionally copied data, where administrators can test integrations, roles, imports and API clients without affecting production.

**Priority:** Should
**Phase:** P2
**Personas:** P-08
**Rationale:** Customers such as the City of Harlow Bay need a place to test the ERP export and SCIM mapping before turning them on. Trial migrations (FR-MIG-006) also use the sandbox.

**Acceptance criteria:**
- AC-TEN-008-1: Given an Enterprise tenant, when an administrator requests a sandbox, then a sandbox tenant is created with its own slug suffix `-sandbox`, no billing, and outbound notifications and integrations disabled by default.
- AC-TEN-008-2: Given a sandbox exists, when the administrator chooses to refresh it, then configuration is copied from production and data is replaced with the selected subset.

**Dependencies:** FR-INT-021, FR-MIG-006, FR-TEN-011
**Notes:** Sandbox assets do not count as billable vehicles.

#### FR-TEN-009 — Export all tenant data

**Statement:** The system shall let a Tenant Owner request a complete export of the tenant's data in JSON Lines, CSV and original attachments, delivered as a time-limited download link, and shall record the request in the audit log.

**Priority:** Must
**Phase:** P1
**Personas:** P-08, P-04
**Rationale:** Customers must be able to leave with their data, and regulators and auditors may require records after the relationship ends. The format is defined in DR-023.

**Acceptance criteria:**
- AC-TEN-009-1: Given a Tenant Owner requests an export, when it completes, then a link valid for 7 days is emailed to the requester and the export contains every entity type the tenant owns.
- AC-TEN-009-2: Given a tenant in `offboarding`, when an administrator requests an export, then it is permitted during the 90-day export window.

**Dependencies:** FR-TEN-010, FR-TEN-015, DR-023, FR-CMP-017
**Notes:** Exports of large tenants run as background jobs and are throttled to one concurrent export per tenant.

#### FR-TEN-010 — Offboard and delete a tenant

**Statement:** The system shall move a tenant whose contract has ended into `offboarding`, keep the data exportable for 90 days after contract end, then hard delete all tenant data within 30 days, and shall remove backups containing the tenant as they age out within 35 more days, with a deletion certificate issued to the former Tenant Owner.

**Priority:** Must
**Phase:** P1
**Personas:** P-08
**Rationale:** Customer contracts and the privacy commitments in NFR-PRIV-002 require predictable deletion. The sequence matches NFR-RET-008.

**Acceptance criteria:**
- AC-TEN-010-1: Given a tenant in `offboarding` for 90 days, when the export window ends, then the tenant is scheduled for deletion and Tenant Owners receive a final notice 7 days earlier.
- AC-TEN-010-2: Given a deletion is scheduled, when two Tidewater staff members approve it, then the purge runs and tenant-service verifies that no tenant rows, search documents or object prefixes remain.
- AC-TEN-010-3: Given the purge completes, when 35 further days have passed, then the deletion certificate states the date by which backups no longer contain the tenant.

**Dependencies:** FR-TEN-009, FR-TEN-007, NFR-RET-008, DR-030
**Notes:** Compliance records that the customer is required to keep remain the customer's responsibility once exported. Marketplace vendor profiles follow their own seven-year rule.

#### FR-TEN-011 — Enforce entitlements by plan

**Statement:** The system shall derive a set of entitlements from the tenant's plan and add-ons, covering feature access and quantities such as locations, custom roles, webhook endpoints, API rate limits, integrations, attachment storage and included SMS, and shall enforce them consistently in every service through a single entitlement check provided by billing-service.

**Priority:** Must
**Phase:** P1
**Personas:** P-08
**Rationale:** The three plans differ by feature and quantity (section 5.3, Plans and Packaging). Enforcement in one place prevents drift between services and gives support one source of truth.

**Acceptance criteria:**
- AC-TEN-011-1: Given a tenant on Essentials, when an administrator tries to create a custom role, then the action is refused with the name of the entitlement and the plans that include it.
- AC-TEN-011-2: Given a tenant changes plan, when `tw.tenant.plan-changed.v1` is consumed, then entitlement caches in every cell refresh within 60 seconds.
- AC-TEN-011-3: Given a quantity entitlement is at 90% of its limit, when it is next evaluated, then the administrators are notified.

**Dependencies:** FR-BIL-001, FR-BIL-005, FR-IAM-007, FR-INT-017
**Notes:** Entitlement checks fail closed for creation and fail open for viewing, so a billing-service outage does not stop work in the shop (NFR-AVL-005).

#### FR-TEN-012 — Place tenants in cells and move them

**Statement:** The system shall assign every new tenant to a cell in the tenant's region according to cell capacity (150 tenants or 60,000 powered vehicles, whichever is reached first), shall maintain the tenant-to-cell routing table, and shall let authorized Platform engineers move a tenant to another cell with no more than a brief read-only window and no data loss.

**Priority:** Must
**Phase:** P1
**Personas:** P-08
**Rationale:** Cells limit the blast radius of any failure and provide the horizontal growth path in NFR-SCAL-006. Moves are needed to rebalance cells and to place Enterprise tenants in dedicated cells in Phase 3.

**Acceptance criteria:**
- AC-TEN-012-1: Given three cells in us-east-2 with differing load, when a tenant is provisioned, then it is placed in the cell with the most remaining vehicle capacity that is below both limits.
- AC-TEN-012-2: Given a tenant move is started, when the final cut-over step runs, then the tenant is read-only for no more than 5 minutes and the routing table update is visible in all regions within 60 seconds.
- AC-TEN-012-3: Given a cell reaches 85% of either limit, when capacity is next evaluated, then the Platform on-call is alerted so a new cell can be created.

**Dependencies:** FR-TEN-002, NFR-SCAL-006, NFR-TEN-003
**Notes:** Dedicated cells for Enterprise tenants (add-on, P3) reuse the same mechanism.

#### FR-TEN-013 — Support access with customer consent

**Statement:** The system shall allow Tidewater support staff to access a tenant's data only after a Tenant Owner or Tenant Admin grants time-boxed consent, shall limit staff to the permissions of a support role, and shall record every action taken during the access in the tenant's audit log.

**Priority:** Must
**Phase:** P1
**Personas:** P-08
**Rationale:** Customers need to know exactly when Tidewater employees can see their fleet and compliance data. The control satisfies NFR-SEC-010 and supports the SOC 2 Type I report due 2027-03-31.

**Acceptance criteria:**
- AC-TEN-013-1: Given a support request, when an administrator grants access for 24 hours, then the named staff member can sign in to the tenant until expiry and the grant appears in the tenant's audit log.
- AC-TEN-013-2: Given consent has expired or been revoked, when the staff member makes a request, then it is denied immediately.
- AC-TEN-013-3: Given an emergency security incident, when the CISO invokes break-glass access, then access is granted for up to 4 hours, logged, and reported to the Tenant Owners afterwards.

**Dependencies:** FR-TEN-015, FR-IAM-016, FR-IAM-013
**Notes:** Support staff cannot see decrypted attachment content unless the grant explicitly includes attachments.

#### FR-TEN-014 — Choose data residency region

**Statement:** The system shall let Canadian tenants choose the Canada region (ca-central-1) at provisioning so that all tenant data is stored and processed in that region, shall prevent cross-region movement of tenant data, and shall show the tenant's region in the administration console.

**Priority:** Must
**Phase:** P3
**Personas:** P-08
**Rationale:** Phase 3 opens the Canadian market (2027-11-01), where public-sector and utility buyers require in-country data residency (NFR-PRIV-005).

**Acceptance criteria:**
- AC-TEN-014-1: Given a tenant provisioned with region ca-central-1, when its data is written, then it is stored only in cell `cac1-c01` or another cell in that region.
- AC-TEN-014-2: Given a tenant in the Canada region, when a control-plane service needs tenant metadata, then only the minimum routing and billing metadata leaves the region.

**Dependencies:** FR-TEN-012, FR-BIL-014, FR-MOB-021, NFR-PRIV-005
**Notes:** Moving an existing US tenant into the Canada region is handled as a migration project, not a self-serve action.

#### FR-TEN-015 — Audit log viewer

**Statement:** The system shall provide Tenant Admins, Compliance Officers and Read-Only Auditors with a searchable audit log of security and configuration events and record changes, filterable by actor, entity, action and date, with retention visible in the interface according to plan (90 days Essentials, 1 year Professional, 7 years plus export for Enterprise).

**Priority:** Must
**Phase:** P1
**Personas:** P-08, P-04
**Rationale:** Sanjay Iyer's requirement for a clean audit log and Anita Sorensen's need to prove record history both rely on this viewer. The underlying log is immutable and kept for 7 years regardless of what the interface shows (NFR-RET-006).

**Acceptance criteria:**
- AC-TEN-015-1: Given a Professional tenant, when an administrator searches events older than 1 year, then the interface indicates that older events are available on Enterprise or by request.
- AC-TEN-015-2: Given an Enterprise tenant, when an administrator exports a date range, then a CSV and JSON file are delivered within the limits of FR-TEN-009.
- AC-TEN-015-3: Given any audit event, when viewed, then it shows actor, action, entity, before and after hashes, IP address and timestamp.

**Dependencies:** FR-IAM-012, FR-CMP-017, NFR-RET-006
**Notes:** The audit-service stores events in S3 Object Lock in compliance mode.

#### FR-TEN-016 — Usage dashboard for administrators

**Statement:** The system shall give Tenant Admins a usage dashboard showing billable vehicles against the contracted commit, non-powered assets, office seats, locations, attachment storage, SMS use, API calls, webhook endpoints and telematics message volume, each against its plan limit.

**Priority:** Should
**Phase:** P2
**Personas:** P-08, P-06
**Rationale:** Customers who see their usage early do not hit limits by surprise, and finance contacts can reconcile the monthly true-up (FR-BIL-002).

**Acceptance criteria:**
- AC-TEN-016-1: Given a tenant with 12,000 assets, when the dashboard loads, then it shows the hard asset limit reached and the contact path for review.
- AC-TEN-016-2: Given usage data, when an administrator selects a period, then values match the billing-service usage records for the same period.

**Dependencies:** FR-BIL-002, FR-TEN-011, FR-TEL-024
**Notes:** Dashboard data refreshes at least hourly.

### 13.2 Identity, Roles and Permissions (FR-IAM)

#### 13.2.1 Overview

Identity and access covers who a person is (authentication, handled by identity-service with Auth0) and what that person may do (authorization, handled by authz-service on OpenFGA). Users belong to exactly one tenant, except Vendor Users, who belong to a marketplace vendor profile. Authentication supports email and password, SAML 2.0 and OIDC single sign-on from Phase 1, and SCIM 2.0 provisioning from Phase 2 for Enterprise tenants. Drivers can have accounts without an email address (FR-IAM-011), because a large share of CDL drivers do not use a work email.

Authorization is relationship-based. A role is a named set of permissions; a role assignment grants a role to a user over a scope, which is the whole tenant, one or more locations, or one or more asset groups. The same check is used by the web BFF, the mobile sync service and the public API, so that a permission decision never differs by channel (FR-IAM-016). Security parameters come from the shared numbers: MFA is required for Tenant Owner, Tenant Admin and Finance roles (NFR-SEC-003); web sessions last 12 hours absolute with idle timeouts of 30 minutes for admin roles and 4 hours for others (NFR-SEC-004); non-SSO passwords need at least 12 characters and a breached-password check (NFR-SEC-006); API keys are scoped, tenant-bound, shown once and expire within 365 days (NFR-SEC-005). Mobile refresh tokens last 30 days and rotate on use, and offline authorization is valid for the 72-hour offline window (NFR-MOB-001).

The personas for this area are P-08 Sanjay Iyer (who wants SSO, SCIM and automatic deprovisioning), P-05 Luis Ortega (who wants no extra password) and P-04 Anita Sorensen (who needs time-boxed auditor access). Journey UJ-12 (Sanjay sets up SSO, SCIM and roles) exercises most of the requirements below.

#### 13.2.2 Built-In Roles and Permission Matrix

Twelve built-in roles ship with every tenant. Custom roles are composed from the same permissions: up to 10 on Professional and unlimited on Enterprise. Built-in roles cannot be edited, but they can be copied into a custom role as a starting point. The matrix below shows the default permission of each role for fifteen permission groups. Legend: **F** full (create, edit, delete, administer), **E** edit (create and edit, no delete or administration), **A** approve (view plus approval or sign-off authority), **V** view only, **O** own records only, **—** no access. Every cell is further limited by the scope of the role assignment.

| Role | Assets | Work orders | PM | Inventory | Purchasing | PO approval | Compliance and DVIR | Analytics | Marketplace | Integrations | Users and roles | Tenant settings | Billing | Audit log | Mobile and driver |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Tenant Owner | F | F | F | F | F | A | F | F | F | F | F | F | F | F | F |
| Tenant Admin | F | F | F | F | F | — | F | F | F | F | F | F | — | F | F |
| Fleet Manager | F | F | F | F | E | A (over $10,000, with Finance Viewer) | E | F | E | V | — | — | — | V | E |
| Shop Supervisor | E | F | E | E | V | — | E (certifies defects) | V | V | — | — | — | — | — | E |
| Technician | V | E (assigned) | V | V | — | — | E (certifies when qualified) | — | — | — | — | — | — | — | E |
| Parts Clerk | V | V | — | F | E | — | — | V | — | — | — | — | — | — | E |
| Purchasing Approver | V | V | — | V | V | A (up to $10,000) | — | V | V | — | — | — | — | — | — |
| Compliance Officer | V | V | V | — | — | — | F | V | — | — | — | — | — | V | V |
| Driver | O | — | — | — | — | — | O (submits DVIRs) | — | — | — | — | — | — | — | O |
| Finance Viewer | V | V | — | V | V | A (co-signs over $10,000) | — | V | V | V | — | — | V | — | — |
| Read-Only Auditor | V | V | V | V | V | — | V | V | — | — | — | — | — | V | — |
| Vendor User | — | — | — | — | — | — | — | — | O (addressed to their vendor) | — | — | — | — | — | — |

Four notes qualify the matrix. First, Tenant Owner differs from Tenant Admin only in billing, tenant deletion and the ability to grant the Tenant Owner role. Second, the default purchase approval thresholds are under $2,500 auto-approved, $2,500 to $10,000 by a Purchasing Approver, and over $10,000 by a Fleet Manager plus Finance Viewer sign-off; tenants can change the thresholds within limits set in section 10.2.2. Third, a Read-Only Auditor always carries an expiry date (FR-IAM-012). Fourth, the Vendor User role is the only role that crosses the tenant boundary, and it sees only service requests, quotes and invoices addressed to its own vendor (FR-IAM-015, FR-MKT-022).

#### FR-IAM-001 — Email and password sign-in

**Statement:** The system shall let users sign in with an email address (or username for driver accounts) and a password, shall require passwords of at least 12 characters checked against a breached-password list, shall throttle repeated failures, and shall support password reset by emailed link.

**Priority:** Must
**Phase:** P0
**Personas:** P-01, P-02, P-05
**Rationale:** Password sign-in is the fallback for every tenant without SSO and the only path in Phase 0. The policy follows NFR-SEC-006.

**Acceptance criteria:**
- AC-IAM-001-1: Given a user sets a password of 11 characters or one found in the breached list, when the form is submitted, then it is rejected with the reason.
- AC-IAM-001-2: Given five consecutive failed attempts for one account, when a sixth is made, then the account is locked for 15 minutes and the user is notified by email.
- AC-IAM-001-3: Given a valid reset link, when it is used after 60 minutes or a second time, then it is refused.

**Dependencies:** FR-IAM-002, FR-IAM-013, NFR-SEC-006
**Notes:** Auth0 hosts the credential store; Tidewater never stores raw passwords.

#### FR-IAM-002 — Multi-factor authentication

**Statement:** The system shall require multi-factor authentication for users holding the Tenant Owner, Tenant Admin or Finance Viewer roles, shall offer it optionally to all others, shall support authenticator apps and WebAuthn security keys, and shall defer to the identity provider's MFA when SSO is used.

**Priority:** Must
**Phase:** P0
**Personas:** P-08
**Rationale:** The privileged roles can change billing, users and data exports; NFR-SEC-003 requires MFA for them.

**Acceptance criteria:**
- AC-IAM-002-1: Given a user is assigned the Tenant Admin role without MFA enrolled, when they next sign in, then they must enroll before reaching the application.
- AC-IAM-002-2: Given a tenant uses SSO, when a user signs in through the IdP, then Tidewater does not prompt for a second factor and records the authentication context claim from the IdP.
- AC-IAM-002-3: Given a user loses their device, when a Tenant Admin resets their factor, then the reset is audit logged and the user must re-enroll.

**Dependencies:** FR-IAM-001, FR-IAM-003, FR-IAM-006
**Notes:** SMS is not offered as a second factor.

#### FR-IAM-003 — SAML 2.0 single sign-on

**Statement:** The system shall let a Tenant Admin on Professional or Enterprise configure a SAML 2.0 enterprise connection to the customer's identity provider, with metadata upload, attribute mapping and domain-based home realm discovery, and shall allow password sign-in to be disabled for the tenant once SSO is verified.

**Priority:** Must
**Phase:** P1
**Personas:** P-08
**Rationale:** The City of Harlow Bay and Pinecrest Electric Cooperative require SSO for all employees. SSO removes a password for drivers and technicians, which P-05 names as a frustration.

**Acceptance criteria:**
- AC-IAM-003-1: Given valid IdP metadata, when the administrator runs the connection test, then a test sign-in succeeds and the mapped attributes are displayed.
- AC-IAM-003-2: Given SSO is enforced, when a non-owner user attempts password sign-in, then it is refused and the user is directed to SSO.
- AC-IAM-003-3: Given SSO is enforced, when the IdP is unavailable, then Tenant Owners retain a break-glass password sign-in with MFA.

**Dependencies:** FR-IAM-002, FR-IAM-018, FR-TEN-011, IR-019
**Notes:** Essentials tenants do not include SSO.

#### FR-IAM-004 — OIDC single sign-on

**Statement:** The system shall let a Tenant Admin on Professional or Enterprise configure an OpenID Connect enterprise connection using authorization code flow with PKCE, with claim mapping for email, name and group membership, and shall behave identically to SAML single sign-on in every other respect.

**Priority:** Must
**Phase:** P1
**Personas:** P-08
**Rationale:** Many customers run identity providers that prefer OIDC; offering both avoids a sales blocker.

**Acceptance criteria:**
- AC-IAM-004-1: Given a valid issuer URL and client credentials, when the test runs, then the discovery document is read and a test sign-in succeeds.
- AC-IAM-004-2: Given group claims are mapped to roles, when a user signs in, then their role assignments are reconciled with the mapping.

**Dependencies:** FR-IAM-003, FR-IAM-018, IR-019
**Notes:** The mobile app uses the system browser for SSO sign-in (FR-MOB-001).

#### FR-IAM-005 — SCIM 2.0 user provisioning

**Statement:** The system shall serve a SCIM 2.0 endpoint for Enterprise tenants that creates, updates and deactivates users and maps IdP groups to roles, and shall deactivate a user and revoke all sessions within 60 seconds of a SCIM deactivation.

**Priority:** Must
**Phase:** P2
**Personas:** P-08
**Rationale:** Sanjay Iyer's stated requirement is automatic deprovisioning. Without SCIM, a departing employee remains active until someone notices.

**Acceptance criteria:**
- AC-IAM-005-1: Given a user is deprovisioned in the IdP, when the SCIM request arrives, then the account is deactivated and sessions and API tokens are revoked within 60 seconds.
- AC-IAM-005-2: Given a SCIM group is mapped to the Technician role scoped to location "North Garage", when a user is added to the group, then the role assignment is created with that scope.
- AC-IAM-005-3: Given a SCIM request with an invalid bearer token, when received, then it is rejected and logged.

**Dependencies:** FR-IAM-010, FR-IAM-008, FR-TEN-011, IR-020
**Notes:** The SCIM token is a tenant-bound credential with the same rotation rules as API keys.

#### FR-IAM-006 — Built-in roles

**Statement:** The system shall provide the twelve built-in roles (Tenant Owner, Tenant Admin, Fleet Manager, Shop Supervisor, Technician, Parts Clerk, Purchasing Approver, Compliance Officer, Driver, Finance Viewer, Read-Only Auditor and Vendor User) with the default permissions in section 13.2.2, shall prevent them from being edited, and shall require every tenant to retain at least one Tenant Owner.

**Priority:** Must
**Phase:** P0
**Personas:** P-01, P-08
**Rationale:** Phase 0 tenants need working roles from day one; custom roles come later (FR-IAM-007).

**Acceptance criteria:**
- AC-IAM-006-1: Given a tenant is provisioned, when roles are listed, then all twelve exist with `is_builtin` true and no tenant-specific edits.
- AC-IAM-006-2: Given a tenant has one Tenant Owner, when someone attempts to remove or demote that user, then the system refuses until another owner exists.

**Dependencies:** FR-IAM-016, FR-TEN-002
**Notes:** The Vendor User role is assignable only through marketplace flows.

#### FR-IAM-007 — Custom roles

**Statement:** The system shall let a Tenant Admin compose custom roles from the platform's permissions, up to 10 per tenant on Professional and without limit on Enterprise, and shall show for each role the users assigned and the effective permissions.

**Priority:** Must
**Phase:** P2
**Personas:** P-08
**Rationale:** Larger fleets have job titles that do not fit the twelve built-ins, for example a yard coordinator who may reassign work orders but not edit costs.

**Acceptance criteria:**
- AC-IAM-007-1: Given a Professional tenant with 10 custom roles, when an administrator creates an 11th, then the action is refused with the entitlement message.
- AC-IAM-007-2: Given a custom role is edited, when saved, then affected users' permissions change within 60 seconds and the change is audit logged.

**Dependencies:** FR-TEN-011, FR-IAM-006, FR-IAM-016
**Notes:** A custom role cannot grant a permission its creator does not hold.

#### FR-IAM-008 — Scope roles to locations and asset groups

**Statement:** The system shall let administrators scope a role assignment to the whole tenant, to one or more locations, or to one or more asset groups, and shall apply the scope to every list, search, report and API response the user can reach.

**Priority:** Must
**Phase:** P1
**Personas:** P-01, P-08
**Rationale:** A Shop Supervisor at one of Cardinal Freight's four shops should not close work orders at another. Scope also keeps technicians from seeing costs of other regions.

**Acceptance criteria:**
- AC-IAM-008-1: Given a Shop Supervisor scoped to location A, when they list work orders, then only location A work orders appear.
- AC-IAM-008-2: Given a user holds two assignments with different scopes, when permissions are evaluated, then the union applies.

**Dependencies:** FR-TEN-004, FR-AST-005, FR-IAM-016
**Notes:** Scope is evaluated by authz-service, not by each service separately.

#### FR-IAM-009 — Invite users

**Statement:** The system shall let a Tenant Admin invite users by email, assigning initial roles and scopes, shall send an invitation link valid for 7 days, and shall allow bulk invitation from a CSV file of up to 500 rows.

**Priority:** Must
**Phase:** P0
**Personas:** P-08, P-01
**Rationale:** Onboarding a 38-technician shop must not require 38 manual forms.

**Acceptance criteria:**
- AC-IAM-009-1: Given a valid CSV of 200 rows, when uploaded, then 200 invitations are issued and any rejected rows are listed with reasons.
- AC-IAM-009-2: Given an invitation not accepted within 7 days, when it expires, then it can be re-sent without creating a duplicate user.

**Dependencies:** FR-IAM-006, FR-NTF-002, FR-TEN-011
**Notes:** Pending invitations do not count towards office seats until accepted.

#### FR-IAM-010 — Deactivate users and revoke sessions

**Statement:** The system shall let a Tenant Admin deactivate a user, shall immediately revoke the user's web sessions, mobile refresh tokens and API tokens, shall preserve the user's historical records and attribution, and shall allow reactivation.

**Priority:** Must
**Phase:** P0
**Personas:** P-08
**Rationale:** Departing staff must lose access at once, while their work order and DVIR history must remain intact for regulatory purposes.

**Acceptance criteria:**
- AC-IAM-010-1: Given a signed-in user is deactivated, when they make their next request, then it is rejected within 60 seconds.
- AC-IAM-010-2: Given a deactivated technician, when work orders they closed are viewed, then their name still appears.
- AC-IAM-010-3: Given an offline mobile device, when it reconnects after deactivation, then the next sync is refused and local data is wiped.

**Dependencies:** FR-IAM-013, FR-MOB-008, FR-IAM-005
**Notes:** Deactivated users free their office seat at the next billing true-up.

#### FR-IAM-011 — Driver accounts without email

**Statement:** The system shall let administrators create driver accounts identified by a tenant-unique username with a PIN or password and an optional phone number, shall allow bulk creation by CSV, and shall allow drivers to sign in through the mobile app without an email address.

**Priority:** Must
**Phase:** P0
**Personas:** P-05
**Rationale:** Many drivers have no company email; Luis Ortega's complaint is "another app that needs another password". Drivers are unlimited on every plan and must be cheap to onboard.

**Acceptance criteria:**
- AC-IAM-011-1: Given an administrator uploads 150 drivers with usernames and phone numbers, when processing completes, then 150 accounts exist and temporary credentials can be printed.
- AC-IAM-011-2: Given a driver account, when the driver signs in, then they can reach only DVIR and their assigned vehicles' defect status.

**Dependencies:** FR-MOB-016, FR-IAM-001, FR-IAM-006
**Notes:** Driver accounts count towards the 2,500 user limit but not towards office seats.

#### FR-IAM-012 — Time-boxed auditor access

**Statement:** The system shall let Compliance Officers and Tenant Admins grant a Read-Only Auditor assignment with a mandatory expiry date, shall restrict it to compliance records and the audit log, and shall remove access automatically at expiry.

**Priority:** Should
**Phase:** P1
**Personas:** P-04
**Rationale:** DOT reviewers and external auditors need access for days, not months. Anita Sorensen should not have to create a permanent account.

**Acceptance criteria:**
- AC-IAM-012-1: Given an auditor assignment expiring on a given date, when that date passes, then the auditor cannot sign in or call the API.
- AC-IAM-012-2: Given an auditor session, when records are viewed, then each access is recorded in the audit log.

**Dependencies:** FR-CMP-026, FR-TEN-015, FR-IAM-006
**Notes:** The maximum duration is 90 days, extendable by renewal.

#### FR-IAM-013 — Session policies

**Statement:** The system shall enforce web sessions with an absolute lifetime of 12 hours and an idle timeout of 30 minutes for admin roles and 4 hours for all other roles, shall issue mobile refresh tokens valid for 30 days that rotate on use, and shall honor offline authorization for the 72-hour offline window.

**Priority:** Must
**Phase:** P0
**Personas:** P-08, P-02
**Rationale:** Short sessions protect privileged accounts; longer idle limits keep shop staff signed in on shared terminals. The values are NFR-SEC-004 and NFR-MOB-001.

**Acceptance criteria:**
- AC-IAM-013-1: Given a Tenant Admin idle for 30 minutes, when they act, then they are required to sign in again.
- AC-IAM-013-2: Given a refresh token is used, when a new token pair is issued, then the previous token is invalid and reuse triggers revocation of the whole family.

**Dependencies:** FR-IAM-001, FR-MOB-007, NFR-SEC-004
**Notes:** Tenants may shorten but not lengthen these values.

#### FR-IAM-014 — API key permissions

**Statement:** The system shall let administrators create API keys bound to the tenant with named scopes, an expiry of at most 365 days and per-key rate limits within the plan, shall show the secret exactly once, and shall allow revocation and rotation.

**Priority:** Must
**Phase:** P2
**Personas:** P-08
**Rationale:** Integration partners and customers' own scripts need credentials that can be narrowed and rotated (NFR-SEC-005, FR-INT-016).

**Acceptance criteria:**
- AC-IAM-014-1: Given a key is created with the scope `workorders:read`, when it calls a write endpoint, then the call returns 403.
- AC-IAM-014-2: Given a key is within 30 days of expiry, when evaluated daily, then the owner is notified.

**Dependencies:** FR-INT-016, FR-IAM-016, FR-TEN-011
**Notes:** Rate limits are 120, 600 and 1,200 requests per minute for Essentials, Professional and Enterprise.

#### FR-IAM-015 — Vendor user accounts

**Statement:** The system shall let a verified marketplace vendor invite its staff as Vendor Users, shall confine them to service requests, quotes and invoices addressed to their vendor, and shall let them sign in at `vendors.tidewater.app`.

**Priority:** Must
**Phase:** P2
**Personas:** P-07
**Rationale:** Derek Fontaine's shop has several people who prepare quotes. Vendor users must never see fleet data beyond what a request discloses (FR-MKT-022).

**Acceptance criteria:**
- AC-IAM-015-1: Given a Vendor User, when they query any fleet asset or work order not tied to their vendor, then the response is empty.
- AC-IAM-015-2: Given a vendor profile is suspended, when its users sign in, then access is refused.

**Dependencies:** FR-MKT-013, FR-MKT-022, FR-IAM-006
**Notes:** Vendor users are billed to no one.

#### FR-IAM-016 — Consistent permission checks across web, mobile and API

**Statement:** The system shall evaluate every permission decision through authz-service using the same model for the web app, the mobile app and the public API, shall deny by default, and shall return identical decisions for identical requests whatever the channel.

**Priority:** Must
**Phase:** P0
**Personas:** P-08
**Rationale:** Three channels with three permission implementations is the classic source of privilege leaks. A single check supports G-06 and NFR-TEN-001.

**Acceptance criteria:**
- AC-IAM-016-1: Given a user without the permission to close work orders, when they attempt it through the web, mobile and API, then all three are denied with the same reason code.
- AC-IAM-016-2: Given authz-service is unreachable, when a request needs a decision, then cached positive decisions older than 5 minutes are not honored and the request fails closed.

**Dependencies:** FR-IAM-006, FR-IAM-008, NFR-TEN-001
**Notes:** Read replicas in each cell serve checks locally.

#### FR-IAM-017 — Access review report

**Statement:** The system shall produce an access review report listing every user, role, scope, last sign-in and MFA status, shall allow filtering to dormant or privileged users, and shall let administrators certify the review with a timestamp.

**Priority:** Should
**Phase:** P2
**Personas:** P-08, P-04
**Rationale:** Customers subject to their own audits need evidence of periodic access reviews.

**Acceptance criteria:**
- AC-IAM-017-1: Given 90 days without sign-in, when the report runs, then the user is flagged dormant.
- AC-IAM-017-2: Given an administrator certifies the review, when saved, then the certification is audit logged with the reviewer's name.

**Dependencies:** FR-TEN-015, FR-ANL-014
**Notes:** Exportable as CSV.

#### FR-IAM-018 — Just-in-time provisioning from SSO

**Statement:** The system shall, for tenants with SSO and without SCIM, create a user at first SSO sign-in from the IdP assertion, assign a configurable default role and scope, and reconcile name and group attributes on later sign-ins.

**Priority:** Should
**Phase:** P1
**Personas:** P-08
**Rationale:** Professional tenants have SSO but not SCIM; just-in-time creation avoids manual invitations.

**Acceptance criteria:**
- AC-IAM-018-1: Given a new user signs in through SSO from a verified domain, when the assertion is valid, then a user with the default role is created.
- AC-IAM-018-2: Given the tenant has reached its office seat limit, when a new office user signs in, then provisioning is refused and the administrators are notified.

**Dependencies:** FR-IAM-003, FR-IAM-004, FR-BIL-007
**Notes:** Deprovisioning still requires manual action without SCIM.

### 13.3 Billing and Subscription (FR-BIL)

#### 13.3.1 Overview

Billing-service owns plans, subscriptions, usage metering, invoicing, dunning and entitlement checks, and synchronizes with Stripe Billing as the system of record for payment. Tidewater holds no card data, so the platform has no PCI scope; card details go directly to Stripe. List prices are per billable vehicle per month on annual contracts, and month-to-month contracts cost 15% more. Annual invoices are issued in advance with a monthly true-up for growth in billable vehicles. Essentials and Professional tenants pay by card or ACH; Enterprise tenants are invoiced with NET 30 terms. Canadian dollar pricing arrives with Phase 3 (FR-BIL-014).

The billing model has five moving parts. The plan defines price, minimums, included seats and entitlements. The billable vehicle count, a high-water mark, defines quantity (see 13.3.2). Non-powered assets bill at 40% of the plan's vehicle rate. Add-ons (the Essentials telematics add-on, extra office seats and, in Phase 3, dedicated cells) are separate subscription items. Discounts apply by volume: 10% above 1,000 vehicles, 20% above 2,500 and up to 30% for XL tenants by negotiation. The blended realized price across the customer base is expected to be about $16.70 per powered vehicle per month after discounts (section 1.5, Commercial Summary), which together with the 600-tenant target supports the $56M ARR goal G-02. Hosting cost per powered vehicle (G-07) is tracked against the same usage data.

The Platform squad owns this area and Carl Ostrowski (CFO) approves it. The personas are P-06 Margaret Chen-Holloway (the economic buyer who reads invoices) and P-08 Sanjay Iyer (who configures payment methods and sees entitlements). Journey UJ-15 (Lakeshore starts a trial and converts) exercises FR-BIL-001, FR-BIL-008 and FR-BIL-009.

#### 13.3.2 Billable Vehicle Definition

A **billable vehicle** is the highest count of active powered assets on any day of the billing period (the high-water mark). The following rules apply:

- Only assets with kind `powered` and status `active`, `in_shop` or `out_of_service` count. Assets in `inactive` or `disposed` status do not count from the day of the status change.
- Non-powered assets (trailers, attachments, generators) and equipment without propulsion are counted separately as the non-powered high-water mark and billed at 40% of the plan vehicle rate.
- An asset added and disposed within the same day counts once for that day. Assets in sandbox tenants and in trial tenants within the 100-vehicle limit are not billable.
- The count is sampled at least hourly and the maximum for each calendar day is kept in the `UsageRecord`. The period high-water mark is the maximum daily value.
- The contracted commit is the minimum quantity billed. If the high-water mark is below the commit, the commit is billed; if above, the true-up bills the difference at the next monthly cycle.
- Minimums apply per plan: 50 vehicles for Essentials and Professional, 500 for Enterprise.

| Example | Powered high-water mark | Non-powered high-water mark | Billed vehicles (equivalents) |
| --- | --- | --- | --- |
| Small shop, Essentials | 80 | 10 | 80 + (10 x 0.40) = 84 |
| Cardinal Freight Lines, month of peak | 640 | 1,100 | 640 + (1,100 x 0.40) = 1,080 |
| Below minimum | 38 | 0 | 50 (minimum) |

#### FR-BIL-001 — Offer three subscription plans

**Statement:** The system shall offer three subscription plans, Essentials, Professional and Enterprise, priced per billable vehicle per month on annual contracts as set out in the following plan comparison table, shall enforce each plan's minimum and entitlements, and shall present them in sales tooling, self-serve checkout and quotes.

| | Essentials | Professional | Enterprise |
| --- | --- | --- | --- |
| Price (USD per billable vehicle per month, annual contract) | $14 | $29 | $41 |
| Minimum | 50 vehicles | 50 vehicles | 500 vehicles |
| Office seats included | 5 | 25 | unlimited |
| Locations | 1 | 10 | 60 |
| Availability SLA | 99.5% | 99.9% | 99.95% |
| Support | business hours, P1 response 4 business hours | 12x5, P1 response 1 hour | 24x7, P1 response 30 minutes, named CSM |

**Priority:** Must
**Phase:** P1
**Personas:** P-06, P-08
**Rationale:** The three-plan structure lets Tidewater serve fleets from 50 to 5,000 vehicles with entitlements that scale with need. Plan mix is planned at Essentials 35%, Professional 45% and Enterprise 20% of tenants in 2028.

**Acceptance criteria:**
- AC-BIL-001-1: Given a prospective customer requests a quote for 40 vehicles on Essentials, when the quote is generated, then it bills the 50-vehicle minimum.
- AC-BIL-001-2: Given a tenant selects Professional for 120 vehicles on an annual contract, when the quote is generated, then the monthly subscription line shows $3,480.00.
- AC-BIL-001-3: Given a plan is created or changed in the catalog, when it is published, then entitlements propagate under FR-TEN-011.

**Dependencies:** FR-TEN-011, FR-BIL-002, FR-BIL-013, IR-017
**Notes:** Plans are defined as Stripe products and mirrored in billing-service; list prices are changed only with Finance approval.

#### FR-BIL-002 — Meter billable vehicles

**Statement:** The system shall compute the billable vehicle count as the daily high-water mark of active powered assets per tenant, shall keep the history in usage records, and shall make the current and historical values visible to administrators and to Finance.

**Priority:** Must
**Phase:** P1
**Personas:** P-06, P-08
**Rationale:** Quantity is the basis of every invoice and of SM-03 reporting.

**Acceptance criteria:**
- AC-BIL-002-1: Given 300 active powered assets on a day and 310 later that day, when the day closes, then the daily high-water mark is 310.
- AC-BIL-002-2: Given a disposal recorded on the 10th, when the count is recomputed, then the asset is excluded from the 10th onward and the earlier days are unchanged.

**Dependencies:** FR-AST-006, FR-AST-015, FR-TEN-016
**Notes:** Usage events are idempotent and replayable from the asset event stream.

#### FR-BIL-003 — Bill non-powered assets at 40%

**Statement:** The system shall bill non-powered assets, using the non-powered high-water mark, at 40% of the plan's vehicle rate, and shall show them as a separate invoice line.

**Priority:** Must
**Phase:** P1
**Personas:** P-01, P-06
**Rationale:** Trucking tenants average 1.7 non-powered assets per powered vehicle, so this rule materially affects their price; it must be transparent.

**Acceptance criteria:**
- AC-BIL-003-1: Given 100 non-powered assets on Essentials, when the invoice is produced, then that line is 100 x $14 x 0.40 = $560.00 per month.
- AC-BIL-003-2: Given the volume discount applies to the tenant, when the line is computed, then the same discount percentage applies to the non-powered line.

**Dependencies:** FR-BIL-002, FR-AST-013, FR-BIL-013
**Notes:** Powered equipment such as a generator with an engine is classified by its asset class.

#### FR-BIL-004 — Annual and monthly billing

**Statement:** The system shall support annual contracts invoiced in advance with a monthly true-up for growth, and month-to-month contracts priced 15% higher than the annual list price and invoiced monthly in advance.

**Priority:** Must
**Phase:** P1
**Personas:** P-06
**Rationale:** Annual commitments give predictability; month-to-month supports small and trial-converting customers.

**Acceptance criteria:**
- AC-BIL-004-1: Given an annual contract with a growth of 20 vehicles in a month, when the monthly true-up runs, then the extra vehicles are billed pro rata for the remaining term.
- AC-BIL-004-2: Given a month-to-month Essentials contract, when the invoice is produced, then the per-vehicle rate is $16.10, which is 15% above $14.

**Dependencies:** FR-BIL-002, FR-BIL-009
**Notes:** Contract end dates trigger renewal notifications (FR-NTF-001).

#### FR-BIL-005 — Plan upgrades and downgrades

**Statement:** The system shall let a Tenant Owner upgrade a plan at any time with immediate entitlement change and proration of the difference, and downgrade at the next renewal or month boundary, after verifying that the tenant fits the lower plan's limits.

**Priority:** Must
**Phase:** P1
**Personas:** P-06, P-08
**Rationale:** Customers outgrow plans or want SSO and SCIM later; blocked upgrades lose revenue.

**Acceptance criteria:**
- AC-BIL-005-1: Given a downgrade from Enterprise to Professional with 14 locations, when requested, then the system blocks it and states that Professional allows 10 locations.
- AC-BIL-005-2: Given an upgrade mid-term, when confirmed, then the entitlements apply within 60 seconds and a prorated invoice is generated.

**Dependencies:** FR-TEN-011, FR-IAM-007, FR-BIL-009
**Notes:** Publishes `tw.tenant.plan-changed.v1`.

#### FR-BIL-006 — Telematics add-on for Essentials

**Statement:** The system shall offer Essentials tenants a telematics add-on at $6 per connected vehicle per month, limited to one vendor connection, and shall bill it from the telematics-connected vehicle count.

**Priority:** Must
**Phase:** P1
**Personas:** P-01
**Rationale:** Professional and Enterprise include telematics (up to 3 and unlimited connections respectively). Essentials customers who want fault-driven work orders need a way to buy it.

**Acceptance criteria:**
- AC-BIL-006-1: Given an Essentials tenant with 80 connected vehicles, when the invoice is produced, then the add-on line is $480.00 per month.
- AC-BIL-006-2: Given the tenant tries a second vendor connection, when saved, then the system refuses and offers an upgrade.

**Dependencies:** FR-TEL-024, FR-TEL-001, FR-TEN-011
**Notes:** Connected vehicles are counted by daily high-water mark of vehicles with an active device binding.

#### FR-BIL-007 — Extra office seats

**Statement:** The system shall bill office seats beyond the plan's included allowance (5 on Essentials, 25 on Professional) at $29 per seat per month, shall treat technicians and drivers as unlimited, and shall offer no seat purchase on Enterprise because seats there are unlimited.

**Priority:** Must
**Phase:** P1
**Personas:** P-08
**Rationale:** Office users (managers, clerks, compliance staff) are the cost driver of the interface; field users must never be rationed.

**Acceptance criteria:**
- AC-BIL-007-1: Given an Essentials tenant with 8 office users, when the invoice is produced, then 3 extra seats are billed at $29 each.
- AC-BIL-007-2: Given a Technician or Driver role, when a user is added, then the seat count does not change.

**Dependencies:** FR-IAM-006, FR-IAM-009
**Notes:** A seat is any user holding a role other than Technician, Driver or Vendor User.

#### FR-BIL-008 — Trials and conversion

**Statement:** The system shall support a 30-day free trial of Essentials or Professional for up to 100 vehicles without a payment card, shall send reminders at 14, 7 and 1 day before the end, and shall convert the trial to a paid subscription when a Tenant Owner selects a plan and payment method.

**Priority:** Must
**Phase:** P1
**Personas:** P-01
**Rationale:** Trial conversion is the engine of self-serve growth (G-02) and is exercised in UJ-15.

**Acceptance criteria:**
- AC-BIL-008-1: Given a trial ends without conversion, when the 30 days elapse, then the tenant is moved to read-only access and data is deleted 30 days later unless converted.
- AC-BIL-008-2: Given conversion, when the owner completes checkout, then data, users and configuration remain intact and the status becomes `active`.

**Dependencies:** FR-TEN-001, FR-TEN-007, FR-BIL-009, FR-NTF-001
**Notes:** One trial per organization domain.

#### FR-BIL-009 — Invoices and payment methods

**Statement:** The system shall generate invoices through Stripe Billing, shall accept card and ACH for Essentials and Professional, shall let Tenant Owners manage payment methods in the product, and shall email invoices and receipts to the billing contacts.

**Priority:** Must
**Phase:** P1
**Personas:** P-06, P-08
**Rationale:** Customers expect to see and pay invoices without contacting support. Card details are entered in Stripe-hosted elements to keep Tidewater out of PCI scope.

**Acceptance criteria:**
- AC-BIL-009-1: Given a new payment method, when saved, then it is verified with Stripe and shown by last four digits only.
- AC-BIL-009-2: Given an invoice is finalized, when issued, then billing contacts receive an email with a link to the PDF.

**Dependencies:** FR-BIL-015, FR-NTF-002, IR-017
**Notes:** Tax is calculated by Stripe Tax for US states where Tidewater is registered.

#### FR-BIL-010 — Dunning and read-only mode

**Statement:** The system shall retry failed payments on a schedule, notify billing contacts at each failure, apply a 14-day grace period after the first failure, move the tenant to read-only mode when the grace period ends, and suspend the tenant after 45 days of non-payment.

**Priority:** Must
**Phase:** P1
**Personas:** P-06, P-08
**Rationale:** Predictable consequences protect revenue without surprising customers; read-only mode keeps fleets able to view records and satisfy DVIR retrieval obligations while unpaid.

**Acceptance criteria:**
- AC-BIL-010-1: Given a payment fails on day 0, when day 14 passes without payment, then the tenant status becomes `read_only`.
- AC-BIL-010-2: Given a tenant in `read_only` pays the overdue invoice, when Stripe confirms, then the status returns to `active` within 5 minutes.
- AC-BIL-010-3: Given 45 days pass without payment, when evaluated, then the tenant becomes `suspended` and Tenant Owners are notified.

**Dependencies:** FR-TEN-007, FR-NTF-001, FR-BIL-009
**Notes:** Customers with a signed Enterprise contract follow the contract's terms instead.

#### FR-BIL-011 — Enterprise invoicing on NET 30

**Statement:** The system shall invoice Enterprise tenants with NET 30 terms by PDF and email, shall support purchase order numbers on invoices, and shall record payments received by bank transfer against invoices.

**Priority:** Must
**Phase:** P2
**Personas:** P-06
**Rationale:** Municipal and utility buyers cannot pay by card; they run on purchase orders and payment cycles.

**Acceptance criteria:**
- AC-BIL-011-1: Given an Enterprise contract with a customer PO number, when an invoice is generated, then the PO number appears on the document.
- AC-BIL-011-2: Given an invoice is unpaid 30 days after issue, when the due date passes, then dunning begins under FR-BIL-010.

**Dependencies:** FR-BIL-009, FR-BIL-010
**Notes:** Payment recording is performed by Finance staff in Stripe.

#### FR-BIL-012 — SMS and storage overage

**Statement:** The system shall include 1,000, 5,000 and 25,000 SMS messages per month on Essentials, Professional and Enterprise respectively, shall bill overage at $0.02 per message, and shall bill attachment storage above the plan allowance (25 GB, 250 GB, 2 TB).

**Priority:** Should
**Phase:** P2
**Personas:** P-08
**Rationale:** SMS carries a direct cost per message and storage a continuing cost; both should be priced rather than absorbed.

**Acceptance criteria:**
- AC-BIL-012-1: Given an Essentials tenant sends 1,600 SMS, when the month closes, then 600 messages are billed at $0.02, a total of $12.00.
- AC-BIL-012-2: Given SMS use reaches 80% of the allowance, when evaluated, then the administrators are notified.

**Dependencies:** FR-NTF-004, FR-TEN-016
**Notes:** Overage can be disabled so that SMS stops at the allowance.

#### FR-BIL-013 — Volume discounts

**Statement:** The system shall apply volume discounts of 10% above 1,000 billable vehicles and 20% above 2,500, shall allow Finance to record negotiated discounts of up to 30% for XL tenants, and shall show the discount as a separate invoice line.

**Priority:** Must
**Phase:** P1
**Personas:** P-06
**Rationale:** Large fleets negotiate; discounts must be applied consistently and visibly. They explain the difference between list and blended realized price.

**Acceptance criteria:**
- AC-BIL-013-1: Given 1,200 billable vehicles, when an invoice is produced, then the 10% discount applies.
- AC-BIL-013-2: Given a negotiated discount above 30%, when entered, then the system requires CFO approval.

**Dependencies:** FR-BIL-002, FR-BIL-003
**Notes:** Discount tiers apply to the entire quantity, not only the portion above the threshold.

#### FR-BIL-014 — Canadian dollar billing

**Statement:** The system shall bill Canadian tenants in Canadian dollars at C$19, C$37 and C$55 per billable vehicle per month for Essentials, Professional and Enterprise, shall apply Canadian sales tax, and shall store money as integer minor units with ISO 4217 currency codes.

**Priority:** Must
**Phase:** P3
**Personas:** P-06
**Rationale:** Phase 3 opens the Canadian market; local-currency prices avoid exchange-rate exposure for customers.

**Acceptance criteria:**
- AC-BIL-014-1: Given a Canadian tenant on Essentials, when invoiced, then the rate is C$19 and the invoice shows GST or HST as applicable.
- AC-BIL-014-2: Given a tenant's currency, when it is set at provisioning, then it cannot be changed after the first invoice without Finance action.

**Dependencies:** FR-TEN-014, FR-TEN-005, DR-004
**Notes:** Marketplace fees remain in the currency of the invoice.

#### FR-BIL-015 — Billing history and invoice download

**Statement:** The system shall show Tenant Owners and Finance Viewers the complete billing history, including invoices, credits and payments, with PDF download and the usage detail behind each line.

**Priority:** Must
**Phase:** P1
**Personas:** P-06
**Rationale:** Margaret Chen-Holloway's need for a number she can defend applies equally to the invoice.

**Acceptance criteria:**
- AC-BIL-015-1: Given an invoice, when opened, then each line links to the usage record that produced it.
- AC-BIL-015-2: Given a Finance Viewer, when they open billing history, then they can view and download but not change payment methods.

**Dependencies:** FR-BIL-002, FR-BIL-009
**Notes:** Invoices are kept for 7 years.

#### FR-BIL-016 — SLA service credits

**Statement:** The system shall measure monthly availability against each tenant's plan SLA and issue service credits of 10% of the monthly fee when below the SLA, 25% when below the SLA minus 0.5 points, and 50% when below 99.0%, and shall count scheduled maintenance as downtime.

**Priority:** Must
**Phase:** P2
**Personas:** P-06
**Rationale:** The credit schedule is part of the commercial commitment for Enterprise (99.95%), Professional (99.9%) and Essentials (99.5%). Deployments are expected to be zero-downtime, so maintenance is not excluded.

**Acceptance criteria:**
- AC-BIL-016-1: Given an Enterprise tenant with monthly availability of 99.90%, when the month is closed, then a 10% credit is issued.
- AC-BIL-016-2: Given a Professional tenant at 99.2%, when the month closes, then a 25% credit is issued because 99.2% is below 99.4%.

**Dependencies:** NFR-AVL-002, NFR-AVL-003, FR-BIL-009
**Notes:** Credits are applied to the next invoice and require a customer claim within 30 days.

### 13.4 Notifications (FR-NTF)

#### 13.4.1 Overview

Notification-service turns domain events into messages on five channels: email (Amazon SES), SMS (Twilio), mobile push (FCM and APNs), the in-app notification center and outbound webhooks. Services publish events to Kafka; notification-service consumes them, resolves recipients from role-based default subscriptions and personal preferences, renders localized templates, applies quiet hours and digests, and delivers. Dispatch targets are p95 within 30 seconds for push, SMS and in-app and within 2 minutes for email (NFR-PERF-011). Quiet hours default to 21:00 to 06:00 tenant local time, with P1 critical events exempt. Included SMS volumes and overage are defined in FR-BIL-012. The notification delivery log is kept for 13 months (NFR-RET-007).

Notifications are the last step of two of the platform's main loops. PM due and overdue messages support G-03, and critical fault messages support G-05 and SM-05. Both are therefore designed to be reliable before they are pretty. The interfaces to providers are specified in IR-021 (SES), IR-022 (Twilio) and IR-023 (FCM and APNs).

#### 13.4.2 Notification Event Catalog

The catalog below lists the launch events. Default channels are the channels used when a subscription exists and the user has not changed them. "Critical" events bypass quiet hours. FR-NTF-001 defines how the catalog is governed.

| Event key | Trigger | Default recipients | Default channels | Phase |
| --- | --- | --- | --- | --- |
| pm.due_soon | PM within due-soon threshold | Shop Supervisor, Fleet Manager | in-app, email | P0 |
| pm.overdue | PM past due plus tolerance | Fleet Manager, Shop Supervisor | in-app, email, push | P0 |
| wo.assigned | Technician assigned to a work order line | Technician | push, in-app | P1 |
| wo.on_hold | Work order placed on hold | Shop Supervisor | in-app | P0 |
| wo.completed | Work order completed, awaiting review | Shop Supervisor | in-app | P0 |
| wo.reopened | Closed work order reopened | Fleet Manager | in-app, email | P1 |
| fault.critical | Critical fault event opened (critical) | Fleet Manager, Shop Supervisor | push, SMS, email, in-app | P0 |
| fault.recurring | Same fault recurs | Fleet Manager | in-app, email | P1 |
| dvir.defect_reported | DVIR defect submitted | Shop Supervisor, Compliance Officer | push, in-app | P0 |
| dvir.missing | Expected DVIR not submitted | Compliance Officer | in-app, email | P1 |
| defect.certified | Defect certified repaired | Driver, Compliance Officer | in-app | P0 |
| oos.set | Asset set out of service (critical) | Fleet Manager, Shop Supervisor, Compliance Officer | push, SMS, in-app | P0 |
| inspection.expiring_30 | Annual inspection expires in 30 days | Compliance Officer | email, in-app | P1 |
| document.expiring | Compliance document expiring | Compliance Officer | email | P1 |
| inventory.below_reorder | Stock below reorder point | Parts Clerk | in-app, email | P1 |
| inventory.count_variance | Cycle count variance awaiting approval | Fleet Manager | in-app | P1 |
| po.awaiting_approval | PO needs approval | Purchasing Approver | push, email, in-app | P1 |
| po.approved | PO approved | Requester | in-app | P1 |
| po.received | PO received in full | Requester | in-app | P1 |
| invoice.match_exception | Three-way match failed | Finance Viewer, Purchasing Approver | email, in-app | P2 |
| quote.received | Vendor quote received | Requester | email, in-app | P2 |
| quote.accepted | Quote accepted (to vendor) | Vendor User | email | P2 |
| vendor.insurance_expiring | Vendor insurance expiring | Vendor User, Tenant Admin | email | P2 |
| sync.failed | Integration sync failed | Tenant Admin | email, in-app | P1 |
| telematics.stale | Device silent beyond threshold | Fleet Manager | in-app | P1 |
| payment.failed | Subscription payment failed | Tenant Owner | email, in-app | P1 |
| tenant.read_only | Tenant moved to read-only | Tenant Owner | email, in-app | P1 |
| tenant.suspended | Tenant suspended | Tenant Owner | email | P1 |
| user.invited | User invited | Invitee | email | P0 |
| api_key.expiring | API key expires within 30 days | Tenant Admin | email | P2 |

#### FR-NTF-001 — Notification event catalog

**Statement:** The system shall maintain a versioned catalog of notification events, each with a key, trigger, default recipient roles, default channels, severity (normal or critical), template identifiers per locale and a payload schema, and shall reject delivery of any event not present in the catalog.

**Priority:** Must
**Phase:** P0
**Personas:** P-01, P-08
**Rationale:** A governed catalog prevents ad hoc messages, supports localization and lets administrators reason about what will be sent.

**Acceptance criteria:**
- AC-NTF-001-1: Given an event type not in the catalog, when a service publishes it, then no notification is created and the event is counted as unmapped.
- AC-NTF-001-2: Given the catalog, when an administrator opens notification settings, then every event is listed with its defaults.

**Dependencies:** FR-NTF-006, FR-NTF-007, FR-NTF-014
**Notes:** Catalog changes follow event schema compatibility rules (NFR-MAINT-002).

#### FR-NTF-002 — Email notifications

**Statement:** The system shall send email notifications through Amazon SES from a Tidewater-operated sender domain with the tenant's name and branding, with SPF, DKIM and DMARC alignment, bounce and complaint handling, and one-click unsubscribe for non-critical events.

**Priority:** Must
**Phase:** P0
**Personas:** P-01, P-04
**Rationale:** Email is the default channel for office roles and the only channel for invitations and invoices.

**Acceptance criteria:**
- AC-NTF-002-1: Given a triggering event, when email is selected, then 95% of messages are accepted by SES within 2 minutes.
- AC-NTF-002-2: Given a hard bounce, when received, then the address is suppressed and the tenant administrator is told.

**Dependencies:** FR-NTF-001, FR-TEN-006, IR-021
**Notes:** Email replies are not processed in Phase 0.

#### FR-NTF-003 — Push notifications

**Statement:** The system shall send push notifications to registered mobile devices through FCM and APNs, shall register devices per user, and shall deliver work assignments, critical alerts and approval requests with deep links into the app.

**Priority:** Must
**Phase:** P1
**Personas:** P-02, P-05
**Rationale:** Technicians in a bay will not see email; push is how assignments reach them (FR-MOB-019).

**Acceptance criteria:**
- AC-NTF-003-1: Given a work order is assigned, when push is enabled, then p95 delivery to the device is within 30 seconds.
- AC-NTF-003-2: Given a user signs out or is deactivated, when the next event occurs, then no push is sent to that device.

**Dependencies:** FR-MOB-019, FR-IAM-010, IR-023
**Notes:** Push payloads carry no sensitive fleet data beyond the identifier and short title.

#### FR-NTF-004 — SMS notifications

**Statement:** The system shall send SMS through Twilio to users with verified phone numbers for events whose channels include SMS, shall count messages against the plan allowance, and shall honor opt-out keywords.

**Priority:** Must
**Phase:** P1
**Personas:** P-01
**Rationale:** Critical faults and out-of-service events warrant a channel that reaches a manager away from the desk.

**Acceptance criteria:**
- AC-NTF-004-1: Given a critical fault, when SMS is enabled for the recipient, then p95 delivery is within 30 seconds.
- AC-NTF-004-2: Given a recipient replies STOP, when received, then SMS to that number stops and the user is informed in the interface.

**Dependencies:** FR-BIL-012, FR-NTF-006, IR-022
**Notes:** Phone numbers are verified by one-time code.

#### FR-NTF-005 — In-app notification center

**Statement:** The system shall provide a notification center in the web and mobile apps showing recent notifications with read state, deep links, filters by event type and bulk mark-as-read, retaining 90 days of items.

**Priority:** Must
**Phase:** P0
**Personas:** P-01, P-02
**Rationale:** The in-app center is the channel that works in Phase 0 for every role and the fallback when other channels are suppressed.

**Acceptance criteria:**
- AC-NTF-005-1: Given a new notification, when the app is open, then a badge updates within 10 seconds.
- AC-NTF-005-2: Given a notification about a deleted record, when opened, then the user sees a clear message instead of an error.

**Dependencies:** FR-NTF-001, FR-NTF-014
**Notes:** Offline devices show previously synced notifications.

#### FR-NTF-006 — User notification preferences

**Statement:** The system shall let each user choose channels per event type, enable or disable optional events, set a verified phone number for SMS, and set personal quiet hours within tenant limits.

**Priority:** Must
**Phase:** P1
**Personas:** P-01, P-02
**Rationale:** Users who cannot tune notifications mute everything, which defeats G-05.

**Acceptance criteria:**
- AC-NTF-006-1: Given a user disables email for pm.due_soon, when the event occurs, then no email is sent but the in-app item is.
- AC-NTF-006-2: Given a critical event, when a user has disabled all channels for it, then the in-app channel still delivers.

**Dependencies:** FR-NTF-001, FR-NTF-008
**Notes:** Preferences are stored per user and event type.

#### FR-NTF-007 — Role-based default subscriptions

**Statement:** The system shall subscribe users to events by default according to their roles and scopes, as set out in the catalog in 13.4.2, so that an invited Shop Supervisor receives relevant notifications without configuration.

**Priority:** Must
**Phase:** P1
**Personas:** P-01, P-04
**Rationale:** Defaults determine most real-world behavior; they must be right at launch.

**Acceptance criteria:**
- AC-NTF-007-1: Given a user with the Compliance Officer role, when created, then they are subscribed to dvir.defect_reported and inspection.expiring_30.
- AC-NTF-007-2: Given a role scoped to one location, when an event occurs elsewhere, then the user does not receive it.

**Dependencies:** FR-IAM-006, FR-IAM-008, FR-NTF-001
**Notes:** Administrators can change tenant-wide defaults.

#### FR-NTF-008 — Quiet hours

**Statement:** The system shall suppress push, SMS and email between 21:00 and 06:00 tenant local time by default, shall deliver the suppressed items as a summary at the end of quiet hours, and shall exempt P1 critical events.

**Priority:** Should
**Phase:** P1
**Personas:** P-02, P-01
**Rationale:** Technicians on call need rest; critical events must still get through.

**Acceptance criteria:**
- AC-NTF-008-1: Given a non-critical event at 23:00, when quiet hours apply, then the push is held until 06:00.
- AC-NTF-008-2: Given a critical fault at 23:00, when it occurs, then it is delivered immediately.

**Dependencies:** FR-TEN-005, FR-NTF-006
**Notes:** Quiet hours use the recipient location's time zone when scoped.

#### FR-NTF-009 — Daily digest

**Statement:** The system shall let users receive a daily digest email at a chosen local time summarizing due and overdue PMs, open critical faults, work orders awaiting review and pending approvals for their scope.

**Priority:** Should
**Phase:** P1
**Personas:** P-01
**Rationale:** Ray Delgado rebuilds his due list every Monday in a spreadsheet; a digest replaces that ritual.

**Acceptance criteria:**
- AC-NTF-009-1: Given a digest at 06:30, when sent, then it lists counts and links for each section within the user's scope.
- AC-NTF-009-2: Given nothing to report, when the time arrives, then no email is sent.

**Dependencies:** FR-NTF-006, FR-PM-006, FR-FLT-004
**Notes:** Digest content uses data no older than 5 minutes.

#### FR-NTF-010 — Escalate unacknowledged notifications

**Statement:** The system shall escalate configured critical notifications that are not acknowledged within a set interval to a second recipient or channel, and shall record each escalation.

**Priority:** Should
**Phase:** P2
**Personas:** P-01
**Rationale:** An unacknowledged critical fault is the failure G-05 is meant to eliminate.

**Acceptance criteria:**
- AC-NTF-010-1: Given a critical fault not acknowledged in 30 minutes, when the interval ends, then the escalation recipient is notified by SMS.
- AC-NTF-010-2: Given acknowledgement before the interval, when evaluated, then no escalation is sent.

**Dependencies:** FR-FLT-005, FR-FLT-015
**Notes:** Escalation rules are tenant-configurable.

#### FR-NTF-011 — Tenant notification templates

**Statement:** The system shall let Tenant Admins customize the subject and body text of selected notification templates, with variable substitution and preview, per locale.

**Priority:** Could
**Phase:** P2
**Personas:** P-08
**Rationale:** Some customers need their own wording for driver and vendor messages.

**Acceptance criteria:**
- AC-NTF-011-1: Given an edited template, when a preview is generated, then variables resolve with sample data.
- AC-NTF-011-2: Given a template without a required variable, when saved, then it is rejected.

**Dependencies:** FR-NTF-001, FR-NTF-014
**Notes:** Critical templates keep mandatory content.

#### FR-NTF-012 — Delivery log

**Statement:** The system shall record each notification attempt with channel, status, provider response and timestamp, shall make it searchable by Tenant Admins, and shall retain it for 13 months.

**Priority:** Must
**Phase:** P1
**Personas:** P-08
**Rationale:** Support and customers need to answer "did the manager get the message".

**Acceptance criteria:**
- AC-NTF-012-1: Given a user, when an administrator searches the log, then all attempts in the last 13 months are returned.
- AC-NTF-012-2: Given a failed delivery, when viewed, then the provider error code is shown.

**Dependencies:** FR-NTF-002, FR-NTF-004
**Notes:** Message bodies for SMS are stored truncated.

#### FR-NTF-013 — Webhook notifications

**Statement:** The system shall deliver selected events to customer webhook endpoints, signed with HMAC-SHA256, with retries using exponential backoff for 12 attempts over 24 hours before an endpoint is disabled and its owner notified.

**Priority:** Must
**Phase:** P2
**Personas:** P-08
**Rationale:** Integrations need push delivery; the endpoint allowance is 10 on Professional and 50 on Enterprise.

**Acceptance criteria:**
- AC-NTF-013-1: Given an endpoint returning 500, when retries are exhausted at 12 attempts over 24 hours, then it is disabled and an email is sent.
- AC-NTF-013-2: Given a delivery, when it is received, then the signature header verifies with the shared secret.

**Dependencies:** FR-INT-017, FR-TEN-011, NFR-SEC-011
**Notes:** Delivery order is not guaranteed.

#### FR-NTF-014 — Localized notifications

**Statement:** The system shall render notifications in the recipient's locale, English or Spanish (US) at launch and French (Canada) from Phase 3, falling back to English when a translation is missing.

**Priority:** Must
**Phase:** P0
**Personas:** P-05
**Rationale:** Luis Ortega reads Spanish; alerts about his defects must too.

**Acceptance criteria:**
- AC-NTF-014-1: Given a user locale of Spanish, when a notification is sent, then subject and body are in Spanish.
- AC-NTF-014-2: Given a missing translation key, when rendered, then English is used and the gap is logged.

**Dependencies:** FR-MOB-020, FR-CMP-023, NFR-I18N-001
**Notes:** Dates and numbers follow tenant settings.

### 13.5 Classic Migration (FR-MIG)

#### 13.5.1 Overview

Tidewater Classic serves 212 customers and 61,400 powered vehicles on single-tenant Windows VMs and SQL Server databases in Ashburn, Virginia. G-01 requires at least 85% of them (180 of 212) to be on the Platform by the Classic sunset date of 2028-06-30. Classic new sales stop on 2027-07-12; Classic remains read-only until 2028-09-30 and is then decommissioned. Migration-service, a regional Temporal-driven service owned by the Integrations squad, extracts a customer's data from Classic, maps it to platform entities, validates it, loads it into a provisioned tenant, reconciles totals and supports cut-over. Customer Success (Rosalind Mbeki) owns the customer relationship and the schedule.

A migration passes through the states of a `MigrationRun`: planned, extracting, mapping, validating, loading, verified, cut_over and rolled_back. Customers can rehearse in a sandbox (FR-MIG-006) and can return to Classic for 14 days after cut-over (FR-MIG-008). PM schedules and seven years of work order history come across with the data (FR-PM-019, FR-MIG-009). Mapping tables are specified in DR-024. Journey UJ-14 (Cardinal Freight migrates from Classic) exercises all ten requirements.

#### 13.5.2 Migration Waves

| Wave | Window | Customers | Contents |
| --- | --- | --- | --- |
| Wave 1 | 2027-04 to 2027-06 (Phase 1) | 25 | Design partners that are Classic customers (Cardinal Freight Lines, City of Harlow Bay Public Works, Mesa Verde Distribution) and volunteers; tooling hardened on these |
| Wave 2 | 2027-07 to 2027-12 | 80 | Mid-size customers in the S and M bands, in groups of about 12 per month |
| Wave 3 | 2028-01 to 2028-05 | 75 | Remaining larger and more complex customers, including L and XL bands |
| Stragglers | By 2028-06-30 | Remaining | Customers needing extended support, scheduled individually; those not migrated stay read-only until 2028-09-30 |

Waves 1 to 3 total 180 customers, which is the G-01 target. Wave 1 meets the Phase 1 exit commitment of at least 25 Classic migrations among the 40 Limited Availability tenants.

#### FR-MIG-001 — Assess a Classic customer for migration

**Statement:** The system shall let Customer Success run an assessment against a Classic customer's database that reports record counts, data quality issues, customizations, integrations in use, expected plan and sizing, and an estimated effort and schedule, without changing the customer's data.

**Priority:** Must
**Phase:** P1
**Personas:** P-01, P-08
**Rationale:** Surprises found during cut-over weeks are expensive; the assessment sets expectations early and orders the waves.

**Acceptance criteria:**
- AC-MIG-001-1: Given a Classic customer database, when the assessment runs, then it completes without writing to Classic and produces counts for assets, work orders, parts, PM schedules and users.
- AC-MIG-001-2: Given duplicate unit numbers in the source, when assessed, then they are listed as blocking issues.

**Dependencies:** FR-MIG-002, DR-024
**Notes:** Assessment is read-only and can be repeated.

#### FR-MIG-002 — Extract Classic data

**Statement:** The system shall extract a Classic customer's data through a read-only connection, in repeatable snapshots, into encrypted staging, with a manifest of tables, row counts and checksums.

**Priority:** Must
**Phase:** P1
**Personas:** P-08
**Rationale:** Repeatable extracts allow rehearsals and a final delta extraction at cut-over.

**Acceptance criteria:**
- AC-MIG-002-1: Given an extraction, when it completes, then the manifest row counts match the source for every table.
- AC-MIG-002-2: Given an interrupted extraction, when restarted, then it resumes without duplicating rows.

**Dependencies:** FR-MIG-001
**Notes:** Staging data is deleted 30 days after verification.

#### FR-MIG-003 — Map Classic entities to the platform

**Statement:** The system shall transform extracted Classic entities into platform entities using versioned mapping tables, shall let Customer Success override mappings per customer (for example equipment categories, VMRS codes and cost centers), and shall record every unmapped value.

**Priority:** Must
**Phase:** P1
**Personas:** P-01
**Rationale:** Classic data uses free-text categories and legacy codes; consistent mapping preserves meaning.

**Acceptance criteria:**
- AC-MIG-003-1: Given a Classic asset category with no mapping, when transformed, then it is queued for review and not silently defaulted.
- AC-MIG-003-2: Given a mapping override, when the run repeats, then the override applies.

**Dependencies:** FR-MIG-002, DR-024, DR-007
**Notes:** Unit numbers are preserved exactly.

#### FR-MIG-004 — Validate migrated data

**Statement:** The system shall validate mapped data against platform rules before loading, including unique unit numbers, VIN format, meter monotonicity and required fields, and shall report violations with row references.

**Priority:** Must
**Phase:** P1
**Personas:** P-01
**Rationale:** Loading invalid data would create work for the customer and violate record integrity.

**Acceptance criteria:**
- AC-MIG-004-1: Given a decreasing odometer series, when validated, then the offending readings are flagged.
- AC-MIG-004-2: Given blocking errors, when loading is attempted, then it is refused until resolved or waived by Customer Success with a reason.

**Dependencies:** FR-MIG-003, FR-AST-008, DR-006
**Notes:** Waivers are logged.

#### FR-MIG-005 — Reconciliation report

**Statement:** The system shall produce a reconciliation report after load comparing source and target counts and totals (assets, open work orders, labor hours, parts on hand, inventory value and PM schedules), listing discrepancies, and requiring sign-off by the customer before cut-over.

**Priority:** Must
**Phase:** P1
**Personas:** P-01, P-03
**Rationale:** Customers will not cut over without proof that nothing was lost.

**Acceptance criteria:**
- AC-MIG-005-1: Given a completed load, when the report is generated, then each total shows source, target and difference.
- AC-MIG-005-2: Given a difference outside tolerance, when the customer reviews, then sign-off is disabled until it is explained.

**Dependencies:** FR-MIG-004, FR-INV-018
**Notes:** Inventory value tolerance is 0.1%.

#### FR-MIG-006 — Trial migration into a sandbox

**Statement:** The system shall let Customer Success run a complete trial migration into a sandbox tenant so that the customer can review data, rehearse workflows and test integrations before the real cut-over.

**Priority:** Should
**Phase:** P1
**Personas:** P-01, P-08
**Rationale:** Rehearsal reduces risk for large customers.

**Acceptance criteria:**
- AC-MIG-006-1: Given a trial run, when it finishes, then the sandbox contains the mapped data and no production tenant is changed.
- AC-MIG-006-2: Given the trial, when discarded, then the sandbox is deleted on request.

**Dependencies:** FR-TEN-008, FR-MIG-003
**Notes:** For Phase 1 tenants not on Enterprise, a temporary sandbox is provisioned by staff.

#### FR-MIG-007 — Cut over and freeze Classic

**Statement:** The system shall perform cut-over as a scheduled procedure that freezes the customer's Classic system, takes a final delta extraction, loads and reconciles it, activates the tenant, redirects users and records the time of freeze and activation.

**Priority:** Must
**Phase:** P1
**Personas:** P-01
**Rationale:** Cut-over is the high-risk moment; a deterministic procedure with a short freeze limits disruption for shops.

**Acceptance criteria:**
- AC-MIG-007-1: Given a scheduled cut-over, when the freeze begins, then Classic accepts no edits and users see a notice.
- AC-MIG-007-2: Given cut-over completes, when users sign in, then they reach the platform tenant with delta data included.

**Dependencies:** FR-MIG-005, FR-TEN-007, FR-MIG-010
**Notes:** Cut-overs are scheduled outside the customer's peak shop hours.

#### FR-MIG-008 — Roll back within 14 days

**Statement:** The system shall allow a customer to roll back to Classic within 14 days after cut-over, by exporting platform changes made since cut-over, re-enabling Classic for writes and marking the migration run `rolled_back`.

**Priority:** Must
**Phase:** P1
**Personas:** P-01
**Rationale:** A reversible cut-over reduces the perceived risk for a customer's decision.

**Acceptance criteria:**
- AC-MIG-008-1: Given a rollback within 14 days, when approved, then Classic returns to read-write with data as of freeze plus an exported changes file.
- AC-MIG-008-2: Given 15 days after cut-over, when rollback is requested, then the system refuses.

**Dependencies:** FR-MIG-007, FR-MIG-010
**Notes:** Rollbacks are expected to be rare; each triggers a review.

#### FR-MIG-009 — Import 7 years of work order history

**Statement:** The system shall import up to 7 years of work order history, including lines, labor, parts and costs, into the platform's work order history, flagged as migrated, searchable, and retained under the 7-year work order rule.

**Priority:** Must
**Phase:** P1
**Personas:** P-01, P-04
**Rationale:** Maintenance history is needed for warranty, resale and audits (NFR-RET-001).

**Acceptance criteria:**
- AC-MIG-009-1: Given a Classic work order from six years ago, when migrated, then it appears in the asset's history with original dates and numbers.
- AC-MIG-009-2: Given a migrated work order, when viewed, then it is marked as migrated and not editable except by Shop Supervisor corrections.

**Dependencies:** FR-WO-030, FR-MIG-003, NFR-RET-001
**Notes:** Migrated work orders keep their Classic numbers.

#### FR-MIG-010 — Keep Classic read-only after cut-over

**Statement:** The system shall keep each migrated customer's Classic environment available read-only after cut-over, until 2028-09-30 at the latest, and shall then decommission it with confirmation to the customer.

**Priority:** Must
**Phase:** P1
**Personas:** P-01, P-04
**Rationale:** Customers need to consult old records and demonstrate continuity; the dates follow the sunset plan.

**Acceptance criteria:**
- AC-MIG-010-1: Given cut-over, when the customer opens Classic, then it opens in read-only mode and writes are refused.
- AC-MIG-010-2: Given 2028-09-30, when reached, then the environment is decommissioned and the customer receives written confirmation.

**Dependencies:** FR-MIG-007, FR-MIG-008
**Notes:** Customers who rolled back remain on Classic read-write until a new cut-over.


## 14. Non-Functional Requirements

This section defines the quality attributes the Tidewater Fleet Platform shall meet. Each requirement is stated once, with a measurable target, a named verification method and the functional requirements it constrains. Targets restate the service levels in section 1.5 (Commercial Summary) and are the numbers the architecture document traces to its quality attribute scenarios. Phase applicability for each requirement follows section 17 (Release Phasing); where a requirement has no explicit phase note, it applies from P0 (Private Alpha, 2027-01-11) and is verified again at each later phase gate.

### 14.1 Approach and Verification Methods

Non-functional requirements (NFRs) use the identifier format `NFR-<CAT>-<NNN>`, where the category prefix is one of PERF, SCAL, AVL, DR, SEC, PRIV, TEN, OBS, ACC, I18N, MOB, RET, MAINT, CMP or USE. Identifiers are zero-padded to three digits and are never reused. Each NFR is a `####` entry with five bold fields: **Statement**, **Measure**, **Verification**, **Rationale** and **Related**.

**Verification methods.** Every NFR names one or more of the following methods, so that a release phase gate (EXIT criteria in section 17) can be checked mechanically.

| Method | Meaning | Typical evidence |
| --- | --- | --- |
| Load test | Synthetic traffic at or above the stated volume against a production-like cell | k6 and Gatling reports, retained per release |
| Synthetic monitoring | Continuous probes against production from outside the platform | SLO dashboards, status page reports |
| Automated test | Unit, integration or contract test that runs in CI and blocks merge on failure | CI run history |
| Game day | Scheduled exercise that injects a failure and measures the response | Game day report with timings |
| Audit | Review of configuration or records by an internal or third-party auditor | SOC 2 evidence, penetration test report |
| Inspection | Manual or scripted review of code, configuration or documents | Checklist sign-off |
| Usability test | Moderated sessions with representative users | Session recordings, task success rates |
| Analysis | Calculation or modeling from measured inputs | Capacity model, cost model |

**Measurement conventions.** Latency percentiles are measured at the API gateway (Kong) and exclude client network time. Availability is measured monthly per section 14.4 and is not reduced by scheduled maintenance. Mobile figures are measured on the reference mid-tier rugged Android device (6 GB RAM) unless stated. Web figures are real-user measurements at the 75th percentile (p75). All volume figures assume the largest planned cell composition: 150 tenants or 60,000 powered vehicles, whichever is reached first.

**Phase and ownership.** Platform engineering owns performance, scalability, availability, disaster recovery and observability. The Chief Information Security Officer (Hamid Farzan) reviews security, privacy and tenant isolation. The Director of Regulatory Compliance (Gloria Featherstone) reviews regulatory record integrity and retention. The Principal Product Designer (Bao Nguyen) owns accessibility, localization and usability targets.

### 14.2 Performance (NFR-PERF)

Performance requirements apply to the platform as deployed in a fully loaded cell. They support goals G-04 and G-05 and success metrics SM-05, SM-06 and SM-12.

#### NFR-PERF-001 — API read latency

**Statement:** The system shall serve read requests on the public API and the web backend-for-frontend within the latency targets below under normal and peak load.
**Measure:** p95 ≤ 300 ms and p99 ≤ 800 ms, measured at the API gateway over any rolling 24-hour window.
**Verification:** Load test at 3.5 times average load; synthetic monitoring in production.
**Rationale:** Technicians and managers move between lists and detail views all day. Classic list screens took 2 to 6 seconds, which is a recurring complaint from P-01 and P-02.
**Related:** FR-AST-017, FR-WO-027, FR-INV-022, FR-ANL-011, FR-INT-015. Applies from P0.

#### NFR-PERF-002 — API write latency

**Statement:** The system shall acknowledge write requests, including work order, labor, parts and DVIR writes, within the latency targets below.
**Measure:** p95 ≤ 500 ms and p99 ≤ 1,200 ms, measured at the API gateway.
**Verification:** Load test with the production write mix; synthetic monitoring.
**Rationale:** Writes happen at the point of work, often over weak LTE. A slow acknowledgment pushes technicians back to paper.
**Related:** FR-WO-001, FR-WO-006, FR-CMP-002, FR-MOB-008, NFR-PERF-009. Applies from P0.

#### NFR-PERF-003 — Web responsiveness

**Statement:** The web application shall load and respond to input within the Core Web Vitals targets below on supported browsers.
**Measure:** Largest Contentful Paint (LCP) ≤ 2.5 s and Interaction to Next Paint (INP) ≤ 200 ms, both at p75 of real-user sessions.
**Verification:** Real-user monitoring through Sentry performance and Grafana Faro; Lighthouse CI budget on every pull request.
**Rationale:** Shop supervisors and dispatch-adjacent staff keep the app open on shared desktop machines; sluggish screens are a leading cause of abandonment during trials.
**Related:** FR-WO-017, FR-ANL-011, NFR-ACC-001. Applies from P0.

#### NFR-PERF-004 — Search latency

**Statement:** The system shall return results for part, work order and asset searches within the target below, including type-ahead queries.
**Measure:** p95 ≤ 400 ms on a tenant index of 1,000,000 documents.
**Verification:** Load test against a synthetic tenant index of 1M documents in OpenSearch.
**Rationale:** An XL tenant carries up to 12,000 assets, millions of work order lines and an inventory catalog with tens of thousands of part numbers. Search is the primary navigation tool for Parts Clerks such as P-03.
**Related:** FR-AST-017, FR-WO-027, FR-INV-022, FR-MOB-005. Applies from P0.

#### NFR-PERF-005 — Report generation

**Statement:** The system shall generate standard reports and scheduled heavy reports within the targets below.
**Measure:** Standard report over 12 months of data for an L tenant (500 to 1,999 vehicles) ≤ 10 s; scheduled heavy report ≤ 5 minutes.
**Verification:** Load test against the analytics marts with an L-tenant data set; scheduled job timing in production.
**Rationale:** Cost per mile reports take Ray Delgado's analyst two days a month today. Reports that run in seconds change how managers use them.
**Related:** FR-ANL-001, FR-ANL-002, FR-ANL-012, FR-ANL-013, FR-ANL-014. Applies from P0 for standard reports and from P2 for the report builder and scheduled reports.

#### NFR-PERF-006 — Telematics freshness

**Statement:** The system shall make a vendor delivery visible as a signal in the platform within the targets below, measured from the time Tidewater receives the delivery.
**Measure:** p95 ≤ 60 s for push vendors (Keelson, Brightwater, Ridgeback, Northline); p95 ≤ 180 s for Gannet, which is polled every 120 s.
**Verification:** End-to-end synthetic messages injected per vendor adapter; ingest lag dashboards.
**Rationale:** Fault response and live location are only useful when current. The Gannet figure reflects its polling cadence.
**Related:** FR-TEL-002, FR-TEL-003, FR-TEL-004, FR-TEL-007, FR-TEL-011. Applies from P0 (Keelson, Brightwater), P1 (Gannet) and P3 (Ridgeback, Northline).

#### NFR-PERF-007 — Fault to work order

**Statement:** The system shall create a work order for a critical fault, where the tenant's fault rule requires one, within the target below.
**Measure:** p95 ≤ 90 s from the fault observation reaching the platform to the work order existing and the notification dispatched.
**Verification:** Synthetic fault injection through each vendor adapter; trace-based timing across telematics-normalizer, fault-service and workorder-service.
**Rationale:** Supports goal G-05 and SM-05. A 4-business-hour action target is only credible if the machine steps take seconds.
**Related:** FR-FLT-002, FR-FLT-006, FR-WO-015, FR-NTF-001, UJ-01. Applies from P0.

#### NFR-PERF-008 — PM due recalculation

**Statement:** The system shall recalculate preventive maintenance due points after a new meter reading is accepted.
**Measure:** ≤ 5 minutes from the meter reading being recorded to the PM due status being updated.
**Verification:** Automated test with timed events through the Kafka outbox; production lag metric.
**Rationale:** A truck that crosses its due mileage on Friday should appear as due before the Monday shift. Supports goal G-03.
**Related:** FR-PM-004, FR-PM-005, FR-AST-007, FR-TEL-010. Applies from P0.

#### NFR-PERF-009 — Mobile start and sync

**Statement:** The mobile application shall start and synchronize within the targets below on the reference mid-tier rugged Android device (6 GB RAM).
**Measure:** Cold start ≤ 3 s; synchronization of 500 queued changes ≤ 30 s on LTE.
**Verification:** Automated device-farm benchmark on each release candidate; field timing during design partner trials.
**Rationale:** P-02 works with gloves in bays with weak coverage. A technician who returns from a dead zone with a day of entries must see them accepted before the next job.
**Related:** FR-MOB-007, FR-MOB-008, FR-MOB-009, NFR-MOB-001. Applies from P0.

#### NFR-PERF-010 — Bulk operations

**Statement:** The system shall complete the bulk operations below within the stated times.
**Measure:** Audit pack export for up to 500 assets and 12 months ≤ 10 minutes; bulk import of 10,000 assets ≤ 15 minutes.
**Verification:** Load test with representative data sets; timing recorded in each release report.
**Rationale:** An audit pack must be producible during a compliance review visit. Large Classic migrations load many thousands of assets in a single session.
**Related:** FR-CMP-016, FR-AST-002, FR-INV-021, FR-MIG-004, UJ-05. Applies from P0 for import and P1 for audit packs.

#### NFR-PERF-011 — Notification dispatch

**Statement:** The system shall dispatch notifications after the triggering event within the targets below.
**Measure:** p95 ≤ 30 s for push, SMS and in-app; ≤ 2 minutes for email.
**Verification:** Synthetic events with delivery timestamps from notification-service; provider callbacks.
**Rationale:** Critical fault and out-of-service alerts lose value after minutes.
**Related:** FR-NTF-002, FR-NTF-003, FR-NTF-004, FR-NTF-005, FR-FLT-010. Applies from P0 (email, in-app) and P1 (push, SMS).

#### NFR-PERF-012 — Analytics freshness

**Statement:** The system shall keep analytics data current to the targets below and shall display the freshness time on reports.
**Measure:** Operational dashboards ≤ 5 minutes behind source; financial reports rebuilt nightly and complete by 02:00 in the tenant's local time.
**Verification:** Freshness watermark monitoring in analytics-service; nightly job completion alerts.
**Rationale:** Managers act on dashboards during the day, while finance needs a stable closed picture.
**Related:** FR-ANL-011, FR-ANL-023, DR-026. Applies from P0 for dashboards and P1 for financial reports.

### 14.3 Scalability (NFR-SCAL)

Scalability requirements fix the sizes the platform is designed and tested for. They derive from the 2028 plan: 600 tenants, 280,000 powered vehicles and about 150,000 non-powered assets (goal G-02, SM-02, SM-03).

#### NFR-SCAL-001 — Platform scale

**Statement:** The system shall support the planned 2028 population without architectural change.
**Measure:** 600 tenants; 280,000 powered vehicles; about 150,000 non-powered assets under management.
**Verification:** Capacity model reviewed quarterly; load test of a full cell plus projection to all cells.
**Rationale:** The company plans 260 tenants and 120,000 powered vehicles by 2027-12-31, then growth to the 2028 figures.
**Related:** SM-02, SM-03, FR-TEN-012. Applies from P0 (design) and verified at P2.

#### NFR-SCAL-002 — Telematics throughput

**Statement:** The telematics pipeline shall sustain the design message rate and absorb backlog replays.
**Measure:** 25,000 messages per second sustained; 50,000 messages per second for 15 minutes during backlog replay after a vendor outage. Reference: about 1,500 messages per second average at GA (60,000 connected vehicles) and about 4,950 per second at 196,000 connected vehicles, with a weekday-morning peak factor of 3.5.
**Verification:** Load test with mixed vendor payloads at 600 bytes average normalized size; replay drill during game days.
**Rationale:** The design capacity leaves headroom of roughly 1.4 times the 2028 peak (about 17,300 messages per second) for sustained load and covers the largest expected replay.
**Related:** FR-TEL-015, FR-TEL-016, FR-TEL-017, UJ-16. Applies from P0 (sustained rate) and P1 (replay).

#### NFR-SCAL-003 — Concurrency

**Statement:** The system shall support the planned peak concurrency of interactive users.
**Measure:** 5,000 concurrent web users and 25,000 concurrent mobile sessions at full scale.
**Verification:** Load test with session mix modeled on design partner usage.
**Rationale:** Mobile sessions dominate because technicians and drivers hold sessions open during shifts.
**Related:** FR-MOB-008, NFR-PERF-001, NFR-PERF-002. Applies from P2.

#### NFR-SCAL-004 — Record volume

**Statement:** The system shall store and query the annual record volumes below without degrading the performance targets in section 14.2.
**Measure:** 2.5 million work orders per year at 280,000 vehicles (about 9 per vehicle per year); 95 million DVIRs per year at full scale (about 1.6 per CDL vehicle per operating day).
**Verification:** Volume test with seven years of accumulated synthetic history for an L tenant.
**Rationale:** Work orders are kept 7 years, so total stored volume is several times the annual rate.
**Related:** FR-WO-030, FR-CMP-002, NFR-RET-001, NFR-RET-002. Applies from P1.

#### NFR-SCAL-005 — Per-tenant limits

**Statement:** The system shall enforce hard per-tenant limits and shall report usage against them to administrators.
**Measure:** 12,000 assets (powered plus non-powered); 60 locations; 2,500 user accounts, drivers included.
**Verification:** Automated tests that exceed each limit; inspection of the usage dashboard.
**Rationale:** Limits bound the worst-case tenant for capacity planning. Tenants above them are handled by a dedicated cell (P3).
**Related:** FR-TEN-004, FR-TEN-011, FR-TEN-016. Applies from P0.

#### NFR-SCAL-006 — Horizontal growth

**Statement:** The system shall grow by adding cells and shall add a cell without downtime to existing tenants.
**Measure:** Each cell holds up to 150 tenants or 60,000 powered vehicles, whichever is reached first. Three cells (`use2-c01`, `use2-c02`, `use2-c03`) are live at GA; `cac1-c01` in ca-central-1 follows at P3.
**Verification:** Cell build rehearsal from Terraform in a staging account; tenant move test between cells.
**Rationale:** Cells limit blast radius and keep each Aurora cluster within a size the team can operate.
**Related:** FR-TEN-012, NFR-TEN-001. Applies from P1.

### 14.4 Availability (NFR-AVL)

Availability requirements support goal G-04 and SM-12. Classic delivered 99.2%; the platform targets at least 99.9% platform-wide.

#### NFR-AVL-001 — Platform availability

**Statement:** The platform shall meet a monthly availability objective across all tenant-facing services.
**Measure:** 99.9% monthly platform-wide, calculated from successful synthetic and real-user requests to web, API and mobile sync endpoints.
**Verification:** Synthetic monitoring; monthly SLO report published at status.tidewater.app.
**Rationale:** The objective is the baseline from which plan SLAs are derived.
**Related:** SM-12, NFR-AVL-002. Applies from P0 as an internal objective.

#### NFR-AVL-002 — Plan SLAs

**Statement:** The system shall meet the contractual availability for each subscription plan and shall issue service credits when it does not.
**Measure:** Essentials 99.5%; Professional 99.9%; Enterprise 99.95%. Credits: 10% of the monthly fee below the SLA; 25% below the SLA minus 0.5 points; 50% below 99.0%.
**Verification:** SLO report reconciled to billing credits each month; Audit of credit calculation.
**Rationale:** The SLA is a commercial commitment priced into the plans. Scheduled maintenance is not excluded from the calculation.
**Related:** FR-BIL-016, NFR-AVL-001. Enterprise 99.95% applies from P2; other SLAs from P1.

#### NFR-AVL-003 — Zero-downtime deployment

**Statement:** The system shall deploy changes without planned downtime.
**Measure:** No planned outage; Argo Rollouts canary progression 5% to 25% to 100% with automatic rollback on SLO regression.
**Verification:** Deployment pipeline audit; rollback drill each quarter.
**Rationale:** Because scheduled maintenance counts against availability, deployments must not interrupt service.
**Related:** NFR-MAINT-003. Applies from P0.

#### NFR-AVL-004 — Telematics acceptance

**Statement:** The telematics ingest edge shall accept vendor deliveries with high availability, since vendors retry and short outages must lose no data.
**Measure:** 99.9% of vendor deliveries accepted per month.
**Verification:** Ingest acceptance ratio from edge metrics; vendor retry tests.
**Rationale:** Keelson devices buffer 72 hours and Brightwater, Gannet and Northline can replay, so acceptance matters more than every-second uptime.
**Related:** FR-TEL-002, FR-TEL-003, FR-TEL-017, NFR-DR-003. Applies from P0.

#### NFR-AVL-005 — Graceful degradation

**Statement:** The system shall keep work orders, preventive maintenance and DVIRs working when telematics or analytics are unavailable.
**Measure:** Work order, PM and DVIR create, update and read operations continue at the targets in section 14.2 while telematics-ingest, telematics-normalizer or analytics-service is down.
**Verification:** Fault injection in staging; game day scenarios.
**Rationale:** The shop floor and driver workflows must not depend on optional data feeds.
**Related:** FR-WO-001, FR-PM-007, FR-CMP-002. Applies from P0.

#### NFR-AVL-006 — Incident communication

**Statement:** The company shall communicate confirmed incidents to tenants through the status page.
**Measure:** Status page updated within 15 minutes of incident confirmation, then at least every 30 minutes until resolved.
**Verification:** Incident review sampling; on-call runbook audit.
**Rationale:** Customers plan around outages when they know about them.
**Related:** NFR-OBS-003, NFR-MAINT-004. Applies from P0.

### 14.5 Disaster Recovery (NFR-DR)

Disaster recovery uses a warm standby in us-west-2 with Aurora Global Database, and MSK replicated with MirrorMaker 2.

#### NFR-DR-001 — Recovery point

**Statement:** The system shall limit loss of transactional data after a regional failure.
**Measure:** Recovery point objective (RPO) 15 minutes for transactional data.
**Verification:** Replication lag alarms; game day data comparison.
**Rationale:** Work orders, DVIRs and certifications are legal records.
**Related:** NFR-DR-004, NFR-CMP-001. Applies from P0.

#### NFR-DR-002 — Recovery time

**Statement:** The system shall restore service in the standby region after the loss of the primary region.
**Measure:** Recovery time objective (RTO) 4 hours for full region loss.
**Verification:** Full regional failover game day, twice a year, timed from declaration to tenant traffic served.
**Rationale:** Four hours matches what Enterprise buyers such as P-06 accept for a once-in-years event.
**Related:** NFR-AVL-002, NFR-DR-004. Applies from P1.

#### NFR-DR-003 — Telematics recovery point

**Statement:** The system shall recover raw telematics with a looser objective than transactional data, because vendors replay missed data.
**Measure:** RPO 1 hour for raw telematics; Keelson devices buffer 72 hours.
**Verification:** Replay drill after failover.
**Rationale:** Lost minutes are refilled from vendor buffers.
**Related:** FR-TEL-017, NFR-SCAL-002. Applies from P1.

#### NFR-DR-004 — Backups and DR testing

**Statement:** The system shall back up all transactional stores and test recovery.
**Measure:** Aurora point-in-time recovery for 35 days; daily snapshots kept 35 days; monthly snapshots kept 12 months and copied to us-west-2; full regional failover game day twice a year; cell-level restore test quarterly.
**Verification:** Test reports kept as SOC 2 evidence.
**Rationale:** Untested backups are not backups.
**Related:** NFR-DR-001, NFR-DR-002, NFR-RET-008. Applies from P0.

### 14.6 Security (NFR-SEC)

Security requirements are reviewed by the Chief Information Security Officer. No card data is held by Tidewater (Stripe holds it), so the platform is outside PCI scope.

#### NFR-SEC-001 — Encryption in transit

**Statement:** The system shall encrypt all network traffic between clients and the platform and between services.
**Measure:** TLS 1.2 minimum, TLS 1.3 preferred, for external endpoints; mutual TLS between services through Linkerd.
**Verification:** Automated TLS configuration scan; mesh policy inspection.
**Rationale:** Fleet location, driver identity and compliance records are sensitive.
**Related:** IR-001, IR-003, IR-024. Applies from P0.

#### NFR-SEC-002 — Encryption at rest

**Statement:** The system shall encrypt all stored data and shall use per-tenant data keys for attachments.
**Measure:** AES-256 through AWS KMS for databases, object storage and backups; envelope encryption with per-tenant data keys for attachments.
**Verification:** Infrastructure-as-code policy checks; annual key management audit.
**Rationale:** Per-tenant attachment keys allow cryptographic erasure at offboarding.
**Related:** NFR-TEN-004, NFR-RET-008, DR-018. Applies from P0.

#### NFR-SEC-003 — MFA

**Statement:** The system shall require multi-factor authentication for privileged roles.
**Measure:** Required for Tenant Owner, Tenant Admin and Finance Viewer roles; optional for other roles; enforced by the identity provider when SSO is used.
**Verification:** Automated test of sign-in policy; quarterly report of privileged users without MFA enrolled (expected: none).
**Rationale:** These roles change billing, users and integrations.
**Related:** FR-IAM-002, FR-IAM-003, FR-IAM-004. Applies from P0.

#### NFR-SEC-004 — Sessions

**Statement:** The system shall bound the lifetime of web and mobile sessions.
**Measure:** Web session absolute 12 hours; idle timeout 30 minutes for admin roles and 4 hours for other roles; mobile refresh token 30 days, rotated on use; offline authorization valid for the 72-hour offline window.
**Verification:** Automated session tests; inspection of Auth0 configuration.
**Rationale:** Shared shop terminals and lost phones are real risks.
**Related:** FR-IAM-013, FR-IAM-010, NFR-MOB-001. Applies from P0.

#### NFR-SEC-005 — API keys

**Statement:** The system shall issue API keys that are scoped, tenant-bound and short-lived.
**Measure:** Expire after 365 days at most; the secret is shown once at creation and stored hashed.
**Verification:** Automated test; code inspection of key storage.
**Rationale:** Limits damage from leaked keys.
**Related:** FR-INT-016, FR-IAM-014. Applies from P2.

#### NFR-SEC-006 — Passwords

**Statement:** The system shall enforce a password policy for accounts that do not use SSO.
**Measure:** At least 12 characters; checked against a breached-password list at set and change.
**Verification:** Automated test; Auth0 policy inspection.
**Rationale:** Aligns with current NIST guidance and avoids composition rules that drive weak patterns.
**Related:** FR-IAM-001. Applies from P0.

#### NFR-SEC-007 — Vulnerability remediation

**Statement:** The company shall remediate vulnerabilities within fixed windows from confirmation.
**Measure:** Critical within 7 days; high within 30 days; medium within 90 days.
**Verification:** Snyk, Trivy and Security Hub backlog age report, reviewed monthly.
**Rationale:** Windows are a SOC 2 control and a customer security questionnaire item.
**Related:** NFR-SEC-009. Applies from P0.

#### NFR-SEC-008 — Penetration testing

**Statement:** The company shall commission independent penetration tests.
**Measure:** One test before general availability (2027-05) and one annually thereafter by a third party.
**Verification:** Test report and remediation tracker.
**Rationale:** The pre-GA test gates the open-sale launch at P2.
**Related:** NFR-SEC-007, NFR-SEC-009. Applies from P1.

#### NFR-SEC-009 — SOC 2

**Statement:** The company shall obtain SOC 2 attestation for the platform.
**Measure:** Type I report by 2027-03-31; Type II observation window 2027-04-01 to 2027-09-30 with the report by 2027-11-15.
**Verification:** Auditor-issued reports.
**Rationale:** Utility and municipal buyers such as P-06 and P-08 require it in procurement.
**Related:** NFR-SEC-007, NFR-SEC-010. Applies from P1.

#### NFR-SEC-010 — Staff access

**Statement:** The system shall restrict Tidewater staff access to customer data to least privilege.
**Measure:** Production access is role-based, time-boxed and logged; access to tenant data requires explicit customer consent for a stated period.
**Verification:** Quarterly access review; audit log sampling.
**Rationale:** Customers must be able to prove who saw their records.
**Related:** FR-TEN-013, FR-TEN-015. Applies from P1.

#### NFR-SEC-011 — Webhook signing

**Statement:** The system shall sign every outbound webhook so receivers can verify its origin.
**Measure:** HMAC-SHA256 signature over timestamp and body with a per-endpoint secret; receivers reject deliveries older than 5 minutes.
**Verification:** Contract test; published verification samples.
**Rationale:** Prevents spoofed events at customer endpoints.
**Related:** FR-INT-017, IR-025. Applies from P2.

#### NFR-SEC-012 — Secrets management

**Statement:** The system shall hold credentials and keys only in managed secret stores.
**Measure:** AWS KMS and AWS Secrets Manager through External Secrets Operator; zero secrets in source, images or configuration files.
**Verification:** Secret scanning in CI; image scan.
**Rationale:** Vendor credentials and ERP tokens grant access to customer systems.
**Related:** FR-TEL-023, FR-INT-001. Applies from P0.

### 14.7 Privacy (NFR-PRIV)

#### NFR-PRIV-001 — Driver location minimization

**Statement:** The system shall show driver-attributable location data only to roles that need it.
**Measure:** Vehicle positions are visible only to roles holding the location permission, scoped to the user's locations or asset groups; no position is collected from the Driver mobile mode except at DVIR submission.
**Verification:** Authorization test matrix; privacy review.
**Rationale:** Drivers are employees; unnecessary tracking creates risk for customers.
**Related:** FR-TEL-011, FR-TEL-012, FR-CMP-003, DR-027. Applies from P0.

#### NFR-PRIV-002 — Data subject requests

**Statement:** The company shall fulfill access, correction and deletion requests from data subjects through the tenant.
**Measure:** Fulfilled within 30 days of a verified request.
**Verification:** Request log review.
**Rationale:** Meets contractual and statutory expectations.
**Related:** DR-027, DR-030. Applies from P1.

#### NFR-PRIV-003 — DPA and subprocessors

**Statement:** The company shall offer a data processing agreement and publish its subprocessor list.
**Measure:** Public list; customers receive 30 days notice of subprocessor changes.
**Verification:** Document inspection.
**Rationale:** Enterprise and municipal procurement require it.
**Related:** IR-017 to IR-023. Applies from P1.

#### NFR-PRIV-004 — Anonymized benchmarks

**Statement:** The system shall use cross-tenant data for benchmarks only in anonymized cohorts.
**Measure:** Each cohort contains at least 10 tenants; no tenant, vehicle or driver is identifiable.
**Verification:** Automated cohort-size check; privacy review.
**Rationale:** Benchmarks help customers without exposing competitors.
**Related:** FR-ANL-018. Applies from P3.

#### NFR-PRIV-005 — Canadian residency

**Statement:** The system shall keep Canadian tenant data in Canada.
**Measure:** Tenant data of Canadian tenants resides in ca-central-1 only, including backups and the search index.
**Verification:** Data flow audit; infrastructure policy checks.
**Rationale:** Canadian public-sector buyers require residency.
**Related:** FR-TEN-014, NFR-I18N-002. Applies from P3.

### 14.8 Tenant Isolation (NFR-TEN)

#### NFR-TEN-001 — Tenant filtering

**Statement:** Every query of tenant-owned data shall be scoped to one tenant, enforced by the database as well as by the application.
**Measure:** `tenant_id` first in every tenant-owned primary key; PostgreSQL Row-Level Security enabled on every such table; no cross-tenant read path other than those in NFR-TEN-005.
**Verification:** Automated schema check in CI; code inspection.
**Rationale:** A single leak between tenants is the highest-impact failure the platform can have.
**Related:** DR-001, NFR-SCAL-006. Applies from P0.

#### NFR-TEN-002 — Isolation testing

**Statement:** The company shall test tenant isolation continuously.
**Measure:** Cross-tenant access tests run on every build; a dedicated isolation test every quarter.
**Verification:** CI results; quarterly report to the CISO.
**Rationale:** Isolation controls regress silently without tests.
**Related:** NFR-TEN-001, NFR-SEC-008. Applies from P0.

#### NFR-TEN-003 — Noisy neighbors

**Statement:** The system shall prevent one tenant from degrading service for others.
**Measure:** Per-tenant rate limits at Kong and per-tenant quotas on queues, search and report concurrency.
**Verification:** Load test with one tenant at ten times typical load.
**Rationale:** A shared cell protects every tenant only if limits hold.
**Related:** FR-INT-022, NFR-SCAL-005. Applies from P1.

#### NFR-TEN-004 — Tenant keys

**Statement:** The system shall encrypt each tenant's attachments with that tenant's own data key.
**Measure:** One envelope data key per tenant per region, wrapped by KMS.
**Verification:** Key inventory inspection.
**Rationale:** Supports cryptographic erasure and limits key exposure.
**Related:** NFR-SEC-002, NFR-RET-008. Applies from P0.

#### NFR-TEN-005 — Marketplace visibility

**Statement:** The marketplace shall expose cross-tenant data only as FR-MKT-022 allows.
**Measure:** Vendors see only service requests, quotes and invoices addressed to them; fleets never see other fleets' data or vendor identities of other fleets' work.
**Verification:** Authorization test matrix for Vendor User.
**Rationale:** The marketplace is the only global data store in the control plane.
**Related:** FR-MKT-022, FR-IAM-015. Applies from P2.

### 14.9 Observability (NFR-OBS)

#### NFR-OBS-001 — Tracing

**Statement:** The system shall trace every request end to end.
**Measure:** W3C `traceparent` propagated through gateway, services, Kafka events and workflows; traces retained 14 days.
**Verification:** Automated check that sampled requests produce complete traces.
**Rationale:** Diagnosing a fault-to-work-order delay needs the full path.
**Related:** NFR-PERF-007, NFR-RET-007. Applies from P0.

#### NFR-OBS-002 — Tenant SLOs

**Statement:** The system shall report service level indicators per tenant.
**Measure:** Per-tenant dashboards for availability, latency and error rate in Grafana.
**Verification:** Dashboard inspection.
**Rationale:** Support can answer whether a complaint reflects a platform problem.
**Related:** NFR-AVL-002. Applies from P1.

#### NFR-OBS-003 — Alerting

**Statement:** The company shall staff on-call response around the clock.
**Measure:** 24×7 PagerDuty rotation; paging alerts tied to SLO burn.
**Verification:** On-call schedule inspection; alert drill.
**Rationale:** Enterprise plans promise a 30-minute P1 response.
**Related:** NFR-MAINT-004, NFR-AVL-006. Applies from P1.

#### NFR-OBS-004 — Customer health views

**Statement:** The system shall show tenant administrators the health of their integrations and telematics connections.
**Measure:** Last message time, error counts and sync job outcomes visible in the web app.
**Verification:** Demonstration.
**Rationale:** Administrators such as P-08 should find broken feeds before users do.
**Related:** FR-TEL-013, FR-INT-006. Applies from P1.

### 14.10 Accessibility (NFR-ACC)

#### NFR-ACC-001 — Web accessibility

**Statement:** The web application shall conform to WCAG 2.2 level AA.
**Measure:** No open AA failures on the top 10 tasks; automated scan on every build.
**Verification:** Automated scan; annual manual audit by a third party.
**Rationale:** Public-sector customers require it.
**Related:** NFR-USE-003. Applies from P1.

#### NFR-ACC-002 — Mobile accessibility

**Statement:** The mobile app shall work with platform screen readers and dynamic type.
**Measure:** All primary flows operable with VoiceOver and TalkBack; layouts hold at the largest system font size.
**Verification:** Manual test script per release.
**Rationale:** Not all technicians and drivers have perfect vision.
**Related:** FR-MOB-015. Applies from P1.

#### NFR-ACC-003 — Touch targets

**Statement:** The mobile app shall use large touch targets for glove use.
**Measure:** At least 48 dp, with 8 dp spacing.
**Verification:** Automated layout lint; field test with gloves.
**Rationale:** P-02 works in gloves.
**Related:** FR-MOB-015. Applies from P0.

#### NFR-ACC-004 — Color independence

**Statement:** The system shall never use color as the only signal.
**Measure:** Status, severity and chart series pair color with text, icon or pattern; contrast at least 4.5:1.
**Verification:** Design review; automated contrast check.
**Rationale:** Status colors are central to boards and dashboards.
**Related:** NFR-ACC-001. Applies from P0.

### 14.11 Localization (NFR-I18N)

#### NFR-I18N-001 — Launch languages

**Statement:** The web and mobile apps shall be available in English and Spanish (US).
**Measure:** 100% of user-facing strings translated; DVIR forms and notifications included.
**Verification:** String coverage report; review by a native speaker.
**Rationale:** P-05 speaks Spanish and English.
**Related:** FR-MOB-020, FR-CMP-023, FR-NTF-014. Applies from P0.

#### NFR-I18N-002 — French-Canadian

**Statement:** The system shall add French (Canada).
**Measure:** Same coverage as NFR-I18N-001, including the Schedule 1 trip inspection forms.
**Verification:** String coverage report; review by a French-Canadian reviewer.
**Rationale:** Needed for the Canada region.
**Related:** FR-MOB-021, FR-CMP-025. Applies from P3.

#### NFR-I18N-003 — Units

**Statement:** The system shall store canonical units and display the tenant's preferred units.
**Measure:** Miles or kilometers, gallons or liters, °F or °C per tenant; no rounding drift on round trips.
**Verification:** Automated conversion tests.
**Rationale:** Canadian tenants use metric.
**Related:** DR-005, FR-TEN-005. Applies from P0 (settings) and P3 (metric launch).

#### NFR-I18N-004 — Currency

**Statement:** The system shall support USD and, from P3, Canadian dollars.
**Measure:** Money stored in minor units with ISO 4217 code; CAD pricing C$19, C$37 and C$55.
**Verification:** Automated tests; billing review.
**Rationale:** Canadian tenants pay in CAD.
**Related:** DR-004, FR-BIL-014. Applies from P0 (USD) and P3 (CAD).

### 14.12 Mobile and Offline (NFR-MOB)

#### NFR-MOB-001 — Offline window

**Statement:** The mobile app shall operate without connectivity for 72 hours.
**Measure:** After 72 hours offline, the app requires re-authentication before further sync.
**Verification:** Device test with network disabled.
**Rationale:** Rural and bay coverage is unreliable.
**Related:** FR-MOB-007, NFR-SEC-004. Applies from P0.

#### NFR-MOB-002 — Local cache

**Statement:** The mobile app shall cache the data a technician needs.
**Measure:** Up to 2,000 work orders, 20,000 parts records and 12 months of history for assigned assets.
**Verification:** Device storage test.
**Rationale:** Covers a large service center without a connection.
**Related:** FR-MOB-017. Applies from P0.

#### NFR-MOB-003 — Conflict policy

**Statement:** The sync protocol shall resolve conflicts deterministically.
**Measure:** Server-authoritative for status transitions; field-level last-writer-wins for free-text and coded fields; labor and parts entries append-only and never conflict.
**Verification:** Automated sync conflict suite.
**Rationale:** Labor and parts are financial records.
**Related:** FR-MOB-008. Applies from P0.

#### NFR-MOB-004 — Photos

**Statement:** The mobile app shall compress and upload photos in the background.
**Measure:** Up to 12 photos per work order line; each compressed to 4 MB or less.
**Verification:** Automated device test.
**Rationale:** Controls storage and upload time.
**Related:** FR-MOB-006, DR-018. Applies from P0.

#### NFR-MOB-005 — Supported OS

**Statement:** The mobile app shall support current and recent operating systems.
**Measure:** iOS 16 and later; Android 11 and later.
**Verification:** Device farm matrix.
**Rationale:** Matches rugged devices in the field.
**Related:** NFR-PERF-009. Applies from P0.

### 14.13 Data Retention (NFR-RET)

Retention requirements set minimum and maximum lifetimes. Section 15.5 holds the full schedule.

#### NFR-RET-001 — Work order retention

**Statement:** The system shall retain work orders and maintenance history for seven years after closure.
**Measure:** 7 years after work order closure.
**Verification:** Automated purge test; retention policy inspection.
**Rationale:** Supports cost analysis, warranty recovery and recordkeeping under 49 CFR 396.3.
**Related:** FR-WO-030, FR-CMP-018. Applies from P0.

#### NFR-RET-002 — DVIR retention

**Statement:** The system shall retain DVIRs and defect certifications beyond the regulatory minimum.
**Measure:** 3 years (the regulatory minimum is 3 months).
**Verification:** Automated purge test.
**Rationale:** Gives Compliance Officers such as P-04 a long defense window for audits.
**Related:** FR-CMP-002, FR-CMP-007. Applies from P0.

#### NFR-RET-003 — Annual inspection retention

**Statement:** The system shall retain annual inspection records for three years.
**Measure:** 3 years (the regulatory minimum is 14 months).
**Verification:** Automated purge test.
**Rationale:** Matches the DVIR period for a single audit pack range.
**Related:** FR-CMP-011, FR-CMP-012. Applies from P1.

#### NFR-RET-004 — Raw telematics retention

**Statement:** The system shall retain raw telematics messages for a bounded period and delete them afterwards.
**Measure:** 90 days hot in ClickHouse, then cold archive in Amazon S3 (Parquet, Iceberg tables) until 25 months after receipt, then deleted.
**Verification:** Lifecycle policy inspection; quarterly check that no raw message older than 25 months remains.
**Rationale:** Twenty-five months covers two full annual inspection cycles plus a quarter for investigation, without holding location data indefinitely.
**Related:** FR-TEL-021, NFR-PRIV-001, DR-030. Applies from P0.

#### NFR-RET-005 — Rollups and faults

**Statement:** The system shall retain normalized hourly signal rollups and fault events for seven years.
**Measure:** 7 years.
**Verification:** Retention policy inspection.
**Rationale:** Long-term trends feed lifecycle cost and replacement analysis.
**Related:** FR-FLT-009, FR-ANL-015. Applies from P0.

#### NFR-RET-006 — Audit log

**Statement:** The system shall keep the audit log immutable for seven years.
**Measure:** 7 years in Amazon S3 with Object Lock in compliance mode; UI visibility by plan: 90 days (Essentials), 1 year (Professional), 7 years plus export (Enterprise).
**Verification:** Object Lock configuration inspection; deletion attempt test.
**Rationale:** Audit evidence must survive administrator error.
**Related:** FR-TEN-015, NFR-CMP-001. Applies from P1.

#### NFR-RET-007 — Short-lived data

**Statement:** The system shall retain operational data for the short periods below.
**Measure:** Soft-deleted records recoverable for 30 days, then purged; notification delivery log 13 months; application logs 30 days hot and 1 year archive; traces 14 days.
**Verification:** Retention policy inspection.
**Rationale:** Limits storage cost and exposure.
**Related:** FR-NTF-012, DR-022, NFR-OBS-001. Applies from P0.

#### NFR-RET-008 — Tenant offboarding

**Statement:** The system shall export and then erase a tenant's data after contract end.
**Measure:** 90-day export window after contract end; hard delete within 30 days after the window; backups containing the tenant age out within 35 more days.
**Verification:** Offboarding test in staging; deletion certificate.
**Rationale:** Customers receive their data; the company does not keep it indefinitely.
**Related:** FR-TEN-009, FR-TEN-010, DR-023, DR-030. Applies from P1.

#### NFR-RET-009 — Records after disposal

**Statement:** The system shall keep maintenance records after an asset leaves the tenant's control.
**Measure:** At least 18 months after disposal, and never less than the seven-year work order rule in NFR-RET-001.
**Verification:** Automated purge test.
**Rationale:** Regulation requires records for 1 year and 6 months after disposal.
**Related:** FR-CMP-019, FR-AST-015. Applies from P1.

### 14.14 Maintainability and Operability (NFR-MAINT)

#### NFR-MAINT-001 — API versioning

**Statement:** The public API shall evolve without breaking integrations.
**Measure:** Backward-compatible changes within a major version; 12 months notice before deprecating a version.
**Verification:** Contract tests against the published OpenAPI 3.1 description.
**Rationale:** Customers such as P-08 maintain scheduled integrations.
**Related:** FR-INT-015, IR-024. Applies from P2.

#### NFR-MAINT-002 — Event schemas

**Statement:** Event schemas shall evolve backward-compatibly.
**Measure:** Avro schemas in Apicurio Registry; incompatible changes fail CI.
**Verification:** CI compatibility check.
**Rationale:** Consumers deploy at different times.
**Related:** DR-019. Applies from P0.

#### NFR-MAINT-003 — Feature flags

**Statement:** Every phased capability shall ship behind a feature flag.
**Measure:** Flags evaluated through OpenFeature and flagd; flag defaults documented per phase.
**Verification:** Inspection at each phase gate.
**Rationale:** Enables rollout to design partners and Limited Availability tenants first.
**Related:** NFR-AVL-003. Applies from P0.

#### NFR-MAINT-004 — Runbooks

**Statement:** Every paging alert shall link to a runbook.
**Measure:** 100% of paging alerts with a runbook reviewed in the last 6 months.
**Verification:** Alert rule lint.
**Rationale:** Reduces recovery time on call.
**Related:** NFR-OBS-003. Applies from P1.

### 14.15 Regulatory Record Integrity (NFR-CMP)

#### NFR-CMP-001 — Tamper evidence

**Statement:** The system shall make compliance records tamper-evident.
**Measure:** Hash-chained records for DVIRs, certifications and inspections; verification job runs daily and alerts on a break.
**Verification:** Automated tamper test.
**Rationale:** Auditors accept records they can verify.
**Related:** FR-CMP-017, DR-014 to DR-017. Applies from P0.

#### NFR-CMP-002 — Signatures

**Statement:** The system shall record who signed, when, on which device and where.
**Measure:** User, server timestamp, device identifier and location captured at signature.
**Verification:** Automated test; sample review.
**Rationale:** Needed for 49 CFR 396.11 and 396.13 evidence.
**Related:** FR-CMP-003, FR-MOB-024, DR-017. Applies from P0.

#### NFR-CMP-003 — Reproducibility

**Statement:** A compliance record shall render as originally submitted.
**Measure:** Forms are versioned; the stored version renders exactly after template changes.
**Verification:** Automated regression of archived records.
**Rationale:** Template edits must not change history.
**Related:** FR-CMP-001. Applies from P0.

#### NFR-CMP-004 — Audit pack format

**Statement:** Audit packs shall be a PDF plus CSV in a ZIP file.
**Measure:** One PDF summary, CSV per record type and original attachments.
**Verification:** Format conformance test.
**Rationale:** Auditors expect readable and machine-checkable evidence.
**Related:** FR-CMP-016, NFR-PERF-010. Applies from P1.

#### NFR-CMP-005 — Time source

**Statement:** The system shall use server time as the record time and keep device time.
**Measure:** Server timestamp authoritative; device timestamp and offset stored.
**Verification:** Automated test with skewed device clocks.
**Rationale:** Offline devices drift.
**Related:** DR-003, NFR-MOB-001. Applies from P0.

### 14.16 Usability (NFR-USE)

#### NFR-USE-001 — Technician onboarding

**Statement:** A technician shall be productive after brief training.
**Measure:** Productive after 30 minutes of training.
**Verification:** Usability test with new technicians.
**Rationale:** Supports SM-06 (80% of labor hours logged in mobile).
**Related:** FR-MOB-002 to FR-MOB-005. Applies from P0.

#### NFR-USE-002 — DVIR effort

**Statement:** A no-defect DVIR shall be quick to complete.
**Measure:** 3 minutes or less.
**Verification:** Timed usability test.
**Rationale:** P-05 does this twice a day.
**Related:** FR-CMP-010, FR-MOB-016. Applies from P0.

#### NFR-USE-003 — Task success

**Statement:** Users shall complete the top 10 tasks reliably.
**Measure:** At least 90% task success in usability tests.
**Verification:** Usability test each phase.
**Rationale:** Reduces support load (SM-15).
**Related:** NFR-ACC-001. Applies from P0.

## 15. Data Requirements

### 15.1 Data Principles

Six principles govern all data requirements. First, tenant data is isolated: every tenant-owned table carries `tenant_id` as the first column of its primary key. Second, records of work and compliance are append-only in effect: corrections create new versions, they do not overwrite history. Third, the platform stores canonical values (UTC, minor currency units, canonical units) and converts at display. Fourth, every number reported to a user can be traced to the records and rules behind it. Fifth, personal data is minimized and inventoried. Sixth, reference data has one owner, global or tenant.

### 15.2 Core Data Entities

The platform data model is organized around the entities below. Identifiers are ULIDs with a type prefix (for example `wo_01JB7Q…`). Human-facing numbers (`WO-000123`, `PO-000045`) come from per-tenant sequences. Timestamps are `timestamptz` in UTC, and each tenant and location has an IANA time zone. Money is integer minor units plus an ISO 4217 currency code.

Tenancy and identity entities (Tenant, Cell, Location, User, Role, RoleAssignment, ApiKey) live in the control plane and are owned by tenant-service, identity-service and authz-service. Asset entities (Asset, AssetClass, AssetGroup, MeterReading, Device, DeviceBinding) belong to asset-service. Maintenance entities (WorkOrder, WorkOrderLine, LaborEntry, PartLine, ServiceProgram, PmSchedule, PmDueItem) belong to workorder-service and pm-service. Inventory and purchasing entities (Part, StockLevel, InventoryTransaction, CycleCount, Vendor, PurchaseOrder, PoLine, Receipt, VendorInvoice) belong to inventory-service and purchasing-service. Telematics and fault entities (TelematicsConnection, Signal, FaultCode, FaultRule, FaultEvent) belong to telematics-ingest, telematics-normalizer and fault-service. Compliance entities (Dvir, Defect, AnnualInspection, ComplianceDocument, AuditPack) belong to compliance-service. Marketplace entities (VendorProfile, ServiceRequest, Quote, Rating) belong to marketplace-service. Commercial entities (Subscription, UsageRecord) belong to billing-service. Messaging and integration entities (Notification, NotificationPreference, WebhookEndpoint, IntegrationConnection, SyncJob, FuelTransaction, WarrantyClaim) belong to notification-service and integration-hub. MigrationRun belongs to migration-service and AuditEvent to audit-service.

| Entity | Prefix | Owning service | Notable data requirements |
| --- | --- | --- | --- |
| Tenant | `tnt_` | tenant-service | Status lifecycle; cell and region; time zone and currency (DR-003, DR-004) |
| Asset | `ast_` | asset-service | Unit number unique per tenant; VIN validated (DR-006); status history (DR-010) |
| MeterReading | `mtr_` | asset-service | Source and provenance; rejection reason (DR-008, DR-009) |
| DeviceBinding | `dvb_` | asset-service | Validity range, no gaps or overlaps (DR-021) |
| WorkOrder | `wo_` | workorder-service | Tenant-numbered; cost snapshot at close (DR-002, DR-011) |
| WorkOrderLine | `wol_` | workorder-service | VMRS codes with version (DR-007) |
| InventoryTransaction | `itx_` | inventory-service | Immutable ledger (DR-012, DR-013) |
| Signal | ClickHouse row | telematics-normalizer | Canonical schema (DR-019) |
| FaultCode | `fcd_` | fault-service | Versioned global catalog (DR-020) |
| Dvir | `dvr_` | compliance-service | 49 CFR 396.11 content (DR-014) |
| Defect | `dfc_` | compliance-service | Certification content (DR-015) |
| AnnualInspection | `ain_` | compliance-service | 396.17 and 396.21 content (DR-016) |
| AuditEvent | `aud_` | audit-service | Immutable, 7 years (NFR-RET-006) |
| MigrationRun | `mig_` | migration-service | Mapping tables (DR-024) |

### 15.3 Data Requirements (DR-001 – DR-030)

Data requirements are stated as short entries with a rule and, where useful, the functional requirements they support. Identifiers DR-031 to DR-060 are reserved for later releases.

#### DR-001 — Tenant-scoped identifiers
Every tenant-owned record shall have a globally unique ULID with a type prefix, and every tenant-owned table shall use `tenant_id` as the first column of its primary key. Row-Level Security policies shall reference that column. Supports NFR-TEN-001.

#### DR-002 — Per-tenant human-readable numbering
Work orders, purchase orders and similar documents shall receive a human-readable number (`WO-000123`, `PO-000123`) from a per-tenant sequence. Numbers shall not be reused, even after cancellation, and gaps from rollbacks are permitted. Supports FR-WO-001 and FR-PUR-002.

#### DR-003 — UTC timestamps with tenant and location time zones
All timestamps shall be stored as UTC `timestamptz`. Each tenant and each location shall carry an IANA time zone used for display, scheduling windows, quiet hours and nightly jobs. Device-reported time shall be kept alongside server time (NFR-CMP-005).

#### DR-004 — Money in minor units with currency
Monetary values shall be stored as integer minor units with an ISO 4217 currency code. Rates, costs and prices shall never be stored as floating point. Rounding shall follow documented per-line rules. Supports NFR-I18N-004.

#### DR-005 — Units of measure storage
Distances shall be stored in miles, volumes in US gallons and temperatures in °F as canonical units, with the unit recorded on each reading. Display conversion to kilometers, liters and °C shall follow tenant settings. Supports NFR-I18N-003.

#### DR-006 — VIN validation
A VIN shall be 17 characters, exclude the letters I, O and Q, and pass the check digit calculation for North American vehicles. A VIN shall be unique per tenant among active assets. Failures shall return a specific message, and a user with permission may override the check digit for legacy vehicles with a reason.

#### DR-007 — VMRS code sets and versions
VMRS system, assembly, component, reason-for-repair and work-accomplished codes shall be stored as reference data with a version identifier. Work order lines shall record the code values as chosen and the version in force, so reports remain stable when the code set updates. Tenants may add local codes that never collide with standard ones.

#### DR-008 — Meter reading provenance
Every meter reading shall record its source (telematics, DVIR, fuel, manual, work order), observation time, receipt time, source reference and rejection status with reason. Consolidated meter history shall show all sources.

#### DR-009 — Meter monotonicity and rollback handling
Odometer values shall be non-decreasing in observation time. Readings that decrease, or that imply more than 1,000 miles per day, shall be rejected and kept with a reason; engine hours implying more than 24 per day shall be rejected. A genuine rollback, such as a replaced cluster, shall be recorded as a meter adjustment with an offset by an authorized user. Supports FR-AST-008.

#### DR-010 — Asset status history
Every change to an asset's status (active, in_shop, out_of_service, inactive, disposed) shall be recorded with actor, time and reason. History shall be append-only.

#### DR-011 — Work order cost snapshot at close
When a work order closes, the platform shall store a snapshot of labor, parts and outside costs at the unit costs then in force. Later changes to labor rates or part costs shall not alter closed work orders. Reopening supersedes the snapshot with a new version. Supports FR-WO-010 and FR-WO-011.

#### DR-012 — Inventory ledger immutability
Inventory transactions shall be immutable. Corrections shall be new transactions (adjustments or reversals) referencing the original. Stock levels shall be derivable by summing the ledger.

#### DR-013 — WAC recalculation rules
Weighted average cost shall be recalculated on each receipt as (on-hand value + receipt value) divided by (on-hand quantity + receipt quantity). Issues shall use the current WAC and shall not change it. Late receipts back-dated by more than a day shall trigger a documented recalculation job with an audit entry.

#### DR-014 — DVIR record content per 49 CFR 396.11
A DVIR shall record the vehicle, the driver, date and time, location, odometer, type (pre-trip or post-trip), each inspection item inspected, defects with severity and photos, the template version, and the driver's signature. A no-defect DVIR shall record that no defects were found.

#### DR-015 — Defect certification content
A defect certification shall record the defect, the certifier and qualification, whether the defect was repaired or was found not to need repair, the work order reference, the date and time, signature artifact and, where applicable, the driver's acknowledgment.

#### DR-016 — Annual inspection record content per 396.17/396.21
An annual inspection record shall record the vehicle, inspection date, inspector name and qualification, items inspected, result, defects, report document and expiry date.

#### DR-017 — Signature artefacts
A signature shall be stored as a record containing the signer, timestamp, device, location, method (drawn or attested), and a hash binding it to the signed content. Signature images shall be retained for the life of the record.

#### DR-018 — Attachment storage and virus scanning
Attachments shall be stored in S3 under per-tenant prefixes with per-tenant data keys. Each upload shall be scanned for malware before it is available; infected files shall be quarantined and the uploader notified. File types and sizes shall be limited per attachment category.

#### DR-019 — Signal canonical schema
Every telematics reading shall be normalized into the canonical Signal schema: tenant, asset, device, vendor, signal type (position, meter, engine, fault, ignition), observation time, receipt time and typed payload columns. Changes shall follow NFR-MAINT-002.

#### DR-020 — Fault code catalog versioning
The global fault code catalog (J1939 SPN and FMI, OBD-II codes, OEM codes) shall be versioned. Fault events shall reference the catalog version in force at first sight. Tenant severity rules shall be stored separately from the catalog.

#### DR-021 — Telematics device binding history
Device bindings shall carry valid-from and valid-to times. A device shall have at most one active binding at a time, and an asset at most one active device per vendor. Historical signals shall resolve to the asset bound at observation time.

#### DR-022 — Soft delete and restore
Records deleted by users shall be soft-deleted, recoverable for 30 days, then purged. Compliance records and ledger entries cannot be deleted by users.

#### DR-023 — Tenant data export format
A tenant export shall use JSON Lines for entity data, CSV for tabular convenience files, and the original attachments, with a manifest listing counts and checksums.

#### DR-024 — Classic migration mapping tables
Each migration run shall keep mapping tables from Classic identifiers to platform identifiers for assets, work orders, parts, vendors and users, retained for the rollback window and for reconciliation.

#### DR-025 — Reference data ownership
Reference data shall be marked global (fault codes, VMRS code sets, VIN decoding data, regulatory form templates) or tenant (asset classes, service programs, parts, local codes). Global data is changed only by Tidewater staff through reviewed releases.

#### DR-026 — Analytics data model and freshness
Analytics marts shall be built from domain events and shall carry a freshness watermark per mart. Reports shall display that watermark. Marts for financial reports shall be rebuilt nightly.

#### DR-027 — Personal data inventory
The company shall maintain an inventory of personal data fields (names, emails, phone numbers, driver identifiers, locations tied to drivers), each with purpose, owner, retention and subprocessors.

#### DR-028 — Data quality rules and alerts
The platform shall run data quality checks for required fields, valid ranges, referential integrity and duplicates, and shall alert tenant administrators when a rule fails above threshold.

#### DR-029 — Data lineage for reported metrics
Every metric in a report shall be traceable to its source records and calculation version, and users shall be able to drill from a figure to the records.

#### DR-030 — Deletion and purge verification
Purge jobs for retention and offboarding shall record what was removed and shall be verified by a scan for orphaned data. A deletion certificate shall be available to the tenant after offboarding.

### 15.4 Data Quality

Data quality is a shared responsibility. The platform enforces validation at entry (DR-006, DR-009), at import (FR-AST-002, FR-INV-021, FR-MIG-004) and in the background (DR-028). Quality indicators are shown to tenant administrators: percent of assets with a valid VIN, percent of active assets with a meter reading in the last 7 days, percent of connected vehicles with a current device binding, and count of unmatched devices. The company targets at least 98% of active powered assets with a meter reading in the last 7 days among telematics-connected tenants. Rejections and corrections are logged so that a user can see why a value was refused.

### 15.5 Data Lifecycle and Retention Schedule

The schedule below restates the retention periods in section 14.13.

| Data | Retention | Related |
| --- | --- | --- |
| Work orders and maintenance history | 7 years after work order closure | NFR-RET-001 |
| DVIRs and defect certifications | 3 years (regulatory minimum 3 months) | NFR-RET-002 |
| Annual inspection records | 3 years (regulatory minimum 14 months) | NFR-RET-003 |
| Asset maintenance records after disposal | 18 months after the asset leaves the tenant's control, never less than the 7-year work order rule | NFR-RET-009 |
| Raw telematics messages | 90 days hot in ClickHouse, then cold archive in S3 (Parquet, Iceberg) until 25 months after receipt, then deleted | NFR-RET-004 |
| Normalized signal hourly rollups | 7 years | NFR-RET-005 |
| Fault events | 7 years | NFR-RET-005 |
| Audit log | 7 years, immutable (S3 Object Lock, compliance mode) | NFR-RET-006 |
| Notification delivery log | 13 months | NFR-RET-007 |
| Application logs | 30 days hot, 1 year archive | NFR-RET-007 |
| Traces | 14 days | NFR-RET-007 |
| Soft-deleted records | Recoverable for 30 days, then purged | NFR-RET-007, DR-022 |
| Tenant offboarding | 90-day export window after contract end, hard delete within 30 days, backups age out within 35 more days | NFR-RET-008 |
| Marketplace vendor profile after closure | 7 years (financial records) | FR-MKT-001 |

## 16. Integration Interface Requirements

### 16.1 Interface Principles

Every integration shall use authenticated, encrypted transport (NFR-SEC-001); store credentials only in managed secret stores (NFR-SEC-012); be idempotent so retries cannot create duplicates; expose connection health to tenant administrators (NFR-OBS-004); and write to the integration audit trail (FR-INT-020). Each IR entry names its protocol, authentication, format, cadence, volumes, error handling and Tidewater owner (squad). Vendor names, devices and systems are those under contract or in the design partner pipeline.

### 16.2 Telematics Vendor Interfaces (IR-001 – IR-007)

#### IR-001 — Keelson MQTT topic and payload contract
**Protocol and auth:** MQTT 3.1.1 over TLS direct to Tidewater's EMQX 5 broker; per-device client certificates issued at provisioning. **Format:** JSON on topics `kt400/{device_id}/position`, `/engine` and `/fault`. **Cadence:** position every 30 s when moving and every 15 minutes parked; engine snapshot every 60 s; faults immediately. **Volume:** about 2,800 records per connected vehicle per day; 40% of the connected base by 2028. **Errors:** QoS 1 with device-side buffering for 72 hours; malformed payloads go to a dead-letter topic with an alert above 0.1%. **Owner:** Signals squad (telematics-ingest). Supports FR-TEL-002.

#### IR-002 — Keelson device provisioning API
**Protocol and auth:** HTTPS REST with OAuth 2.0 client credentials. **Format:** JSON. **Cadence:** on demand when an account is connected and when devices are added. **Volume:** up to a few thousand devices for an initial tenant sync. **Errors:** 429 and 5xx retried with exponential backoff; partial failures listed in the connection screen. **Owner:** Signals squad. Supports FR-TEL-001 and FR-TEL-023.

#### IR-003 — Brightwater webhook contract and signature
**Protocol and auth:** HTTPS webhook push from Brightwater cloud to `ingest.tidewater.app`, verified by HMAC signature header and an IP allowlist. **Format:** JSON batches of up to 500 records. **Cadence:** every 60 s; about 1,400 records per connected vehicle per day; 30% of the connected base. **Errors:** Tidewater returns 2xx only after the batch is durably written; non-2xx triggers Brightwater retries; invalid signatures are rejected and logged. **Owner:** Signals squad. Supports FR-TEL-003.

#### IR-004 — Brightwater replay API
**Protocol and auth:** HTTPS REST pull with OAuth 2.0. **Format:** JSON, windowed by time range. **Cadence:** on demand after an outage, up to 24 hours of history per request. **Volume:** replay rate bounded to the 50,000 messages per second design limit (NFR-SCAL-002). **Errors:** missing windows are tracked and retried until complete. **Owner:** Signals squad. Supports FR-TEL-017.

#### IR-005 — Gannet polling API, cursor and rate limits
**Protocol and auth:** REST pull with a per-tenant API key held in Secrets Manager. **Format:** JSON with cursor-based pagination. **Cadence:** each tenant account polled every 120 s; about 700 records per connected vehicle per day; 15% of the connected base; P1. **Rate limits:** Gannet allows 60 requests per minute per account; the poller shall stay under 50% of the limit and back off on 429. **Errors:** cursor persisted after each durable write so no gaps occur. **Owner:** Signals squad. Supports FR-TEL-004.

#### IR-006 — Ridgeback RBP v3 framing
**Protocol and auth:** proprietary binary protocol RBP v3 over TLS TCP to Tidewater's ingest edge; mutual authentication with device certificates. **Format:** length-prefixed frames with CRC; decoded to canonical Signals. **Cadence:** every 10 s when moving; about 5,200 records per connected vehicle per day; 10% of the connected base; P3. **Errors:** invalid frames are counted and dropped; devices resend unacknowledged frames. **Owner:** Signals squad. Supports FR-TEL-005.

#### IR-007 — Northline OEM Connect webhook
**Protocol and auth:** HTTPS webhook JSON with a shared signing secret. **Cadence:** faults immediately; position every 5 minutes; odometer and engine hours daily; about 350 records per connected vehicle per day; 5% of the connected base; P3. **Errors:** same acknowledgment rules as IR-003. **Owner:** Signals squad. Supports FR-TEL-006.

### 16.3 Finance and ERP Interfaces (IR-008 – IR-010)

#### IR-008 — Ledgerline ERP REST API, OAuth 2.0
**Protocol and auth:** HTTPS REST; OAuth 2.0 authorization code with refresh. **Format:** JSON journal entries, vendor invoices and purchase orders. **Cadence:** nightly export after the 02:00 local financial build, plus on-demand retry. **Volume:** up to tens of thousands of lines per night for XL tenants. **Errors:** each record has an idempotency reference; failures are retried three times and then appear on the sync job screen (FR-INT-006). **Owner:** Integrations squad. Supports FR-INT-002 and FR-PUR-017. P1.

#### IR-009 — Bookwright Online OAuth REST
**Protocol and auth:** HTTPS REST with OAuth 2.0. **Format:** JSON bills and journal entries mapped to GL accounts. **Cadence:** nightly. **Errors:** rate limit responses back off; unmapped accounts block the record and notify the administrator. **Owner:** Integrations squad. Supports FR-INT-003. P1.

#### IR-010 — Quarry Financials SFTP CSV layout
**Protocol and auth:** SFTP with key-based authentication to the customer's endpoint. **Format:** CSV with header, UTF-8, comma-delimited, ISO dates; one file per export type per night. **Cadence:** nightly. **Errors:** file checksums; failed uploads retried hourly for 24 hours. **Owner:** Integrations squad. Supports FR-INT-004. P2.

### 16.4 Fuel, Warranty and Parts Interfaces (IR-011 – IR-016)

#### IR-011 — FuelPath daily SFTP file
**Protocol and auth:** SFTP pull with key authentication. **Format:** CSV, one file per day. **Cadence:** daily by 06:00 UTC. **Volume:** up to 50,000 transactions per day across tenants. **Errors:** files processed once by checksum; unmatched cards go to a review queue (FR-INT-009). **Owner:** Integrations squad. Supports FR-INT-007. P2.

#### IR-012 — Meridian Fleet Card REST API, every 4 hours
**Protocol and auth:** HTTPS REST with OAuth 2.0 client credentials. **Format:** JSON transactions with cursor. **Cadence:** every 4 hours. **Errors:** duplicate transactions detected by transaction id. **Owner:** Integrations squad. Supports FR-INT-008. P2.

#### IR-013 — Northline Trucks warranty portal API
**Protocol and auth:** HTTPS REST with OAuth 2.0. **Format:** JSON coverage lookups by VIN and claim submissions with attachments. **Cadence:** on demand; claim status polled hourly. **Errors:** rejected claims return reason codes stored on the WarrantyClaim. **Owner:** Integrations squad. Supports FR-INT-011 (lookup, P2) and FR-INT-012 (claims, P3).

#### IR-014 — Corvane Engines claim API
**Protocol and auth:** HTTPS REST with API key and mutual TLS. **Format:** JSON claims. **Cadence:** on demand; status polled every 4 hours. **Errors:** retry on 5xx; client errors surface to the claim owner. **Owner:** Integrations squad. Supports FR-INT-013. P3.

#### IR-015 — Axlewright cXML punchout
**Protocol and auth:** cXML 1.2 PunchOutSetupRequest over HTTPS with shared secret. **Format:** cXML; returned carts become draft PO lines. **Cadence:** on demand. **Errors:** timeouts after 30 s show a retry prompt; invalid carts are discarded. **Owner:** Integrations squad. Supports FR-INT-014. P3.

#### IR-016 — VIN decoding service
**Protocol and auth:** HTTPS REST to a VIN decoding provider; API key. **Format:** JSON with make, model, year, GVWR, fuel type and engine. **Cadence:** on asset create and bulk import; results cached by the first 11 VIN characters. **Volume:** up to 10,000 decodes in a bulk import; the import completes within NFR-PERF-010. **Errors:** provider failure falls back to manual entry without blocking asset creation. **Owner:** Platform squad (asset-service). Supports FR-AST-003. P0.

### 16.5 Platform Service Providers (IR-017 – IR-023)

#### IR-017 — Stripe Billing
**Protocol and auth:** HTTPS REST and signed webhooks; restricted API keys. **Format:** JSON customers, subscriptions, usage records and invoices. **Cadence:** usage reported daily; webhooks processed within seconds. **Errors:** webhook signature verification; idempotency keys on writes; failed payment events drive dunning (FR-BIL-010). No card data enters Tidewater systems. **Owner:** Platform squad (billing-service). P1.

#### IR-018 — Stripe Connect
**Protocol and auth:** Express accounts for marketplace vendors; platform keys. **Format:** JSON accounts, transfers and payouts. **Cadence:** per invoice payment. **Errors:** payout failures notify the vendor; the 2.5% transaction fee, capped at $250 per invoice, is collected on transfer. **Owner:** Marketplace squad. Supports FR-MKT-016 and FR-MKT-017. P3.

#### IR-019 — Auth0 and customer IdPs
**Protocol and auth:** OIDC and SAML 2.0 enterprise connections through Auth0; customer IdPs such as the city's identity provider at Harlow Bay. **Format:** standard assertions and ID tokens with claims for email and subject. **Errors:** a clear sign-in error page, and a break-glass password login for Tenant Owners. **Owner:** Platform squad (identity-service). Supports FR-IAM-003 and FR-IAM-004. P1.

#### IR-020 — SCIM 2.0 server
**Protocol and auth:** SCIM 2.0 over HTTPS served by identity-service with bearer tokens per tenant. **Format:** Users and Groups resources, PATCH supported. **Cadence:** per customer IdP. **Errors:** RFC 7644 error responses; deactivation revokes sessions within 1 minute. **Owner:** Platform squad. Supports FR-IAM-005. P2; Enterprise plan.

#### IR-021 — Amazon SES email
**Protocol and auth:** SES API with IAM roles. **Format:** MIME with localized templates. **Cadence:** event-driven; dispatch within 2 minutes (NFR-PERF-011). **Errors:** bounce and complaint feedback suppress future sends and are shown in the delivery log. **Owner:** Platform squad (notification-service). P0.

#### IR-022 — Twilio SMS
**Protocol and auth:** Programmable Messaging REST with API key. **Format:** text messages with status callbacks. **Cadence:** event-driven; included volume 1,000 (Essentials), 5,000 (Professional), 25,000 (Enterprise) per month, overage $0.02 per message. **Errors:** failed numbers marked undeliverable. **Owner:** Platform squad. P1.

#### IR-023 — FCM and APNs push
**Protocol and auth:** FCM HTTP v1 with service account; APNs token-based. **Format:** JSON payloads with deep links. **Cadence:** event-driven; dispatch within 30 s. **Errors:** invalid tokens pruned. **Owner:** Platform squad. Supports FR-NTF-003. P1.

### 16.6 Tidewater Public Interfaces (IR-024 – IR-025)

#### IR-024 — Tidewater public REST API contract
**Protocol and auth:** REST at `api.tidewater.app/v1`, OpenAPI 3.1, JSON; OAuth 2.0 client credentials and scoped API keys. **Limits:** 120 requests per minute (Essentials, read-only), 600 (Professional) and 1,200 (Enterprise) with rate limit headers. **Pagination:** cursor-based, default page size 50, maximum 500. **Idempotency:** `Idempotency-Key` honored for 24 hours on POST. **Errors:** RFC 9457 problem details. **Owner:** Integrations squad. Supports FR-INT-015 and FR-INT-016. P2.

#### IR-025 — Tidewater webhook contract
**Protocol and auth:** HTTPS POST of CloudEvents-style JSON signed with HMAC-SHA256 (NFR-SEC-011). **Limits:** 10 endpoints (Professional) and 50 (Enterprise). **Retries:** exponential backoff, 12 attempts over 24 hours, then the endpoint is disabled and administrators are notified. **Errors:** delivery log per attempt. **Owner:** Platform squad (notification-service). Supports FR-INT-017 and FR-NTF-013. P2.


## 17. Release Phasing

This section turns the capability register in sections 9 through 13 into a delivery plan. Four release phases take Tidewater Fleet Platform from five design partners to open sale in the United States and Canada, and a separate sunset plan retires Tidewater Classic by 2028-06-30. Every functional requirement carries exactly one phase code (P0 to P3) in its register entry; this section groups those 350 requirements by phase, states the exit criteria that prove each phase did its job, and explains the rollout mechanics (feature flags, cells, canary deployments) that make phased delivery safe. Launch readiness criteria, which gate entry to each phase, are in section 22.

### 17.1 Phasing Principles

The phase plan follows seven principles. They resolve disputes about whether a requirement belongs in an earlier or later phase, and the Product, Engineering and Customer Success leads (Priya Ramanathan, Marcus Lindqvist and Rosalind Mbeki) apply them when the register changes.

1. **Close the loop first.** The first phase must prove the whole loop from vehicle signal to repair to compliance record, even if each step is basic. P0 therefore includes assets, work orders, preventive maintenance, mobile, DVIR, two telematics vendors and basic faults, but only single-location inventory and no purchasing. A thin end-to-end loop teaches more than a deep slice of one capability.
2. **Design partners before volume.** Each phase widens the audience only after the previous audience has run on it for a measurable period. P0 serves 5 design partners, P1 serves 40 tenants, P2 opens sale, and P3 opens sale in two countries.
3. **Migration tooling ships before migration volume.** Classic migration (FR-MIG-001 to FR-MIG-010) is a P1 deliverable and Wave 1 of the migration (25 customers) starts only after the tooling has passed its trial-migration gate (EXIT-P1-05). Goal G-01 (migrate at least 85% of Classic customers, 180 of 212, by 2028-06-30) depends on this ordering.
4. **Regulatory records are never deferred behind convenience features.** DVIR, defect certification, immutable record history and maintenance recordkeeping (FR-CMP-001 to FR-CMP-010, FR-CMP-017, FR-CMP-018) are P0 because the design partners that run DOT-regulated fleets cannot go live without them. Goal G-06 (zero DOT audit findings attributable to missing platform records) is not negotiable by phase.
5. **Money moves last.** Anything that moves customer money or depends on a payment partner lands late: Stripe Billing in P1 (billing the tenants themselves), marketplace quotes without payments in P2, and marketplace payments through Stripe Connect in P3 (FR-MKT-016 and FR-MKT-017).
6. **One new vendor integration per phase boundary where possible.** Each telematics vendor is a separate adapter with its own failure modes. Keelson and Brightwater arrive in P0, Gannet in P1 (moved from P0 in document version 1.4), and Ridgeback and Northline in P3. Spreading them lets the Signals squad harden the normalizer before the next vendor adds load.
7. **Every phased capability sits behind a flag.** NFR-MAINT-003 requires a feature flag for every phased capability, so that a phase boundary is a configuration change per tenant and not a code branch. Section 17.8 describes the flag model.

Two further rules govern changes to the plan. A requirement may move later without a document revision if its priority is Should or Could and the VP Product records the reason in the revision history. A Must requirement may move only with the written agreement of the CTO and, when the move affects a goal in section 4, the CEO. Version 1.3 of this document moved marketplace payments to P3 and version 1.4 moved Gannet from P0 to P1; both followed this rule.

### 17.2 Phase Overview and Timeline

Tidewater delivers in four phases. Dates are fixed by the company plan: each phase has a code-complete date four weeks before launch, and the hardening period between them is reserved for the readiness criteria in section 22.1.

| Phase | Name | Code complete | Launch | Audience | New FRs | Cumulative FRs |
| --- | --- | --- | --- | --- | --- | --- |
| P0 | Private Alpha | 2026-12-14 | 2027-01-11 | 5 design partners | 129 | 129 |
| P1 | Limited Availability | 2027-03-08 | 2027-04-05 | 40 tenants (at least 25 Classic migrations) | 123 | 252 |
| P2 | General Availability (US) | 2027-06-14 | 2027-07-12 | Open sale | 77 | 329 |
| P3 | Expansion | 2027-10-04 | 2027-11-01 | Open sale, US and Canada | 21 | 350 |

The requirement counts by area and phase are as follows. The totals match the planned counts in section 5.1 and the FR ranges in sections 9 through 13.

| Area | P0 | P1 | P2 | P3 | Total |
| --- | --- | --- | --- | --- | --- |
| Asset registry (FR-AST) | 13 | 3 | 2 | 0 | 18 |
| Work orders (FR-WO) | 21 | 6 | 3 | 0 | 30 |
| Preventive maintenance (FR-PM) | 12 | 7 | 2 | 1 | 22 |
| Parts inventory (FR-INV) | 11 | 10 | 3 | 2 | 26 |
| Purchasing (FR-PUR) | 0 | 13 | 5 | 2 | 20 |
| Technician mobile (FR-MOB) | 17 | 4 | 2 | 1 | 24 |
| Telematics ingest (FR-TEL) | 11 | 7 | 4 | 2 | 24 |
| Fault management (FR-FLT) | 10 | 4 | 2 | 0 | 16 |
| Compliance (FR-CMP) | 14 | 11 | 2 | 1 | 28 |
| Marketplace (FR-MKT) | 0 | 0 | 18 | 4 | 22 |
| Analytics and reporting (FR-ANL) | 4 | 9 | 8 | 3 | 24 |
| Integrations (FR-INT) | 1 | 6 | 12 | 3 | 22 |
| Tenant administration (FR-TEN) | 3 | 9 | 3 | 1 | 16 |
| Identity and access (FR-IAM) | 8 | 5 | 5 | 0 | 18 |
| Billing and subscription (FR-BIL) | 0 | 12 | 3 | 1 | 16 |
| Notifications (FR-NTF) | 4 | 7 | 3 | 0 | 14 |
| Classic migration (FR-MIG) | 0 | 10 | 0 | 0 | 10 |
| **Total** | **129** | **123** | **77** | **21** | **350** |

By priority, P0 holds 125 Must and 4 Should requirements; P1 holds 81 Must and 42 Should; P2 holds 32 Must, 35 Should and 10 Could; P3 holds 8 Must, 4 Should and 9 Could. The Could items are the first candidates for descoping if a phase is at risk (section 17.1, closing paragraph).

Other fixed dates that shape the plan are SOC 2 Type I by 2027-03-31, the SOC 2 Type II observation window from 2027-04-01 to 2027-09-30 with the report by 2027-11-15 (NFR-SEC-009), the pre-GA third-party penetration test in 2027-05 (NFR-SEC-008), the end of Classic new sales on 2027-07-12, and the Classic sunset on 2028-06-30.

Figure 17-1 shows the phases, code-complete dates, SOC 2 milestones, the four migration waves and the Classic sunset on one timeline.

```mermaid
gantt
    title Figure 17-1: Tidewater release phases, SOC 2 milestones, migration waves and Classic sunset
    dateFormat YYYY-MM-DD
    axisFormat %Y-%m
    section Release phases
    P0 build to code complete       :p0b, 2026-06-01, 2026-12-14
    P0 hardening                    :p0h, 2026-12-14, 2027-01-11
    P0 Private Alpha (5 partners)   :p0, 2027-01-11, 2027-04-05
    P1 build to code complete       :p1b, 2027-01-11, 2027-03-08
    P1 hardening                    :p1h, 2027-03-08, 2027-04-05
    P1 Limited Availability         :p1, 2027-04-05, 2027-07-12
    P2 build to code complete       :p2b, 2027-04-05, 2027-06-14
    P2 hardening                    :p2h, 2027-06-14, 2027-07-12
    P2 General Availability (US)    :p2, 2027-07-12, 2027-11-01
    P3 build to code complete       :p3b, 2027-07-12, 2027-10-04
    P3 hardening                    :p3h, 2027-10-04, 2027-11-01
    P3 Expansion (US and Canada)    :p3, 2027-11-01, 2028-06-30
    section Security and compliance
    SOC 2 Type I report             :milestone, soc1, 2027-03-31, 0d
    Pre-GA penetration test         :pen, 2027-05-03, 2027-05-28
    SOC 2 Type II observation window:soc2w, 2027-04-01, 2027-09-30
    SOC 2 Type II report            :milestone, soc2, 2027-11-15, 0d
    section Classic migration
    Wave 1 (25 customers)           :w1, 2027-04-05, 2027-06-30
    Wave 2 (80 customers)           :w2, 2027-07-01, 2027-12-31
    Wave 3 (75 customers)           :w3, 2028-01-01, 2028-05-31
    Stragglers                      :w4, 2028-06-01, 2028-06-30
    Classic new sales stop          :milestone, nss, 2027-07-12, 0d
    Classic sunset                  :milestone, sun, 2028-06-30, 0d
    Classic read-only access ends   :milestone, ro, 2028-09-30, 0d
```

### 17.3 P0 Private Alpha (2027-01-11)

**Purpose.** Prove the closed loop from vehicle signal to repair to compliance record with real fleets, and give the technician mobile app and the DVIR flow their hardest test: gloves, bays without Wi-Fi and weak LTE.

**Audience.** Five design partners, onboarded by sales-led provisioning (FR-TEN-002) into the first cell, `use2-c01`: Cardinal Freight Lines (Columbus, Ohio; 640 tractors, 1,100 trailers, 4 shops), City of Harlow Bay Public Works (Harlow Bay, Michigan; 380 vehicles plus 95 pieces of heavy equipment, 2 shops), Pinecrest Electric Cooperative (Pinecrest, Georgia; 910 vehicles including 260 bucket and digger-derrick trucks, 6 service centers), Mesa Verde Distribution (Tucson, Arizona; 210 straight trucks, 1 shop) and Lakeshore Waste Services (Kenosha, Wisconsin; 155 refuse trucks, 1 shop). Three of the five (Cardinal, Harlow Bay and Mesa Verde) are Classic customers and are the first three entries in Wave 1 of the migration; during P0 they run the Platform in parallel with Classic and nothing is migrated. Pinecrest and Lakeshore are not Classic customers.

**Scope summary.** Assets, work orders, preventive maintenance, single-location inventory, the technician mobile app with offline operation, DVIR, Keelson and Brightwater telematics, basic faults, standard reports, tenant administration and the built-in roles. P0 contains 129 requirements, of which 125 are Must. There are no purchasing, billing, SSO, notification push or SMS features in P0; design partners are invoiced outside the Platform under their design partner agreements, and sign in with email and password plus multi-factor authentication (FR-IAM-001, FR-IAM-002).

**In-scope requirements by area.**

| Area | New in this phase | Count |
| --- | --- | --- |
| Asset registry (FR-AST) | FR-AST-001 Create and edit an asset (M); FR-AST-002 Bulk import assets from CSV (M); FR-AST-003 Decode VIN to populate make, model and year (S); FR-AST-004 Define asset classes (M); FR-AST-006 Track asset lifecycle status (M); FR-AST-007 Record manual meter readings (M); FR-AST-008 Validate meter readings and reject outliers (M); FR-AST-009 Show consolidated meter history (S); FR-AST-010 Bind telematics devices to assets (M); FR-AST-011 Assign assets to a home location (M); FR-AST-012 Attach documents and photos to an asset (S); FR-AST-013 Track non-powered assets and equipment (M); FR-AST-017 Search and filter assets (M) | 13 |
| Work orders (FR-WO) | FR-WO-001 Create a work order manually (M); FR-WO-002 Add VMRS-coded lines to a work order (M); FR-WO-003 Enforce the work order status lifecycle (M); FR-WO-004 Record hold reasons (M); FR-WO-005 Assign technicians to work order lines (M); FR-WO-006 Log labor on a work order line (M); FR-WO-007 Issue parts to a work order line (M); FR-WO-008 Record complaint, cause and correction (M); FR-WO-009 Capture meter readings at open and completion (M); FR-WO-010 Roll up work order cost (M); FR-WO-011 Close a work order after supervisor review (M); FR-WO-013 Create work orders from PM due items (M); FR-WO-014 Create work orders from DVIR defects (M); FR-WO-015 Create work orders from fault events (M); FR-WO-018 Track downtime per work order (M); FR-WO-019 Set an asset out of service from a work order (M); FR-WO-024 Attach photos and files to work orders (M); FR-WO-026 Print a work order or save it as PDF (M); FR-WO-027 Search, filter and save work order views (M); FR-WO-029 Labor rates by location and technician (M); FR-WO-030 Work order history per asset (M) | 21 |
| Preventive maintenance (FR-PM) | FR-PM-001 Define service programs (M); FR-PM-002 Define PM schedules with meter and time intervals (M); FR-PM-003 Apply service programs to asset classes and assets (M); FR-PM-004 Calculate PM due points (M); FR-PM-005 Recalculate due points on new meter readings (M); FR-PM-006 Apply due-soon and overdue thresholds (M); FR-PM-007 Generate PM work orders automatically (M); FR-PM-010 Skip or defer a PM with a reason (M); FR-PM-011 Record PM completion and reset the interval (M); FR-PM-012 Calculate PM on-time compliance (M); FR-PM-016 PM task checklists with pass and fail results (M); FR-PM-020 Notify on PM due and overdue (M) | 12 |
| Parts inventory (FR-INV) | FR-INV-001 Maintain the parts catalog (M); FR-INV-003 Track stock by location and bin (M); FR-INV-004 Reserve parts for a work order (M); FR-INV-005 Issue parts to work orders (M); FR-INV-006 Return parts from work orders (M); FR-INV-007 Weighted average costing (M); FR-INV-012 Inventory adjustments with reason codes (M); FR-INV-021 Bulk import parts and opening balances (M); FR-INV-022 Search parts by number, description and VMRS code (M); FR-INV-024 Negative stock policy (M); FR-INV-025 Inventory transaction ledger (M) | 11 |
| Technician mobile (FR-MOB) | FR-MOB-001 Sign in on mobile with SSO or password (M); FR-MOB-002 Show my assigned work for today (M); FR-MOB-003 Work order detail on mobile (M); FR-MOB-004 Start and stop a labor timer (M); FR-MOB-005 Log parts used by scan or search (M); FR-MOB-006 Capture photos and attach them to lines (M); FR-MOB-007 Work offline for up to 72 hours (M); FR-MOB-008 Sync in the background and resolve conflicts (M); FR-MOB-009 Show sync status and pending changes (M); FR-MOB-010 Complete PM checklists on mobile (M); FR-MOB-011 Certify DVIR defects on mobile (M); FR-MOB-012 Create a work order from the field (S); FR-MOB-015 Glove-friendly targets and high-contrast mode (M); FR-MOB-016 Driver DVIR mode in the same app (M); FR-MOB-017 Look up asset history on mobile (M); FR-MOB-020 Spanish language (M); FR-MOB-024 Capture technician signature on completion (M) | 17 |
| Telematics ingest (FR-TEL) | FR-TEL-001 Connect a Keelson account (M); FR-TEL-002 Receive Keelson MQTT messages (M); FR-TEL-003 Receive Brightwater webhook deliveries (M); FR-TEL-007 Normalize vendor messages into signals (M); FR-TEL-008 Match devices to assets by VIN (M); FR-TEL-009 Unmatched device queue (M); FR-TEL-010 Derive odometer and engine hour readings (M); FR-TEL-013 Show telematics connection health (M); FR-TEL-015 Deduplicate repeated vendor messages (M); FR-TEL-016 Accept late and out-of-order messages (M); FR-TEL-021 Retain raw telematics messages (M) | 11 |
| Fault management (FR-FLT) | FR-FLT-001 Maintain the fault code catalog (M); FR-FLT-002 Deduplicate fault occurrences into fault events (M); FR-FLT-003 Tenant fault severity rules (M); FR-FLT-004 Fault inbox for triage (M); FR-FLT-005 Acknowledge, dismiss and snooze faults (M); FR-FLT-006 Auto-create work orders for critical faults (M); FR-FLT-007 Attach fault events to an existing work order (M); FR-FLT-008 Clear faults when the vehicle stops reporting them (M); FR-FLT-009 Fault history per asset (M); FR-FLT-010 Notify on critical faults (M) | 10 |
| Compliance (FR-CMP) | FR-CMP-001 Configure DVIR inspection templates (M); FR-CMP-002 Submit pre-trip and post-trip DVIRs (M); FR-CMP-003 Capture driver signature, time and location (M); FR-CMP-004 Report defects with severity and photos (M); FR-CMP-005 Out-of-service defects block dispatch status (M); FR-CMP-006 Route defects to work orders (M); FR-CMP-007 Mechanic certification of defects (M); FR-CMP-008 Driver acknowledgment of repairs (M); FR-CMP-009 DVIR review dashboard (M); FR-CMP-010 No-defect DVIR fast path (M); FR-CMP-017 Keep immutable record history (M); FR-CMP-018 Maintenance recordkeeping per 49 CFR 396.3 (M); FR-CMP-023 Bilingual DVIR forms (M); FR-CMP-024 Submit DVIRs offline (M) | 14 |
| Analytics and reporting (FR-ANL) | FR-ANL-001 Standard reports library (M); FR-ANL-004 PM compliance report (M); FR-ANL-011 Fleet overview dashboard (M); FR-ANL-014 Export to CSV, XLSX and PDF (M) | 4 |
| Integrations (FR-INT) | FR-INT-018 Generic CSV import and export (M) | 1 |
| Tenant administration (FR-TEN) | FR-TEN-002 Sales-led tenant provisioning (M); FR-TEN-004 Manage locations (M); FR-TEN-005 Tenant settings (time zone, units, currency) (M) | 3 |
| Identity and access (FR-IAM) | FR-IAM-001 Email and password sign-in (M); FR-IAM-002 Multi-factor authentication (M); FR-IAM-006 Built-in roles (M); FR-IAM-009 Invite users (M); FR-IAM-010 Deactivate users and revoke sessions (M); FR-IAM-011 Driver accounts without email (M); FR-IAM-013 Session policies (M); FR-IAM-016 Consistent permission checks across web, mobile and API (M) | 8 |
| Notifications (FR-NTF) | FR-NTF-001 Notification event catalog (M); FR-NTF-002 Email notifications (M); FR-NTF-005 In-app notification center (M); FR-NTF-014 Localized notifications (M) | 4 |
| **Total** | | **129** |

Four P0 requirements are Should: FR-AST-003 (VIN decode), FR-AST-009 (consolidated meter history), FR-AST-012 (asset documents and photos) and FR-MOB-012 (create a work order from the field). They may slip to P1 without failing the phase. All other P0 requirements are Must.

**Telematics in P0.** Keelson KT-400 devices connect by MQTT 3.1.1 over TLS directly to the EMQX broker (FR-TEL-001, FR-TEL-002), and Brightwater BWX-9 ELD data arrives by HTTPS webhook (FR-TEL-003). At P0 the connected base is small, so design capacity (25,000 messages per second sustained) is a test target and not a production load. Raw message retention starts in P0 (FR-TEL-021), because retention cannot be backfilled.

**Out of P0 by design.** Purchasing and approvals (FR-PUR, all P1 or later), multi-location stock visibility (FR-INV-016), Gannet, annual inspections (FR-CMP-011), the audit pack (FR-CMP-016), SSO, Stripe billing, SMS and push notifications, and every integration except generic CSV import and export (FR-INT-018). Design partners with more than one parts room use the single-location inventory model per location and transfer parts by adjustment until FR-INV-010 ships in P1.

#### P0 Exit Criteria

Exit criteria are the evidence that a phase achieved its purpose. They are measured on production data from the phase audience and are reviewed at the go/no-go meeting for the next phase (section 22.2). A criterion that is not met does not automatically block the next launch; it requires a written decision from the go/no-go board, recorded in the launch decision log.

| ID | Exit criterion | Measure and threshold | Related |
| --- | --- | --- | --- |
| EXIT-P0-01 | All P0 Must requirements accepted | 125 of 125 Must FRs pass their acceptance criteria in the staging environment and in production; no open Severity 1 or 2 defect against any of them | Section 9 to 13 |
| EXIT-P0-02 | Design partners live | All 5 design partner tenants provisioned in `use2-c01`, with real asset data imported through FR-AST-002 and at least one location each, by 2027-01-25 | FR-TEN-002 |
| EXIT-P0-03 | Mobile labor capture | At least 60% of labor hours at the design partners are logged in the mobile app by 2027-03-08, on a trajectory to the SM-06 target of 80% at go-live plus 90 days (Classic baseline 22%) | SM-06, FR-MOB-004 |
| EXIT-P0-04 | Telematics delivery speed | Keelson and Brightwater data connected for at least 3 design partners; delivery to a visible signal at p95 of 60 seconds or less over 14 consecutive days | NFR-PERF-006 |
| EXIT-P0-05 | Fault to work order speed | Critical fault to auto-created work order at p95 of 90 seconds or less over 14 consecutive days | NFR-PERF-007, FR-FLT-006 |
| EXIT-P0-06 | Digital DVIR adoption | At least 90% of DVIRs at design partners using compliance submitted digitally by 2027-03-08 (SM-07 target of 95% applies from P1) | SM-07, FR-CMP-002 |
| EXIT-P0-07 | Offline operation proven | The 72-hour offline test passes on the reference mid-tier rugged Android device (6 GB RAM) and on one iOS device; a queue of 500 changes syncs in 30 seconds or less on LTE; cold start is 3 seconds or less | NFR-MOB-001, NFR-PERF-009 |
| EXIT-P0-08 | Stability | Monthly availability of at least 99.5% over the last 4 weeks before the P1 go/no-go, with no loss of transactional data | NFR-AVL-001 |
| EXIT-P0-09 | Tenant isolation | Cross-tenant test suite passes in CI on every build; one manual cross-tenant penetration test completed with no finding above Medium | NFR-TEN-002, RISK-10 |
| EXIT-P0-10 | SOC 2 Type I evidence | Control evidence collection complete and auditor fieldwork started by 2027-02-26 so the Type I report can be issued by 2027-03-31 | NFR-SEC-009, RISK-04 |
| EXIT-P0-11 | Design partner commitment | Each of the 5 design partners confirms in writing that it will continue into P1, and the weekly feedback log shows no unresolved blocker raised by a partner for more than 14 days | UJ-01 to UJ-04 |

### 17.4 P1 Limited Availability (2027-04-05)

**Purpose.** Prove that Tidewater can onboard customers it did not hand-build, chiefly Classic customers, and that the commercial plumbing (plans, billing, SSO, notifications) works with paying tenants.

**Audience.** 40 tenants, of which at least 25 are Classic migrations. The 25 migrations are Wave 1 of the migration programme (section 17.7) and include Cardinal Freight Lines, City of Harlow Bay Public Works and Mesa Verde Distribution, who move from design partner status to Wave 1 cutover during Q2. The remaining tenants are new customers admitted by sales-led provisioning and by self-serve trial signup (FR-TEN-001, FR-BIL-008). Tenants are placed in `use2-c01` and `use2-c02`; `use2-c03` is provisioned at P2.

**Scope summary.** Purchasing with approvals, multi-location inventory, Gannet telematics, annual inspections, the audit pack, Classic migration tooling, SSO (SAML and OIDC), Stripe billing, notifications, and the Ledgerline ERP and Bookwright Online exports. P1 contains 123 requirements, of which 81 are Must and 42 are Should. The three-way match (FR-PUR-010) and its exception queue (FR-PUR-011) are deliberately P2 even though purchasing itself starts in P1; P1 tenants receive against purchase orders and record vendor invoices (FR-PUR-008, FR-PUR-009) and match manually.

**In-scope requirements by area.**

| Area | New in this phase | Count |
| --- | --- | --- |
| Asset registry (FR-AST) | FR-AST-005 Define static and rule-based asset groups (S); FR-AST-015 Record asset disposal (M); FR-AST-016 Show an asset health summary (S) | 3 |
| Work orders (FR-WO) | FR-WO-012 Reopen a closed work order (S); FR-WO-016 Merge open work orders for the same asset (S); FR-WO-017 Shop scheduling board (S); FR-WO-020 Outside repair work orders (M); FR-WO-023 Work order templates and standard jobs (S); FR-WO-025 Comments and mentions on work orders (S) | 6 |
| Preventive maintenance (FR-PM) | FR-PM-008 Combine PMs due together into one work order (S); FR-PM-009 Nested PM services (A, B and C services) (S); FR-PM-013 Forecast PMs for the next 90 days (S); FR-PM-014 PM calendar by location (S); FR-PM-017 Capture measurements in checklists (brake lining, tire tread) (S); FR-PM-019 Import PM schedules from Classic and spreadsheets (M); FR-PM-021 Keep PM schedule change history (S) | 7 |
| Parts inventory (FR-INV) | FR-INV-002 Cross-references and supersessions for part numbers (S); FR-INV-009 Reorder points and replenishment suggestions (M); FR-INV-010 Transfer parts between locations (M); FR-INV-011 Cycle counts with variance approval (M); FR-INV-013 Core charges and core returns (S); FR-INV-014 Barcode labels and scanning (M); FR-INV-016 Stock visibility across locations (M); FR-INV-018 Inventory valuation report (M); FR-INV-020 Fluids and bulk inventory by volume (S); FR-INV-023 Preferred vendor and last price per part (S) | 10 |
| Purchasing (FR-PUR) | FR-PUR-001 Maintain the tenant vendor list (M); FR-PUR-002 Create purchase orders (M); FR-PUR-003 Create POs from replenishment suggestions (S); FR-PUR-004 Create POs from work order part needs (S); FR-PUR-005 Route POs through approval chains by amount (M); FR-PUR-006 Approve or reject POs from mobile and email (S); FR-PUR-007 Send POs to vendors as email and PDF (M); FR-PUR-008 Receive against POs, in full or in part (M); FR-PUR-009 Record vendor invoices (M); FR-PUR-014 Change and cancel POs (M); FR-PUR-017 Export POs and vendor invoices to ERP (M); FR-PUR-018 Purchase history by part and vendor (S); FR-PUR-019 Tax and freight on POs (M) | 13 |
| Technician mobile (FR-MOB) | FR-MOB-013 Scan an asset barcode or QR code (S); FR-MOB-018 Check parts availability across locations (S); FR-MOB-019 Push notifications for assignments (M); FR-MOB-023 Shared shop device mode with quick user switch (S) | 4 |
| Telematics ingest (FR-TEL) | FR-TEL-004 Connect and poll a Gannet account (M); FR-TEL-011 Live map of last known positions (S); FR-TEL-012 Location history trail per asset (S); FR-TEL-014 Alert on stale devices (S); FR-TEL-017 Replay backlog after a vendor outage (M); FR-TEL-023 Rotate vendor credentials (M); FR-TEL-024 Meter telematics usage per tenant (M) | 7 |
| Fault management (FR-FLT) | FR-FLT-011 Detect recurring faults (S); FR-FLT-013 Measure time from fault to action (M); FR-FLT-014 Fault descriptions and repair hints (S); FR-FLT-015 Escalate aftertreatment derate faults (M) | 4 |
| Compliance (FR-CMP) | FR-CMP-011 Track annual inspections (M); FR-CMP-012 Record annual inspection reports (M); FR-CMP-013 Inspector qualification records (S); FR-CMP-014 Expiry alerts for inspections and documents (M); FR-CMP-015 Compliance document vault per asset (M); FR-CMP-016 Generate audit packs (M); FR-CMP-019 Retain records after asset disposal (M); FR-CMP-021 Compliance dashboard by location (M); FR-CMP-022 Detect missing DVIRs (S); FR-CMP-026 Read-only auditor access (M); FR-CMP-027 Export DVIR data (S) | 11 |
| Analytics and reporting (FR-ANL) | FR-ANL-002 Cost per mile by asset, class and location (M); FR-ANL-003 Cost per engine hour (M); FR-ANL-005 Downtime and availability report (M); FR-ANL-006 MTTR report (S); FR-ANL-007 Technician productivity and utilization (S); FR-ANL-008 Parts fill rate and inventory turns (S); FR-ANL-021 Drill down from metric to records (M); FR-ANL-022 Compliance analytics (S); FR-ANL-023 Data freshness indicators (M) | 9 |
| Integrations (FR-INT) | FR-INT-001 Integration catalog and connection management (M); FR-INT-002 Export to Ledgerline ERP (M); FR-INT-003 Export to Bookwright Online (M); FR-INT-005 Map GL accounts and cost centers (M); FR-INT-006 Monitor and retry sync jobs (M); FR-INT-020 Integration audit trail (M) | 6 |
| Tenant administration (FR-TEN) | FR-TEN-001 Self-serve trial signup (M); FR-TEN-003 Onboarding checklist (S); FR-TEN-007 Tenant status lifecycle (M); FR-TEN-009 Export all tenant data (M); FR-TEN-010 Offboard and delete a tenant (M); FR-TEN-011 Enforce entitlements by plan (M); FR-TEN-012 Place tenants in cells and move them (M); FR-TEN-013 Support access with customer consent (M); FR-TEN-015 Audit log viewer (M) | 9 |
| Identity and access (FR-IAM) | FR-IAM-003 SAML 2.0 single sign-on (M); FR-IAM-004 OIDC single sign-on (M); FR-IAM-008 Scope roles to locations and asset groups (M); FR-IAM-012 Time-boxed auditor access (S); FR-IAM-018 Just-in-time provisioning from SSO (S) | 5 |
| Billing and subscription (FR-BIL) | FR-BIL-001 Offer three subscription plans (M); FR-BIL-002 Meter billable vehicles (M); FR-BIL-003 Bill non-powered assets at 40% (M); FR-BIL-004 Annual and monthly billing (M); FR-BIL-005 Plan upgrades and downgrades (M); FR-BIL-006 Telematics add-on for Essentials (M); FR-BIL-007 Extra office seats (M); FR-BIL-008 Trials and conversion (M); FR-BIL-009 Invoices and payment methods (M); FR-BIL-010 Dunning and read-only mode (M); FR-BIL-013 Volume discounts (M); FR-BIL-015 Billing history and invoice download (M) | 12 |
| Notifications (FR-NTF) | FR-NTF-003 Push notifications (M); FR-NTF-004 SMS notifications (M); FR-NTF-006 User notification preferences (M); FR-NTF-007 Role-based default subscriptions (M); FR-NTF-008 Quiet hours (S); FR-NTF-009 Daily digest (S); FR-NTF-012 Delivery log (M) | 7 |
| Classic migration (FR-MIG) | FR-MIG-001 Assess a Classic customer for migration (M); FR-MIG-002 Extract Classic data (M); FR-MIG-003 Map Classic entities to the platform (M); FR-MIG-004 Validate migrated data (M); FR-MIG-005 Reconciliation report (M); FR-MIG-006 Trial migration into a sandbox (S); FR-MIG-007 Cut over and freeze Classic (M); FR-MIG-008 Roll back within 14 days (M); FR-MIG-009 Import 7 years of work order history (M); FR-MIG-010 Keep Classic read-only after cut-over (M) | 10 |
| **Total** | | **123** |

**Plans at P1.** All three plans exist from P1 (FR-BIL-001): Essentials at $14, Professional at $27 and Enterprise at $41 per billable vehicle per month on annual contracts, as set out in section 22.4. Custom roles, SCIM, the public API and sandbox tenants are not yet available, so the plan features that depend on them are marked "available from P2" in the pricing page and in contracts signed during P1.

**Telematics in P1.** Gannet Mobility joins as the first polled vendor: Tidewater polls each tenant account every 120 seconds with a cursor (FR-TEL-004), and the delivery objective for Gannet data is p95 of 180 seconds or less. Backlog replay after a vendor outage (FR-TEL-017) and vendor credential rotation (FR-TEL-023) also arrive in P1, because P1 is the first phase with enough telematics volume for an outage to matter.

#### P1 Exit Criteria

| ID | Exit criterion | Measure and threshold | Related |
| --- | --- | --- | --- |
| EXIT-P1-01 | All P1 Must requirements accepted | 81 of 81 Must FRs pass acceptance in production; at least 36 of the 42 Should FRs delivered, with any deferral recorded in the revision history | Sections 9 to 13 |
| EXIT-P1-02 | Tenant count | At least 40 tenants active by 2027-07-12, of which at least 25 are completed Classic migrations | SM-01, SM-02 |
| EXIT-P1-03 | SOC 2 Type I | Report issued by 2027-03-31 with no qualified opinion | NFR-SEC-009 |
| EXIT-P1-04 | Penetration test | Pre-GA third-party penetration test completed in 2027-05; all critical findings fixed within 7 days and all high findings within 30 days | NFR-SEC-007, NFR-SEC-008 |
| EXIT-P1-05 | Migration quality | Every Wave 1 migration has a signed reconciliation report (FR-MIG-005); at most 2 of the 25 Wave 1 customers use the 14-day rollback (FR-MIG-008); median time to go-live is 30 days or less for S and M tenants | SM-10, SM-01 |
| EXIT-P1-06 | PM compliance | Median PM on-time compliance across P1 tenants with 3 months of data rises from the 71% Classic baseline to at least 85% (interim step toward 92% at go-live plus 6 months) | G-03, SM-04 |
| EXIT-P1-07 | Fault response | For P1 tenants with telematics, the P75 time from critical fault to work order or recorded dismissal is 4 business hours or less | G-05, SM-05 |
| EXIT-P1-08 | Gannet delivery | Gannet polled data visible within p95 of 180 seconds over 14 consecutive days; no cursor loss during a deliberate vendor outage test | NFR-PERF-006, FR-TEL-017 |
| EXIT-P1-09 | Billing accuracy | Two consecutive monthly true-up runs complete with zero manual invoice corrections; dunning and read-only transitions tested end to end (14 days grace, suspension after 45 days) | FR-BIL-002, FR-BIL-010 |
| EXIT-P1-10 | SSO verified | SAML 2.0 and OIDC sign-in verified against at least 3 distinct customer identity providers, including the City of Harlow Bay | FR-IAM-003, FR-IAM-004 |
| EXIT-P1-11 | ERP export reliability | At least 99% of nightly Ledgerline and Bookwright Online export jobs succeed on the first attempt or after automatic retry, and complete by 02:00 tenant local time | FR-INT-002, FR-INT-003, FR-INT-006 |
| EXIT-P1-12 | Service quality | Platform availability of at least 99.9% for the 60 days before the P2 go/no-go; P1 support response times met in at least 95% of cases | SM-12, NFR-AVL-001 |

### 17.5 P2 General Availability (2027-07-12)

**Purpose.** Open the Platform for sale to any qualifying US fleet, stop selling Classic, and bring the marketplace, public API and Enterprise feature set to market.

**Audience.** Open sale in the United States. Classic new sales stop on the same day, 2027-07-12, so that every new customer from this date is a Platform customer. Wave 2 of the migration (80 customers) starts on 2027-07-01 and runs to 2027-12-31. The third cell, `use2-c03`, is added so that the three cells together hold up to 450 tenants or 180,000 powered vehicles at the cell capacity of 150 tenants or 60,000 powered vehicles each, against the 260-tenant and 120,000-vehicle target for 2027-12-31.

**Scope summary.** Marketplace with quotes and outside-repair work orders but no payments, custom roles, SCIM, the public API and webhooks, the analytics report builder, the Quarry Financials export, FuelPath and Meridian fuel cards, OEM warranty lookup, sandbox tenants, and the 99.95% Enterprise SLA. P2 contains 77 requirements: 32 Must, 35 Should and 10 Could.

**In-scope requirements by area.**

| Area | New in this phase | Count |
| --- | --- | --- |
| Asset registry (FR-AST) | FR-AST-014 Link trailers and attachments to power units (C); FR-AST-018 Custom fields on assets (S) | 2 |
| Work orders (FR-WO) | FR-WO-021 Warranty work orders and recovery tracking (S); FR-WO-022 Campaign and recall work orders across many assets (S); FR-WO-028 Bulk update work orders (C) | 3 |
| Preventive maintenance (FR-PM) | FR-PM-015 Seasonal PM schedules (C); FR-PM-018 OEM-recommended service program library (C) | 2 |
| Parts inventory (FR-INV) | FR-INV-015 Kits of parts for standard jobs (S); FR-INV-017 Obsolete and slow-moving stock report (S); FR-INV-019 Tire tracking by position and tread depth (C) | 3 |
| Purchasing (FR-PUR) | FR-PUR-010 Three-way match within tolerance (M); FR-PUR-011 Match exception queue (M); FR-PUR-012 Blanket POs with spending limits (C); FR-PUR-013 Purchase requisitions from technicians (S); FR-PUR-016 Vendor performance metrics (S) | 5 |
| Technician mobile (FR-MOB) | FR-MOB-014 Voice-to-text notes (C); FR-MOB-022 Managed configuration for MDM-deployed devices (S) | 2 |
| Telematics ingest (FR-TEL) | FR-TEL-018 Engine data trends per asset (S); FR-TEL-019 Idle time and utilization signals (S); FR-TEL-020 Geofences for yards and shops (C); FR-TEL-022 Export telematics data per tenant (S) | 4 |
| Fault management (FR-FLT) | FR-FLT-012 Track fault-to-repair outcomes (S); FR-FLT-016 Fleet-wide fault trends (S) | 2 |
| Compliance (FR-CMP) | FR-CMP-020 Enter roadside inspection results (S); FR-CMP-028 Inspections for non-DOT assets (S) | 2 |
| Marketplace (FR-MKT) | FR-MKT-001 Vendor self-registration (M); FR-MKT-002 Verify vendors (insurance, tax form) (M); FR-MKT-003 Vendor profile with services and service area (M); FR-MKT-004 Post a service request (M); FR-MKT-005 Invite specific vendors to quote (M); FR-MKT-006 Match vendors by radius (S); FR-MKT-007 Submit and revise quotes (M); FR-MKT-008 Compare quotes side by side (M); FR-MKT-009 Accept a quote and create an outside repair work order (M); FR-MKT-010 Vendor status updates on awarded work (S); FR-MKT-011 Vendor invoice submission (M); FR-MKT-012 Rate vendors after completion (S); FR-MKT-013 Vendor portal (M); FR-MKT-014 Messaging between fleet and vendor (S); FR-MKT-015 Preferred vendor lists per tenant (S); FR-MKT-019 Enforce vendor insurance expiry (M); FR-MKT-020 Browse the marketplace (S); FR-MKT-022 Isolate tenant data in the marketplace (M) | 18 |
| Analytics and reporting (FR-ANL) | FR-ANL-009 Outside repair spend analysis (S); FR-ANL-010 Fault analytics (S); FR-ANL-012 Report builder (M); FR-ANL-013 Scheduled report delivery (M); FR-ANL-015 Lifecycle cost and replacement analysis (S); FR-ANL-017 Include fuel cost in cost per mile (S); FR-ANL-019 Export data to a customer S3 bucket (S); FR-ANL-020 Share dashboards by role (S) | 8 |
| Integrations (FR-INT) | FR-INT-004 File export to Quarry Financials (M); FR-INT-007 Import FuelPath fuel card transactions (M); FR-INT-008 Import Meridian Fleet Card transactions (M); FR-INT-009 Match fuel transactions to assets (M); FR-INT-010 Derive meter readings from fuel transactions (S); FR-INT-011 Look up OEM warranty coverage by VIN (M); FR-INT-015 Public REST API (M); FR-INT-016 API keys and OAuth clients (M); FR-INT-017 Outbound webhooks (M); FR-INT-019 Labor export for payroll (S); FR-INT-021 Test integrations against the sandbox tenant (S); FR-INT-022 Show API rate limits and usage (M) | 12 |
| Tenant administration (FR-TEN) | FR-TEN-006 Tenant branding (C); FR-TEN-008 Sandbox tenant for Enterprise (S); FR-TEN-016 Usage dashboard for administrators (S) | 3 |
| Identity and access (FR-IAM) | FR-IAM-005 SCIM 2.0 user provisioning (M); FR-IAM-007 Custom roles (M); FR-IAM-014 API key permissions (M); FR-IAM-015 Vendor user accounts (M); FR-IAM-017 Access review report (S) | 5 |
| Billing and subscription (FR-BIL) | FR-BIL-011 Enterprise invoicing on NET 30 (M); FR-BIL-012 SMS and storage overage (S); FR-BIL-016 SLA service credits (M) | 3 |
| Notifications (FR-NTF) | FR-NTF-010 Escalate unacknowledged notifications (S); FR-NTF-011 Tenant notification templates (C); FR-NTF-013 Webhook notifications (M) | 3 |
| **Total** | | **77** |

**Marketplace at P2.** Vendors self-register and are verified for insurance (a $1M general liability certificate on file) and tax form (FR-MKT-001, FR-MKT-002). Fleets post service requests, match vendors within the default 50-mile (80 km) radius, compare quotes side by side and accept one, which creates an outside-repair work order (FR-MKT-004 to FR-MKT-009, FR-WO-020). Vendors submit invoices through the vendor portal at `vendors.tidewater.app` (FR-MKT-011, FR-MKT-013). Nothing in P2 moves money between fleet and vendor; payment stays outside the platform until P3, and marketplace fees are zero for both sides during P2.

**Telematics, API and integrations at P2.** The public REST API at `api.tidewater.app/v1`, API keys with OAuth clients and outbound webhooks (FR-INT-015, FR-INT-016, FR-INT-017) arrive with the plan limits of 120, 600 and 1,200 requests per minute for Essentials, Professional and Enterprise. SCIM 2.0 provisioning (FR-IAM-005) is Enterprise only. The Quarry Financials file export (FR-INT-004), FuelPath and Meridian Fleet Card imports (FR-INT-007, FR-INT-008) and OEM warranty lookup by VIN (FR-INT-011) complete the integration set for GA.

#### P2 Exit Criteria

| ID | Exit criterion | Measure and threshold | Related |
| --- | --- | --- | --- |
| EXIT-P2-01 | All P2 Must requirements accepted | 32 of 32 Must FRs pass acceptance in production; deferred Should and Could items listed in the revision history | Sections 9 to 13 |
| EXIT-P2-02 | Tenant growth | At least 150 active tenants by 2027-10-15, on the path to 260 by 2027-12-31 | SM-02, G-02 |
| EXIT-P2-03 | Marketplace liquidity | At least 300 verified vendors, 150 service requests posted and 60 outside-repair work orders created through accepted quotes by 2027-10-15 | SM-14, RISK-07 |
| EXIT-P2-04 | Public API adoption | At least 25 tenants with an active API key; webhook delivery succeeds on the first attempt or within the 12-attempt retry schedule for 99.5% of events | FR-INT-015, FR-INT-017 |
| EXIT-P2-05 | SCIM and custom roles | SCIM provisioning and deprovisioning verified with two major identity providers; custom roles in use at 20 or more Professional and Enterprise tenants | FR-IAM-005, FR-IAM-007 |
| EXIT-P2-06 | Enterprise SLA | Every Enterprise tenant meets 99.95% availability in each of the three full months after GA; no SLA credit issued under FR-BIL-016 without a documented root cause | NFR-AVL-002 |
| EXIT-P2-07 | Report builder use | At least 40% of active tenants have saved or scheduled a report built with the report builder; standard reports for an L tenant with 12 months of data render in 10 seconds or less | FR-ANL-012, NFR-PERF-005 |
| EXIT-P2-08 | Three-way match | At least 90% of vendor invoices at tenants using purchasing are matched automatically within the tolerance of 2% or $50, whichever is smaller | FR-PUR-010, FR-PUR-011 |
| EXIT-P2-09 | Hosting cost trajectory | Hosting cost no higher than $1.40 per powered vehicle per month at 2027-10-31, with a costed plan to reach $1.10 at full scale | G-07, SM-13, RISK-05 |
| EXIT-P2-10 | SOC 2 Type II observation | Observation window running since 2027-04-01 with no control exception that would qualify the opinion | NFR-SEC-009, RISK-04 |
| EXIT-P2-11 | Sandbox tenants | A sandbox tenant is provisioned for every Enterprise tenant within 5 business days of request | FR-TEN-008, FR-INT-021 |
| EXIT-P2-12 | Wave 2 progress | At least 40 of the 80 Wave 2 customers cut over by 2027-10-15 | SM-01, RISK-01 |

### 17.6 P3 Expansion (2027-11-01)

**Purpose.** Open Canada, complete the marketplace by adding payments, add the remaining telematics vendors and the automated warranty claims that make telematics and cost recovery a closed loop, and add the largest-customer options (FIFO costing and dedicated cells).

**Audience.** Open sale in the United States and Canada. The Canada region runs in `ca-central-1` with cell `cac1-c01`, so that Canadian tenant data stays in Canada (FR-TEN-014, NFR-PRIV-005). Canadian prices are C$19, C$37 and C$55 per billable vehicle per month for Essentials, Professional and Enterprise (FR-BIL-014).

**Scope summary.** Canada region and French-Canadian localization, marketplace payments through Stripe Connect, Ridgeback and Northline telematics, automated OEM warranty claims, Axlewright parts punchout, FIFO costing for Enterprise and dedicated cells. P3 contains 21 requirements: 8 Must, 4 Should and 9 Could. Dedicated cells (an add-on at $6,000 per month with a minimum of 2,000 vehicles) are an infrastructure and commercial option; they appear in the requirement set through FR-TEN-012 (placing and moving tenants in cells) and have no P3-only FR of their own.

**In-scope requirements by area.**

| Area | New in this phase | Count |
| --- | --- | --- |
| Preventive maintenance (FR-PM) | FR-PM-022 Estimate engine hours when no meter is reported (C) | 1 |
| Parts inventory (FR-INV) | FR-INV-008 FIFO costing for Enterprise tenants (C); FR-INV-026 Parts warranty tracking (C) | 2 |
| Purchasing (FR-PUR) | FR-PUR-015 Purchasing budgets by location and cost center (C); FR-PUR-020 Punchout ordering from parts suppliers (C) | 2 |
| Technician mobile (FR-MOB) | FR-MOB-021 French-Canadian language (M) | 1 |
| Telematics ingest (FR-TEL) | FR-TEL-005 Connect Ridgeback devices (M); FR-TEL-006 Connect Northline OEM Connect (M) | 2 |
| Compliance (FR-CMP) | FR-CMP-025 Canadian Schedule 1 trip inspections (M) | 1 |
| Marketplace (FR-MKT) | FR-MKT-016 Pay vendors through the platform (M); FR-MKT-017 Vendor payouts and fee collection (M); FR-MKT-018 Dispute a vendor invoice (S); FR-MKT-021 Vendor performance scorecard (C) | 4 |
| Analytics and reporting (FR-ANL) | FR-ANL-016 Budget versus actual (C); FR-ANL-018 Benchmarks against anonymized peer fleets (C); FR-ANL-024 Warranty recovery report (S) | 3 |
| Integrations (FR-INT) | FR-INT-012 Submit warranty claims to Northline Trucks (S); FR-INT-013 Submit warranty claims to Corvane Engines (S); FR-INT-014 Punchout ordering with Axlewright Parts Supply (C) | 3 |
| Tenant administration (FR-TEN) | FR-TEN-014 Choose data residency region (M) | 1 |
| Billing and subscription (FR-BIL) | FR-BIL-014 Canadian dollar billing (M) | 1 |
| **Total** | | **21** |

**Marketplace payments.** Vendors onboard to Stripe Connect Express accounts and fleets pay vendor invoices through the platform (FR-MKT-016, FR-MKT-017). From this phase vendors pay a 2.5% transaction fee capped at $250 per invoice; fleets pay nothing and vendors list for free. Disputes of vendor invoices (FR-MKT-018) and the vendor performance scorecard (FR-MKT-021) accompany payments. Small-shop onboarding friction is tracked as RISK-08.

**Canada.** The Canadian trip inspection requirement (FR-CMP-025, Schedule 1 inspections) and French-Canadian language for mobile (FR-MOB-021) arrive with the region, together with Canadian dollar billing (FR-BIL-014). Distances shown to Canadian tenants may be set to kilometers per NFR-I18N-003, and Canada-facing documents show kilometers in parentheses after miles.

#### P3 Exit Criteria

P3 is the last phase, so its exit criteria are reviewed at the 2028-02-01 phase review and not at a later go/no-go.

| ID | Exit criterion | Measure and threshold | Related |
| --- | --- | --- | --- |
| EXIT-P3-01 | All P3 Must requirements accepted | 8 of 8 Must FRs pass acceptance in production; Could items either delivered or re-planned in a new document version | Sections 9 to 13 |
| EXIT-P3-02 | Canada region live | Cell `cac1-c01` in ca-central-1 serving at least 10 Canadian tenants; a residency audit shows no Canadian tenant data stored outside ca-central-1 | NFR-PRIV-005, RISK-13 |
| EXIT-P3-03 | French-Canadian quality | 100% of mobile and web strings translated and reviewed by a native French-Canadian reviewer; Schedule 1 inspection forms verified by a Canadian compliance consultant | FR-MOB-021, FR-CMP-025 |
| EXIT-P3-04 | Marketplace payments | At least 200 vendors onboarded to Stripe Connect and a payout success rate of 99% or better over the first 60 days | FR-MKT-016, FR-MKT-017 |
| EXIT-P3-05 | SOC 2 Type II | Report issued by 2027-11-15 | NFR-SEC-009, RISK-04 |
| EXIT-P3-06 | Tenant target | At least 260 active tenants and 120,000 powered vehicles under management by 2027-12-31 | SM-02, SM-03, G-02 |
| EXIT-P3-07 | Ridgeback and Northline telematics | Both vendors connected in production at one or more tenants each; delivery of Ridgeback binary protocol data within the same p95 objective as push vendors | FR-TEL-005, FR-TEL-006 |
| EXIT-P3-08 | Automated warranty claims | At least one claim submitted automatically to Northline Trucks and one to Corvane Engines in production, with status updates reflected on the work order | FR-INT-012, FR-INT-013 |
| EXIT-P3-09 | Parts punchout and FIFO | Axlewright punchout live at 3 or more tenants; FIFO costing enabled and reconciled for at least one Enterprise tenant | FR-INT-014, FR-INV-008 |
| EXIT-P3-10 | Dedicated cell | The dedicated cell procedure is exercised once end to end, by provisioning a dedicated cell and moving a tenant into it with no downtime | FR-TEN-012, NFR-SCAL-006 |
| EXIT-P3-11 | Hosting cost | Hosting cost no higher than $1.30 per powered vehicle per month at 2027-12-31 | G-07, SM-13, RISK-05 |
| EXIT-P3-12 | Wave 2 complete | All 80 Wave 2 customers cut over by 2027-12-31, making 105 Classic customers migrated | SM-01, G-01 |

### 17.7 Classic Sunset Plan

Tidewater Classic is the single-tenant hosted maintenance product launched in 2020: one Windows VM and one SQL Server database per customer in a leased colocation facility in Ashburn, Virginia, on .NET Framework 4.8. At FY2026 close it has 212 customers, 61,400 powered vehicles and $18.4M of ARR. The Platform replaces it, and the sunset plan sets the order and dates.

#### 17.7.1 Key Dates

| Date | Event |
| --- | --- |
| 2027-01-11 | P0 starts; three Classic customers (Cardinal, Harlow Bay, Mesa Verde) are design partners and keep running Classic as their system of record |
| 2027-04-05 | P1 starts; migration tooling available; Wave 1 begins |
| 2027-07-01 | Wave 2 begins |
| 2027-07-12 | Classic new sales stop; every new sale from this date is a Platform sale |
| 2028-01-01 | Wave 3 begins |
| 2028-06-30 | Classic sunset: Classic is no longer a live system of record |
| 2028-09-30 | Read-only access to Classic ends; Classic is then decommissioned |

#### 17.7.2 Migration Waves

| Wave | Window | Customers | Cumulative | Notes |
| --- | --- | --- | --- | --- |
| Wave 1 | 2027-04 to 2027-06 | 25 | 25 | Includes Cardinal Freight Lines, City of Harlow Bay Public Works and Mesa Verde Distribution; hand-held by Customer Success |
| Wave 2 | 2027-07 to 2027-12 | 80 | 105 | Standard programme; two Customer Success migration squads |
| Wave 3 | 2028-01 to 2028-05 | 75 | 180 | Largest and most complex Classic customers scheduled early, with longer parallel-run periods |
| Stragglers | by 2028-06-30 | remaining | 180 target | Customers not migrated by Wave 3 are handled one by one so the G-01 count of 180 is reached by 2028-06-30 |

The three waves together migrate 180 customers, which is 85% of the 212 Classic customers and meets goal G-01. The remaining 32 customers are assumed to leave, to be consolidated into other customer accounts or to be retired before the sunset; each is recorded with a reason in the migration register (SM-01 is measured from migration-service records).

#### 17.7.3 Per-Customer Migration Procedure

Each customer follows the same seven steps, built on FR-MIG-001 to FR-MIG-010 and FR-PM-019.

1. **Assess.** Migration-service assesses the Classic database for size, data quality and unsupported features (FR-MIG-001).
2. **Extract and map.** Classic data is extracted (FR-MIG-002) and mapped to Platform entities (FR-MIG-003), including seven years of work order history (FR-MIG-009) and PM schedules (FR-PM-019).
3. **Trial migration.** A trial migration runs into a sandbox tenant so that the customer can review data before any cut-over (FR-MIG-006).
4. **Validate and reconcile.** Validation rules run and a reconciliation report is signed by the customer (FR-MIG-004, FR-MIG-005).
5. **Train and parallel run.** Office staff, technicians and drivers train on the Platform; the customer chooses a parallel period of up to 14 days for S and M tenants and up to 45 days for L and XL tenants.
6. **Cut over.** Classic is frozen and the final delta loaded (FR-MIG-007). The customer's Classic instance becomes read-only (FR-MIG-010).
7. **Roll back window.** For 14 days after cut-over the customer may roll back to Classic (FR-MIG-008); after that the Platform is the only system of record.

Target time to go-live is 30 days or less for S and M tenants and 75 days or less for L and XL tenants (SM-10; the Classic baseline is 64 days).

#### 17.7.4 Commercial and Communication Rules

Classic customers receive written notice of the sunset schedule at least 12 months before 2028-06-30, which is satisfied by the notice sent with the P1 launch announcement in 2027-04. Customers on Classic annual contracts that renew before their migration wave are renewed for the Classic term only to the end of the wave in which they are scheduled, and never past 2028-06-30. Platform pricing for migrating customers follows the plans in section 22.4; commercial terms for migration are set by the CFO, Carl Ostrowski. Rosalind Mbeki owns the migration programme and reports Wave progress against SM-01 monthly.

After 2028-06-30, Classic is read-only. Customers can view and export their records through the read-only interface until 2028-09-30, after which Classic is decommissioned and the colocation lease in Ashburn is allowed to expire.

### 17.8 Feature Flag and Rollout Strategy

NFR-MAINT-003 requires every phased capability to sit behind a feature flag. This is how the phases in this section are delivered: the code for a later phase can be in production early, dark, and switched on per tenant, per plan or per cell when its phase is open.

#### 17.8.1 Flag Types

Flags are served by OpenFeature SDKs against a flagd backend; the flag definitions live in the infrastructure repository and are changed by pull request.

| Flag type | Purpose | Lifetime | Example |
| --- | --- | --- | --- |
| Release flag | Hides a capability until its phase opens, then enables it by tenant cohort | Removed within two releases after the phase completes | `release.marketplace.quotes` for FR-MKT-007 |
| Entitlement flag | Mirrors a plan entitlement (FR-TEN-011), such as SCIM for Enterprise only | Permanent, derived from the plan | `entitlement.scim` for FR-IAM-005 |
| Operational flag | Kill switch or load shedding for a risky path | Permanent, owned by the SRE lead | `ops.telematics.gannet-polling` |
| Experiment flag | Compares two variants of a workflow | Weeks; removed when decided | `exp.mobile.labor-timer-prompt` |

Release flags are named for the capability and not for the phase, because phase assignment changes more often than capabilities do. Every release flag has a named owner, a default of off, and an expiry date recorded at creation; a flag past its expiry date raises a ticket to its owner.

#### 17.8.2 Rollout Stages

A release flag moves through four stages. Each stage has an entry condition and a person who can stop it.

| Stage | Audience | Entry condition | Can stop |
| --- | --- | --- | --- |
| 1. Internal | Tidewater staff tenants | Acceptance criteria pass in staging | Squad PM |
| 2. Design partners or early cohort | Named tenants that opted in | No open Severity 1 or 2 defects | Product manager and SRE |
| 3. Percentage rollout | 10%, then 50% of eligible tenants in each cell, cell by cell | Error rate and latency within the SLOs for the previous step for 48 hours | SRE lead |
| 4. General | All eligible tenants | Phase go/no-go decision (section 22.2) | Go/no-go board |

Tenants in the same organization always move together. Percentage rollouts are keyed on the tenant identifier so that a tenant's experience does not change between requests.

#### 17.8.3 Deployment Safety

Feature flags control exposure; Argo Rollouts canary deployments control code. Every service deploys with a canary that shifts 5% of traffic, then 25%, then 100%, with automatic rollback on SLO breach, and the Platform deploys with no planned downtime (NFR-AVL-003). New cells are added with no downtime (NFR-SCAL-006). A phase launch therefore consists of three independent changes: the code is already deployed, the flags are switched for the phase audience, and the commercial changes (price lists, plan pages, contract templates) are published. Rolling back a phase launch means flipping flags; it does not mean redeploying.

#### 17.8.4 Phase-Specific Flag Practices

For P0 and P1 the audience is chosen by tenant list. For P2 the plan entitlement flags are switched on for all eligible plans at the same time as the public price list changes. For P3 the Canadian cell `cac1-c01` is created with every P3 flag already on, and Canadian tenants are admitted by an allow-list during the first two weeks. Flags that guard compliance records (FR-CMP-017, FR-CMP-018) have no off state in production: a flag may delay the visibility of a compliance capability but never turn off record keeping once a tenant has used it.


## 18. Dependencies

The plan in section 17 depends on work by other squads and on parties outside Tidewater. Each dependency has an identifier, an owner and a need-by date, and appears in the register in section 18.3. Dependencies that threaten a date are tracked as risks in section 19.

### 18.1 Internal Dependencies

Eight dependencies are internal. They are inside the Platform squad (Kenji Arakawa, Director of Platform Engineering) or between squads, and all sit on the critical path of at least one phase.

**DEP-01 Cell foundation.** Every functional capability runs in a cell: an isolated cluster, Aurora PostgreSQL database and event bus. The Platform squad must deliver the Terraform workspace per cell, EKS with Karpenter, Linkerd mTLS, Kong Gateway and Argo CD delivery, and bring up `use2-c01` before P0 code complete. `use2-c02` is needed for P1 and `use2-c03` for P2. The Canadian cell `cac1-c01` is needed for P3.

**DEP-02 Tenant and identity services.** tenant-service, identity-service and authz-service are control plane services that every other service calls. Provisioning (FR-TEN-002), sign-in (FR-IAM-001) and the built-in roles (FR-IAM-006) must be stable at P0 code complete, with consistent permission checks across web, mobile and API (FR-IAM-016).

**DEP-03 MQTT broker and ingest edge.** The EMQX 5 cluster and the telematics-ingest and telematics-normalizer services (Signals squad) must be running by P0 code complete to carry Keelson and Brightwater traffic. Design capacity of 25,000 messages per second sustained, with 50,000 per second for 15 minutes during backlog replay, must be load-tested before P2.

**DEP-04 Mobile offline store and sync.** The React Native client with WatermelonDB and mobile-sync-service (Shop Floor squad) underpin FR-MOB-007 and FR-MOB-008. The sync protocol must be frozen at P0 code complete, because client builds in the field cannot all be upgraded at once.

**DEP-05 Workflow engine.** Temporal, self-hosted on EKS with one cluster per region, runs PM work order generation (pm-service), tenant provisioning and offboarding (tenant-service), integration sync jobs (integration-hub) and Classic migration runs (migration-service). It must be available at P0 for pm-service and at P1 for the other three.

**DEP-06 Classic extraction tooling.** migration-service (Integrations squad) needs an extraction path from the Classic SQL Server databases in Ashburn, including network access to the colocation facility and a read-only database account per customer. It is needed by 2027-03-08 for the P1 code-complete trial migrations.

**DEP-07 Feature flag service.** OpenFeature with flagd (Platform squad) must exist at P0 so that every phased capability has a flag from the start (NFR-MAINT-003, section 17.8).

**DEP-08 Analytics marts.** analytics-service needs the ClickHouse marts for cost per mile, PM compliance, downtime and MTTR, fed from domain events and normalized signals. Dashboards must be fresh within 5 minutes and financial reports complete by 02:00 tenant local time (NFR-PERF-012). The first marts (FR-ANL-001, FR-ANL-004, FR-ANL-011) are needed at P0 and the full set by P2.

### 18.2 External Dependencies

Twelve dependencies are external. For each, Tidewater has less control over the date, so each has a named internal owner and a fallback.

**DEP-09 Keelson Telematics device and broker contract.** Keelson KT-400 devices publish to Tidewater's broker, and Tidewater uses Keelson's provisioning API to register devices. A signed integration agreement and a test device pool are needed by 2026-11-16. Keelson devices buffer 72 hours of data, which is the safety net for broker outages. Owner: Owen Tradd.

**DEP-10 Brightwater Fleet Devices webhook and replay API.** The BWX-9 webhook with signature, and the replay API, are needed by P0 code complete. Without replay, the recovery point for Brightwater data depends on Tidewater's own raw landing store. Owner: Owen Tradd.

**DEP-11 Gannet Mobility Cloud API access.** Gannet is polled, so Tidewater needs API credentials for each tenant account and a rate limit tier that allows polling every 120 seconds for the expected number of tenants. Agreement and test accounts are needed by 2027-01-29. Owner: Owen Tradd. See RISK-22.

**DEP-12 Ridgeback Systems RBP v3 specification.** Ridgeback uses a proprietary binary protocol over TLS TCP, so Tidewater needs the RBP v3 specification, a test device and a certification process by 2027-07-12 to be able to build for P3. Owner: Owen Tradd.

**DEP-13 Northline OEM Connect and warranty portal.** Northline Trucks supplies OEM-embedded telematics through a webhook and, separately, a warranty portal API for claims (P3). Both need agreements; the warranty lookup needed in P2 (FR-INT-011) relies on the same agreement. Owner: Farah Qureshi. See RISK-16.

**DEP-14 ERP and accounting partners.** Ledgerline ERP (REST API with OAuth 2.0) and Bookwright Online (OAuth REST) need developer accounts, sandbox environments and, for Bookwright Online, an approved application before 2027-02-26. The Quarry Financials export uses SFTP and needs a file layout specification before P2 code complete. Owner: Farah Qureshi. See RISK-14.

**DEP-15 Stripe Billing and Stripe Connect.** Stripe Billing is needed at P1 for subscriptions, invoices and dunning; Stripe Connect Express accounts are needed at P3 for marketplace payouts. Connect platform approval requires a review by Stripe that can take weeks and must start by 2027-07-12. Owner: Carl Ostrowski with the Platform squad. See RISK-08.

**DEP-16 Auth0 enterprise connections and SCIM.** Auth0 (Okta Customer Identity) provides SAML 2.0 and OIDC enterprise connections from P1. The SCIM 2.0 endpoint is built by Tidewater in identity-service and relies on Auth0 for the login. Contract capacity for enterprise connections must be sized for 600 tenants. Owner: Hamid Farzan. See RISK-18.

**DEP-17 SOC 2 auditor.** An independent auditor is engaged by 2026-12-01 for the Type I report by 2027-03-31, the Type II observation window from 2027-04-01 to 2027-09-30 and the Type II report by 2027-11-15. Owner: Hamid Farzan. See RISK-04.

**DEP-18 Penetration test vendor.** An independent firm is booked for the pre-GA penetration test in 2027-05 and then annually (NFR-SEC-008). The booking is needed by 2027-02-01 because good firms book out. Owner: Hamid Farzan.

**DEP-19 OEM claim and parts punchout partners.** Corvane Engines (warranty claim API) and Axlewright Parts Supply (cXML punchout) must agree to integrate by 2027-08-31 for the P3 build. Owner: Farah Qureshi. See RISK-16.

**DEP-20 Fuel card and data providers.** FuelPath (daily SFTP file) and Meridian Fleet Card (REST API polled every 4 hours) provide data for FR-INT-007 and FR-INT-008, and a VIN decoding service supports FR-AST-003. Agreements and sample data are needed by 2027-03-31. Owner: Farah Qureshi.

### 18.3 Dependency Register

| ID | Dependency | Type | Owner | Needed by | Needed for | Fallback if late |
| --- | --- | --- | --- | --- | --- | --- |
| DEP-01 | Cell foundation (`use2-c01` to `use2-c03`, `cac1-c01`) | Internal | Kenji Arakawa | 2026-12-14 (c01); 2027-03-08 (c02); 2027-06-14 (c03); 2027-10-04 (cac1-c01) | All phases | Place tenants in the existing cell until capacity is reached |
| DEP-02 | Tenant, identity and authz services | Internal | Priya Ramanathan (Platform) | 2026-12-14 | P0 sign-in and provisioning | None; blocks P0 |
| DEP-03 | EMQX broker and telematics ingest | Internal | Owen Tradd | 2026-12-14 | FR-TEL-002, FR-TEL-003 | Brightwater only at P0 |
| DEP-04 | Mobile offline store and sync | Internal | Elena Vasquez-Moore | 2026-12-14 | FR-MOB-007, FR-MOB-008 | Online-only pilot with paper fallback |
| DEP-05 | Temporal workflow engine | Internal | Kenji Arakawa | 2026-12-14 (PM); 2027-03-08 (others) | FR-PM-007, FR-TEN-010, FR-MIG-* | Scheduled jobs for PM generation |
| DEP-06 | Classic extraction tooling | Internal | Farah Qureshi | 2027-03-08 | FR-MIG-002 | CSV export from Classic |
| DEP-07 | Feature flag service | Internal | Kenji Arakawa | 2026-12-14 | Phased delivery | Configuration flags per environment |
| DEP-08 | Analytics marts in ClickHouse | Internal | Owen Tradd | 2026-12-14 (first); 2027-06-14 (full) | FR-ANL-001 to FR-ANL-024 | Direct queries on cell databases |
| DEP-09 | Keelson integration agreement and test pool | External | Owen Tradd | 2026-11-16 | FR-TEL-001, FR-TEL-002 | Brightwater only at P0 |
| DEP-10 | Brightwater webhook and replay API | External | Owen Tradd | 2026-12-14 | FR-TEL-003 | Rely on Tidewater raw store |
| DEP-11 | Gannet Cloud API access and rate limits | External | Owen Tradd | 2027-01-29 | FR-TEL-004 | Move Gannet to P2 |
| DEP-12 | Ridgeback RBP v3 specification and test device | External | Owen Tradd | 2027-07-12 | FR-TEL-005 | Defer Ridgeback past P3 |
| DEP-13 | Northline OEM Connect and warranty portal | External | Farah Qureshi | 2027-03-31 | FR-TEL-006, FR-INT-011, FR-INT-012 | Manual warranty claims |
| DEP-14 | Ledgerline, Bookwright Online and Quarry Financials access | External | Farah Qureshi | 2027-02-26 | FR-INT-002 to FR-INT-004 | CSV export (FR-INT-018) |
| DEP-15 | Stripe Billing and Stripe Connect approval | External | Carl Ostrowski | 2027-01-29 (Billing); 2027-09-30 (Connect) | FR-BIL-*, FR-MKT-016 | Invoice billing; payments stay outside the platform |
| DEP-16 | Auth0 enterprise connections and capacity | External | Hamid Farzan | 2027-03-08 | FR-IAM-003, FR-IAM-004 | Email and password with MFA |
| DEP-17 | SOC 2 auditor engagement | External | Hamid Farzan | 2026-12-01 | NFR-SEC-009 | Delay Type I; notify customers |
| DEP-18 | Penetration test vendor | External | Hamid Farzan | 2027-02-01 | NFR-SEC-008 | Secondary vendor on retainer |
| DEP-19 | Corvane Engines claim API and Axlewright punchout | External | Farah Qureshi | 2027-08-31 | FR-INT-013, FR-INT-014 | Deliver other P3 items; defer these Could and Should items |
| DEP-20 | FuelPath, Meridian Fleet Card and VIN decoding | External | Farah Qureshi | 2027-03-31 | FR-INT-007, FR-INT-008, FR-AST-003 | Manual CSV upload |


## 19. Risks

### 19.1 Risk Assessment Method

Each risk is scored on likelihood (L) and impact (I), each from 1 to 5, and the score is L multiplied by I. Likelihood 1 means unlikely in the period and 5 means almost certain. Impact 1 means a minor delay or cost, 3 means a missed phase exit criterion or a goal metric missed by a small amount, and 5 means a missed company goal (G-01 to G-07), a regulatory failure or a loss of customer data. Scores of 15 or more are High, 8 to 14 are Medium, and 7 or less are Low. Every risk has an owner, a phase in which it is most active, a mitigation and a trigger that tells the owner to act. Priya Ramanathan reviews the register at the monthly product and engineering review, and scores are re-assessed at every go/no-go (section 22.2). The register uses the risk identifiers RISK-01 to RISK-24; identifiers are never reused.

### 19.2 Risk Register

| ID | Risk | L | I | Score | Phase | Owner | Mitigation | Trigger |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| RISK-01 | Classic migration takes longer than planned | 4 | 5 | 20 | P1 to P3 | Rosalind Mbeki | Trial migrations in sandboxes, two migration squads from Wave 2, early scheduling of complex customers | Wave 1 median time to go-live above 45 days |
| RISK-02 | Telematics vendor API changes | 4 | 4 | 16 | P0 to P3 | Owen Tradd | Versioned adapters, contract tests in CI, vendor change notices in agreements, raw landing before parse | Any vendor schema change without 60 days notice |
| RISK-03 | Technician adoption of mobile is low | 3 | 5 | 15 | P0 to P1 | Elena Vasquez-Moore | Field testing in real bays, glove-friendly design, 30-minute training, supervisor dashboards on adoption | Mobile labor share under 40% at 8 weeks |
| RISK-04 | SOC 2 Type II slips past 2027-11-15 | 3 | 5 | 15 | P1 to P3 | Hamid Farzan | Auditor engaged by 2026-12-01, control owners named, monthly evidence reviews | Any control exception in the first 90 days of the window |
| RISK-05 | Hosting cost above $1.10 per vehicle | 3 | 5 | 15 | P2 to P3 | Kenji Arakawa | Cost per vehicle tracked monthly, ClickHouse tiering to S3, Graviton nodes, cost-based design reviews | Monthly cost above $1.40 per vehicle at P2 |
| RISK-06 | Keelson broker load exceeds design | 3 | 4 | 12 | P1 to P3 | Owen Tradd | Load tests to 25,000 messages per second, EMQX scale-out, per-tenant connection limits | Broker CPU above 60% sustained |
| RISK-07 | Marketplace has too few vendors at launch | 3 | 4 | 12 | P2 | Farah Qureshi | Seed vendors from tenants' existing outside shops, vendor invites in the quote flow, regional focus around design partners | Fewer than 100 verified vendors at GA |
| RISK-08 | Stripe Connect onboarding friction for small shops | 3 | 3 | 9 | P3 | Farah Qureshi | Assisted onboarding, payout preview before first invoice, ACH default | Onboarding completion under 60% |
| RISK-09 | Data quality of Classic records | 4 | 3 | 12 | P1 to P3 | Rosalind Mbeki | Assessment scoring (FR-MIG-001), validation rules, customer-signed reconciliation | More than 5% of records rejected in a trial migration |
| RISK-10 | Cross-tenant data leak | 2 | 5 | 10 | All | Hamid Farzan | Row-Level Security on every table, cross-tenant tests in CI, quarterly isolation test, per-tenant keys for attachments | Any isolation test failure |
| RISK-11 | Regulatory change to DVIR rules | 2 | 4 | 8 | All | Gloria Featherstone | Rules configured as templates (FR-CMP-001), regulatory watch, 3-year retention exceeds minimums | Federal notice of proposed rulemaking |
| RISK-12 | Key-person risk in the Signals squad | 3 | 4 | 12 | P0 to P2 | Marcus Lindqvist | Pair ownership of each vendor adapter, runbooks, cross-training with Platform | Departure or extended absence of a Signals lead |
| RISK-13 | Canadian residency delays | 3 | 3 | 9 | P3 | Kenji Arakawa | Cell template proven in us-east-2, early ca-central-1 account, residency audit script | cac1-c01 not ready at 2027-09-06 |
| RISK-14 | ERP connector maintenance cost | 3 | 3 | 9 | P1 to P3 | Farah Qureshi | Connector framework with shared mapping, CSV fallback, limit to 3 connectors at GA | Connector defects above 10% of Integrations squad time |
| RISK-15 | Offline sync conflicts erode trust | 3 | 4 | 12 | P0 to P1 | Elena Vasquez-Moore | Append-only labor and parts, server-authoritative status, visible conflict log | Conflict reports from more than 2 tenants in a month |
| RISK-16 | OEM warranty API access agreements | 4 | 3 | 12 | P2 to P3 | Farah Qureshi | Early executive outreach, lookup before claims, manual claim fallback | No signed agreement by 2027-06-14 |
| RISK-17 | Pricing resistance from municipal buyers | 3 | 3 | 9 | P1 to P2 | Carl Ostrowski | Annual billing aligned to fiscal years, public-sector packaging, volume discounts | Municipal win rate under 25% |
| RISK-18 | Auth0 cost growth | 3 | 3 | 9 | P2 to P3 | Hamid Farzan | Monthly active user model, driver accounts without email, contract renegotiation at 300 tenants | Auth0 cost above 6% of revenue |
| RISK-19 | ClickHouse cost growth | 3 | 3 | 9 | P2 to P3 | Lena Hartmann | 90-day hot window, rollups, cold archive to S3, per-tenant usage tracking | Storage growth above forecast by 25% |
| RISK-20 | Noisy-neighbor incidents | 3 | 4 | 12 | P2 to P3 | Isaac Boateng | Per-tenant rate limits and quotas, cell capacity limits, dedicated cells for the largest tenants | Latency SLO breach caused by one tenant |
| RISK-21 | Accessibility gaps in shop environments | 2 | 3 | 6 | P0 to P2 | Bao Nguyen | Field usability sessions, 48 dp touch targets, high-contrast mode, color never the only signal | Audit finding above AA level in WCAG 2.2 |
| RISK-22 | Gannet rate limits | 3 | 3 | 9 | P1 to P2 | Owen Tradd | Adaptive polling, per-account backoff, agreed limits in contract | Gannet delivery above 180 seconds at p95 |
| RISK-23 | Scope creep into dispatch and routing | 3 | 3 | 9 | All | Priya Ramanathan | Out-of-scope list in section 5.4, written scope decisions, partner expectations managed | More than 3 customer requests per month for dispatch features |
| RISK-24 | Design partner churn | 2 | 4 | 8 | P0 to P1 | Rosalind Mbeki | Named executive sponsor per partner, weekly feedback review, priority fixes | A partner misses two scheduled feedback sessions |

### 19.3 Top Five Risks and Mitigations

The top five risks by score are RISK-01 to RISK-05, the same five summarized in section 1.7. They are presented in score order.

#### RISK-01 Classic migration takes longer than planned (score 20)

Goal G-01 requires 180 of 212 Classic customers to migrate by 2028-06-30, and the waves leave no slack at the end: Wave 3 ends 2028-05, one month before the sunset. Classic customers differ widely in size, data quality and willingness to change, and each migration needs customer staff time. If time to go-live stays near the 64-day Classic baseline instead of the 30-day target for S and M tenants (SM-10), Customer Success capacity becomes the bottleneck.

Mitigations: run trial migrations into sandboxes before any cut-over (FR-MIG-006); keep cut-over reversible for 14 days (FR-MIG-008); form two migration squads from Wave 2; schedule the largest and most complex customers early in Wave 3; and track migration time per customer in migration-service records (SM-01). Contingency: extend capacity with contract migration engineers, and, if Wave 2 ends behind plan by more than 20 customers, the CEO and CFO decide whether to extend Classic hosting past 2028-06-30. Owner: Rosalind Mbeki.

#### RISK-02 Telematics vendor API changes (score 16)

Five vendors with five transports (MQTT, webhooks, polling, a binary protocol and OEM webhooks) mean frequent upstream changes outside Tidewater's control. A change that breaks parsing stops signals, faults and meter readings for every tenant on that vendor, which hits goals G-04 and G-05 and the PM due calculation that depends on meters (FR-TEL-010).

Mitigations: raw messages are landed unparsed before normalization (FR-TEL-021), so a parser fix can reprocess; each adapter has contract tests against recorded vendor payloads in CI; vendor agreements require 60 days' notice of breaking changes; replay after outage (FR-TEL-017) restores data; and telematics connection health is visible to tenant administrators (FR-TEL-013, NFR-OBS-004). Owner: Owen Tradd.

#### RISK-03 Technician adoption of mobile is low (score 15)

If technicians keep paper and type labor in later, labor hours, parts and PM completions lag, PM compliance stays flat and cost data is unreliable. Only 22% of labor hours were logged in the mobile channel on Classic, and SM-06 requires at least 80% within 90 days of go-live. Garage bays without Wi-Fi and with weak LTE, and users working with gloves, make a poor app costly.

Mitigations: offline operation for 72 hours (FR-MOB-007), glove-friendly targets (FR-MOB-015), a 30-minute training target (NFR-USE-001), shared shop device mode (FR-MOB-023), supervisor visibility of unlogged labor, and a P0 exit criterion on mobile labor capture (EXIT-P0-03). Persona P-02, Keisha Barnwell, is the reference user for design reviews. Owner: Elena Vasquez-Moore.

#### RISK-04 SOC 2 Type II slips past 2027-11-15 (score 15)

Many Enterprise and municipal buyers will not sign without a SOC 2 report. A Type I report is due 2027-03-31 and a Type II observation window runs from 2027-04-01 to 2027-09-30, with the report by 2027-11-15 (NFR-SEC-009). Any control exception inside the window can qualify the opinion or extend the window.

Mitigations: engage the auditor by 2026-12-01 (DEP-17); name an owner for every control; automate evidence collection; hold a monthly control review; run a readiness assessment before the window opens; and set expectation with prospects that Type I is available from 2027-03-31. Contingency: if the window must be extended, Hamid Farzan informs customers in writing and offers security questionnaires and the penetration test summary as interim evidence. Owner: Hamid Farzan.

#### RISK-05 Hosting cost above $1.10 per vehicle (score 15)

Goal G-07 sets hosting cost at or below $1.10 per powered vehicle per month at full scale with gross margin of at least 78%, against $2.85 on Classic (SM-13). Telematics storage and ClickHouse queries scale with connected vehicles, and a shared cluster needs a high utilization to pay off. Early phases have few vehicles, so the cost per vehicle will be higher than the target and the risk is about the slope.

Mitigations: report cost per vehicle monthly from the AWS cost and usage report; keep raw telematics hot for only 90 days; use Graviton nodes with Karpenter; pursue savings plans after P2; review designs for cost; and apply checkpoints at EXIT-P2-09 ($1.40 or less at 2027-10-31) and EXIT-P3-11 ($1.30 or less at 2027-12-31). Owner: Kenji Arakawa.

## 20. Assumptions

Assumptions are conditions the plan treats as true without proof. Each has an owner who validates it by the date shown; a failed assumption is converted into a risk (section 19) or an open question (section 21).

| ID | Assumption | Basis | Owner | Validate by | If wrong |
| --- | --- | --- | --- | --- | --- |
| ASM-01 | The five design partners stay engaged through P0 and P1 | Signed design partner agreements and executive sponsors | Rosalind Mbeki | 2027-03-08 | Replace with prospects; see RISK-24 |
| ASM-02 | At least 180 of 212 Classic customers are willing to migrate | Customer conversations and renewals history | Rosalind Mbeki | 2027-06-30 | Revisit G-01 with the CEO |
| ASM-03 | Telematics vendors honor their published APIs for the plan period | Vendor agreements | Owen Tradd | Quarterly | RISK-02 mitigations |
| ASM-04 | 70% of powered vehicles connect to telematics by 2028-12-31 (196,000 vehicles); about 60,000 at GA | Customer survey and Classic device data | Owen Tradd | 2027-12-31 | Re-size ingest and cost model |
| ASM-05 | Tenant mix in 2028 is Essentials 35%, Professional 45%, Enterprise 20% | Pipeline analysis | Carl Ostrowski | 2027-10-31 | Revise ARR forecast |
| ASM-06 | The blended realized price is about $16.70 per powered vehicle per month after volume discounts | Plan mix and discount schedule | Carl Ostrowski | 2027-12-31 | $56M ARR target at risk |
| ASM-07 | Work order volume is about 9 per powered vehicle per year | Classic data | Elena Vasquez-Moore | 2027-06-30 | Resize database and search |
| ASM-08 | A DVIR is submitted about 1.6 times per CDL vehicle per operating day | Design partner data | Gloria Featherstone | 2027-04-05 | Resize compliance storage |
| ASM-09 | Technicians own or are issued smartphones running iOS 16+ or Android 11+ | Design partner survey | Elena Vasquez-Moore | 2026-12-14 | Fund shared devices per FR-MOB-023 |
| ASM-10 | Weak LTE and no Wi-Fi in bays is the typical case, so offline for 72 hours covers realistic outages | Site visits | Bao Nguyen | 2027-02-26 | Extend the offline window |
| ASM-11 | Aurora PostgreSQL with Row-Level Security meets isolation and performance needs for 150 tenants per cell | Architecture review and load tests | Tomasz Wierzbicki | 2027-03-08 | Move to schema-per-tenant in cells |
| ASM-12 | A cell holds 150 tenants or 60,000 powered vehicles, whichever comes first, within the cost target | Capacity tests | Kenji Arakawa | 2027-06-14 | Add cells sooner |
| ASM-13 | Vendors will adopt the marketplace if fleets send them requests | Interviews with outside shops such as P-07 Derek Fontaine's | Farah Qureshi | 2027-07-12 | RISK-07 mitigations |
| ASM-14 | Stripe Connect Express is approved for marketplace payouts in the US and Canada | Stripe pre-approval discussions | Carl Ostrowski | 2027-09-30 | Keep payments outside the platform |
| ASM-15 | DOT/FMCSA rules for DVIR and annual inspection (49 CFR 396.11, 396.13, 396.17) do not change materially in the plan period | Regulatory watch | Gloria Featherstone | Quarterly | RISK-11 |
| ASM-16 | ELD hours-of-service logs, dispatch and routing, and IFTA remain with other products and are not required for any buyer to adopt the Platform | Sales feedback | Priya Ramanathan | 2027-07-12 | Reconsider scope; see RISK-23 |
| ASM-17 | Customer data can be hosted in AWS us-east-2 with DR in us-west-2 for all US tenants | Customer contracts | Hamid Farzan | 2027-01-11 | Add region options |
| ASM-18 | Municipal and utility buyers can contract on annual terms with invoicing on NET 30 | Procurement conversations | Carl Ostrowski | 2027-04-05 | Offer purchase-order based terms |
| ASM-19 | Classic customers accept the sunset on 2028-06-30 with read-only access until 2028-09-30 | Contract terms and notices | Rosalind Mbeki | 2027-04-05 | Offer a paid extension; see OQ-01 |
| ASM-20 | Headcount of 164, including 58 engineers in 8 squads, is maintained through 2027 and is enough for the plan | Series B hiring plan | Marcus Lindqvist | Quarterly | Descope Could items |

## 21. Open Questions

Open questions are decisions not yet made. Each has an owner and a date by which the decision must be made to protect the plan. Answers are recorded in the revision history of this document.

| ID | Question | Context | Owner | Decide by |
| --- | --- | --- | --- | --- |
| OQ-01 | Should stragglers who cannot migrate by 2028-06-30 be offered a paid extension of Classic read-only access past 2028-09-30? | Sunset plan (section 17.7) sets read-only access to end on 2028-09-30; a few customers may need records longer | Rosalind Mbeki | 2028-02-01 |
| OQ-02 | Should the vendor portal be localized in Spanish at P2 or only with French-Canadian at P3? | Mobile and web are bilingual at P0; vendors such as P-07 operate near Tucson | Farah Qureshi | 2027-04-05 |
| OQ-03 | Should DVIR retention be configurable above the 3-year default? | The default is 3 years (the regulatory minimum is 3 months); some customers' insurers or contracts require longer | Gloria Featherstone | 2027-03-08 |
| OQ-04 | Should included SMS messages be pooled across a tenant or allocated per user? | Included SMS is 1,000, 5,000 and 25,000 a month by plan, with overage at $0.02 per message | Carl Ostrowski | 2027-04-05 |
| OQ-05 | Should FIFO costing be offered beyond Enterprise? | FIFO is P3 for Enterprise (FR-INV-008); Professional customers have asked | Elena Vasquez-Moore | 2027-09-06 |
| OQ-06 | What commercial terms should apply to Northline OEM Connect data and warranty claims? | Needed for DEP-13 | Farah Qureshi | 2027-03-31 |
| OQ-07 | Should non-powered assets continue to be billed at 40% of the vehicle rate, or by size bands? | Trailers average 1.7 per powered vehicle for trucking tenants and 0.55 overall; the flat 40% rate may over-charge heavy trailer fleets (FR-BIL-003) | Carl Ostrowski | 2027-03-08 |
| OQ-08 | Should the 30-day trial be extended to Enterprise-sized prospects? | Trials cover Essentials and Professional up to 100 vehicles | Carl Ostrowski | 2027-04-05 |
| OQ-09 | Should Professional tenants be able to buy a sandbox tenant as an add-on? | Sandboxes are Enterprise only (FR-TEN-008) | Priya Ramanathan | 2027-07-12 |
| OQ-10 | How should the Essentials telematics add-on ($6 per vehicle per month, one vendor connection) handle tenants with mixed fleets? | Many trucking tenants use more than one vendor | Owen Tradd | 2027-03-08 |
| OQ-11 | Should the 2.5% marketplace transaction fee be waived for vendors' first 90 days? | Supports RISK-07 mitigation and vendor liquidity | Farah Qureshi | 2027-09-06 |
| OQ-12 | How will Canadian prices (C$19, C$37, C$55) be reviewed against exchange rates? | Fixed list prices in CAD at P3 | Carl Ostrowski | 2027-09-06 |
| OQ-13 | Is French-Canadian needed on the vendor portal and public documents at P3? | FR-MOB-021 and FR-NTF-014 cover app and notifications | Bao Nguyen | 2027-07-12 |
| OQ-14 | How are US tenants with Canadian locations assigned to a cell and region? | FR-TEN-014 lets a tenant choose a data residency region | Kenji Arakawa | 2027-07-12 |
| OQ-15 | Should the dedicated cell minimum of 2,000 vehicles apply to a group of related tenants? | Dedicated cell add-on is $6,000 per month with a 2,000-vehicle minimum | Kenji Arakawa | 2027-09-06 |
| OQ-16 | Should Gannet move to push delivery if Gannet offers it? | Polled delivery is p95 180 seconds; push vendors are 60 seconds | Owen Tradd | 2027-06-14 |
| OQ-17 | Under what terms is the SOC 2 report shared with prospects? | Type I on 2027-03-31; Type II on 2027-11-15 | Hamid Farzan | 2027-03-08 |
| OQ-18 | Which tablets and shared devices are certified for the technician app? | Shared shop device mode (FR-MOB-023) and managed configuration (FR-MOB-022) | Elena Vasquez-Moore | 2027-04-05 |


## 22. Launch Readiness

Exit criteria (section 17) show that a phase worked. Launch readiness criteria show that the next phase may start. Both apply, and the go/no-go board in section 22.2 checks the readiness criteria before each launch date.

### 22.1 Launch Readiness Criteria by Phase

Criteria accumulate: a criterion for P0 still applies at P1 unless replaced by a stricter one in the same row.

| Area | P0 (2027-01-11) | P1 (2027-04-05) | P2 (2027-07-12) | P3 (2027-11-01) |
| --- | --- | --- | --- | --- |
| Product | All P0 Must FRs pass acceptance in staging | All P1 Must FRs pass acceptance; migration tooling passes trial migrations | All P2 Must FRs pass acceptance; pricing pages and plan limits match section 22.4 | All P3 Must FRs pass acceptance; Canadian prices, French-Canadian strings and Schedule 1 forms approved |
| Quality | No open Severity 1 or 2 defects; offline test passes | No open Severity 1 or 2 defects; migration reconciliation accurate to the record | No open Severity 1 or 2 defects; load test at 25,000 messages per second sustained and 50,000 for 15 minutes | Same as P2 plus Canada cell load test |
| Security | Isolation tests in CI; encryption in transit and at rest verified | SOC 2 Type I report issued 2027-03-31; vulnerability SLAs met (critical 7 days, high 30, medium 90) | Pre-GA penetration test (2027-05) findings fixed; SOC 2 Type II window running | SOC 2 Type II report issued by 2027-11-15; subprocessor list updated for Canada |
| Reliability | Backups and point-in-time recovery working; runbook for every paging alert | DR restore test at cell level passed (quarterly); status page live | Regional failover game day completed (twice a year); 99.95% Enterprise SLA monitoring in place | Failover and restore tested in `cac1-c01` |
| Operations | On-call rota for design partner period | 24x7 on-call (NFR-OBS-003); incident process rehearsed | Per-tenant SLO dashboards (NFR-OBS-002); SLA credit process (FR-BIL-016) ready | On-call covers Canadian business hours and French-language support intake |
| Support | Design partner channel and weekly review | Support tiers and response times published; support staff trained | Self-service help center, named CSMs for Enterprise tenants | French-Canadian help content for mobile |
| Commercial | Design partner agreements signed | Stripe Billing live; contract templates for three plans | Public price list; Classic new sales stop | Stripe Connect approved; CAD billing live; marketplace fee terms published |
| Compliance | DVIR and record history verified against 49 CFR 396.11 and 396.3 by Gloria Featherstone | Annual inspection, audit pack and read-only auditor verified (49 CFR 396.17) | Audit pack export under 10 minutes for 500 assets and 12 months | Canadian inspection rules verified by a consultant |

### 22.2 Go/No-Go Process

The go/no-go board decides whether each phase launches on its date. It consists of Priya Ramanathan (chair, VP Product), Marcus Lindqvist (CTO), Hamid Farzan (CISO), Gloria Featherstone (Director of Regulatory Compliance), Rosalind Mbeki (VP Customer Success), Carl Ostrowski (CFO) and Isaac Boateng (SRE Lead, non-voting but able to raise a reliability veto). Dana Okafor-Reyes (CEO) is the final decision maker for P2 and P3 and is informed for P0 and P1.

The process has four steps:

1. **T minus 21 days: readiness review.** Each board member scores their area (section 22.1) as green, amber or red with evidence. Exit criteria from the previous phase are presented at the same meeting.
2. **T minus 14 days: scope lock.** Any Should or Could requirement that is not on track is formally deferred and the phase scope is frozen; flags for deferred items stay off.
3. **T minus 7 days: go/no-go meeting.** A decision of go requires no red areas. Amber areas require a named owner and a date. Reliability veto, a security red or a compliance red each block launch regardless of other scores.
4. **T minus 2 days: final confirmation.** The chair confirms that no new defect of Severity 1 or 2 has been found and that rollback by flag is rehearsed.

If the decision is no-go, the board states the reason, the conditions to reconvene and the new date, which is recorded in the launch decision log. The launch moves by no more than 14 days without CEO approval. Launches are not held on the last two business days of a month or the week of a US federal holiday, because finance and support capacity is reduced.

### 22.3 Support and Operations Readiness

Customer Success and support has 31 people at 2026-10. Support readiness is judged against the service commitments of each plan: Essentials has business-hours support with a Priority 1 response in 4 business hours; Professional has support 12 hours a day, 5 days a week, with a Priority 1 response in 1 hour; Enterprise has 24x7 support, a Priority 1 response in 30 minutes and a named customer success manager.

Readiness items are as follows.

- **Training.** All support staff complete product certification for the phase before launch, including offline mobile behavior, DVIR and compliance basics, and telematics troubleshooting.
- **Runbooks.** Every paging alert has a runbook (NFR-MAINT-004), and Customer Success has a playbook for the top 20 customer issues.
- **Status and communication.** The status page at `status.tidewater.app` is live and updated within 15 minutes of an incident (NFR-AVL-006).
- **On-call.** Engineering on-call is 24x7 through PagerDuty from P1 (NFR-OBS-003); each squad owns its services' alerts.
- **Customer health.** Integration and telematics health views are visible to tenant administrators (NFR-OBS-004), and Customer Success monitors per-tenant SLO dashboards (NFR-OBS-002).
- **Support access.** Staff access to tenant data is with customer consent (FR-TEN-013) and recorded in the audit log.
- **Disaster recovery.** Regional failover game day is run twice a year, and cell-level restore is exercised quarterly, against an RPO of 15 minutes and an RTO of 4 hours (NFR-DR-001, NFR-DR-002).
- **Support volume goal.** Support tickets per 100 vehicles per month fall from 2.9 on Classic to 1.5 or less (SM-15).

### 22.4 Pricing and Packaging at Launch

List prices apply per billable vehicle per month on annual contracts. A billable vehicle is the highest count of active powered assets on any day of the billing period. Month-to-month contracts cost 15% more. Non-powered assets bill at 40% of the plan's vehicle rate. Volume discounts are 10% above 1,000 vehicles, 20% above 2,500 and up to 30% for XL tenants by negotiation. Plans are available from P1 (FR-BIL-001); features that depend on later phases are marked with the phase in which they arrive.

| | Essentials | Professional | Enterprise |
| --- | --- | --- | --- |
| Price (USD) | **$14** | **$27** | **$41** |
| Price (CAD, from P3) | C$19 | C$37 | C$55 |
| Minimum | 50 vehicles | 50 vehicles | 500 vehicles |
| Office seats included (technicians and drivers are always unlimited) | 5 | 25 | Unlimited |
| Extra office seat | $29 per month | $29 per month | Not applicable |
| Locations | 1 | 10 | 60 |
| Telematics | Add-on $6 per vehicle per month, 1 vendor connection | Included, up to 3 vendor connections | Included, unlimited connections |
| Purchasing approvals and three-way match | Not included | Included | Included |
| Marketplace | Browse only | Included | Included |
| Custom roles (P2) | Not included | Up to 10 | Unlimited |
| SSO (SAML and OIDC) | Not included | Included | Included |
| SCIM provisioning (P2) | Not included | Not included | Included |
| Public API (P2) | Read-only, 120 requests per minute | Read and write, 600 requests per minute | Read and write, 1,200 requests per minute |
| Webhooks (P2) | Not included | 10 endpoints | 50 endpoints |
| ERP and fuel card integrations | CSV export only | 1 ERP plus 1 fuel card | Unlimited |
| OEM warranty automation | Not included | Lookup only | Lookup plus automated claims (P3) |
| Report builder and scheduled reports | Standard reports only | Included | Included, plus data export to customer S3 |
| Attachment storage | 25 GB | 250 GB | 2 TB |
| Sandbox tenant (P2) | Not included | Not included | 1 included |
| Audit log retention visible in UI | 90 days | 1 year | 7 years plus export |
| Availability SLA | 99.5% | 99.9% | 99.95% |
| SLA service credit (first tier) | 10% | 10% | 10% |
| Support | Business hours, P1 response 4 business hours | 12x5, P1 response 1 hour | 24x7, P1 response 30 minutes, named CSM |
| Dedicated cell (P3) | Not included | Not included | Add-on $6,000 per month, minimum 2,000 vehicles |

**SLA credits.** If monthly availability is below the plan SLA, the credit is 10% of the monthly fee; below the SLA minus 0.5 points, 25%; below 99.0%, 50% (FR-BIL-016). Scheduled maintenance is not excluded from availability, and deployments are expected to be zero-downtime.

**Trials.** A 30-day free trial of Essentials or Professional is available for up to 100 vehicles, with no card required (FR-BIL-008).

**Included messaging.** Included SMS is 1,000 per month on Essentials, 5,000 on Professional and 25,000 on Enterprise, with overage at $0.02 per message (FR-BIL-012).

**Billing mechanics.** Billing runs through Stripe Billing: annual invoices in advance with a monthly true-up for billable-vehicle growth; card or ACH for Essentials and Professional, and invoice with NET 30 for Enterprise. A failed payment has a 14-day grace period, after which the tenant is read-only, and the tenant is suspended after 45 days (FR-BIL-010).

**Marketplace fees.** The marketplace is free for fleets and vendors list for free. From P3, when payments run through the platform, vendors pay a 2.5% transaction fee capped at $250 per invoice.


## Appendix A. Requirements Traceability Matrix

This appendix traces every functional requirement in the register (350 in total, sections 9 to 13) to the business goals it serves, the user journeys that exercise it, the personas it is written for, the service that owns it and the acceptance criteria that prove it. A.7 then maps the non-functional requirements of section 14 onto the functional areas they constrain. The matrix is generated from the requirement register and must be regenerated whenever a requirement is added, retitled, re-prioritized or moved between phases.

### A.1 How to Read the Matrix

Each row is one functional requirement. The columns are used as follows.

| Column | Meaning |
| --- | --- |
| ID | The requirement ID, `FR-<AREA>-<NNN>`, as defined in the owning section (see the Requirement Conventions and ID Scheme in the Document Control) |
| Title | The requirement title exactly as it appears in the requirement heading |
| Pri | Must, Should or Could (MoSCoW). Must requirements are required for the phase in which they are scheduled; Should requirements are scheduled and expected but may slip one phase with Product approval; Could requirements are scheduled only when capacity allows |
| Phase | The release phase in which the requirement is first delivered: P0 Private Alpha (2027-01-11), P1 Limited Availability (2027-04-05), P2 General Availability (2027-07-12) or P3 Expansion (2027-11-01). See section 17, Release Phasing |
| Goals | The business goals G-01 to G-07 (section 4.1) the requirement contributes to. Unless a requirement names its own goal, it carries the default goals of its capability area. A success metric in parentheses, such as (SM-05), marks a requirement that is the measuring instrument for that metric |
| Journeys | The user journeys UJ-01 to UJ-16 (section 7) in which the requirement is exercised. A dash means the requirement is not exercised by a named journey; it is still covered by its acceptance criteria |
| Personas | The personas P-01 to P-08 (section 6) the requirement is written for. For a requirement exercised by journeys, the personas are those of the journeys; otherwise they are the default personas of the capability area |
| Owning service | The service that implements the requirement, from the service catalog in the architecture document. For FR-MOB the owner is the mobile client unless the behavior lives in mobile-sync-service |
| Acceptance criteria | The acceptance criteria IDs, `AC-<AREA>-<NNN>-<n>`. Every requirement carries at least two, defined inline in its requirement entry. Criteria marked (B) are repeated in Appendix B for Must P0 requirements in telematics, faults, compliance and mobile |

Default goals and default personas by capability area are summarized below. The goals column in each table applies them, with the exceptions noted on individual requirements.

| Area | Section | Default goals | Default personas | Primary service |
| --- | --- | --- | --- | --- |
| FR-AST | 9.2 | G-03, G-04 | P-01, P-02 | asset-service |
| FR-WO | 9.3 | G-03, G-04, G-05 | P-01, P-02 | workorder-service |
| FR-PM | 9.4 | G-03 | P-01, P-02 | pm-service |
| FR-INV | 10.1 | G-04, G-07 | P-03 | inventory-service |
| FR-PUR | 10.2 | G-04, G-07 | P-03 | purchasing-service |
| FR-MOB | 10.3 | G-03, G-04 (SM-06) | P-02, P-05 | mobile-sync-service and mobile client |
| FR-TEL | 11.1 | G-04, G-05 | P-01 | telematics-ingest, telematics-normalizer |
| FR-FLT | 11.2 | G-05 | P-01 | fault-service |
| FR-CMP | 11.3 | G-06 | P-04, P-05 | compliance-service |
| FR-MKT | 12.1 | G-02, G-04 (SM-14) | P-07, P-01 | marketplace-service |
| FR-ANL | 12.2 | G-03, G-04, G-07 | P-06, P-01 | analytics-service |
| FR-INT | 12.3 | G-02, G-07 | P-08 | integration-hub |
| FR-TEN | 13.1 | G-01, G-02 | P-08 | tenant-service |
| FR-IAM | 13.2 | G-02, G-06 | P-08 | identity-service, authz-service |
| FR-BIL | 13.3 | G-02, G-07 | P-06 | billing-service |
| FR-NTF | 13.4 | G-03, G-05 | P-01 | notification-service |
| FR-MIG | 13.5 | G-01 | P-01, P-08 | migration-service |

The register totals by priority and phase are as follows. The totals are the contract for scope: a change to any cell requires a change to the requirement register and to section 17.

| Priority | P0 | P1 | P2 | P3 | Total |
| --- | --- | --- | --- | --- | --- |
| Must | 125 | 81 | 32 | 8 | 246 |
| Should | 4 | 42 | 35 | 4 | 85 |
| Could | 0 | 0 | 10 | 9 | 19 |
| Total | 129 | 123 | 77 | 21 | 350 |

The 125 Must requirements at P0 are the minimum content of the Private Alpha (section 17.3). The 246 Must requirements in all phases are the minimum content of the product at the end of P3. Goal coverage is complete: every goal G-01 to G-07 is served by at least one Must requirement, and the goals with the most direct requirements are G-03 and G-04 (assets, work orders, preventive maintenance, parts and mobile), G-05 (faults and notifications), G-06 (compliance and identity) and G-01 (tenant administration and migration).

### A.2 Assets, Work Orders and Preventive Maintenance

Source: section 9. Requirements are owned by asset-service, workorder-service and pm-service (squads Shop Floor and Platform).

#### FR-AST Asset registry (18 requirements, section 9.2)

| ID | Title | Pri | Phase | Goals | Journeys | Personas | Owning service | Acceptance criteria |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| FR-AST-001 | Create and edit an asset | Must | P0 | G-03, G-04 | — | P-01, P-02 | asset-service | AC-AST-001-1, -2 |
| FR-AST-002 | Bulk import assets from CSV | Must | P0 | G-03, G-04 | UJ-15 | P-01 | asset-service | AC-AST-002-1, -2 |
| FR-AST-003 | Decode VIN to populate make, model and year | Should | P0 | G-03, G-04 | — | P-01, P-02 | asset-service | AC-AST-003-1, -2 |
| FR-AST-004 | Define asset classes | Must | P0 | G-03, G-04 | — | P-01, P-02 | asset-service | AC-AST-004-1, -2 |
| FR-AST-005 | Define static and rule-based asset groups | Should | P1 | G-03, G-04 | — | P-01, P-02 | asset-service | AC-AST-005-1, -2 |
| FR-AST-006 | Track asset lifecycle status | Must | P0 | G-03, G-04 | — | P-01, P-02 | asset-service | AC-AST-006-1, -2 |
| FR-AST-007 | Record manual meter readings | Must | P0 | G-03, G-04 | — | P-01, P-02 | asset-service | AC-AST-007-1, -2 |
| FR-AST-008 | Validate meter readings and reject outliers | Must | P0 | G-03, G-04 | — | P-01, P-02 | asset-service | AC-AST-008-1, -2 |
| FR-AST-009 | Show consolidated meter history | Should | P0 | G-03, G-04 | — | P-01, P-02 | asset-service | AC-AST-009-1, -2 |
| FR-AST-010 | Bind telematics devices to assets | Must | P0 | G-03, G-04 | — | P-01, P-02 | asset-service | AC-AST-010-1, -2 |
| FR-AST-011 | Assign assets to a home location | Must | P0 | G-03, G-04 | — | P-01, P-02 | asset-service | AC-AST-011-1, -2 |
| FR-AST-012 | Attach documents and photos to an asset | Should | P0 | G-03, G-04 | — | P-01, P-02 | asset-service | AC-AST-012-1, -2 |
| FR-AST-013 | Track non-powered assets and equipment | Must | P0 | G-03, G-04 | — | P-01, P-02 | asset-service | AC-AST-013-1, -2 |
| FR-AST-014 | Link trailers and attachments to power units | Could | P2 | G-03, G-04 | — | P-01, P-02 | asset-service | AC-AST-014-1, -2 |
| FR-AST-015 | Record asset disposal | Must | P1 | G-03, G-04 | — | P-01, P-02 | asset-service | AC-AST-015-1, -2 |
| FR-AST-016 | Show an asset health summary | Should | P1 | G-03, G-04 | — | P-01, P-02 | asset-service | AC-AST-016-1, -2 |
| FR-AST-017 | Search and filter assets | Must | P0 | G-03, G-04 | — | P-01, P-02 | asset-service | AC-AST-017-1, -2 |
| FR-AST-018 | Custom fields on assets | Should | P2 | G-03, G-04 | — | P-01, P-02 | asset-service | AC-AST-018-1, -2 |

#### FR-WO Work orders (30 requirements, section 9.3)

| ID | Title | Pri | Phase | Goals | Journeys | Personas | Owning service | Acceptance criteria |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| FR-WO-001 | Create a work order manually | Must | P0 | G-03, G-04, G-05 | — | P-01, P-02 | workorder-service | AC-WO-001-1, -2 |
| FR-WO-002 | Add VMRS-coded lines to a work order | Must | P0 | G-03, G-04, G-05 | — | P-01, P-02 | workorder-service | AC-WO-002-1, -2 |
| FR-WO-003 | Enforce the work order status lifecycle | Must | P0 | G-03, G-04, G-05 | — | P-01, P-02 | workorder-service | AC-WO-003-1, -2 |
| FR-WO-004 | Record hold reasons | Must | P0 | G-03, G-04, G-05 | — | P-01, P-02 | workorder-service | AC-WO-004-1, -2 |
| FR-WO-005 | Assign technicians to work order lines | Must | P0 | G-03, G-04, G-05 | — | P-01, P-02 | workorder-service | AC-WO-005-1, -2 |
| FR-WO-006 | Log labor on a work order line | Must | P0 | G-03, G-04, G-05 | UJ-02 | P-02 | workorder-service | AC-WO-006-1, -2 |
| FR-WO-007 | Issue parts to a work order line | Must | P0 | G-03, G-04, G-05 | UJ-02 | P-02 | workorder-service | AC-WO-007-1, -2 |
| FR-WO-008 | Record complaint, cause and correction | Must | P0 | G-03, G-04, G-05 | — | P-01, P-02 | workorder-service | AC-WO-008-1, -2 |
| FR-WO-009 | Capture meter readings at open and completion | Must | P0 | G-03, G-04, G-05 | — | P-01, P-02 | workorder-service | AC-WO-009-1, -2 |
| FR-WO-010 | Roll up work order cost | Must | P0 | G-03, G-04, G-05 | — | P-01, P-02 | workorder-service | AC-WO-010-1, -2 |
| FR-WO-011 | Close a work order after supervisor review | Must | P0 | G-03, G-04, G-05 | — | P-01, P-02 | workorder-service | AC-WO-011-1, -2 |
| FR-WO-012 | Reopen a closed work order | Should | P1 | G-03, G-04, G-05 | — | P-01, P-02 | workorder-service | AC-WO-012-1, -2 |
| FR-WO-013 | Create work orders from PM due items | Must | P0 | G-03, G-04, G-05 | — | P-01, P-02 | workorder-service | AC-WO-013-1, -2 |
| FR-WO-014 | Create work orders from DVIR defects | Must | P0 | G-03, G-04, G-05 | UJ-04 | P-02, P-04, P-05 | workorder-service | AC-WO-014-1, -2 |
| FR-WO-015 | Create work orders from fault events | Must | P0 | G-05 | UJ-01 | P-01, P-02 | workorder-service | AC-WO-015-1, -2 |
| FR-WO-016 | Merge open work orders for the same asset | Should | P1 | G-03, G-04, G-05 | — | P-01, P-02 | workorder-service | AC-WO-016-1, -2 |
| FR-WO-017 | Shop scheduling board | Should | P1 | G-03, G-04, G-05 | UJ-08 | P-01 | workorder-service | AC-WO-017-1, -2 |
| FR-WO-018 | Track downtime per work order | Must | P0 | G-03, G-04, G-05 | — | P-01, P-02 | workorder-service | AC-WO-018-1, -2 |
| FR-WO-019 | Set an asset out of service from a work order | Must | P0 | G-06 | — | P-01, P-02 | workorder-service | AC-WO-019-1, -2 |
| FR-WO-020 | Outside repair work orders | Must | P1 | G-03, G-04, G-05 | UJ-10 | P-01, P-07 | workorder-service | AC-WO-020-1, -2 |
| FR-WO-021 | Warranty work orders and recovery tracking | Should | P2 | G-03, G-04, G-05 | — | P-01, P-02 | workorder-service | AC-WO-021-1, -2 |
| FR-WO-022 | Campaign and recall work orders across many assets | Should | P2 | G-03, G-04, G-05 | — | P-01, P-02 | workorder-service | AC-WO-022-1, -2 |
| FR-WO-023 | Work order templates and standard jobs | Should | P1 | G-03, G-04, G-05 | — | P-01, P-02 | workorder-service | AC-WO-023-1, -2 |
| FR-WO-024 | Attach photos and files to work orders | Must | P0 | G-03, G-04, G-05 | — | P-01, P-02 | workorder-service | AC-WO-024-1, -2 |
| FR-WO-025 | Comments and mentions on work orders | Should | P1 | G-03, G-04, G-05 | — | P-01, P-02 | workorder-service | AC-WO-025-1, -2 |
| FR-WO-026 | Print a work order or save it as PDF | Must | P0 | G-03, G-04, G-05 | — | P-01, P-02 | workorder-service | AC-WO-026-1, -2 |
| FR-WO-027 | Search, filter and save work order views | Must | P0 | G-03, G-04, G-05 | — | P-01, P-02 | workorder-service | AC-WO-027-1, -2 |
| FR-WO-028 | Bulk update work orders | Could | P2 | G-03, G-04, G-05 | — | P-01, P-02 | workorder-service | AC-WO-028-1, -2 |
| FR-WO-029 | Labor rates by location and technician | Must | P0 | G-03, G-04, G-05 | — | P-01, P-02 | workorder-service | AC-WO-029-1, -2 |
| FR-WO-030 | Work order history per asset | Must | P0 | G-06 | — | P-01, P-02 | workorder-service | AC-WO-030-1, -2 |

#### FR-PM Preventive maintenance (22 requirements, section 9.4)

| ID | Title | Pri | Phase | Goals | Journeys | Personas | Owning service | Acceptance criteria |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| FR-PM-001 | Define service programs | Must | P0 | G-03 | — | P-01, P-02 | pm-service | AC-PM-001-1, -2 |
| FR-PM-002 | Define PM schedules with meter and time intervals | Must | P0 | G-03 | — | P-01, P-02 | pm-service | AC-PM-002-1, -2 |
| FR-PM-003 | Apply service programs to asset classes and assets | Must | P0 | G-03 | — | P-01, P-02 | pm-service | AC-PM-003-1, -2 |
| FR-PM-004 | Calculate PM due points | Must | P0 | G-03 | UJ-08 | P-01 | pm-service | AC-PM-004-1, -2 |
| FR-PM-005 | Recalculate due points on new meter readings | Must | P0 | G-03 | — | P-01, P-02 | pm-service | AC-PM-005-1, -2 |
| FR-PM-006 | Apply due-soon and overdue thresholds | Must | P0 | G-03 | — | P-01, P-02 | pm-service | AC-PM-006-1, -2 |
| FR-PM-007 | Generate PM work orders automatically | Must | P0 | G-03 | UJ-08 | P-01 | pm-service | AC-PM-007-1, -2 |
| FR-PM-008 | Combine PMs due together into one work order | Should | P1 | G-03 | UJ-08 | P-01 | pm-service | AC-PM-008-1, -2 |
| FR-PM-009 | Nested PM services (A, B and C services) | Should | P1 | G-03 | — | P-01, P-02 | pm-service | AC-PM-009-1, -2 |
| FR-PM-010 | Skip or defer a PM with a reason | Must | P0 | G-03 | — | P-01, P-02 | pm-service | AC-PM-010-1, -2 |
| FR-PM-011 | Record PM completion and reset the interval | Must | P0 | G-03 | — | P-01, P-02 | pm-service | AC-PM-011-1, -2 |
| FR-PM-012 | Calculate PM on-time compliance | Must | P0 | G-03 | — | P-01, P-02 | pm-service | AC-PM-012-1, -2 |
| FR-PM-013 | Forecast PMs for the next 90 days | Should | P1 | G-03 | UJ-08 | P-01 | pm-service | AC-PM-013-1, -2 |
| FR-PM-014 | PM calendar by location | Should | P1 | G-03 | UJ-08 | P-01 | pm-service | AC-PM-014-1, -2 |
| FR-PM-015 | Seasonal PM schedules | Could | P2 | G-03 | — | P-01, P-02 | pm-service | AC-PM-015-1, -2 |
| FR-PM-016 | PM task checklists with pass and fail results | Must | P0 | G-03 | UJ-02 | P-02 | pm-service | AC-PM-016-1, -2 |
| FR-PM-017 | Capture measurements in checklists (brake lining, tire tread) | Should | P1 | G-03 | — | P-01, P-02 | pm-service | AC-PM-017-1, -2 |
| FR-PM-018 | OEM-recommended service program library | Could | P2 | G-03 | — | P-01, P-02 | pm-service | AC-PM-018-1, -2 |
| FR-PM-019 | Import PM schedules from Classic and spreadsheets | Must | P1 | G-01 | UJ-14 | P-01, P-08 | pm-service | AC-PM-019-1, -2 |
| FR-PM-020 | Notify on PM due and overdue | Must | P0 | G-03 | — | P-01, P-02 | pm-service | AC-PM-020-1, -2 |
| FR-PM-021 | Keep PM schedule change history | Should | P1 | G-03 | — | P-01, P-02 | pm-service | AC-PM-021-1, -2 |
| FR-PM-022 | Estimate engine hours when no meter is reported | Could | P3 | G-03 | — | P-01, P-02 | pm-service | AC-PM-022-1, -2 |


### A.3 Parts, Purchasing and Mobile

Source: section 10. Requirements are owned by inventory-service, purchasing-service and the mobile client with mobile-sync-service (squads Parts and Purchasing, and Shop Floor).

#### FR-INV Parts inventory (26 requirements, section 10.1)

| ID | Title | Pri | Phase | Goals | Journeys | Personas | Owning service | Acceptance criteria |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| FR-INV-001 | Maintain the parts catalog | Must | P0 | G-04, G-07 | — | P-03 | inventory-service | AC-INV-001-1, -2 |
| FR-INV-002 | Cross-references and supersessions for part numbers | Should | P1 | G-04, G-07 | — | P-03 | inventory-service | AC-INV-002-1, -2 |
| FR-INV-003 | Track stock by location and bin | Must | P0 | G-04, G-07 | — | P-03 | inventory-service | AC-INV-003-1, -2 |
| FR-INV-004 | Reserve parts for a work order | Must | P0 | G-04, G-07 | — | P-03 | inventory-service | AC-INV-004-1, -2 |
| FR-INV-005 | Issue parts to work orders | Must | P0 | G-04, G-07 | — | P-03 | inventory-service | AC-INV-005-1, -2 |
| FR-INV-006 | Return parts from work orders | Must | P0 | G-04, G-07 | — | P-03 | inventory-service | AC-INV-006-1, -2 |
| FR-INV-007 | Weighted average costing | Must | P0 | G-04, G-07 | — | P-03 | inventory-service | AC-INV-007-1, -2 |
| FR-INV-008 | FIFO costing for Enterprise tenants | Could | P3 | G-04, G-07 | — | P-03 | inventory-service | AC-INV-008-1, -2 |
| FR-INV-009 | Reorder points and replenishment suggestions | Must | P1 | G-04, G-07 | UJ-06 | P-03 | inventory-service | AC-INV-009-1, -2 |
| FR-INV-010 | Transfer parts between locations | Must | P1 | G-04, G-07 | UJ-06 | P-03 | inventory-service | AC-INV-010-1, -2 |
| FR-INV-011 | Cycle counts with variance approval | Must | P1 | G-04, G-07 | — | P-03 | inventory-service | AC-INV-011-1, -2 |
| FR-INV-012 | Inventory adjustments with reason codes | Must | P0 | G-04, G-07 | — | P-03 | inventory-service | AC-INV-012-1, -2 |
| FR-INV-013 | Core charges and core returns | Should | P1 | G-04, G-07 | — | P-03 | inventory-service | AC-INV-013-1, -2 |
| FR-INV-014 | Barcode labels and scanning | Must | P1 | G-04, G-07 | — | P-03 | inventory-service | AC-INV-014-1, -2 |
| FR-INV-015 | Kits of parts for standard jobs | Should | P2 | G-04, G-07 | — | P-03 | inventory-service | AC-INV-015-1, -2 |
| FR-INV-016 | Stock visibility across locations | Must | P1 | G-04, G-07 | UJ-06 | P-03 | inventory-service | AC-INV-016-1, -2 |
| FR-INV-017 | Obsolete and slow-moving stock report | Should | P2 | G-04, G-07 | — | P-03 | inventory-service | AC-INV-017-1, -2 |
| FR-INV-018 | Inventory valuation report | Must | P1 | G-04, G-07 | — | P-03 | inventory-service | AC-INV-018-1, -2 |
| FR-INV-019 | Tire tracking by position and tread depth | Could | P2 | G-04, G-07 | — | P-03 | inventory-service | AC-INV-019-1, -2 |
| FR-INV-020 | Fluids and bulk inventory by volume | Should | P1 | G-04, G-07 | — | P-03 | inventory-service | AC-INV-020-1, -2 |
| FR-INV-021 | Bulk import parts and opening balances | Must | P0 | G-04, G-07 | — | P-03 | inventory-service | AC-INV-021-1, -2 |
| FR-INV-022 | Search parts by number, description and VMRS code | Must | P0 | G-04, G-07 | — | P-03 | inventory-service | AC-INV-022-1, -2 |
| FR-INV-023 | Preferred vendor and last price per part | Should | P1 | G-04, G-07 | — | P-03 | inventory-service | AC-INV-023-1, -2 |
| FR-INV-024 | Negative stock policy | Must | P0 | G-04, G-07 | — | P-03 | inventory-service | AC-INV-024-1, -2 |
| FR-INV-025 | Inventory transaction ledger | Must | P0 | G-04, G-07 | — | P-03 | inventory-service | AC-INV-025-1, -2 |
| FR-INV-026 | Parts warranty tracking | Could | P3 | G-04, G-07 | — | P-03 | inventory-service | AC-INV-026-1, -2 |

#### FR-PUR Purchasing (20 requirements, section 10.2)

| ID | Title | Pri | Phase | Goals | Journeys | Personas | Owning service | Acceptance criteria |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| FR-PUR-001 | Maintain the tenant vendor list | Must | P1 | G-04, G-07 | — | P-03 | purchasing-service | AC-PUR-001-1, -2 |
| FR-PUR-002 | Create purchase orders | Must | P1 | G-04, G-07 | — | P-03 | purchasing-service | AC-PUR-002-1, -2 |
| FR-PUR-003 | Create POs from replenishment suggestions | Should | P1 | G-04, G-07 | UJ-06 | P-03 | purchasing-service | AC-PUR-003-1, -2 |
| FR-PUR-004 | Create POs from work order part needs | Should | P1 | G-04, G-07 | — | P-03 | purchasing-service | AC-PUR-004-1, -2 |
| FR-PUR-005 | Route POs through approval chains by amount | Must | P1 | G-04, G-07 | UJ-06 | P-03 | purchasing-service | AC-PUR-005-1, -2 |
| FR-PUR-006 | Approve or reject POs from mobile and email | Should | P1 | G-04, G-07 | — | P-03 | purchasing-service | AC-PUR-006-1, -2 |
| FR-PUR-007 | Send POs to vendors as email and PDF | Must | P1 | G-04, G-07 | — | P-03 | purchasing-service | AC-PUR-007-1, -2 |
| FR-PUR-008 | Receive against POs, in full or in part | Must | P1 | G-04, G-07 | UJ-07 | P-03 | purchasing-service | AC-PUR-008-1, -2 |
| FR-PUR-009 | Record vendor invoices | Must | P1 | G-04, G-07 | UJ-07 | P-03 | purchasing-service | AC-PUR-009-1, -2 |
| FR-PUR-010 | Three-way match within tolerance | Must | P2 | G-04, G-07 | UJ-07 | P-03 | purchasing-service | AC-PUR-010-1, -2 |
| FR-PUR-011 | Match exception queue | Must | P2 | G-04, G-07 | UJ-07 | P-03 | purchasing-service | AC-PUR-011-1, -2 |
| FR-PUR-012 | Blanket POs with spending limits | Could | P2 | G-04, G-07 | — | P-03 | purchasing-service | AC-PUR-012-1, -2 |
| FR-PUR-013 | Purchase requisitions from technicians | Should | P2 | G-04, G-07 | — | P-03 | purchasing-service | AC-PUR-013-1, -2 |
| FR-PUR-014 | Change and cancel POs | Must | P1 | G-04, G-07 | — | P-03 | purchasing-service | AC-PUR-014-1, -2 |
| FR-PUR-015 | Purchasing budgets by location and cost center | Could | P3 | G-04, G-07 | — | P-03 | purchasing-service | AC-PUR-015-1, -2 |
| FR-PUR-016 | Vendor performance metrics | Should | P2 | G-04, G-07 | — | P-03 | purchasing-service | AC-PUR-016-1, -2 |
| FR-PUR-017 | Export POs and vendor invoices to ERP | Must | P1 | G-04, G-07 | UJ-07 | P-03 | purchasing-service | AC-PUR-017-1, -2 |
| FR-PUR-018 | Purchase history by part and vendor | Should | P1 | G-04, G-07 | — | P-03 | purchasing-service | AC-PUR-018-1, -2 |
| FR-PUR-019 | Tax and freight on POs | Must | P1 | G-04, G-07 | — | P-03 | purchasing-service | AC-PUR-019-1, -2 |
| FR-PUR-020 | Punchout ordering from parts suppliers | Could | P3 | G-04, G-07 | — | P-03 | purchasing-service | AC-PUR-020-1, -2 |

#### FR-MOB Technician mobile app (24 requirements, section 10.3)

| ID | Title | Pri | Phase | Goals | Journeys | Personas | Owning service | Acceptance criteria |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| FR-MOB-001 | Sign in on mobile with SSO or password | Must | P0 | G-03, G-04 | UJ-02 | P-02 | mobile client | AC-MOB-001-1, -2 (B) |
| FR-MOB-002 | Show my assigned work for today | Must | P0 | G-03, G-04 | UJ-02 | P-02 | mobile client | AC-MOB-002-1, -2 (B) |
| FR-MOB-003 | Work order detail on mobile | Must | P0 | G-03, G-04 | UJ-02 | P-02 | mobile client | AC-MOB-003-1, -2 (B) |
| FR-MOB-004 | Start and stop a labor timer | Must | P0 | G-03, G-04 | UJ-02 | P-02 | mobile client | AC-MOB-004-1, -2 (B) |
| FR-MOB-005 | Log parts used by scan or search | Must | P0 | G-03, G-04 | UJ-02 | P-02 | mobile client | AC-MOB-005-1, -2 (B) |
| FR-MOB-006 | Capture photos and attach them to lines | Must | P0 | G-03, G-04 | — | P-02, P-05 | mobile client | AC-MOB-006-1, -2 (B) |
| FR-MOB-007 | Work offline for up to 72 hours | Must | P0 | G-03, G-04 | UJ-02 | P-02 | mobile-sync-service | AC-MOB-007-1, -2 (B) |
| FR-MOB-008 | Sync in the background and resolve conflicts | Must | P0 | G-03, G-04 | UJ-02 | P-02 | mobile-sync-service | AC-MOB-008-1, -2 (B) |
| FR-MOB-009 | Show sync status and pending changes | Must | P0 | G-03, G-04 | UJ-02 | P-02 | mobile-sync-service | AC-MOB-009-1, -2 (B) |
| FR-MOB-010 | Complete PM checklists on mobile | Must | P0 | G-03, G-04 | UJ-02 | P-02 | mobile client | AC-MOB-010-1, -2 (B) |
| FR-MOB-011 | Certify DVIR defects on mobile | Must | P0 | G-06 | UJ-04 | P-02, P-04, P-05 | mobile client | AC-MOB-011-1, -2 (B) |
| FR-MOB-012 | Create a work order from the field | Should | P0 | G-03, G-04 | — | P-02, P-05 | mobile client | AC-MOB-012-1, -2 |
| FR-MOB-013 | Scan an asset barcode or QR code | Should | P1 | G-03, G-04 | — | P-02, P-05 | mobile client | AC-MOB-013-1, -2 |
| FR-MOB-014 | Voice-to-text notes | Could | P2 | G-03, G-04 | — | P-02, P-05 | mobile client | AC-MOB-014-1, -2 |
| FR-MOB-015 | Glove-friendly targets and high-contrast mode | Must | P0 | G-03, G-04 | — | P-02, P-05 | mobile client | AC-MOB-015-1, -2 (B) |
| FR-MOB-016 | Driver DVIR mode in the same app | Must | P0 | G-06 | UJ-03 | P-05 | mobile client | AC-MOB-016-1, -2 (B) |
| FR-MOB-017 | Look up asset history on mobile | Must | P0 | G-03, G-04 | — | P-02, P-05 | mobile client | AC-MOB-017-1, -2 (B) |
| FR-MOB-018 | Check parts availability across locations | Should | P1 | G-03, G-04 | UJ-06 | P-03 | mobile client | AC-MOB-018-1, -2 |
| FR-MOB-019 | Push notifications for assignments | Must | P1 | G-03, G-04 | — | P-02, P-05 | mobile-sync-service | AC-MOB-019-1, -2 |
| FR-MOB-020 | Spanish language | Must | P0 | G-03, G-04 | — | P-02, P-05 | mobile client | AC-MOB-020-1, -2 (B) |
| FR-MOB-021 | French-Canadian language | Must | P3 | G-03, G-04 | — | P-02, P-05 | mobile client | AC-MOB-021-1, -2 |
| FR-MOB-022 | Managed configuration for MDM-deployed devices | Should | P2 | G-03, G-04 | — | P-02, P-05 | mobile client | AC-MOB-022-1, -2 |
| FR-MOB-023 | Shared shop device mode with quick user switch | Should | P1 | G-03, G-04 | — | P-02, P-05 | mobile client | AC-MOB-023-1, -2 |
| FR-MOB-024 | Capture technician signature on completion | Must | P0 | G-03, G-04 | — | P-02, P-05 | mobile client | AC-MOB-024-1, -2 (B) |


### A.4 Telematics, Faults and Compliance

Source: section 11. Requirements are owned by telematics-ingest, telematics-normalizer, fault-service and compliance-service (squads Signals and Compliance).

#### FR-TEL Telematics ingest (24 requirements, section 11.1)

| ID | Title | Pri | Phase | Goals | Journeys | Personas | Owning service | Acceptance criteria |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| FR-TEL-001 | Connect a Keelson account | Must | P0 | G-04, G-05 | UJ-15 | P-01 | telematics-ingest | AC-TEL-001-1, -2 (B) |
| FR-TEL-002 | Receive Keelson MQTT messages | Must | P0 | G-04, G-05 | UJ-01 | P-01, P-02 | telematics-ingest | AC-TEL-002-1, -2 (B) |
| FR-TEL-003 | Receive Brightwater webhook deliveries | Must | P0 | G-04, G-05 | — | P-01 | telematics-ingest | AC-TEL-003-1, -2 (B) |
| FR-TEL-004 | Connect and poll a Gannet account | Must | P1 | G-04, G-05 | — | P-01 | telematics-ingest | AC-TEL-004-1, -2 |
| FR-TEL-005 | Connect Ridgeback devices | Must | P3 | G-04, G-05 | — | P-01 | telematics-ingest | AC-TEL-005-1, -2 |
| FR-TEL-006 | Connect Northline OEM Connect | Must | P3 | G-04, G-05 | — | P-01 | telematics-ingest | AC-TEL-006-1, -2 |
| FR-TEL-007 | Normalize vendor messages into signals | Must | P0 | G-04, G-05 | UJ-01 | P-01, P-02 | telematics-normalizer | AC-TEL-007-1, -2 (B) |
| FR-TEL-008 | Match devices to assets by VIN | Must | P0 | G-04, G-05 | — | P-01 | telematics-normalizer | AC-TEL-008-1, -2 (B) |
| FR-TEL-009 | Unmatched device queue | Must | P0 | G-04, G-05 | — | P-01 | telematics-normalizer | AC-TEL-009-1, -2 (B) |
| FR-TEL-010 | Derive odometer and engine hour readings | Must | P0 | G-03 | — | P-01 | telematics-normalizer | AC-TEL-010-1, -2 (B) |
| FR-TEL-011 | Live map of last known positions | Should | P1 | G-04, G-05 | — | P-01 | telematics-normalizer | AC-TEL-011-1, -2 |
| FR-TEL-012 | Location history trail per asset | Should | P1 | G-04, G-05 | — | P-01 | telematics-normalizer | AC-TEL-012-1, -2 |
| FR-TEL-013 | Show telematics connection health | Must | P0 | G-04, G-05 | UJ-16 | P-01 | telematics-ingest | AC-TEL-013-1, -2 (B) |
| FR-TEL-014 | Alert on stale devices | Should | P1 | G-04, G-05 | UJ-16 | P-01 | telematics-ingest | AC-TEL-014-1, -2 |
| FR-TEL-015 | Deduplicate repeated vendor messages | Must | P0 | G-04, G-05 | UJ-16 | P-01 | telematics-ingest | AC-TEL-015-1, -2 (B) |
| FR-TEL-016 | Accept late and out-of-order messages | Must | P0 | G-04, G-05 | UJ-16 | P-01 | telematics-normalizer | AC-TEL-016-1, -2 (B) |
| FR-TEL-017 | Replay backlog after a vendor outage | Must | P1 | G-04, G-05 | UJ-16 | P-01 | telematics-ingest | AC-TEL-017-1, -2 |
| FR-TEL-018 | Engine data trends per asset | Should | P2 | G-04, G-05 | — | P-01 | telematics-normalizer | AC-TEL-018-1, -2 |
| FR-TEL-019 | Idle time and utilization signals | Should | P2 | G-04, G-05 | — | P-01 | telematics-normalizer | AC-TEL-019-1, -2 |
| FR-TEL-020 | Geofences for yards and shops | Could | P2 | G-04, G-05 | — | P-01 | telematics-normalizer | AC-TEL-020-1, -2 |
| FR-TEL-021 | Retain raw telematics messages | Must | P0 | G-04, G-05 | — | P-01 | telematics-ingest | AC-TEL-021-1, -2 (B) |
| FR-TEL-022 | Export telematics data per tenant | Should | P2 | G-04, G-05 | — | P-01 | telematics-ingest | AC-TEL-022-1, -2 |
| FR-TEL-023 | Rotate vendor credentials | Must | P1 | G-04, G-05 | — | P-01 | telematics-ingest | AC-TEL-023-1, -2 |
| FR-TEL-024 | Meter telematics usage per tenant | Must | P1 | G-04, G-05 | — | P-01 | telematics-ingest | AC-TEL-024-1, -2 |

#### FR-FLT Fault management (16 requirements, section 11.2)

| ID | Title | Pri | Phase | Goals | Journeys | Personas | Owning service | Acceptance criteria |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| FR-FLT-001 | Maintain the fault code catalog | Must | P0 | G-05 | — | P-01 | fault-service | AC-FLT-001-1, -2 (B) |
| FR-FLT-002 | Deduplicate fault occurrences into fault events | Must | P0 | G-05 | UJ-01, UJ-16 | P-01, P-02 | fault-service | AC-FLT-002-1, -2 (B) |
| FR-FLT-003 | Tenant fault severity rules | Must | P0 | G-05 | UJ-01 | P-01, P-02 | fault-service | AC-FLT-003-1, -2 (B) |
| FR-FLT-004 | Fault inbox for triage | Must | P0 | G-05 | UJ-01 | P-01, P-02 | fault-service | AC-FLT-004-1, -2 (B) |
| FR-FLT-005 | Acknowledge, dismiss and snooze faults | Must | P0 | G-05 | — | P-01 | fault-service | AC-FLT-005-1, -2 (B) |
| FR-FLT-006 | Auto-create work orders for critical faults | Must | P0 | G-05 | UJ-01 | P-01, P-02 | fault-service | AC-FLT-006-1, -2 (B) |
| FR-FLT-007 | Attach fault events to an existing work order | Must | P0 | G-05 | — | P-01 | fault-service | AC-FLT-007-1, -2 (B) |
| FR-FLT-008 | Clear faults when the vehicle stops reporting them | Must | P0 | G-05 | — | P-01 | fault-service | AC-FLT-008-1, -2 (B) |
| FR-FLT-009 | Fault history per asset | Must | P0 | G-05 | — | P-01 | fault-service | AC-FLT-009-1, -2 (B) |
| FR-FLT-010 | Notify on critical faults | Must | P0 | G-05 | UJ-01 | P-01, P-02 | fault-service | AC-FLT-010-1, -2 (B) |
| FR-FLT-011 | Detect recurring faults | Should | P1 | G-05 | — | P-01 | fault-service | AC-FLT-011-1, -2 |
| FR-FLT-012 | Track fault-to-repair outcomes | Should | P2 | G-05 | — | P-01 | fault-service | AC-FLT-012-1, -2 |
| FR-FLT-013 | Measure time from fault to action | Must | P1 | G-05 (SM-05) | — | P-01 | fault-service | AC-FLT-013-1, -2 |
| FR-FLT-014 | Fault descriptions and repair hints | Should | P1 | G-05 | — | P-01 | fault-service | AC-FLT-014-1, -2 |
| FR-FLT-015 | Escalate aftertreatment derate faults | Must | P1 | G-05 | — | P-01 | fault-service | AC-FLT-015-1, -2 |
| FR-FLT-016 | Fleet-wide fault trends | Should | P2 | G-05 | — | P-01 | fault-service | AC-FLT-016-1, -2 |

#### FR-CMP Compliance (28 requirements, section 11.3)

| ID | Title | Pri | Phase | Goals | Journeys | Personas | Owning service | Acceptance criteria |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| FR-CMP-001 | Configure DVIR inspection templates | Must | P0 | G-06 | — | P-04, P-05 | compliance-service | AC-CMP-001-1, -2 (B) |
| FR-CMP-002 | Submit pre-trip and post-trip DVIRs | Must | P0 | G-06 | UJ-03 | P-05 | compliance-service | AC-CMP-002-1, -2 (B) |
| FR-CMP-003 | Capture driver signature, time and location | Must | P0 | G-06 | UJ-03 | P-05 | compliance-service | AC-CMP-003-1, -2 (B) |
| FR-CMP-004 | Report defects with severity and photos | Must | P0 | G-06 | UJ-03 | P-05 | compliance-service | AC-CMP-004-1, -2 (B) |
| FR-CMP-005 | Out-of-service defects block dispatch status | Must | P0 | G-06 | UJ-03 | P-05 | compliance-service | AC-CMP-005-1, -2 (B) |
| FR-CMP-006 | Route defects to work orders | Must | P0 | G-06 | UJ-04 | P-02, P-04, P-05 | compliance-service | AC-CMP-006-1, -2 (B) |
| FR-CMP-007 | Mechanic certification of defects | Must | P0 | G-06 | UJ-04 | P-02, P-04, P-05 | compliance-service | AC-CMP-007-1, -2 (B) |
| FR-CMP-008 | Driver acknowledgment of repairs | Must | P0 | G-06 | UJ-04 | P-02, P-04, P-05 | compliance-service | AC-CMP-008-1, -2 (B) |
| FR-CMP-009 | DVIR review dashboard | Must | P0 | G-06 | UJ-05 | P-04 | compliance-service | AC-CMP-009-1, -2 (B) |
| FR-CMP-010 | No-defect DVIR fast path | Must | P0 | G-06 | — | P-04, P-05 | compliance-service | AC-CMP-010-1, -2 (B) |
| FR-CMP-011 | Track annual inspections | Must | P1 | G-06 | UJ-05 | P-04 | compliance-service | AC-CMP-011-1, -2 |
| FR-CMP-012 | Record annual inspection reports | Must | P1 | G-06 | — | P-04, P-05 | compliance-service | AC-CMP-012-1, -2 |
| FR-CMP-013 | Inspector qualification records | Should | P1 | G-06 | — | P-04, P-05 | compliance-service | AC-CMP-013-1, -2 |
| FR-CMP-014 | Expiry alerts for inspections and documents | Must | P1 | G-06 | — | P-04, P-05 | compliance-service | AC-CMP-014-1, -2 |
| FR-CMP-015 | Compliance document vault per asset | Must | P1 | G-06 | — | P-04, P-05 | compliance-service | AC-CMP-015-1, -2 |
| FR-CMP-016 | Generate audit packs | Must | P1 | G-06 | UJ-05 | P-04 | compliance-service | AC-CMP-016-1, -2 |
| FR-CMP-017 | Keep immutable record history | Must | P0 | G-06 | UJ-04 | P-02, P-04, P-05 | compliance-service | AC-CMP-017-1, -2 (B) |
| FR-CMP-018 | Maintenance recordkeeping per 49 CFR 396.3 | Must | P0 | G-06 | UJ-05 | P-04 | compliance-service | AC-CMP-018-1, -2 (B) |
| FR-CMP-019 | Retain records after asset disposal | Must | P1 | G-06 | — | P-04, P-05 | compliance-service | AC-CMP-019-1, -2 |
| FR-CMP-020 | Enter roadside inspection results | Should | P2 | G-06 | — | P-04, P-05 | compliance-service | AC-CMP-020-1, -2 |
| FR-CMP-021 | Compliance dashboard by location | Must | P1 | G-06 | UJ-05 | P-04 | compliance-service | AC-CMP-021-1, -2 |
| FR-CMP-022 | Detect missing DVIRs | Should | P1 | G-06 | — | P-04, P-05 | compliance-service | AC-CMP-022-1, -2 |
| FR-CMP-023 | Bilingual DVIR forms | Must | P0 | G-06 | UJ-03 | P-05 | compliance-service | AC-CMP-023-1, -2 (B) |
| FR-CMP-024 | Submit DVIRs offline | Must | P0 | G-06 | UJ-03 | P-05 | compliance-service | AC-CMP-024-1, -2 (B) |
| FR-CMP-025 | Canadian Schedule 1 trip inspections | Must | P3 | G-06 | — | P-04, P-05 | compliance-service | AC-CMP-025-1, -2 |
| FR-CMP-026 | Read-only auditor access | Must | P1 | G-06 | UJ-05 | P-04 | compliance-service | AC-CMP-026-1, -2 |
| FR-CMP-027 | Export DVIR data | Should | P1 | G-06 | — | P-04, P-05 | compliance-service | AC-CMP-027-1, -2 |
| FR-CMP-028 | Inspections for non-DOT assets | Should | P2 | G-06 | — | P-04, P-05 | compliance-service | AC-CMP-028-1, -2 |


### A.5 Marketplace, Analytics and Integrations

Source: section 12. Requirements are owned by marketplace-service, analytics-service and integration-hub (squads Marketplace, Insights and Integrations).

#### FR-MKT Marketplace (22 requirements, section 12.1)

| ID | Title | Pri | Phase | Goals | Journeys | Personas | Owning service | Acceptance criteria |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| FR-MKT-001 | Vendor self-registration | Must | P2 | G-02, G-04 | UJ-11 | P-07 | marketplace-service | AC-MKT-001-1, -2 |
| FR-MKT-002 | Verify vendors (insurance, tax form) | Must | P2 | G-02, G-04 | UJ-11 | P-07 | marketplace-service | AC-MKT-002-1, -2 |
| FR-MKT-003 | Vendor profile with services and service area | Must | P2 | G-02, G-04 | UJ-11 | P-07 | marketplace-service | AC-MKT-003-1, -2 |
| FR-MKT-004 | Post a service request | Must | P2 | G-02, G-04 | UJ-10 | P-01, P-07 | marketplace-service | AC-MKT-004-1, -2 |
| FR-MKT-005 | Invite specific vendors to quote | Must | P2 | G-02, G-04 | UJ-10 | P-01, P-07 | marketplace-service | AC-MKT-005-1, -2 |
| FR-MKT-006 | Match vendors by radius | Should | P2 | G-02, G-04 | — | P-07, P-01 | marketplace-service | AC-MKT-006-1, -2 |
| FR-MKT-007 | Submit and revise quotes | Must | P2 | G-02, G-04 | UJ-10 | P-01, P-07 | marketplace-service | AC-MKT-007-1, -2 |
| FR-MKT-008 | Compare quotes side by side | Must | P2 | G-02, G-04 | UJ-10 | P-01, P-07 | marketplace-service | AC-MKT-008-1, -2 |
| FR-MKT-009 | Accept a quote and create an outside repair work order | Must | P2 | G-02, G-04 | UJ-10 | P-01, P-07 | marketplace-service | AC-MKT-009-1, -2 |
| FR-MKT-010 | Vendor status updates on awarded work | Should | P2 | G-02, G-04 | — | P-07, P-01 | marketplace-service | AC-MKT-010-1, -2 |
| FR-MKT-011 | Vendor invoice submission | Must | P2 | G-02, G-04 | UJ-11 | P-07 | marketplace-service | AC-MKT-011-1, -2 |
| FR-MKT-012 | Rate vendors after completion | Should | P2 | G-02, G-04 | UJ-10 | P-01, P-07 | marketplace-service | AC-MKT-012-1, -2 |
| FR-MKT-013 | Vendor portal | Must | P2 | G-02, G-04 | UJ-11 | P-07 | marketplace-service | AC-MKT-013-1, -2 |
| FR-MKT-014 | Messaging between fleet and vendor | Should | P2 | G-02, G-04 | — | P-07, P-01 | marketplace-service | AC-MKT-014-1, -2 |
| FR-MKT-015 | Preferred vendor lists per tenant | Should | P2 | G-02, G-04 | — | P-07, P-01 | marketplace-service | AC-MKT-015-1, -2 |
| FR-MKT-016 | Pay vendors through the platform | Must | P3 | G-02, G-04 | UJ-11 | P-07 | marketplace-service | AC-MKT-016-1, -2 |
| FR-MKT-017 | Vendor payouts and fee collection | Must | P3 | G-02, G-04 | UJ-11 | P-07 | marketplace-service | AC-MKT-017-1, -2 |
| FR-MKT-018 | Dispute a vendor invoice | Should | P3 | G-02, G-04 | — | P-07, P-01 | marketplace-service | AC-MKT-018-1, -2 |
| FR-MKT-019 | Enforce vendor insurance expiry | Must | P2 | G-02, G-04 | — | P-07, P-01 | marketplace-service | AC-MKT-019-1, -2 |
| FR-MKT-020 | Browse the marketplace | Should | P2 | G-02, G-04 | — | P-07, P-01 | marketplace-service | AC-MKT-020-1, -2 |
| FR-MKT-021 | Vendor performance scorecard | Could | P3 | G-02, G-04 | — | P-07, P-01 | marketplace-service | AC-MKT-021-1, -2 |
| FR-MKT-022 | Isolate tenant data in the marketplace | Must | P2 | G-02, G-04 | — | P-07, P-01 | marketplace-service | AC-MKT-022-1, -2 |

#### FR-ANL Analytics and reporting (24 requirements, section 12.2)

| ID | Title | Pri | Phase | Goals | Journeys | Personas | Owning service | Acceptance criteria |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| FR-ANL-001 | Standard reports library | Must | P0 | G-03, G-04, G-07 | — | P-06, P-01 | analytics-service | AC-ANL-001-1, -2 |
| FR-ANL-002 | Cost per mile by asset, class and location | Must | P1 | G-03, G-04, G-07 | UJ-09 | P-06 | analytics-service | AC-ANL-002-1, -2 |
| FR-ANL-003 | Cost per engine hour | Must | P1 | G-03, G-04, G-07 | — | P-06, P-01 | analytics-service | AC-ANL-003-1, -2 |
| FR-ANL-004 | PM compliance report | Must | P0 | G-03 | — | P-06, P-01 | analytics-service | AC-ANL-004-1, -2 |
| FR-ANL-005 | Downtime and availability report | Must | P1 | G-04 | UJ-09 | P-06 | analytics-service | AC-ANL-005-1, -2 |
| FR-ANL-006 | MTTR report | Should | P1 | G-03, G-04, G-07 | — | P-06, P-01 | analytics-service | AC-ANL-006-1, -2 |
| FR-ANL-007 | Technician productivity and utilization | Should | P1 | G-03, G-04, G-07 | — | P-06, P-01 | analytics-service | AC-ANL-007-1, -2 |
| FR-ANL-008 | Parts fill rate and inventory turns | Should | P1 | G-03, G-04, G-07 | — | P-06, P-01 | analytics-service | AC-ANL-008-1, -2 |
| FR-ANL-009 | Outside repair spend analysis | Should | P2 | G-03, G-04, G-07 | — | P-06, P-01 | analytics-service | AC-ANL-009-1, -2 |
| FR-ANL-010 | Fault analytics | Should | P2 | G-03, G-04, G-07 | — | P-06, P-01 | analytics-service | AC-ANL-010-1, -2 |
| FR-ANL-011 | Fleet overview dashboard | Must | P0 | G-03, G-04, G-07 | — | P-06, P-01 | analytics-service | AC-ANL-011-1, -2 |
| FR-ANL-012 | Report builder | Must | P2 | G-03, G-04, G-07 | UJ-09 | P-06 | analytics-service | AC-ANL-012-1, -2 |
| FR-ANL-013 | Scheduled report delivery | Must | P2 | G-03, G-04, G-07 | UJ-09 | P-06 | analytics-service | AC-ANL-013-1, -2 |
| FR-ANL-014 | Export to CSV, XLSX and PDF | Must | P0 | G-03, G-04, G-07 | — | P-06, P-01 | analytics-service | AC-ANL-014-1, -2 |
| FR-ANL-015 | Lifecycle cost and replacement analysis | Should | P2 | G-03, G-04, G-07 | UJ-09 | P-06 | analytics-service | AC-ANL-015-1, -2 |
| FR-ANL-016 | Budget versus actual | Could | P3 | G-03, G-04, G-07 | — | P-06, P-01 | analytics-service | AC-ANL-016-1, -2 |
| FR-ANL-017 | Include fuel cost in cost per mile | Should | P2 | G-03, G-04, G-07 | UJ-09 | P-06 | analytics-service | AC-ANL-017-1, -2 |
| FR-ANL-018 | Benchmarks against anonymized peer fleets | Could | P3 | G-03, G-04, G-07 | — | P-06, P-01 | analytics-service | AC-ANL-018-1, -2 |
| FR-ANL-019 | Export data to a customer S3 bucket | Should | P2 | G-03, G-04, G-07 | — | P-06, P-01 | analytics-service | AC-ANL-019-1, -2 |
| FR-ANL-020 | Share dashboards by role | Should | P2 | G-03, G-04, G-07 | — | P-06, P-01 | analytics-service | AC-ANL-020-1, -2 |
| FR-ANL-021 | Drill down from metric to records | Must | P1 | G-03, G-04, G-07 | UJ-09 | P-06 | analytics-service | AC-ANL-021-1, -2 |
| FR-ANL-022 | Compliance analytics | Should | P1 | G-06 | — | P-06, P-01 | analytics-service | AC-ANL-022-1, -2 |
| FR-ANL-023 | Data freshness indicators | Must | P1 | G-03, G-04, G-07 | — | P-06, P-01 | analytics-service | AC-ANL-023-1, -2 |
| FR-ANL-024 | Warranty recovery report | Should | P3 | G-03, G-04, G-07 | — | P-06, P-01 | analytics-service | AC-ANL-024-1, -2 |

#### FR-INT Integrations (22 requirements, section 12.3)

| ID | Title | Pri | Phase | Goals | Journeys | Personas | Owning service | Acceptance criteria |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| FR-INT-001 | Integration catalog and connection management | Must | P1 | G-02, G-07 | UJ-13 | P-08 | integration-hub | AC-INT-001-1, -2 |
| FR-INT-002 | Export to Ledgerline ERP | Must | P1 | G-02, G-07 | UJ-07, UJ-13 | P-03, P-08 | integration-hub | AC-INT-002-1, -2 |
| FR-INT-003 | Export to Bookwright Online | Must | P1 | G-02, G-07 | — | P-08 | integration-hub | AC-INT-003-1, -2 |
| FR-INT-004 | File export to Quarry Financials | Must | P2 | G-02, G-07 | — | P-08 | integration-hub | AC-INT-004-1, -2 |
| FR-INT-005 | Map GL accounts and cost centers | Must | P1 | G-02, G-07 | UJ-13 | P-08 | integration-hub | AC-INT-005-1, -2 |
| FR-INT-006 | Monitor and retry sync jobs | Must | P1 | G-02, G-07 | UJ-13 | P-08 | integration-hub | AC-INT-006-1, -2 |
| FR-INT-007 | Import FuelPath fuel card transactions | Must | P2 | G-02, G-07 | — | P-08 | integration-hub | AC-INT-007-1, -2 |
| FR-INT-008 | Import Meridian Fleet Card transactions | Must | P2 | G-02, G-07 | — | P-08 | integration-hub | AC-INT-008-1, -2 |
| FR-INT-009 | Match fuel transactions to assets | Must | P2 | G-02, G-07 | — | P-08 | integration-hub | AC-INT-009-1, -2 |
| FR-INT-010 | Derive meter readings from fuel transactions | Should | P2 | G-02, G-07 | — | P-08 | integration-hub | AC-INT-010-1, -2 |
| FR-INT-011 | Look up OEM warranty coverage by VIN | Must | P2 | G-02, G-07 | — | P-08 | integration-hub | AC-INT-011-1, -2 |
| FR-INT-012 | Submit warranty claims to Northline Trucks | Should | P3 | G-02, G-07 | — | P-08 | integration-hub | AC-INT-012-1, -2 |
| FR-INT-013 | Submit warranty claims to Corvane Engines | Should | P3 | G-02, G-07 | — | P-08 | integration-hub | AC-INT-013-1, -2 |
| FR-INT-014 | Punchout ordering with Axlewright Parts Supply | Could | P3 | G-02, G-07 | — | P-08 | integration-hub | AC-INT-014-1, -2 |
| FR-INT-015 | Public REST API | Must | P2 | G-02, G-07 | — | P-08 | integration-hub | AC-INT-015-1, -2 |
| FR-INT-016 | API keys and OAuth clients | Must | P2 | G-02, G-07 | — | P-08 | integration-hub | AC-INT-016-1, -2 |
| FR-INT-017 | Outbound webhooks | Must | P2 | G-02, G-07 | — | P-08 | integration-hub | AC-INT-017-1, -2 |
| FR-INT-018 | Generic CSV import and export | Must | P0 | G-02, G-07 | — | P-08 | integration-hub | AC-INT-018-1, -2 |
| FR-INT-019 | Labor export for payroll | Should | P2 | G-02, G-07 | — | P-08 | integration-hub | AC-INT-019-1, -2 |
| FR-INT-020 | Integration audit trail | Must | P1 | G-02, G-07 | UJ-13 | P-08 | integration-hub | AC-INT-020-1, -2 |
| FR-INT-021 | Test integrations against the sandbox tenant | Should | P2 | G-02, G-07 | — | P-08 | integration-hub | AC-INT-021-1, -2 |
| FR-INT-022 | Show API rate limits and usage | Must | P2 | G-02, G-07 | — | P-08 | integration-hub | AC-INT-022-1, -2 |


### A.6 Administration, Access, Billing, Notifications and Migration

Source: section 13. Requirements are owned by tenant-service, identity-service, authz-service, billing-service, notification-service and migration-service (squads Platform and Integrations). Plan prices and entitlements referenced by the billing requirements are stated in section 5.3, Plans and Packaging.

#### FR-TEN Tenant administration (16 requirements, section 13.1)

| ID | Title | Pri | Phase | Goals | Journeys | Personas | Owning service | Acceptance criteria |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| FR-TEN-001 | Self-serve trial signup | Must | P1 | G-01, G-02 | UJ-15 | P-01 | tenant-service | AC-TEN-001-1, -2 |
| FR-TEN-002 | Sales-led tenant provisioning | Must | P0 | G-01, G-02 | — | P-08 | tenant-service | AC-TEN-002-1, -2 |
| FR-TEN-003 | Onboarding checklist | Should | P1 | G-01, G-02 (SM-10) | UJ-15 | P-01 | tenant-service | AC-TEN-003-1, -2 |
| FR-TEN-004 | Manage locations | Must | P0 | G-01, G-02 | — | P-08 | tenant-service | AC-TEN-004-1, -2 |
| FR-TEN-005 | Tenant settings (time zone, units, currency) | Must | P0 | G-01, G-02 | — | P-08 | tenant-service | AC-TEN-005-1, -2 |
| FR-TEN-006 | Tenant branding | Could | P2 | G-01, G-02 | — | P-08 | tenant-service | AC-TEN-006-1, -2 |
| FR-TEN-007 | Tenant status lifecycle | Must | P1 | G-01, G-02 | — | P-08 | tenant-service | AC-TEN-007-1, -2 |
| FR-TEN-008 | Sandbox tenant for Enterprise | Should | P2 | G-01, G-02 | — | P-08 | tenant-service | AC-TEN-008-1, -2 |
| FR-TEN-009 | Export all tenant data | Must | P1 | G-01, G-02 | — | P-08 | tenant-service | AC-TEN-009-1, -2 |
| FR-TEN-010 | Offboard and delete a tenant | Must | P1 | G-01, G-02 | — | P-08 | tenant-service | AC-TEN-010-1, -2 |
| FR-TEN-011 | Enforce entitlements by plan | Must | P1 | G-01, G-02 | — | P-08 | tenant-service | AC-TEN-011-1, -2 |
| FR-TEN-012 | Place tenants in cells and move them | Must | P1 | G-01, G-02 | — | P-08 | tenant-service | AC-TEN-012-1, -2 |
| FR-TEN-013 | Support access with customer consent | Must | P1 | G-01, G-02 | — | P-08 | tenant-service | AC-TEN-013-1, -2 |
| FR-TEN-014 | Choose data residency region | Must | P3 | G-01, G-02 | — | P-08 | tenant-service | AC-TEN-014-1, -2 |
| FR-TEN-015 | Audit log viewer | Must | P1 | G-01, G-02 | UJ-12 | P-08 | audit-service | AC-TEN-015-1, -2 |
| FR-TEN-016 | Usage dashboard for administrators | Should | P2 | G-01, G-02 | — | P-08 | tenant-service | AC-TEN-016-1, -2 |

#### FR-IAM Identity and access (18 requirements, section 13.2)

| ID | Title | Pri | Phase | Goals | Journeys | Personas | Owning service | Acceptance criteria |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| FR-IAM-001 | Email and password sign-in | Must | P0 | G-02, G-06 | — | P-08 | identity-service | AC-IAM-001-1, -2 |
| FR-IAM-002 | Multi-factor authentication | Must | P0 | G-02, G-06 | — | P-08 | identity-service | AC-IAM-002-1, -2 |
| FR-IAM-003 | SAML 2.0 single sign-on | Must | P1 | G-02, G-06 | UJ-12 | P-08 | identity-service | AC-IAM-003-1, -2 |
| FR-IAM-004 | OIDC single sign-on | Must | P1 | G-02, G-06 | — | P-08 | identity-service | AC-IAM-004-1, -2 |
| FR-IAM-005 | SCIM 2.0 user provisioning | Must | P2 | G-02, G-06 | UJ-12 | P-08 | identity-service | AC-IAM-005-1, -2 |
| FR-IAM-006 | Built-in roles | Must | P0 | G-02, G-06 | — | P-08 | authz-service | AC-IAM-006-1, -2 |
| FR-IAM-007 | Custom roles | Must | P2 | G-02, G-06 | UJ-12 | P-08 | authz-service | AC-IAM-007-1, -2 |
| FR-IAM-008 | Scope roles to locations and asset groups | Must | P1 | G-02, G-06 | UJ-12 | P-08 | authz-service | AC-IAM-008-1, -2 |
| FR-IAM-009 | Invite users | Must | P0 | G-02, G-06 | — | P-08 | identity-service | AC-IAM-009-1, -2 |
| FR-IAM-010 | Deactivate users and revoke sessions | Must | P0 | G-02, G-06 | UJ-12 | P-08 | identity-service | AC-IAM-010-1, -2 |
| FR-IAM-011 | Driver accounts without email | Must | P0 | G-02, G-06 | — | P-08 | identity-service | AC-IAM-011-1, -2 |
| FR-IAM-012 | Time-boxed auditor access | Should | P1 | G-02, G-06 | — | P-08 | identity-service | AC-IAM-012-1, -2 |
| FR-IAM-013 | Session policies | Must | P0 | G-02, G-06 | — | P-08 | identity-service | AC-IAM-013-1, -2 |
| FR-IAM-014 | API key permissions | Must | P2 | G-02, G-06 | — | P-08 | identity-service | AC-IAM-014-1, -2 |
| FR-IAM-015 | Vendor user accounts | Must | P2 | G-02, G-06 | — | P-08 | identity-service | AC-IAM-015-1, -2 |
| FR-IAM-016 | Consistent permission checks across web, mobile and API | Must | P0 | G-02, G-06 | — | P-08 | authz-service | AC-IAM-016-1, -2 |
| FR-IAM-017 | Access review report | Should | P2 | G-02, G-06 | — | P-08 | authz-service | AC-IAM-017-1, -2 |
| FR-IAM-018 | Just-in-time provisioning from SSO | Should | P1 | G-02, G-06 | — | P-08 | identity-service | AC-IAM-018-1, -2 |

#### FR-BIL Billing and subscription (16 requirements, section 13.3)

| ID | Title | Pri | Phase | Goals | Journeys | Personas | Owning service | Acceptance criteria |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| FR-BIL-001 | Offer three subscription plans | Must | P1 | G-02, G-07 | UJ-15 | P-01 | billing-service | AC-BIL-001-1, -2 |
| FR-BIL-002 | Meter billable vehicles | Must | P1 | G-02, G-07 | — | P-06 | billing-service | AC-BIL-002-1, -2 |
| FR-BIL-003 | Bill non-powered assets at 40% | Must | P1 | G-02, G-07 | — | P-06 | billing-service | AC-BIL-003-1, -2 |
| FR-BIL-004 | Annual and monthly billing | Must | P1 | G-02, G-07 | — | P-06 | billing-service | AC-BIL-004-1, -2 |
| FR-BIL-005 | Plan upgrades and downgrades | Must | P1 | G-02, G-07 | — | P-06 | billing-service | AC-BIL-005-1, -2 |
| FR-BIL-006 | Telematics add-on for Essentials | Must | P1 | G-02, G-07 | — | P-06 | billing-service | AC-BIL-006-1, -2 |
| FR-BIL-007 | Extra office seats | Must | P1 | G-02, G-07 | — | P-06 | billing-service | AC-BIL-007-1, -2 |
| FR-BIL-008 | Trials and conversion | Must | P1 | G-02, G-07 | UJ-15 | P-01 | billing-service | AC-BIL-008-1, -2 |
| FR-BIL-009 | Invoices and payment methods | Must | P1 | G-02, G-07 | — | P-06 | billing-service | AC-BIL-009-1, -2 |
| FR-BIL-010 | Dunning and read-only mode | Must | P1 | G-02, G-07 | — | P-06 | billing-service | AC-BIL-010-1, -2 |
| FR-BIL-011 | Enterprise invoicing on NET 30 | Must | P2 | G-02, G-07 | — | P-06 | billing-service | AC-BIL-011-1, -2 |
| FR-BIL-012 | SMS and storage overage | Should | P2 | G-02, G-07 | — | P-06 | billing-service | AC-BIL-012-1, -2 |
| FR-BIL-013 | Volume discounts | Must | P1 | G-02, G-07 | — | P-06 | billing-service | AC-BIL-013-1, -2 |
| FR-BIL-014 | Canadian dollar billing | Must | P3 | G-02, G-07 | — | P-06 | billing-service | AC-BIL-014-1, -2 |
| FR-BIL-015 | Billing history and invoice download | Must | P1 | G-02, G-07 | — | P-06 | billing-service | AC-BIL-015-1, -2 |
| FR-BIL-016 | SLA service credits | Must | P2 | G-02, G-07 | — | P-06 | billing-service | AC-BIL-016-1, -2 |

#### FR-NTF Notifications (14 requirements, section 13.4)

| ID | Title | Pri | Phase | Goals | Journeys | Personas | Owning service | Acceptance criteria |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| FR-NTF-001 | Notification event catalog | Must | P0 | G-03, G-05 | — | P-01 | notification-service | AC-NTF-001-1, -2 |
| FR-NTF-002 | Email notifications | Must | P0 | G-03, G-05 | UJ-01 | P-01, P-02 | notification-service | AC-NTF-002-1, -2 |
| FR-NTF-003 | Push notifications | Must | P1 | G-03, G-05 | — | P-01 | notification-service | AC-NTF-003-1, -2 |
| FR-NTF-004 | SMS notifications | Must | P1 | G-03, G-05 | — | P-01 | notification-service | AC-NTF-004-1, -2 |
| FR-NTF-005 | In-app notification center | Must | P0 | G-03, G-05 | — | P-01 | notification-service | AC-NTF-005-1, -2 |
| FR-NTF-006 | User notification preferences | Must | P1 | G-03, G-05 | — | P-01 | notification-service | AC-NTF-006-1, -2 |
| FR-NTF-007 | Role-based default subscriptions | Must | P1 | G-03, G-05 | — | P-01 | notification-service | AC-NTF-007-1, -2 |
| FR-NTF-008 | Quiet hours | Should | P1 | G-03, G-05 | — | P-01 | notification-service | AC-NTF-008-1, -2 |
| FR-NTF-009 | Daily digest | Should | P1 | G-03, G-05 | — | P-01 | notification-service | AC-NTF-009-1, -2 |
| FR-NTF-010 | Escalate unacknowledged notifications | Should | P2 | G-03, G-05 | — | P-01 | notification-service | AC-NTF-010-1, -2 |
| FR-NTF-011 | Tenant notification templates | Could | P2 | G-03, G-05 | — | P-01 | notification-service | AC-NTF-011-1, -2 |
| FR-NTF-012 | Delivery log | Must | P1 | G-03, G-05 | — | P-01 | notification-service | AC-NTF-012-1, -2 |
| FR-NTF-013 | Webhook notifications | Must | P2 | G-03, G-05 | — | P-01 | notification-service | AC-NTF-013-1, -2 |
| FR-NTF-014 | Localized notifications | Must | P0 | G-03, G-05 | — | P-01 | notification-service | AC-NTF-014-1, -2 |

#### FR-MIG Classic migration (10 requirements, section 13.5)

| ID | Title | Pri | Phase | Goals | Journeys | Personas | Owning service | Acceptance criteria |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| FR-MIG-001 | Assess a Classic customer for migration | Must | P1 | G-01 | UJ-14 | P-01, P-08 | migration-service | AC-MIG-001-1, -2 |
| FR-MIG-002 | Extract Classic data | Must | P1 | G-01 | UJ-14 | P-01, P-08 | migration-service | AC-MIG-002-1, -2 |
| FR-MIG-003 | Map Classic entities to the platform | Must | P1 | G-01 | UJ-14 | P-01, P-08 | migration-service | AC-MIG-003-1, -2 |
| FR-MIG-004 | Validate migrated data | Must | P1 | G-01 | UJ-14 | P-01, P-08 | migration-service | AC-MIG-004-1, -2 |
| FR-MIG-005 | Reconciliation report | Must | P1 | G-01 | UJ-14 | P-01, P-08 | migration-service | AC-MIG-005-1, -2 |
| FR-MIG-006 | Trial migration into a sandbox | Should | P1 | G-01 | UJ-14 | P-01, P-08 | migration-service | AC-MIG-006-1, -2 |
| FR-MIG-007 | Cut over and freeze Classic | Must | P1 | G-01 | UJ-14 | P-01, P-08 | migration-service | AC-MIG-007-1, -2 |
| FR-MIG-008 | Roll back within 14 days | Must | P1 | G-01 | UJ-14 | P-01, P-08 | migration-service | AC-MIG-008-1, -2 |
| FR-MIG-009 | Import 7 years of work order history | Must | P1 | G-01 | UJ-14 | P-01, P-08 | migration-service | AC-MIG-009-1, -2 |
| FR-MIG-010 | Keep Classic read-only after cut-over | Must | P1 | G-01 | UJ-14 | P-01, P-08 | migration-service | AC-MIG-010-1, -2 |


### A.7 Non-Functional Requirements to Functional Areas

Each non-functional requirement in section 14 constrains one or more functional areas. The table lists every NFR with its measure, the functional areas (by area code, for example WO for FR-WO) whose requirements it constrains most directly, and the phase by which it must be met. "All areas" means the NFR applies to every functional area. Phases follow section 17; NFRs that are not tied to a later milestone are met from P0. The verification method for each NFR is in section 14.1.

| NFR | Title | Measure | Functional areas | Phase |
| --- | --- | --- | --- | --- |
| NFR-PERF-001 | API read latency | p95 ≤ 300 ms, p99 ≤ 800 ms | All areas (API) | P0 |
| NFR-PERF-002 | API write latency | p95 ≤ 500 ms, p99 ≤ 1,200 ms | All areas (API) | P0 |
| NFR-PERF-003 | Web responsiveness | LCP ≤ 2.5 s, INP ≤ 200 ms at p75 | AST, WO, PM, INV, ANL, TEN (web) | P0 |
| NFR-PERF-004 | Search latency | p95 ≤ 400 ms on 1M documents | AST, WO, INV | P0 |
| NFR-PERF-005 | Report generation | standard ≤ 10 s; scheduled heavy ≤ 5 min | ANL | P0 |
| NFR-PERF-006 | Telematics freshness | p95 ≤ 60 s push vendors; ≤ 180 s Gannet | TEL | P0 |
| NFR-PERF-007 | Fault to work order | p95 ≤ 90 s | FLT, WO, NTF | P0 |
| NFR-PERF-008 | PM due recalculation | ≤ 5 min after meter reading | PM, AST, TEL | P0 |
| NFR-PERF-009 | Mobile start and sync | cold start ≤ 3 s; 500 changes ≤ 30 s on LTE | MOB, CMP | P0 |
| NFR-PERF-010 | Bulk operations | audit pack ≤ 10 min; 10,000-asset import ≤ 15 min | CMP, AST | P0 |
| NFR-PERF-011 | Notification dispatch | p95 ≤ 30 s; email ≤ 2 min | NTF | P0 |
| NFR-PERF-012 | Analytics freshness | dashboards ≤ 5 min; financial by 02:00 local | ANL | P0 |
| NFR-SCAL-001 | Platform scale | 600 tenants; 280,000 powered and 150,000 non-powered assets | TEN, AST, BIL | P0 |
| NFR-SCAL-002 | Telematics throughput | 25,000 msg/s sustained; 50,000 msg/s for 15 min | TEL | P0 |
| NFR-SCAL-003 | Concurrency | 5,000 web users; 25,000 mobile sessions | MOB, IAM, WO | P0 |
| NFR-SCAL-004 | Record volume | 2.5M work orders and 95M DVIRs per year | WO, CMP, ANL | P0 |
| NFR-SCAL-005 | Per-tenant limits | 12,000 assets; 60 locations; 2,500 users | TEN, AST, IAM | P0 |
| NFR-SCAL-006 | Horizontal growth | cells of 150 tenants or 60,000 vehicles; new cell with no downtime | TEN | P0 |
| NFR-AVL-001 | Platform availability | 99.9% monthly | All areas | P0 |
| NFR-AVL-002 | Plan SLAs | 99.5% / 99.9% / 99.95% | BIL, TEN | P0 |
| NFR-AVL-003 | Zero-downtime deployment | no planned downtime | All areas | P0 |
| NFR-AVL-004 | Telematics acceptance | 99.9% of vendor deliveries accepted | TEL | P0 |
| NFR-AVL-005 | Graceful degradation | WO, PM, DVIR keep working when telematics or analytics is down | WO, PM, CMP, TEL, ANL | P0 |
| NFR-AVL-006 | Incident communication | status page update within 15 min | TEN, NTF | P0 |
| NFR-DR-001 | Recovery point | RPO 15 min | All areas | P0 |
| NFR-DR-002 | Recovery time | RTO 4 h | All areas | P0 |
| NFR-DR-003 | Telematics recovery point | RPO 1 h | TEL | P0 |
| NFR-DR-004 | Backups and DR testing | PITR 35 days; daily 35 days; monthly 12 months cross-region; game day twice a year | All areas | P0 |
| NFR-SEC-001 | Encryption in transit | TLS 1.2+, 1.3 preferred | All areas | P0 |
| NFR-SEC-002 | Encryption at rest | AES-256 KMS; per-tenant attachment keys | AST, WO, CMP, TEN | P0 |
| NFR-SEC-003 | MFA | required for Owner, Admin, Finance roles | IAM, TEN | P0 |
| NFR-SEC-004 | Sessions | 12 h absolute; idle 30 min admin, 4 h others | IAM, MOB | P0 |
| NFR-SEC-005 | API keys | scoped; ≤ 365-day expiry; shown once | INT, IAM | P0 |
| NFR-SEC-006 | Passwords | ≥ 12 chars; breached-password check | IAM | P0 |
| NFR-SEC-007 | Vulnerability remediation | critical 7 d; high 30 d; medium 90 d | All areas | P0 |
| NFR-SEC-008 | Penetration testing | annual plus pre-GA (2027-05) | All areas | P2 |
| NFR-SEC-009 | SOC 2 | Type I 2027-03-31; Type II 2027-11-15 | All areas | P1 |
| NFR-SEC-010 | Staff access | least privilege; customer-consented support access | TEN, IAM | P0 |
| NFR-SEC-011 | Webhook signing | HMAC-SHA256 | INT, NTF | P0 |
| NFR-SEC-012 | Secrets management | KMS and Secrets Manager; none in code | INT, TEL, TEN | P0 |
| NFR-PRIV-001 | Driver location minimization | positions visible only to permitted roles | TEL, CMP, ANL | P0 |
| NFR-PRIV-002 | Data subject requests | fulfilled within 30 days | TEN, IAM | P0 |
| NFR-PRIV-003 | DPA and subprocessors | published list, 30 days notice of changes | TEN | P0 |
| NFR-PRIV-004 | Anonymized benchmarks | cohorts of at least 10 tenants | ANL | P0 |
| NFR-PRIV-005 | Canadian residency | Canadian tenant data stays in ca-central-1 (P3) | TEN, TEL | P3 |
| NFR-TEN-001 | Tenant filtering | every query tenant-scoped; RLS enforced | All areas | P0 |
| NFR-TEN-002 | Isolation testing | cross-tenant tests in CI; quarterly test | All areas | P0 |
| NFR-TEN-003 | Noisy neighbors | per-tenant rate limits and quotas | TEN, INT, IAM | P0 |
| NFR-TEN-004 | Tenant keys | per-tenant attachment data keys | TEN, WO, CMP | P0 |
| NFR-TEN-005 | Marketplace visibility | cross-tenant visibility only as FR-MKT-022 allows | MKT | P0 |
| NFR-OBS-001 | Tracing | every request traced end to end | All areas | P0 |
| NFR-OBS-002 | Tenant SLOs | per-tenant SLO dashboards | TEN, ANL | P0 |
| NFR-OBS-003 | Alerting | 24×7 on-call | All areas | P0 |
| NFR-OBS-004 | Customer health views | integration and telematics health visible to tenant admins | TEL, INT, TEN | P0 |
| NFR-ACC-001 | Web accessibility | WCAG 2.2 AA | AST, WO, PM, CMP, ANL | P0 |
| NFR-ACC-002 | Mobile accessibility | screen readers and dynamic type | MOB | P0 |
| NFR-ACC-003 | Touch targets | ≥ 48 dp | MOB, CMP | P0 |
| NFR-ACC-004 | Color independence | color never the only signal | FLT, PM, CMP, ANL | P0 |
| NFR-I18N-001 | Launch languages | English and Spanish at P0 | MOB, CMP, NTF | P0 |
| NFR-I18N-002 | French-Canadian | P3 | MOB, CMP, NTF | P3 |
| NFR-I18N-003 | Units | miles or km, gallons or liters, °F or °C per tenant | AST, PM, ANL | P0 |
| NFR-I18N-004 | Currency | USD; CAD from P3 | PUR, BIL, ANL | P0 |
| NFR-MOB-001 | Offline window | 72 hours | MOB, CMP | P0 |
| NFR-MOB-002 | Local cache | 2,000 WOs; 20,000 parts; 12 months history | MOB | P0 |
| NFR-MOB-003 | Conflict policy | server-authoritative status; field-level LWW; append-only labor and parts | MOB, WO | P0 |
| NFR-MOB-004 | Photos | ≤ 4 MB each; ≤ 12 per line | MOB, WO | P0 |
| NFR-MOB-005 | Supported OS | iOS 16+; Android 11+ | MOB | P0 |
| NFR-RET-001 | Work order retention | 7 years after closure | WO, PM, ANL | P0 |
| NFR-RET-002 | DVIR retention | 3 years | CMP | P0 |
| NFR-RET-003 | Annual inspection retention | 3 years | CMP | P0 |
| NFR-RET-004 | Raw telematics retention | 90 days hot, cold archive to 25 months, then delete | TEL | P0 |
| NFR-RET-005 | Rollups and faults | 7 years | TEL, FLT, ANL | P0 |
| NFR-RET-006 | Audit log | 7 years, immutable | TEN, IAM | P0 |
| NFR-RET-007 | Short-lived data | soft delete 30 days; notification log 13 months | NTF, TEN | P0 |
| NFR-RET-008 | Tenant offboarding | 90-day export, purge within 30 days, backups out within 35 more | TEN | P0 |
| NFR-RET-009 | Records after disposal | at least 18 months after disposal | AST, CMP, WO | P0 |
| NFR-MAINT-001 | API versioning | backward compatible; 12-month deprecation notice | INT | P0 |
| NFR-MAINT-002 | Event schemas | backward-compatible evolution | TEL, INT, NTF | P0 |
| NFR-MAINT-003 | Feature flags | every phased capability behind a flag | All areas | P0 |
| NFR-MAINT-004 | Runbooks | every paging alert has a runbook | All areas | P0 |
| NFR-CMP-001 | Tamper evidence | hash-chained compliance records | CMP, WO | P0 |
| NFR-CMP-002 | Signatures | user, timestamp, device, location recorded | CMP, MOB | P0 |
| NFR-CMP-003 | Reproducibility | records render as originally submitted | CMP | P0 |
| NFR-CMP-004 | Audit pack format | PDF plus CSV in ZIP | CMP | P0 |
| NFR-CMP-005 | Time source | server timestamps; device time also kept | CMP, MOB | P0 |
| NFR-USE-001 | Technician onboarding | productive after 30 minutes of training | MOB, WO | P0 |
| NFR-USE-002 | DVIR effort | ≤ 3 minutes for a no-defect DVIR | CMP, MOB | P0 |
| NFR-USE-003 | Task success | ≥ 90% on top 10 tasks in usability tests | WO, PM, INV, MOB | P0 |


## Appendix B. Acceptance Criteria Catalog

### B.1 Format

This catalog restates the acceptance criteria of every Must requirement scheduled for P0 in four areas: telematics ingest (FR-TEL), fault management (FR-FLT), compliance (FR-CMP) and technician mobile (FR-MOB). These are the capabilities on which the Private Alpha stands or falls with the design partners, and they are the areas where field behavior, regulation and offline operation make precise criteria most valuable. The wording here may be shorter than the inline criteria in sections 10 and 11; the meaning is the same. If the two ever differ, the inline criterion in the owning requirement is authoritative and this catalog is corrected.

Each criterion has the ID `AC-<AREA>-<NNN>-<n>`, where the area and number are those of the requirement and `n` counts from 1. Criteria are written as Given/When/Then statements. Each criterion is verified by an automated test at the service or end-to-end level unless the entry notes a manual or field test. The measures quoted come from the non-functional requirements in section 14 (for example NFR-PERF-006, NFR-PERF-007, NFR-MOB-001, NFR-CMP-002). The catalog has 51 requirements and 102 criteria.

### B.2 Telematics and Faults

**FR-TEL-001 — Connect a Keelson account**
- AC-TEL-001-1: Given a Tenant Admin with a Keelson account, when they enter the Keelson credentials on the telematics connection page, then the connection is stored with the credentials in Secrets Manager and shows status Connected within 60 seconds.
- AC-TEL-001-2: Given invalid Keelson credentials, when the admin saves the connection, then the platform rejects it with a message naming the failed check and stores nothing.

**FR-TEL-002 — Receive Keelson MQTT messages**
- AC-TEL-002-1: Given a bound KT-400 device publishing over MQTT 3.1.1 with TLS, when a position message arrives on the device topic, then it is accepted, authenticated against the device identity and landed in the raw stream.
- AC-TEL-002-2: Given a message from a device with no valid credentials, when it connects to the EMQX broker, then the connection is refused and the attempt is logged without any data being stored.

**FR-TEL-003 — Receive Brightwater webhook deliveries**
- AC-TEL-003-1: Given a Brightwater webhook delivery of up to 500 records with a valid signature, when it is posted to the receiver, then the platform returns success and every record is landed in the raw stream.
- AC-TEL-003-2: Given a delivery with an invalid signature, when it is posted, then the platform returns an authorization error and lands nothing.

**FR-TEL-007 — Normalize vendor messages into signals**
- AC-TEL-007-1: Given a raw Keelson or Brightwater message, when the normalizer processes it, then one or more signals are produced in the canonical schema with units converted to miles, miles per hour and degrees Fahrenheit.
- AC-TEL-007-2: Given a message the normalizer cannot decode, when processing fails, then the message goes to the dead-letter queue with the failure reason and the pipeline continues.

**FR-TEL-008 — Match devices to assets by VIN**
- AC-TEL-008-1: Given a device reporting a VIN that equals the VIN of exactly one active asset in the tenant, when its first message is processed, then a device binding is created and the signals are attributed to that asset.
- AC-TEL-008-2: Given a VIN that matches no asset or more than one asset, when the first message is processed, then no binding is created and the device is placed in the unmatched device queue (FR-TEL-009).

**FR-TEL-009 — Unmatched device queue**
- AC-TEL-009-1: Given a device with no binding, when its messages arrive, then it appears in the unmatched device queue with vendor, serial, last VIN reported and message count.
- AC-TEL-009-2: Given an unmatched device, when a Tenant Admin binds it to an asset, then subsequent signals attach to that asset and held messages from the previous 72 hours are attributed to it.

**FR-TEL-010 — Derive odometer and engine hour readings**
- AC-TEL-010-1: Given a signal carrying an odometer or engine hour value, when it is normalized, then a meter reading with source telematics is recorded for the bound asset.
- AC-TEL-010-2: Given a derived reading that fails meter validation (FR-AST-008), when it is recorded, then it is stored as rejected with the reason and does not change the asset's current meter.

**FR-TEL-013 — Show telematics connection health**
- AC-TEL-013-1: Given a connected vendor account, when a Tenant Admin opens the connection page, then it shows status, time of last message and the number of messages in the last 24 hours.
- AC-TEL-013-2: Given no message from a connected vendor for more than 15 minutes during normal operation, when the page is viewed, then the status shows Degraded.

**FR-TEL-015 — Deduplicate repeated vendor messages**
- AC-TEL-015-1: Given the same vendor message delivered twice within 24 hours, when both are processed, then only one signal is stored.
- AC-TEL-015-2: Given two messages that differ in any payload field, when both are processed, then both are retained.

**FR-TEL-016 — Accept late and out-of-order messages**
- AC-TEL-016-1: Given a message whose observed time is older than messages already processed, when it arrives, then it is stored with its observed time and does not move the asset's last known position backwards.
- AC-TEL-016-2: Given a Keelson device that buffered messages for up to 72 hours, when it reconnects and uploads, then all buffered messages are accepted and ordered by observed time.

**FR-TEL-021 — Retain raw telematics messages**
- AC-TEL-021-1: Given a message accepted at ingest, when it is landed, then the unmodified raw payload is stored with receipt time, vendor and tenant.
- AC-TEL-021-2: Given a raw message that has passed the raw telematics retention period in section 15.5, when the retention job runs, then the message is deleted from the cold archive and the deletion is recorded.

**FR-FLT-001 — Maintain the fault code catalog**
- AC-FLT-001-1: Given a J1939 SPN and FMI pair, when it is looked up, then the catalog returns the description, default severity and VMRS system code.
- AC-FLT-001-2: Given a new catalog version is published, when it is applied, then existing fault events keep the catalog version they were created under.

**FR-FLT-002 — Deduplicate fault occurrences into fault events**
- AC-FLT-002-1: Given an open fault event for an asset and code, when the same code is reported again within 24 hours, then the existing event is extended and its occurrence count increases.
- AC-FLT-002-2: Given the same code reported more than 24 hours after the last occurrence on a cleared event, when it arrives, then a new fault event is opened.

**FR-FLT-003 — Tenant fault severity rules**
- AC-FLT-003-1: Given a tenant rule that overrides the severity of a code for an asset class, when a matching fault arrives, then the event takes the override severity.
- AC-FLT-003-2: Given no tenant rule matches, when a fault arrives, then the catalog default severity applies.

**FR-FLT-004 — Fault inbox for triage**
- AC-FLT-004-1: Given open fault events, when a Shop Supervisor opens the inbox, then events are listed by severity then age with asset, code, description and occurrence count.
- AC-FLT-004-2: Given a user scoped to one location, when they open the inbox, then only faults for assets at that location are shown.

**FR-FLT-005 — Acknowledge, dismiss and snooze faults**
- AC-FLT-005-1: Given an open fault event, when a user acknowledges it, then the status becomes acknowledged and the user and time are recorded.
- AC-FLT-005-2: Given a user dismisses a fault event, when they confirm, then a dismissal reason is required and is stored with the user and time.

**FR-FLT-006 — Auto-create work orders for critical faults**
- AC-FLT-006-1: Given a tenant rule with auto-create enabled and a critical fault on an asset with no open work order for that fault, when the event opens, then a work order of type fault is created at the rule's priority within 90 seconds at p95.
- AC-FLT-006-2: Given a critical fault when an open work order already exists for the asset, when the event opens, then it is attached to that work order and no second one is created.

**FR-FLT-007 — Attach fault events to an existing work order**
- AC-FLT-007-1: Given an open fault event, when a user attaches it to an open work order for the same asset, then the event status becomes in repair and links to the work order.
- AC-FLT-007-2: Given a work order for a different asset, when a user tries to attach the event, then the action is refused.

**FR-FLT-008 — Clear faults when the vehicle stops reporting them**
- AC-FLT-008-1: Given an open fault not reported for 72 hours of engine-on time, when the clearing job runs, then the event is marked cleared.
- AC-FLT-008-2: Given a vendor message with an inactive flag for the code, when it is processed, then the event is cleared at once.

**FR-FLT-009 — Fault history per asset**
- AC-FLT-009-1: Given an asset with past faults, when a user opens its fault history, then all events are listed with status, dates, severity and linked work order.
- AC-FLT-009-2: Given a fault event older than the raw telematics retention, when history is viewed, then the event is still shown because fault events are retained 7 years.

**FR-FLT-010 — Notify on critical faults**
- AC-FLT-010-1: Given a critical fault event opens, when notification rules run, then users in the roles on the rule receive notifications by their enabled channels within 30 seconds at p95 for push and in-app.
- AC-FLT-010-2: Given a critical fault during quiet hours, when it opens, then notification is still delivered because critical faults are exempt.

### B.3 Compliance

**FR-CMP-001 — Configure DVIR inspection templates**
- AC-CMP-001-1: Given a Compliance Officer, when they define a template for an asset class with inspection items, then drivers on assets of that class see the template.
- AC-CMP-001-2: Given a template edit, when it is published, then DVIRs already submitted still display the template as it was when submitted.

**FR-CMP-002 — Submit pre-trip and post-trip DVIRs**
- AC-CMP-002-1: Given a driver assigned to an asset, when they complete and submit a pre-trip DVIR, then the record is stored with type, asset, driver and time.
- AC-CMP-002-2: Given a post-trip DVIR, when it is submitted, then it is linked to the preceding pre-trip DVIR for the same asset and driver where one exists.

**FR-CMP-003 — Capture driver signature, time and location**
- AC-CMP-003-1: Given a driver submitting a DVIR, when they sign, then the signature image, server time, device time, device identifier and coordinates are stored with the record.
- AC-CMP-003-2: Given location services are disabled, when the driver submits, then the DVIR is accepted with location marked unavailable.

**FR-CMP-004 — Report defects with severity and photos**
- AC-CMP-004-1: Given an inspection item marked defective, when the driver selects a severity of minor, major or out of service, then the defect is created with that severity.
- AC-CMP-004-2: Given a defect with photos, when the DVIR is submitted, then up to 12 photos are attached to the defect, each no larger than 4 MB.

**FR-CMP-005 — Out-of-service defects block dispatch status**
- AC-CMP-005-1: Given a defect with severity out of service, when the DVIR is submitted, then the asset status becomes out of service and it is shown as not dispatchable.
- AC-CMP-005-2: Given an out-of-service asset, when a user tries to clear the status, then it is refused until the defect is certified or a Shop Supervisor records an override with a reason.

**FR-CMP-006 — Route defects to work orders**
- AC-CMP-006-1: Given a defect on a submitted DVIR, when the routing rule applies, then a work order of type inspection defect is created or the defect is added to an open work order for the asset.
- AC-CMP-006-2: Given a defect routed to a work order, when the work order is viewed, then the defect and its photos are linked.

**FR-CMP-007 — Mechanic certification of defects**
- AC-CMP-007-1: Given a repaired defect, when a qualified Technician or Shop Supervisor certifies it, then the certification is stored with name, time, statement and signature.
- AC-CMP-007-2: Given a defect that needs no repair, when it is certified as not needing repair, then a reason is required and recorded.

**FR-CMP-008 — Driver acknowledgment of repairs**
- AC-CMP-008-1: Given a certified defect, when the next driver of the asset opens the vehicle, then the certification is shown and the driver can acknowledge it.
- AC-CMP-008-2: Given an acknowledgment, when it is stored, then it records the driver, time and device.

**FR-CMP-009 — DVIR review dashboard**
- AC-CMP-009-1: Given submitted DVIRs, when a Compliance Officer opens the dashboard, then they see counts of DVIRs, open defects and uncertified defects by location and date.
- AC-CMP-009-2: Given a filter by asset or driver, when applied, then the list and counts update and each row opens the full record.

**FR-CMP-010 — No-defect DVIR fast path**
- AC-CMP-010-1: Given a driver with no defects to report, when they use the fast path, then a no-defect DVIR can be signed and submitted in no more than 3 minutes of effort.
- AC-CMP-010-2: Given a fast-path DVIR, when it is stored, then it holds the same signature, time and location data as a full DVIR.

**FR-CMP-017 — Keep immutable record history**
- AC-CMP-017-1: Given a submitted DVIR, when a user edits it, then the original remains unchanged and the correction is stored as a new linked entry.
- AC-CMP-017-2: Given a stored compliance record, when its hash chain is verified, then any alteration is detected.

**FR-CMP-018 — Maintenance recordkeeping per 49 CFR 396.3**
- AC-CMP-018-1: Given a closed work order, when the asset's maintenance record is generated, then it shows the identification of the vehicle, the nature of the work, the date and who performed it.
- AC-CMP-018-2: Given an asset leaving the tenant's control, when the record is requested, then the records remain available for at least 18 months after disposal.

**FR-CMP-023 — Bilingual DVIR forms**
- AC-CMP-023-1: Given a driver whose locale is Spanish (US), when they open a DVIR, then the form, items and instructions display in Spanish.
- AC-CMP-023-2: Given a DVIR submitted in Spanish, when a reviewer views it in English, then the defect items and notes are shown with the stored item identifiers in English.

**FR-CMP-024 — Submit DVIRs offline**
- AC-CMP-024-1: Given a device with no connectivity, when a driver completes and signs a DVIR, then it is stored on the device and shown as pending sync.
- AC-CMP-024-2: Given a queued DVIR, when connectivity returns, then it is uploaded with the original device time and no data is lost.

### B.4 Technician Mobile

**FR-MOB-001 — Sign in on mobile with SSO or password**
- AC-MOB-001-1: Given a user with SSO configured, when they sign in on the mobile app, then they are sent to their identity provider and return signed in.
- AC-MOB-001-2: Given a user with a password and, where required, a second factor, when they sign in, then a refresh token valid for 30 days is issued and rotated on use.

**FR-MOB-002 — Show my assigned work for today**
- AC-MOB-002-1: Given a technician with assigned work orders, when they open the app, then today's jobs are listed first, ordered by priority and scheduled time.
- AC-MOB-002-2: Given no connectivity, when the app opens, then the list is shown from the local cache.

**FR-MOB-003 — Work order detail on mobile**
- AC-MOB-003-1: Given a work order, when a technician opens it, then they see the asset, lines, complaint, parts issued, labor and attachments.
- AC-MOB-003-2: Given a work order synced to the device, when it is opened offline, then all detail is available from the cache.

**FR-MOB-004 — Start and stop a labor timer**
- AC-MOB-004-1: Given a work order line, when a technician starts and stops the timer, then a labor entry is stored with start, end and hours at the applicable rate.
- AC-MOB-004-2: Given a timer left running, when the app is closed and reopened, then the timer is still running with the original start time.

**FR-MOB-005 — Log parts used by scan or search**
- AC-MOB-005-1: Given a part number scanned or searched, when the technician selects a quantity, then a part line is added to the work order line.
- AC-MOB-005-2: Given the device is offline, when parts are logged, then they are queued and issued on sync as append-only entries.

**FR-MOB-006 — Capture photos and attach them to lines**
- AC-MOB-006-1: Given a work order line, when a technician takes a photo, then it is compressed to 4 MB or less and attached, with up to 12 per line.
- AC-MOB-006-2: Given photos taken offline, when the device is back on a network, then they upload in the background without blocking the user.

**FR-MOB-007 — Work offline for up to 72 hours**
- AC-MOB-007-1: Given a device that last synced less than 72 hours ago, when it has no connectivity, then all core functions of the app continue to work.
- AC-MOB-007-2: Given a device offline for more than 72 hours, when the user next opens the app, then re-authentication is required before further sync.

**FR-MOB-008 — Sync in the background and resolve conflicts**
- AC-MOB-008-1: Given queued changes, when connectivity returns, then they sync in the background and 500 queued changes complete within 30 seconds on LTE.
- AC-MOB-008-2: Given a status change that conflicts with a server change, when sync runs, then the server value wins for status, while free-text fields use the latest write and labor and parts entries are all kept.

**FR-MOB-009 — Show sync status and pending changes**
- AC-MOB-009-1: Given pending changes, when the user views sync status, then the count of pending items and the time of last successful sync are shown.
- AC-MOB-009-2: Given a change that failed to sync, when the status is viewed, then the failure and a retry action are shown.

**FR-MOB-010 — Complete PM checklists on mobile**
- AC-MOB-010-1: Given a PM work order, when the technician opens the checklist, then each task can be marked pass or fail with a note.
- AC-MOB-010-2: Given a failed task, when the checklist is submitted, then a defect or additional work order line is offered.

**FR-MOB-011 — Certify DVIR defects on mobile**
- AC-MOB-011-1: Given an open defect on a work order assigned to a qualified technician, when they certify it on the app, then the certification is stored with signature, time and device.
- AC-MOB-011-2: Given a technician who is not qualified to certify, when they open the defect, then the certify action is not offered.

**FR-MOB-015 — Glove-friendly targets and high-contrast mode**
- AC-MOB-015-1: Given any screen of the app, when it is inspected, then interactive targets are at least 48 dp.
- AC-MOB-015-2: Given high-contrast mode is on, when screens are shown, then contrast meets WCAG 2.2 AA and color is never the only signal.

**FR-MOB-016 — Driver DVIR mode in the same app**
- AC-MOB-016-1: Given a user with the Driver role, when they sign in, then the app opens in DVIR mode showing only their assigned vehicles.
- AC-MOB-016-2: Given a user with both Driver and Technician roles, when they sign in, then both modes are available.

**FR-MOB-017 — Look up asset history on mobile**
- AC-MOB-017-1: Given an asset the technician is assigned, when they open its history, then the last 12 months of work orders and meter readings are shown, including offline.
- AC-MOB-017-2: Given an asset outside the cache, when the device is online, then history is fetched from the server.

**FR-MOB-020 — Spanish language**
- AC-MOB-020-1: Given a device or user locale of Spanish (US), when the app opens, then all screens, messages and notifications are in Spanish.
- AC-MOB-020-2: Given a user switches language in settings, when they confirm, then the change applies at once without signing out.

**FR-MOB-024 — Capture technician signature on completion**
- AC-MOB-024-1: Given a work order line marked complete, when the technician signs, then the signature, time and device are stored.
- AC-MOB-024-2: Given a signature captured offline, when the device syncs, then the signature is attached to the line with the original capture time.

## Appendix C. Data Dictionary

### C.1 Conventions

This dictionary defines every domain entity of the platform at the level the product needs: its identifier prefix, its owning service, its fields with types and whether each is required, and the retention note where one applies. Detailed physical design is in the architecture document; the data requirements DR-001 to DR-030 are in section 15.3.

- **Identifiers.** Every entity ID is a ULID with a type prefix, for example `wo_01JB7Q…`. Every tenant-owned table carries `tenant_id` as the first column of its primary key and is protected by row-level security (NFR-TEN-001).
- **Human-facing numbers.** Work orders (`WO-000123`) and purchase orders (`PO-000045`) are numbered from per-tenant sequences (DR-002). The number is unique within the tenant, never reused and never shown across tenants.
- **Timestamps.** Stored in UTC as `timestamptz`. Each tenant and each location has an IANA time zone used for display and for local-time schedules (DR-003).
- **Money.** Stored as integer minor units (`_cents`) plus an ISO 4217 currency code, USD by default and CAD from P3 (DR-004).
- **Types used below.** `ulid` is a prefixed identifier; `text`, `integer`, `numeric`, `boolean`, `date`, `timestamptz` and `jsonb` are PostgreSQL types (ClickHouse equivalents for Signal); `enum` fields list their values in C.3; `[]` marks an array. A trailing `*` marks a required field; fields without it may be empty.
- **Soft delete.** Deleted records stay recoverable for 30 days and are then purged (DR-022).
- **Units.** Distances are stored in miles, speeds in miles per hour, temperatures in degrees Fahrenheit and pressures in psi; display units follow the tenant setting (NFR-I18N-003, DR-005).

### C.2 Entity Definitions

There are 54 entities. They are listed in the order of the entity catalog: tenancy and identity, assets and telematics, faults, maintenance, parts and purchasing, compliance, marketplace, billing and notifications, integrations and migration, and audit.

#### Tenant (tnt_)

Owning service: tenant-service. Fields (`*` required): `slug` text*, `legal_name` text*, `plan_code` text*, `status` enum*, `cell_id` ulid*, `region` text*, `time_zone` text*, `default_currency` text*, `created_at` timestamptz*. Anchor of isolation and billing; status lifecycle in section 13.1.2.

#### Cell (cel_)

Owning service: tenant-service. Fields (`*` required): `code` text (e.g. use2-c01)*, `region` text*, `status` text*, `tenant_count` integer*, `vehicle_count` integer*, `capacity_tenants` integer*, `capacity_vehicles` integer*.

#### Location (loc_)

Owning service: tenant-service. Fields (`*` required): `tenant_id` ulid*, `name` text*, `type` enum*, `address` text*, `time_zone` text*, `labor_rate_cents` bigint (minor units)*, `active` boolean*.

#### User (usr_)

Owning service: identity-service. Fields (`*` required): `tenant_id` ulid*, `email` text*, `display_name` text*, `phone` text, `locale` text*, `status` text*, `idp_subject` text, `last_login_at` timestamptz, `mfa_enrolled` boolean*.

#### Role (rol_)

Owning service: authz-service. Fields (`*` required): `tenant_id` ulid, `name` text*, `permissions` text[]*, `is_builtin` boolean*.

#### RoleAssignment (ras_)

Owning service: authz-service. Fields (`*` required): `tenant_id` ulid*, `user_id` ulid*, `role_id` ulid*, `scope_type` enum*, `scope_ids` ulid[]*, `expires_at` timestamptz.

#### ApiKey (key_)

Owning service: identity-service. Fields (`*` required): `tenant_id` ulid*, `name` text*, `scopes` text[]*, `hashed_secret` text*, `expires_at` timestamptz, `last_used_at` timestamptz.

#### Asset (ast_)

Owning service: asset-service. Fields (`*` required): `tenant_id` ulid*, `unit_number` text*, `vin` text, `asset_class_id` ulid*, `kind` enum*, `make` text, `model` text, `model_year` integer, `gvwr_lbs` integer, `fuel_type` text, `home_location_id` ulid*, `status` enum*, `in_service_date` date*, `disposal_date` date, `asset_group_ids` ulid[]*.

#### AssetClass (acl_)

Owning service: asset-service. Fields (`*` required): `tenant_id` ulid*, `name` text*, `vmrs_equipment_category` text, `service_program_id` ulid, `dot_regulated` boolean*.

#### AssetGroup (agr_)

Owning service: asset-service. Fields (`*` required): `tenant_id` ulid*, `name` text*, `rule` jsonb (static list or filter)*.

#### MeterReading (mtr_)

Owning service: asset-service. Fields (`*` required): `tenant_id` ulid*, `asset_id` ulid*, `meter_type` enum*, `value` numeric*, `unit` text*, `source` enum*, `observed_at` timestamptz*, `is_rejected` boolean*, `rejection_reason` text. Provenance and rejection reason kept (DR-008, DR-009).

#### TelematicsConnection (tcn_)

Owning service: telematics-ingest. Fields (`*` required): `tenant_id` ulid*, `vendor` enum*, `credentials_ref` text*, `status` text*, `last_message_at` timestamptz.

#### Device (dev_)

Owning service: asset-service. Fields (`*` required): `tenant_id` ulid*, `vendor` text*, `vendor_device_id` ulid*, `serial` text, `firmware` text.

#### DeviceBinding (dvb_)

Owning service: asset-service. Fields (`*` required): `tenant_id` ulid*, `device_id` ulid*, `asset_id` ulid*, `valid_from` text*, `valid_to` text.

#### Signal (ClickHouse row)

Owning service: telematics-normalizer. Fields (`*` required): `tenant_id` ulid*, `asset_id` ulid*, `device_id` ulid*, `vendor` text*, `signal_type` enum*, `observed_at` timestamptz*, `received_at` timestamptz*, `lat` numeric, `lon` numeric, `speed_mph` numeric, `odometer_mi` numeric, `engine_hours` numeric, `coolant_temp_f` numeric, `oil_pressure_psi` numeric, `fuel_level_pct` numeric, `def_level_pct` numeric. Stored in ClickHouse `signals`, partitioned by tenant. Raw telematics messages are kept 90 days hot, then in the cold archive until 25 months after receipt, then deleted; normalized hourly rollups are kept 7 years (section 15.5).

#### FaultCode (fcd_)

Owning service: fault-service (global catalog). Fields (`*` required): `protocol` enum*, `spn` text, `fmi` text, `dtc` text, `description` text*, `default_severity` enum*, `vmrs_system_code` text.

#### FaultRule (frl_)

Owning service: fault-service. Fields (`*` required): `tenant_id` ulid*, `match` enum*, `severity_override` text, `auto_create_wo` boolean*, `wo_priority` text*, `notify_roles` text[]*.

#### FaultEvent (flt_)

Owning service: fault-service. Fields (`*` required): `tenant_id` ulid*, `asset_id` ulid*, `fault_code_id` ulid*, `severity` text*, `status` enum*, `first_seen_at` timestamptz*, `last_seen_at` timestamptz*, `occurrence_count` integer*, `work_order_id` ulid, `dismissed_by` text, `dismissal_reason` text. Retained 7 years.

#### ServiceProgram (spg_)

Owning service: pm-service. Fields (`*` required): `tenant_id` ulid*, `name` text*, `asset_class_ids` ulid[]*, `schedules` text[]*.

#### PmSchedule (pms_)

Owning service: pm-service. Fields (`*` required): `tenant_id` ulid*, `service_program_id` ulid, `name` text*, `interval_miles` text*, `interval_engine_hours` text*, `interval_days` text*, `due_soon_pct` numeric(5,2)*, `tolerance_pct` numeric(5,2)*, `task_template_ids` ulid[]*.

#### PmDueItem (pmd_)

Owning service: pm-service. Fields (`*` required): `tenant_id` ulid*, `asset_id` ulid*, `pm_schedule_id` ulid*, `due_at_date` date*, `due_at_meter` text*, `status` enum*, `work_order_id` ulid, `completed_on_time` boolean*.

#### WorkOrder (wo_)

Owning service: workorder-service. Fields (`*` required): `tenant_id` ulid*, `number` text (per-tenant sequence)*, `asset_id` ulid*, `location_id` ulid*, `type` enum*, `priority` enum*, `status` text*, `hold_reason` text, `opened_at` timestamptz*, `scheduled_for` date, `started_at` timestamptz, `completed_at` timestamptz, `closed_at` timestamptz, `odometer_at_open` text, `engine_hours_at_open` text, `source_ref` enum, `vendor_id` ulid, `total_labor_cents` bigint (minor units)*, `total_parts_cents` bigint (minor units)*, `total_outside_cents` bigint (minor units)*. Retained 7 years after closure; number from a per-tenant sequence (DR-002); cost totals snapshotted at close (DR-011).

#### WorkOrderLine (wol_)

Owning service: workorder-service. Fields (`*` required): `tenant_id` ulid*, `work_order_id` ulid, `vmrs_system` text*, `vmrs_assembly` text*, `vmrs_component` text*, `vmrs_reason` text*, `vmrs_work_accomplished` text*, `description` text*, `status` text*, `complaint` text*, `cause` text*, `correction` text*.

#### LaborEntry (lab_)

Owning service: workorder-service. Fields (`*` required): `tenant_id` ulid*, `work_order_line_id` ulid*, `technician_user_id` ulid*, `started_at` timestamptz, `ended_at` timestamptz, `hours` numeric*, `rate_cents` bigint (minor units)*, `source` enum*.

#### PartLine (prl_)

Owning service: workorder-service. Fields (`*` required): `tenant_id` ulid*, `work_order_line_id` ulid*, `part_id` ulid*, `location_id` ulid*, `quantity` numeric*, `unit_cost_cents` bigint (minor units)*, `core_charge_cents` bigint (minor units), `issued_at` timestamptz*.

#### Part (prt_)

Owning service: inventory-service. Fields (`*` required): `tenant_id` ulid*, `part_number` text*, `manufacturer` text, `description` text*, `vmrs_component_code` text, `uom` text*, `is_core` boolean*, `supersedes_part_id` ulid, `cross_refs` text[]. Costing default is weighted average cost.

#### StockLevel (stk_)

Owning service: inventory-service. Fields (`*` required): `tenant_id` ulid*, `part_id` ulid*, `location_id` ulid*, `bin` text, `on_hand` numeric*, `reserved` numeric*, `on_order` numeric*, `reorder_point` numeric*, `reorder_max` numeric*, `wac_cents` bigint (minor units)*.

#### InventoryTransaction (itx_)

Owning service: inventory-service. Fields (`*` required): `tenant_id` ulid*, `part_id` ulid*, `location_id` ulid*, `type` enum*, `quantity` numeric*, `unit_cost_cents` bigint (minor units)*, `ref_type` text*, `ref_id` ulid*, `occurred_at` timestamptz*. Append-only ledger (DR-012).

#### CycleCount (cyc_)

Owning service: inventory-service. Fields (`*` required): `tenant_id` ulid*, `location_id` ulid*, `status` text*, `scheduled_for` date, `lines` jsonb[]*.

#### Vendor (vnd_)

Owning service: purchasing-service (tenant vendor), marketplace-service (profile). Fields (`*` required): `tenant_id` ulid, `name` text*, `type` enum*, `tax_id_ref` text, `address` text*, `service_radius_mi` numeric, `insurance_expiry` text, `marketplace_profile_id` ulid.

#### PurchaseOrder (po_)

Owning service: purchasing-service. Fields (`*` required): `tenant_id` ulid*, `number` text (per-tenant sequence)*, `vendor_id` ulid, `location_id` ulid*, `status` enum*, `total_cents` bigint (minor units)*, `approval_chain` text[]*, `requested_by` text*.

#### PoLine (pol_)

Owning service: purchasing-service. Fields (`*` required): `tenant_id` ulid*, `po_id` ulid*, `part_id` ulid (one of part or description), `quantity` numeric*, `unit_price_cents` bigint (minor units)*, `received_quantity` text*.

#### Receipt (rcp_)

Owning service: purchasing-service. Fields (`*` required): `tenant_id` ulid*, `po_id` ulid*, `received_by` text*, `received_at` timestamptz*, `lines` jsonb[]*.

#### VendorInvoice (vin_)

Owning service: purchasing-service. Fields (`*` required): `tenant_id` ulid*, `vendor_id` ulid, `po_id` ulid (one of part or description), `invoice_number` text*, `amount_cents` bigint (minor units)*, `status` enum*, `match_variance_cents` bigint (minor units)*.

#### Dvir (dvr_)

Owning service: compliance-service. Fields (`*` required): `tenant_id` ulid*, `asset_id` ulid*, `driver_user_id` ulid*, `type` enum*, `submitted_at` timestamptz*, `odometer` text, `location` point(lat, lon)*, `signature_ref` text*, `has_defects` boolean*, `status` enum*. Retained 3 years; hash-chained record (NFR-CMP-001).

#### Defect (dfc_)

Owning service: compliance-service. Fields (`*` required): `tenant_id` ulid*, `dvir_id` ulid*, `asset_id` ulid*, `inspection_item` text*, `severity` enum*, `notes` text, `photo_refs` text[], `status` enum*, `work_order_id` ulid, `certified_by` text, `certified_at` timestamptz, `driver_acknowledged_by` text. Retained with its DVIR for 3 years.

#### AnnualInspection (ain_)

Owning service: compliance-service. Fields (`*` required): `tenant_id` ulid*, `asset_id` ulid*, `inspector_name` text*, `inspector_qualification` text*, `inspected_at` timestamptz*, `result` enum*, `report_ref` text*, `expires_at` timestamptz. Retained 3 years.

#### ComplianceDocument (cdc_)

Owning service: compliance-service. Fields (`*` required): `tenant_id` ulid*, `asset_id` ulid (one of asset or vendor), `doc_type` enum*, `file_ref` text*, `expires_at` timestamptz.

#### AuditPack (apk_)

Owning service: compliance-service. Fields (`*` required): `tenant_id` ulid*, `requested_by` text*, `asset_ids` ulid[]*, `date_from` date*, `date_to` date*, `status` text*, `file_ref` text*, `expires_at` timestamptz.

#### VendorProfile (vpr_)

Owning service: marketplace-service (global). Fields (`*` required): `legal_name` text*, `dba` text, `services` text[]*, `certifications` text[]*, `service_area` enum*, `rating_avg` numeric*, `rating_count` integer*, `stripe_account_id` ulid, `status` enum*. Global (cross-tenant); retained 7 years after closure.

#### ServiceRequest (srq_)

Owning service: marketplace-service. Fields (`*` required): `tenant_id` ulid*, `asset_id` ulid*, `location` text*, `description` text*, `vmrs_codes` text[]*, `needed_by` text*, `visibility` enum*, `status` enum*.

#### Quote (qte_)

Owning service: marketplace-service. Fields (`*` required): `service_request_id` ulid*, `vendor_profile_id` ulid*, `amount_cents` bigint (minor units)*, `labor_hours` numeric*, `parts_estimate_cents` bigint (minor units)*, `valid_until` text*, `status` enum*. Visible only to the requesting tenant and the quoting vendor (FR-MKT-022).

#### Rating (rat_)

Owning service: marketplace-service. Fields (`*` required): `tenant_id` ulid*, `vendor_profile_id` ulid*, `work_order_id` ulid, `score` enum*, `comment` text.

#### Subscription (sub_)

Owning service: billing-service. Fields (`*` required): `tenant_id` ulid*, `plan_code` text*, `billing_interval` text*, `contract_start` text*, `contract_end` text*, `billable_vehicle_commit` integer*, `stripe_subscription_id` ulid, `status` text*.

#### UsageRecord (usg_)

Owning service: billing-service. Fields (`*` required): `tenant_id` ulid*, `period` text (YYYY-MM)*, `billable_vehicles_hwm` integer*, `non_powered_hwm` integer*, `sms_count` integer*, `storage_gb` numeric*.

#### Notification (ntf_)

Owning service: notification-service. Fields (`*` required): `tenant_id` ulid*, `user_id` ulid*, `event_type` text*, `channel` enum*, `status` enum*, `sent_at` timestamptz. Delivery log retained 13 months.

#### NotificationPreference (npf_)

Owning service: notification-service. Fields (`*` required): `tenant_id` ulid*, `user_id` ulid*, `event_type` text*, `channels` text[]*, `quiet_hours` text*.

#### WebhookEndpoint (whk_)

Owning service: notification-service. Fields (`*` required): `tenant_id` ulid*, `url` text*, `event_types` text[]*, `secret_ref` text*, `status` text*.

#### IntegrationConnection (icn_)

Owning service: integration-hub. Fields (`*` required): `tenant_id` ulid*, `system` enum*, `auth_ref` text*, `status` text*, `last_sync_at` timestamptz, `mapping_version` text*.

#### SyncJob (syj_)

Owning service: integration-hub. Fields (`*` required): `tenant_id` ulid*, `connection_id` ulid*, `direction` enum*, `status` text*, `records_ok` integer*, `records_failed` integer*, `started_at` timestamptz, `finished_at` timestamptz.

#### FuelTransaction (fue_)

Owning service: integration-hub. Fields (`*` required): `tenant_id` ulid*, `asset_id` ulid*, `card_last4` text*, `gallons` numeric*, `amount_cents` bigint (minor units)*, `odometer` text, `merchant` text*, `transacted_at` timestamptz*.

#### WarrantyClaim (wcl_)

Owning service: integration-hub. Fields (`*` required): `tenant_id` ulid*, `asset_id` ulid*, `work_order_id` ulid, `oem` enum*, `claim_number` text*, `status` enum*, `amount_claimed_cents` bigint (minor units)*, `amount_paid_cents` bigint (minor units)*.

#### MigrationRun (mig_)

Owning service: migration-service. Fields (`*` required): `tenant_id` ulid*, `classic_customer_id` ulid*, `status` enum*, `counts` jsonb*, `discrepancies` text[]*. Run record kept for the life of the tenant.

#### AuditEvent (aud_)

Owning service: audit-service. Fields (`*` required): `tenant_id` ulid*, `actor_type` text*, `actor_id` ulid*, `action` text*, `entity_type` text*, `entity_id` ulid*, `before_hash` text, `after_hash` text, `ip` text, `user_agent` text, `occurred_at` timestamptz*. Immutable; written to S3 Object Lock in compliance mode and retained 7 years.

### C.3 Enumerations

The enumerated fields used in the entity definitions have the following values. Values are stored in lower case with underscores. Adding a value is a backward-compatible change; removing or renaming one is a versioned change under NFR-MAINT-002.

| Entity | Field | Values |
| --- | --- | --- |
| Tenant | `status` | `trial`, `active`, `read_only`, `suspended`, `offboarding`, `deleted` |
| Location | `type` | `shop`, `yard`, `service_center`, `parts_room` |
| RoleAssignment | `scope_type` | `tenant`, `location`, `asset_group` |
| Asset | `kind` | `powered`, `non_powered`, `equipment` |
| Asset | `status` | `active`, `in_shop`, `out_of_service`, `inactive`, `disposed` |
| MeterReading | `meter_type` | `odometer`, `engine_hours`, `pto_hours` |
| MeterReading | `source` | `telematics`, `dvir`, `fuel`, `manual`, `work_order` |
| TelematicsConnection | `vendor` | `keelson`, `brightwater`, `gannet`, `ridgeback`, `northline` |
| Signal | `signal_type` | `position`, `meter`, `engine`, `fault`, `ignition` |
| FaultCode | `protocol` | `j1939`, `obd2`, `oem` |
| FaultCode | `default_severity` | `info`, `warning`, `critical` |
| FaultRule | `match` | `code`, `asset class` |
| FaultEvent | `status` | `open`, `acknowledged`, `in_repair`, `cleared`, `dismissed` |
| PmDueItem | `status` | `upcoming`, `due_soon`, `due`, `overdue`, `completed`, `skipped` |
| WorkOrder | `type` | `preventive`, `corrective`, `inspection_defect`, `fault`, `campaign`, `outside_repair`, `warranty` |
| WorkOrder | `priority` | `P1–P4` |
| WorkOrder | `source_ref` | `pm_due`, `fault`, `defect`, `service_request` |
| LaborEntry | `source` | `mobile`, `web`, `import` |
| InventoryTransaction | `type` | `receipt`, `issue`, `return`, `transfer_out`, `transfer_in`, `adjustment`, `count` |
| Vendor | `type` | `outside_shop`, `parts_supplier`, `towing`, `mobile_repair` |
| PurchaseOrder | `status` | `draft`, `submitted`, `approved`, `rejected`, `sent`, `partially_received`, `received`, `closed`, `canceled` |
| VendorInvoice | `status` | `received`, `matched`, `exception`, `approved`, `exported`, `paid` |
| Dvir | `type` | `pre_trip`, `post_trip` |
| Dvir | `status` | `submitted`, `defects_open`, `defects_certified`, `reviewed` |
| Defect | `severity` | `minor`, `major`, `out_of_service` |
| Defect | `status` | `open`, `in_repair`, `repaired`, `no_repair_needed` |
| AnnualInspection | `result` | `pass`, `fail` |
| ComplianceDocument | `doc_type` | `registration`, `insurance`, `inspection_report`, `permit` |
| VendorProfile | `service_area` | `polygon or radius` |
| VendorProfile | `status` | `pending`, `verified`, `suspended` |
| ServiceRequest | `visibility` | `invited`, `radius` |
| ServiceRequest | `status` | `posted`, `quoting`, `awarded`, `canceled`, `expired` |
| Quote | `status` | `submitted`, `revised`, `accepted`, `declined`, `withdrawn` |
| Rating | `score` | `1–5` |
| Notification | `channel` | `email`, `sms`, `push`, `in_app`, `webhook` |
| Notification | `status` | `queued`, `sent`, `delivered`, `failed`, `suppressed` |
| IntegrationConnection | `system` | `ledgerline`, `quarry`, `bookwright`, `fuelpath`, `meridian`, `northline_warranty`, `corvane_warranty`, `axlewright` |
| SyncJob | `direction` | `export`, `import` |
| WarrantyClaim | `oem` | `northline`, `corvane` |
| WarrantyClaim | `status` | `draft`, `submitted`, `approved`, `rejected`, `paid` |
| MigrationRun | `status` | `planned`, `extracting`, `mapping`, `validating`, `loading`, `verified`, `cut_over`, `rolled_back` |

Work order statuses and hold reasons are defined in section 9.3.2 (Draft, Open, Scheduled, In Progress, On Hold, Completed, Closed, Canceled; hold reasons Waiting Parts, Waiting Vendor, Waiting Approval, Waiting Asset) and are stored in the same lower-case form. Work order priorities are P1 Critical, P2 High, P3 Normal and P4 Low.

## Appendix D. Glossary

The terms below are used in the same sense throughout this document and in the architecture document. Where a term has a regulatory source, the source is given in Appendix E.

**Assets and Locations**

| Term | Definition | Example |
| --- | --- | --- |
| Asset | Any tracked unit: a powered vehicle, a non-powered asset (trailer, attachment, generator) or a piece of equipment. Each has a tenant-unique unit number | A Class 8 tractor, a 53-foot trailer and a standby generator are three assets |
| Powered asset / vehicle | An asset with an engine or motor; the billable unit | A plow truck |
| Non-powered asset | Trailer, attachment, generator or other asset without propulsion; billed at 40% of the vehicle rate | A trailer billed at 40% of the plan rate |
| Unit number | Tenant-assigned asset identifier painted on the vehicle | `T-1042` |
| VIN | 17-character Vehicle Identification Number | Used by FR-TEL-008 to match a device to an asset |
| Location | A shop, yard, service center or parts room belonging to a tenant | Pinecrest has 6 service centers, each a location |
| Meter | A cumulative measure used for maintenance intervals: odometer (miles), engine hours, or PTO hours | A bucket truck PM due every 250 PTO hours |
| Meter reading | A dated value of a meter, from telematics, a DVIR, a fuel transaction or manual entry | 412,880 miles observed from a Keelson device |
| Tenant | One customer organization; the unit of data isolation and billing | Cardinal Freight Lines |
| Billable vehicle | The highest count of active powered assets on any day of the billing period (high-water mark) | A tenant with 300 active vehicles on most days and 312 on one day is billed for 312 |

**Work and Maintenance**

| Term | Definition | Example |
| --- | --- | --- |
| Work order (WO) | The record of maintenance or repair work on one asset; tenant-numbered `WO-000123` | WO-000123 replaces a failed air dryer on T-1042 |
| Work order line | One task on a work order, coded with VMRS codes, carrying labor and parts | The line "Replace air dryer cartridge" |
| VMRS | Vehicle Maintenance Reporting Standards, the industry coding system for systems, assemblies, components, reasons for repair and work accomplished | System 013 (brakes) |
| PM | Preventive maintenance: scheduled service by meter, time or both | An oil change every 25,000 miles or 180 days, whichever comes first |
| PMI | Preventive maintenance inspection, the inspection task inside a PM service | The brake and steering checks within a B service |
| Service program | A set of PM schedules applied to an asset class | "Class 8 Tractor — Severe Duty" |
| PM schedule | One recurring service with its interval (miles, engine hours, days) and task list | The 15,000-mile A service |
| Due point | The meter value or date at which a PM becomes due | 150,000 miles |
| Due soon | A PM within its due-soon threshold (default 10% of interval or 7 days) | A 10,000-mile interval is due soon within 1,000 miles |
| PM on-time | A PM completed no later than its due point plus tolerance (default 5% of the meter interval or 3 calendar days) | A 10,000-mile PM completed at 10,400 miles is on time |
| PM compliance | PMs completed on time divided by PMs that came due in the period | 92 of 100 PMs on time is 92% |
| Outside repair | Work done by an external vendor, tracked as a work order of type Outside Repair | A transmission rebuild at Fontaine Diesel and Tire |
| Cost per mile (CPM) | Maintenance cost (labor, parts, outside repairs, optionally fuel) divided by miles driven | $0.14 per mile |
| MTTR | Mean time to repair: average time from WO open to WO completed for corrective work | 31 hours |
| Availability | Share of scheduled hours an asset is not out of service | 94.5% |

**Telematics and Faults**

| Term | Definition | Example |
| --- | --- | --- |
| DTC | Diagnostic trouble code reported by a vehicle | P0087 |
| J1939 | SAE heavy-duty vehicle network standard; faults identified by SPN and FMI | Used by Class 8 tractors |
| SPN | Suspect Parameter Number (J1939): what component or parameter is faulting | SPN 100, engine oil pressure |
| FMI | Failure Mode Identifier (J1939): how it is failing | FMI 1, data valid but below normal |
| OBD-II | Light- and medium-duty diagnostic standard; faults are P, B, C and U codes | A pickup reporting P0300 |
| Signal | A normalized telematics reading in Tidewater's canonical format (position, meter, fault, engine data) | A position signal with latitude, longitude and speed |
| Fault event | A deduplicated fault occurrence on one asset, with a lifecycle (open, acknowledged, in repair, cleared, dismissed) | Forty reports of one oil pressure code in a day form one fault event |
| Critical fault | A fault whose severity rule resolves to `critical` (for example engine derate, low oil pressure, aftertreatment SCR inducement) | Low oil pressure on a loaded tractor |
| Device binding | The association between a telematics device and an asset over a time range | KT-400 serial 88213 bound to T-1042 from 2027-01-20 |

**Compliance**

| Term | Definition | Example |
| --- | --- | --- |
| DVIR | Driver Vehicle Inspection Report (49 CFR 396.11 and 396.13), pre-trip and post-trip | Luis Ortega's pre-trip report on a straight truck |
| Defect | A condition reported on a DVIR or found in inspection | A cracked mirror bracket |
| Defect certification | A mechanic's signed statement that a defect was repaired or that repair is unnecessary | "Brake chamber replaced, tested, safe to operate" |
| Annual inspection | The periodic inspection required by 49 CFR 396.17 for commercial motor vehicles | Inspection with expiry 12 months later |
| Out of service (OOS) | An asset that must not be dispatched; set by a critical defect, a failed inspection or a manual hold | A tractor with an air leak |
| Audit pack | A generated export of compliance records for selected assets and dates, PDF plus CSV in a ZIP | Records for 40 trucks over 12 months for a DOT review |

**Parts and Purchasing**

| Term | Definition | Example |
| --- | --- | --- |
| Purchase order (PO) | Tenant-numbered `PO-000123` order to a vendor for parts or services | PO-000045 to a parts supplier |
| Three-way match | Matching PO, receipt and vendor invoice within tolerance (2% or $50, whichever is smaller) | A $1,000 invoice matches if within $20 |
| Reorder point | Stock level at which the platform suggests replenishment | Reorder when 4 fuel filters remain |
| Core charge | Deposit on a remanufacturable part refunded when the old core is returned | A $180 core on an alternator |
| Bin | A storage position within a location's parts room | Shelf B-14 |
| Weighted average cost (WAC) | The default inventory costing method | 10 units at $5 and 10 at $7 give $6 each |

**Marketplace**

| Term | Definition | Example |
| --- | --- | --- |
| Service request | A fleet's request for outside work posted to the marketplace | A request for a clutch replacement on a straight truck |
| Quote | A vendor's priced response to a service request | $2,840 for labor and parts, valid 7 days |
| Vendor | An external supplier: outside shop, parts supplier, towing or mobile repair. Marketplace vendors have a vendor profile shared across tenants | Fontaine Diesel and Tire |

**Platform**

| Term | Definition | Example |
| --- | --- | --- |
| Cell | An isolated deployment unit (cluster, database, event bus) that hosts a set of tenants | `use2-c01` |
| Control plane | Global services that route tenants to cells and hold cross-tenant data (identity, billing, marketplace, tenant registry) | The tenant registry |
| Entitlement | A plan-derived permission to use a feature or quantity | Custom roles, up to 10 on Professional |
| Sandbox tenant | A non-production copy of a tenant for Enterprise customers | Used to test an ERP export |

## Appendix E. Regulatory References

The platform is designed to produce the records that the regulations below require. The requirements that implement each reference are in sections 9 to 13; retention periods are in section 15.5. This appendix is a reference for product and engineering and is not legal advice. Gloria Featherstone, Director of Regulatory Compliance, reviews any change to it.

| Reference | Subject | How the platform responds | Requirements |
| --- | --- | --- | --- |
| 49 CFR Part 390 | Federal Motor Carrier Safety Regulations: general. Definitions, applicability and recordkeeping duties for motor carriers | Defines commercial motor vehicle and the DOT-regulated flag on asset classes | FR-AST-004, FR-CMP-028 |
| 49 CFR 396.3 | Inspection, repair and maintenance: general requirements and records. Carriers must systematically inspect, repair and maintain vehicles and keep a record for each vehicle (identification, inspection and maintenance schedule, and a record of inspections, repairs and maintenance) | Work order history and PM records form the per-vehicle maintenance record, kept 7 years after closure; records stay available after disposal for at least 18 months | FR-CMP-018, FR-CMP-019, FR-WO-030, FR-PM-011 |
| 49 CFR 396.11 | Driver vehicle inspection report. Drivers prepare a written report at the end of each day's work listing defects | Post-trip DVIR with signature, time and location; DVIRs retained 3 years against a regulatory minimum of 3 months | FR-CMP-002, FR-CMP-003, FR-CMP-004, FR-MOB-016 |
| 49 CFR 396.13 | Driver inspection. Before driving, the driver confirms the vehicle is safe and reviews the last report, with certification that defects were repaired or need no repair | Pre-trip DVIR, mechanic certification and driver acknowledgment of repairs | FR-CMP-002, FR-CMP-007, FR-CMP-008 |
| 49 CFR 396.17 | Periodic inspection. Every commercial motor vehicle must be inspected at least every 12 months and carry proof | Annual inspection tracking and expiry alerts; records retained 3 years against a regulatory minimum of 14 months | FR-CMP-011, FR-CMP-012, FR-CMP-014 |
| 49 CFR 396.19 | Inspector qualifications. Periodic inspections are done by inspectors who meet qualification standards | Inspector qualification records held with each inspection | FR-CMP-013 |
| 49 CFR 396.21 | Periodic inspection report. A report with required content is kept for 14 months | Annual inspection record content and retention, with the report stored in the document vault | FR-CMP-012, FR-CMP-015 |
| Canada National Safety Code Standard 13 | Provincial and territorial standard for commercial vehicle maintenance and inspection programs, with inspection frequency and record content | Applies from P3 to Canadian tenants in ca-central-1 | FR-CMP-025, NFR-PRIV-005 |
| Canada Schedule 1 | Trip inspection schedule of the Commercial Vehicle Drivers Hours of Service Regulations, listing items a driver must inspect | Canadian trip inspection forms in English and French (Canada), from P3 | FR-CMP-025, FR-MOB-021, NFR-I18N-002 |

Changes to any of these regulations are handled as a risk (RISK-11, regulatory change to DVIR rules) and, if they alter record content or retention, as a change to the requirements listed.


