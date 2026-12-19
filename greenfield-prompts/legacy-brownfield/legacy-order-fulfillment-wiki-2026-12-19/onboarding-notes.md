# ShipCore Dev Onboarding Notes (Unofficial — Keep Updated!)

*Started by Priyan (joined Oct 2024). Half of the main wiki is outdated so I'm dumping everything that actually bit me during my first two months here. Derek left in Nov 2024 so ask `#fulfillment-eng` if anything below looks weird.*

## Local Setup Gotchas
- **CRITICAL:** Set `DISABLE_EDI_SYNC=1` in your `.env` **before** running `docker compose up` or `pytest`. The `.env.sample` file still points `EDI_CMH_HOST` at the staging-that-is-actually-prod Columbus SFTP gateway (don't ask why), and running the integration suite without that flag will drop fake pick files that print physical paper slips on the warehouse floor. Ask me how I know.
- You **must** export `SHIPCORE_TZ=America/Chicago` locally even though the containers claim to run UTC. `legacy_pick_batch.py` compares `datetime.now()` (naive!) against warehouse cutoff times stored as strings. Nobody has dared rewrite it because the Chicago warehouse misses the 2pm UPS truck every time someone touches timezone handling.
- Seed data script `scripts/seed_dev.py` fails on fresh Postgres unless you manually run `migrations/manual_2024_08_warehouse_stock_view.sql` first. It was never wired into Alembic.

## Things That Don't Match the 2023 Architecture Doc
- **Labels are split across two queues now.** After the RabbitMQ memory incident in May 2024, someone migrated UPS and FedEx label generation to a Postgres polling table (`label_jobs`, claimed with `SELECT ... FOR UPDATE SKIP LOCKED` by `workers/pg_label_poller.py`). USPS still goes through the old RabbitMQ `labels.generate` worker because the USPS manifest batcher depended on RMQ headers and ran out of sprint time. Both workers run in prod! Don't turn off the RMQ worker thinking the migration finished.
- **Watch out for `POST /webhooks/carrier`:** Despite what the old wiki says, the handler does **not** deduplicate on `tracking_code`. Look at `routes/webhooks.py:118` — it checks `EXISTS (SELECT 1 FROM shipment_events WHERE order_id = :oid AND carrier_status = :status)`. Two annoying side effects:
  1. When a package bounces through multiple hubs with two `IN_TRANSIT` scans, the second scan is silently dropped so customer tracking looks frozen for 3 days.
  2. When ops voids a label and reprints a new one for the same order, the new tracking number sometimes collides or spawns a duplicate row in `shipments` depending on whether `LABEL_CREATED` already arrived. Support has a macro for fixing these manually.

## Tribal Knowledge / "Do Not Touch Without Pairing"
- **`legacy_pick_batch.py`:** There's a hardcoded `if warehouse == 'WH-PHX' and sku.startswith('HAZ-'):` branch on line 412 that routes lithium-battery SKUs to a separate CSV dropped on a completely different FTP folder. Not documented anywhere in the WMS spec, but Phoenix fines us if hazmat items land in the normal batch.
- **Nightly reconciliation cron:** Isn't in Kubernetes `CronJobs` yet. It still runs from root's crontab on `ops-bastion-02` at `03:15 CT` (`ssh ops-bastion-02` -> `/opt/shipcore-scripts/reconcile_edi.sh`). If it fails silently, nobody notices until Finance complains on Monday.
- **Feature flags:** `FEATURE_SPLIT_SHIP` is `true` in prod for `WH-CHI` only (set via env var override in Helm, not in the database flag table).
