# ShipCore Ops Runbook (Excerpt — High-Frequency Pages)

> **Owner:** Fulfillment On-Call Rotation (`#fulfillment-oncall`)
> **Last Incident Review:** 2025-07-19 (post-Prime-Week / Summer Sale)

---

## Alert: `ShipCorePendingAllocationSpike` (Orders Stuck in `PENDING_ALLOCATION` > 45m)

### Symptoms
- Orders sit in `PENDING_ALLOCATION` even though warehouse portals show plenty of stock on shelves.
- Occasionally paired with `NegativeAvailableStock` alerts in Datadog for high-velocity SKUs.

### Background (Why This Happens)
During the Nov 2024 Black Friday freeze, `inventory-svc` kept timing out under load, so the emergency patch (`PR #1842`) bypassed `POST /v1/holds` and switched `shipcore` to decrement/reserve `warehouse_stock.reserved_qty` directly in Postgres (`orders_prod` via foreign data wrapper / shared schema—check `SHIPCORE_DIRECT_STOCK_WRITE=1` in Helm values). We never re-enabled the `inventory-svc` HTTP path because latency dropped by 180ms and nobody wanted to risk turning it back on before Q1.

Because `inventory-svc` is no longer in the write path, **its 30-minute hold TTL sweeper does not clean up `shipcore` reservations**. If a worker crashes mid-allocation or an order gets canceled in `checkout-api` before `shipcore` marks it `ALLOCATED`, `reserved_qty` stays inflated permanently until ops clears it.

### Mitigation
1. Confirm `SHIPCORE_DIRECT_STOCK_WRITE=1` is still active (it has been since Nov 2024).
2. Run dry-run query on `orders_prod` read replica to list orphaned holds older than 2 hours:
   ```sql
   SELECT sku, warehouse_code, COUNT(*), SUM(qty)
   FROM stock_reservations_local
   WHERE status = 'HELD' AND created_at < NOW() - INTERVAL '2 hours'
   GROUP BY 1, 2;
   ```
3. Run `scripts/release_stale_holds.sql` from `ops-bastion-02` (do **not** run during the 13:55–14:05 CT cutoff window or you'll race the pick batcher and oversell).
4. Kick stuck orders with `python -m shipcore.cli reallocate --older-than 45m --limit 200`.

---

## Alert: `EasyPostLabelFailures` / `LabelJobsBacklogHigh`

### Symptoms
- Pack confirmations from warehouses are arriving (EDI 945 OK), but tracking emails aren't going out.
- Check **both** queues! UPS/FedEx backlog shows up in Postgres (`SELECT status, COUNT(*) FROM label_jobs GROUP BY 1;`); USPS backlog still lives in RabbitMQ (`labels.generate` / `labels.dlx`).

### Mitigation
- If EasyPost returns `429` or `502`, pause `pg-label-poller` deployment for 5 minutes (it has no global backoff—each of the 6 pods hammers EasyPost every 2 seconds when `label_jobs` backs up).
- For USPS jobs stuck in `labels.dlx`, manually shovel them back via RabbitMQ Management UI (`rmq-core-01:15672`, creds in 1Password "Ops Legacy").
- **Known workaround:** If an order gets stuck after a manual label void/reprint and customer support says tracking isn't updating, delete the stale `LABEL_CREATED` row from `shipment_events` before replaying the EasyPost webhook, otherwise the webhook handler skips it. *(See Jira `SHIP-904`, still in backlog.)*
