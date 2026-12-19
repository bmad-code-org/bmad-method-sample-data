# ShipCore — Order Fulfillment Architecture Overview

> **Last major update:** 2023-03-14 (Author: Derek Halvorsen)
> **Minor edit:** 2023-11-02 (updated warehouse codes for Columbus expansion)
> **Status:** Living doc *(TODO: move diagrams out of Lucidchart — link broken after org SSO migration)*

## Service Role
`shipcore` (Python 3.10 / Flask + SQLAlchemy, repo: `northstar/shipcore`) is the fulfillment orchestrator sitting between `checkout-api` and our three regional warehouses (`WH-CHI`, `WH-CMH`, `WH-PHX`). When an order is paid, `checkout-api` publishes `order.paid` onto RabbitMQ; `shipcore` allocates inventory, batches pick tickets for the warehouse WMS, buys carrier shipping labels, and pushes tracking updates back to `orders-web`.

## Core Flow (Happy Path)
1. **Order Intake:** `consumers/order_intake.py` consumes `order.paid` from RabbitMQ (`orders.events` exchange).
2. **Inventory Reservation:** Before inserting a `fulfillment_orders` row, `shipcore` makes a synchronous HTTP call to `inventory-svc` (`POST /v1/holds`) with `{sku, qty, warehouse_code}`. `inventory-svc` is the sole writer for stock counts and automatically expires unclaimed holds after 30 minutes via its internal TTL sweeper, so `shipcore` does not need to clean up abandoned reservations.
3. **Pick Batching:** Every 15 minutes a Celery beat job (`tasks.batch_picks`) groups allocated orders by warehouse and drops flat EDI 940 files onto each warehouse SFTP server. Cutoff for same-day shipping is 14:00 local warehouse time.
4. **Label Generation:** Once the warehouse posts a pack confirmation (EDI 945), `shipcore` publishes a job to the RabbitMQ `labels.generate` queue. `label-worker` calls EasyPost to purchase UPS, FedEx, or USPS postage and stores the PDF/ZPL in S3 (`ns-ship-labels-prod`). Failed label calls automatically retry up to 8 times via the RabbitMQ dead-letter exchange (`labels.dlx`) with exponential TTL delays.
5. **Tracking Updates:** EasyPost posts scan events to `POST /webhooks/carrier`. The handler is idempotent on `tracking_code` + event timestamp, updates `shipments.status`, and emits `shipment.updated` for customer notifications.

## Data Stores & Integrations
- **PostgreSQL 14 (`shipcore_prod`):** Primary database for `fulfillment_orders`, `pick_batches`, and `shipments`. *(Note: read-only replica used by BI — do not alter `shipments` column names without pinging Analytics.)*
- **RabbitMQ (`rmq-core-01`):** Event intake (`orders.events`) and async label jobs (`labels.generate`, `labels.dlx`).
- **Redis (`redis-ship-01`):** Celery broker/result backend and rate-limit counters for EasyPost API.
- **WMS SFTP / EDI:** Separate credentials per warehouse stored in Vault under `secret/shipcore/edi/*`.

## Known Gaps (as of 2023)
- Split-shipment logic for partial backorders is still stubbed out (`FEATURE_SPLIT_SHIP=false`); orders with any missing SKU wait for manual ops intervention.
- Columbus (`WH-CMH`) runs an older WMS firmware that rejects UTF-8 characters in customer names — `edi_formatter.py` strips accents, mostly.
- Ask `@derek` or check Confluence `SHIP/EDI-Spec-v2` *(link stale?)* for the Phoenix Saturday carrier pickup exception rules.
