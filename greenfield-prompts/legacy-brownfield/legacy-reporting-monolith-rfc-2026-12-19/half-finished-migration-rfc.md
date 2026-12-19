# RFC-041: Retiring the `ledger-reports` Monolith

- **Status:** `DRAFT — WIP (DO NOT APPROVE YET)`
- **Original Author:** Samira Patel (Core Platform) — 2024-09-18
- **Contributors / Comments:** Maya Lin (Data/BI), Tomoko Sato (Finance Systems)
- **Last Edited:** 2025-05-09 *(stalled after Q2 reorg)*

---

## 1. Objective
Decommission `ledger-reports` (Django 3.2 + Celery) and eliminate `pg-ro-01` heavy analytical load before the PostgreSQL 13 EOL window. Consolidate all scheduled and on-demand reporting onto a single target architecture with clear ownership, deterministic financial totals, and zero silent breakage for existing customer SFTP/API integrations.

## 2. Proposed Target Architecture (Original Proposal — Q3 2024)
Move all 19 core reports and scheduled deliveries onto `report-runner` (Go + ClickHouse via Debezium CDC):
- **Phase 1:** Stand up Debezium CDC -> ClickHouse pipeline and migrate top 6 high-CPU operational reports. *(Mostly done, see table below.)*
- **Phase 2:** Build a unified scheduler + SFTP/email delivery worker inside `report-runner` to replace Celery beat. *(Not started.)*
- **Phase 3:** Migrate remaining 13 finance/custom reports, flip `/api/v1/reports/*` proxy in nginx, and shut down `ledger-reports`.

> **[COMMENT — Maya, Data/BI Team, 2025-01-22]:** Pushing back hard on Phase 3. Finance already signed off on our dbt models in Snowflake as the canonical definitions for revenue recognition (`monthly_revenue_recon`, `deferred_revenue_waterfall`, `ar_aging_summary`). Re-implementing GAAP revenue rules in Go + ClickHouse SQL will immediately create a second source of truth and break auditability. We already stood up `bi-export-api` for 5 finance reports—why wouldn't we route *all* financial reports to Snowflake and leave ClickHouse for near-real-time operational logs only?

> **[UPDATE — Sam, Core Platform, 2025-04-14]:** Discussed offline with Maya. Splitting into two engines ("operational = ClickHouse", "financial = Snowflake") makes sense *on paper*, except:
> 1. Snowflake warehouse cold-start + query latency (~8–15s) is too slow for synchronous `/api/v1/reports/*` customer portal downloads unless we make every report async.
> 2. Finance hasn't actually signed off on cutting over the customer portal `ar_aging_summary` to Snowflake because two enterprise accounts noticed the multi-currency rounding change in staging.
> 3. Neither team currently has headcount to own the 8 bespoke `custom_sql/` customer exports or the SFTP delivery daemon. Needs VP Eng call on ownership before we write Phase 2.

## 3. Migration Inventory (Incomplete — Needs Audit)

| Report / Component | Current Prod Traffic | ClickHouse (`report-runner`) | Snowflake (`bi-export-api`) | Status / Notes |
| --- | --- | --- | --- | --- |
| `daily_settlement_ledger` | Proxy -> `report-runner` | Live | No | Done; old Django view still exists (dead?) |
| `payout_batch_detail` | Proxy -> `report-runner` | Live | No | Done |
| `failed_charge_log` | Django (internal uses v2) | Live | No | Portal proxy never flipped |
| `webhook_delivery_summary` | Django | Live (shadow?) | No | Last parity check was Feb 2025 |
| `merchant_volume_rollups` | Proxy -> `report-runner` | Live | No | Done |
| `tax_jurisdiction_breakdown` | Proxy -> `report-runner` | Live | No | Missing EU VAT patch from Mar 2025? Verify |
| `monthly_revenue_recon` | Django (portal/SFTP) + BI (internal) | No | Live | **DIVERGENT TOTALS** — rounding + TZ |
| `ar_aging_summary` | Django (portal) + BI (Finance) | No | Live | Stuck on Finance sign-off (`FIN-412`) |
| `deferred_revenue_waterfall` | `bi-export-api` | No | Live | Finance-only, no customer SFTP |
| `cohort_net_retention` | `bi-export-api` | No | Live | Internal only |
| `enterprise_billing_summary` | `bi-export-api` (?) | No | Live | Check if legacy SFTP job still runs! |
| Remaining 8 core reports | Django `pg-ro-01` | Not started | Not started | No owner assigned |
| 8–10 `custom_sql/` enterprise exports | Django `pg-ro-01` | No | No | TBD — some customers may have churned? |
| Scheduled Email & SFTP Daemon | Django Celery Beat | Not started | Not started | Blocked on architecture decision |

## 4. Cutover, Parity & Rollback Strategy
*(WIP — started drafting before Q2 reorg)*

- Before retiring any legacy report endpoint, run a 14-day shadow diff comparing legacy CSV output against target output (row count + column-level numeric tolerance).
- Maintain `/api/v1/reports/<slug>` URL compatibility and existing CSV header names for external integrations.
- **TODO:** confirm with billing/TAMs whether legacy SFTP drop formats for Apex Logistics and Northridge Health can tolerate column order changes or UTC->local timezone shift, or if we have to keep a compatibility shim—
- **TODO:** define rollback plan if Debezium slot falls behind during month-end batch writes (`pg_wal` disk spike happened twice in Jan 2025).
- **TODO:** get written sign-off from Tomoko (Finance) on canonical rounding rule for multi-currency `ar_aging_summary` and `monthly_revenue_recon`.

## 5. Open Questions (Unresolved)
1. Are we committing to **one** reporting backend or formally standardizing the **two-tier split** (ClickHouse for operational + Snowflake for financial) with a shared export/delivery facade?
2. Which engine is the legal source of truth for `monthly_revenue_recon` and `ar_aging_summary` today, and how do we communicate any historical cent-level discrepancy to affected enterprise accounts?
3. Who owns auditing the 8–10 `custom_sql/` exports to determine which customers are still active and paying for them?
4. Can we migrate/replace the SFTP + email delivery scheduler independently so `pg-ro-01` upgrade isn't blocked on finishing every last report migration?
