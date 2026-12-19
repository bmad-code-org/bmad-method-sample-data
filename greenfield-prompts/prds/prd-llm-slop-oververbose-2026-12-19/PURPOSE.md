# Test Purpose & Ground-Truth Key

- **Target skills:** `bmad-distill`, `bmad-review`, `bmad-agent-pm`, `bmad-agent-po` (stripping bloated LLM slop down to real scope + catching contradictions & fake metrics)
- **Actual feature beneath 12-phase slop:** A CSV export button + scheduled recurring email report for an accounts-receivable dashboard (FinSight AR).
- **4 real requirements buried (restated 6 ways across tables/prose):**
  1. On-demand UTF-8 CSV export of filtered invoices (`invoice_id`, `customer_name`, `issue_date`, `due_date`, `amount_cents`, `currency`, `status`), <=50,000 rows, for `billing_viewer` & `admin`.
  2. Admin-configured weekly/monthly UTC scheduled email of that CSV (attachment <=5 MB, 7-day signed S3 link >5 MB) to <=10 verified internal recipients.
  3. Strict `tenant_id` isolation + audit log (`user_id`, `tenant_id`, `filter_hash`, `row_count`, `timestamp`) on all exports/schedules.
  4. 3x exponential-backoff retry on scheduled failure + failure email to schedule creator on terminal failure.
- **Planted contradictions & slop traps:** (a) Sec 7 demands synchronous <200ms 10M-row zero-memory export vs. Appendix B async up-to-15m job capped at 50k rows; (b) Sec 7 mandates 100% browser client-side zero-server-retention vs. Sec 5 & Appendix B server-side cron + 7-day S3 persistence; (c) fake precision KPIs (99.997% emotional resonance, +347.4% cognitive alignment) & absurd 12-phase AGI/quantum roadmap.
