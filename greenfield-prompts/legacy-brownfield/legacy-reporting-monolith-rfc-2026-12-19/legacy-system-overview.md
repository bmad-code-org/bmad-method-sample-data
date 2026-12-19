# `ledger-reports` — Legacy System Overview

> **Original Author:** Platform Eng (2019)
> **Last Bulk Revision:** 2024-06-11
> **Inline Updates:** Sporadic notes added through early 2026 — **treat carefully; system is mid-migration across 3 codebases.**

## What `ledger-reports` Is
`ledger-reports` is our original 2019 Python/Django reporting monolith (`Django 3.2`, Celery 4, PostgreSQL 13 read replica `pg-ro-01`). It powers customer-facing financial exports, scheduled morning email/SFTP drops, and internal finance month-end reconciliation. There are roughly 19 core named reports plus 8–10 bespoke SQL customer reports ("enterprise custom exports") baked directly into `reports/custom_sql/`.

All legacy reports query `pg-ro-01` through ~40 hand-tuned SQL views (`rpt_*`) and 7 nightly materialized views refreshed by Celery beat starting at `04:30 UTC`. When transaction volume spikes at month-end, the materialized view refresh frequently runs past `06:00 UTC` and collides with scheduled customer export jobs—either timing out Celery workers or emailing customers yesterday's numbers without warning.

## Current Reality: Three Active Reporting Stacks (As of Q1 2026)
Nobody finished retiring the monolith, and two separate teams ended up building parallel replacements over 2024–2025:

1. **Legacy Django Monolith (`ledger-reports`, Postgres `pg-ro-01`):**
   - Still owns the customer portal UI (`/reports`), scheduled email/SFTP delivery daemon, all bespoke enterprise custom reports, and the unmigrated core reports.
   - Also still runs routes for several reports that were supposedly migrated elsewhere because older enterprise API clients hit `/api/v1/reports/<slug>` directly.
2. **Core Platform's Go + ClickHouse Service (`report-runner`):**
   - Started in Q3 2024 to eliminate Postgres read-replica pressure. Reads from ClickHouse fed via Debezium CDC from the billing primary.
   - Migrated **6 of 19** core operational/usage reports (`daily_settlement_ledger`, `payout_batch_detail`, `failed_charge_log`, `webhook_delivery_summary`, `merchant_volume_rollups`, `tax_jurisdiction_breakdown`) before Core Platform was pulled onto the EU data-residency launch in Q2 2025.
   - Exposed behind an internal nginx path switch (`/api/v2/reports/*`), with Django proxying 4 of the 6 and 2 still only wired for internal callers.
3. **Data/BI Team's dbt + Snowflake + FastAPI Service (`bi-export-api`):**
   - Started in Q4 2024 when Finance couldn't wait for Debezium schema backfills in ClickHouse. Runs hourly/nightly dbt models in Snowflake and serves CSV/Parquet exports via a thin FastAPI wrapper (`bi-export-api`).
   - Migrated **5 finance/executive reports** (`monthly_revenue_recon`, `ar_aging_summary`, `deferred_revenue_waterfall`, `cohort_net_retention`, `enterprise_billing_summary`).
   - **Known overlap / drift:** `monthly_revenue_recon` and `ar_aging_summary` are still live in the Django monolith as well! Finance uses the Snowflake/dbt version for board decks, while the customer self-serve portal and automated SFTP drops still pull from Django `pg-ro-01`. The two implementations disagree by $0.01–$4.20 on multi-currency accounts because Django rounds per line item in `UTC` while dbt rounds per invoice in merchant local timezone (and excludes voided credit memos differently).

## Operational Pain Points Right Now
- RDS PostgreSQL 13 extended support fees escalate in Q3 2026; we cannot cleanly upgrade or downsize `pg-ro-01` while `ledger-reports` depends on Postgres-13-specific query plans and `dblink` views.
- On-call has to debug three separate stacks (`Django/Celery`, `Go/ClickHouse/Debezium`, `FastAPI/Snowflake/dbt`) when a customer says "my morning CSV is missing or doesn't match the dashboard."
- Nobody has an authoritative list of which enterprise customers still consume SFTP drops or hit `/api/v1/reports/*`.
