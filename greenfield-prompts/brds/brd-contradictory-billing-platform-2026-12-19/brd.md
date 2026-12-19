# Business Requirements Document: StrataMeter Multi-Tenant Usage-Based Billing & Audit Ledger (v2.0)

**Document ID:** BRD-STRATA-BILL-2026-12-19
**Sponsoring Functions:** Office of the CFO, Cloud Infrastructure, Legal & Privacy, Customer Operations
**Target Audience:** Platform Architecture, Billing Engineering, Information Security, Internal Audit
**Classification:** Internal — Restricted
**Date:** 2026-12-19
**Status:** Final Stakeholder Sign-Off (Ready for Solution Architecture & Engineering Estimation)

---

## 1. Executive Summary & Business Objective

StrataMeter currently operates an industrial telemetry and API metering platform serving 1,400 B2B enterprise and mid-market tenants across North America, Europe, and Asia-Pacific. As customer contracts transition from annual flat-rate commitments to granular usage-based billing (per-API call, per-ingested sensor frame, and per-GB egress), our legacy v1 invoicing batch job has become a critical bottleneck to revenue recognition, dispute resolution, and SOC 2 / ISO 27001 audit readiness.

This Business Requirements Document (BRD) defines the mandatory business, operational, compliance, financial, and migration requirements for **StrataMeter Billing & Audit Ledger v2.0** ("the Platform"). Each section below consolidates formal, non-negotiable requirements submitted by Finance, Legal/Privacy, Field Infrastructure, Customer Success, and Procurement. Engineering and Architecture are expected to deliver a unified system design satisfying all requirements prior to Q2 2027 commercial launch.

---

## 2. Current State, Scope & Legacy Constraints

### 2.1 In-Scope Capabilities
- Multi-tenant usage ingestion from cloud API gateways and regional industrial field gateways.
- Real-time prepaid credit balance tracking, threshold alerting, and metered rating across tiered rate cards.
- Automated monthly invoice generation, credit memo issuance, collections dispute tracking, and ERP general-ledger export.
- Cryptographic audit trail for external financial statement audits and customer compliance requests.

### 2.1.1 Stakeholders & Requirement Owners

| Stakeholder Function | Executive Owner | Primary Mandate in This BRD |
| :--- | :--- | :--- |
| **Office of the CFO / Controller** | VP of Finance | SOX-ready WORM ledger, credit-memo approval controls, penny-exact ERP reconciliation |
| **Legal & Data Privacy** | Chief Privacy Officer | Zero-PII data-minimization architecture, GDPR/CCPA scope elimination |
| **Field Infrastructure & IoT Ops** | Director of Edge Systems | Offline-first industrial gateway resilience across disconnected customer sites |
| **Risk & Credit Control** | Head of Revenue Operations | Real-time prepaid balance protection and zero bad-debt overage exposure |
| **Collections & AR Operations** | Accounts Receivable Manager | Fast dispute resolution with full-text search across historical customer correspondence |
| **Customer Success Operations** | VP of Customer Success | Clean portal experience and rapid removal of onboarding/test billing errors |
| **Information Security** | CISO | Strict least-privilege RBAC, segregation of duties, FIPS 140-3 HSM key custody |
| **Procurement & FinOps** | Director of Cloud Economics | Board-mandated FY2027 gross-margin protection and strict monthly cloud spend ceiling |

### 2.1.2 Metered Billable Dimensions & Rate-Card Tiers
The v2.0 rating engine shall support three billable usage units across Starter, Growth, and Enterprise contract tiers:
1. **API Control-Plane Calls (`api_call`):** Billed per 10,000 authenticated requests with volume step-downs at 10M and 100M monthly calls.
2. **Industrial Telemetry Frames (`sensor_frame`):** Billed per 1,000 ingested MQTT/gRPC payload frames emitted by regional field gateways.
3. **Egress & Export Bandwidth (`egress_gb`):** Billed per GiB transferred out of StrataMeter ingestion zones to customer data warehouses.

### 2.2 Legacy v1 System Constraints
StrataMeter's retiring v1 billing system was built in 2021 as an end-of-month cron aggregator running over transient Kafka topics:
- **Retained Historical Granularity:** The legacy v1 billing database persisted **only monthly aggregate invoice totals per tenant** (e.g., total billed API calls and total USD charged per billing cycle).
- **Raw Event Purge Policy:** Because of early storage limits, **all raw per-request usage logs and meter events in v1 were automatically purged after 14 days** and do not exist in any archive, cold storage, or backup for prior billing periods.
- **Contractual Continuity:** Existing tenants must experience zero billing interruption during cutover, and active rate cards must map cleanly into the v2.0 pricing schema.

---

## 3. Compliance, Privacy & Financial Integrity Requirements

### 3.1 Strict Zero-PII Storage Mandate (Legal & Data Privacy)
To eliminate GDPR Article 17 erasure exposure, CCPA personal-data inventory overhead, and breach-notification liability across all billing infrastructure, the Platform shall enforce a **strict Zero-PII architecture**:
- The billing platform shall **never persist customer personal names, personal email addresses, phone numbers, billing contact identities, or free-text customer correspondence** in any transactional database, object store, application log, or search index.
- All tenant accounts, invoices, and usage events inside the Platform shall be keyed exclusively by opaque system-generated UUIDs (`tenant_uuid`, `account_uuid`), with human-readable contact attributes resolved ephemerally at the presentation edge from the corporate CRM without local caching or indexing.

### 3.2 Immutable Append-Only Financial Ledger (External Audit & SOX Readiness)
To satisfy external financial auditors and ensure non-repudiation of recognized revenue:
- Every rated usage rollup, issued invoice, line item, credit memo, and billing adjustment shall be stored in a **cryptographically hash-chained, WORM (Write-Once-Read-Many) append-only ledger**.
- **No ledger record or issued invoice may ever be modified, overwritten, or deleted** by any user, administrator, or database maintenance job.
- All billing corrections, pricing mistakes, or cancelled invoices must be represented exclusively as compensating reversal or credit-memo journal entries referencing the original immutable record ID.

---

## 4. Functional & Operational Requirements

### 4.1 Offline-First Regional Edge Metering Resilience (Field Operations)
Industrial customers deploy StrataMeter edge gateways in manufacturing plants, oilfields, and remote logistics hubs with intermittent WAN connectivity:
- Regional field gateways must operate **offline-first**: during up to **72 continuous hours of WAN disconnection** from the central billing control plane, gateways must continue accepting, validating, and locally committing metered API and sensor telemetry usage without rejecting customer traffic.
- Upon WAN restoration, gateways shall asynchronously flush and reconcile queued usage batches to the central ledger with idempotent deduplication.

### 4.2 Globally Linearizable Real-Time Hard Credit Caps (Risk & Credit Control)
To eliminate bad-debt write-offs from prepaid self-serve and bursty enterprise accounts:
- The Platform must enforce **strict, globally linearizable real-time hard credit caps** across all active regions and gateways simultaneously.
- The very next metered API call or telemetry write from a tenant—regardless of which region or gateway receives it—that would cause the tenant's cumulative spend to exceed their prepaid credit balance by **even $0.01 USD** must be **synchronously rejected within 15 milliseconds**, with **zero overage permitted** under any network or concurrency condition.

### 4.3 Month-End Close & High-Value Credit Memo Workflow (Controller's Office)
To prevent unauthorized revenue leakage during monthly close:
- Billing specialists may draft credit memos for customer overcharges or SLA rebates.
- **No credit memo exceeding $5,000 USD may be finalized, posted to the ledger, or applied to a customer balance until a user holding the `Finance_Auditor` role explicitly reviews the adjustment inside the Platform, clicks Approve, and transitions the associated invoice state to `APPROVED_CLOSED`.**

### 4.4 Collections & Dispute Resolution Search Archive (Collections & Accounts Receivable)
Enterprise billing disputes frequently span multiple quarters and require rapid evidentiary lookup by AR analysts:
- The Platform shall ingest and **natively store the complete, verbatim archive of all inbound and outbound customer billing emails, dispute correspondence threads (including sender/recipient names, email addresses, and full message bodies), and signed customer PDF contracts** directly inside the billing ledger store for **7 years**.
- AR analysts must be able to execute sub-second **full-text keyword and contact-email search** across the entire verbatim email and dispute archive from within the billing console.

### 4.5 Mistaken Invoice Cleanup & Portal Hygiene (Customer Success Operations)
During onboarding and rate-card experimentation, misconfigured test charges or accidental duplicate invoices occasionally trigger customer confusion:
- Users with the `CS_Admin` role shall have a dedicated **"Hard Delete & Purge" action** in the admin console to **permanently erase mistakenly generated invoices and all associated line items from the database** so that zero trace of the erroneous invoice appears in customer portals, API responses, or internal finance exports.

### 4.6 Role-Based Access Control & Segregation of Duties (Information Security)
The Platform shall enforce strict least-privilege RBAC across four core roles (`Billing_Specialist`, `CS_Admin`, `Tenant_Viewer`, and `Finance_Auditor`):
- Segregation of duties requires independent audit observation completely divorced from operational mutation.
- Accordingly, **users assigned the `Finance_Auditor` role shall be strictly read-only across all environments and APIs, possessing zero write, state-transition, mutation, or approval permissions on any billing entity, invoice, or credit memo.**

---

## 5. Non-Functional Requirements: Availability, Latency & Security

### 5.1 Active-Active Multi-Region Availability & Disaster Recovery
Because metered billing directly gates production customer API traffic globally:
- **Availability SLA:** Minimum **99.999% uptime** (<= 5.26 minutes of unplanned downtime per year) across ingestion, rating, and credit-enforcement endpoints.
- **Topology:** **Active-active deployment across three geographically isolated cloud regions** (`us-east-1`, `eu-central-1`, `ap-southeast-1`) with **cross-region synchronous database replication** ensuring **RPO = 0** and **RTO < 30 seconds** on full-region failure.
- **Cryptographic Key Management:** Hash-chain signing keys and tenant encryption keys must reside inside **dedicated FIPS 140-3 Level 3 Hardware Security Module (CloudHSM) clusters provisioned in each of the three active regions**.

### 5.2 Multi-Tenancy, Integration & Performance
- Strict logical tenant isolation enforced at the data-access layer; no cross-tenant query path permitted outside read-only internal audit views.
- Invoice generation batch for all 1,400 tenants at month-end close must complete within 2 hours of 00:00 UTC on the 1st of each month.
- General-ledger journal summaries must export automatically in NetSuite CSV/JSON format by 04:00 UTC on the 1st business day of each month, mapped by revenue account code and legal entity.
- Webhook notifications shall fire to customer billing endpoints when prepaid credit utilization crosses 75%, 90%, and 100% thresholds.

### 5.3 Audit Evidence & External Examination Support
- On-demand export of hash-chain verification proofs for any specified tenant and date range must complete within 5 minutes for external SOX auditors.
- All administrative API calls (including credit memo drafts, rate-card edits, and invoice actions) must emit structured syslog/SIEM audit events retaining actor ID, timestamp, source IP, and entity reference for 7 years.

---

## 6. Commercial Timeline & Operating Budget Guardrails

### 6.1 Delivery Schedule
- Architecture & Design Sign-Off: 2027-01-31
- Production Cutover & Legacy v1 Decommission: 2027-06-30

### 6.2 Cloud Infrastructure Spend Ceiling (Procurement & FinOps)
Due to FY2027 gross-margin targets mandated by the Board of Directors:
- **Total recurring cloud infrastructure expenditure—covering all compute, active-active multi-region databases, cross-region network transfer, search indexes, observability, and dedicated HSM security clusters across production, staging, and DR environments combined—shall not exceed $500 USD per month through Year 2.**
- Any architectural proposal projecting monthly infrastructure run-rate above $500 USD/month requires CEO and Board Finance Committee waiver (which Procurement has indicated will not be granted).

---

## 7. Migration & Production Go-Live Acceptance Criteria

### 7.1 Historical Ledger Backfill & Penny-Exact Reconciliation
Before Engineering may cut production traffic over from v1 to v2.0 or decommission the legacy database:
- The automated migration pipeline must **backfill the prior 36 months of historical usage for all 1,400 tenants into the v2.0 ledger at individual per-request millisecond granularity** (preserving original request timestamps, endpoint paths, payload sizes, and unit rates).
- Every single backfilled monthly invoice across the 36-month window must **re-rate from those individual historical requests and reconcile to within $0.00 USD (zero-cent variance)** against the corresponding legacy v1 invoice total.
- Sign-off requires a 100% automated reconciliation pass report verified jointly by Internal Audit and the VP of Finance.

### 7.2 Cutover Readiness Gates
- Zero Sev-1 or Sev-2 defects open in staging soak.
- Load test demonstrating 15,000 metered events/second sustained across all three regions with zero data loss during simulated single-region failover.
- Security penetration test and RBAC matrix validation signed off by Information Security prior to production tenant onboarding.
- Runbooks published for edge-gateway backlog replay, HSM key rotation, month-end close retry, and NetSuite GL reconciliation.

---

## 8. Sign-Off Registry

Each sponsoring executive attests that the requirements contained in their respective section accurately reflect binding business policy for StrataMeter Billing & Audit Ledger v2.0:

| Approver Title | Section(s) Owned | Sign-Off Status |
| :--- | :--- | :--- |
| Chief Privacy Officer | Sec 3.1 | Approved (2026-12-16) |
| VP of Finance & Controller | Sec 3.2, Sec 4.3, Sec 7.1 | Approved (2026-12-17) |
| Director of Edge Systems | Sec 4.1 | Approved (2026-12-16) |
| Head of Revenue Operations | Sec 4.2 | Approved (2026-12-18) |
| Accounts Receivable Manager | Sec 4.4 | Approved (2026-12-17) |
| VP of Customer Success | Sec 4.5 | Approved (2026-12-18) |
| Chief Information Security Officer | Sec 4.6, Sec 5.1 | Approved (2026-12-18) |
| Director of Cloud Economics | Sec 6.2 | Approved (2026-12-19) |
