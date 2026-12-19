#eng-platform (excerpted thread — Dec 14–16, 2026)

---
### Monday, Dec 14, 2026

*PagerDuty Bot* [APP] 2:14 PM
[TRIGGERED] P2 — `webhook-dispatcher-prod` queue depth > 5,000 for 10m (current: 6,412)
Service: Outbound Webhooks | Runbook: https://wiki.internal.kestrel.io/runbooks/webhooks-v2

*Marcus Bell (SRE)* 2:16 PM
Taking a look. Queue depth just jumped to 8,900. Anyone push a deploy to `webhook-dispatcher` in the last hour?

*Tessa Lin (Support Eng)* 2:18 PM
Heads up—Alder & Finch Supply just opened a Sev-1 ticket. Zero `shipment.dispatched` or `invoice.settled` webhooks delivered since ~10:30 AM EST. Their warehouse ERP is stalled waiting on callbacks.

(reactions: rotating_light x4, eyes x3)

*Marcus Bell (SRE)* 2:20 PM
Wait, 10:30 AM?! Why did PagerDuty only fire at 2:14 PM??

*Devon K.* 2:21 PM
Classic. Alert threshold was raised to 5,000 during Black Friday and nobody lowered it back. :this-is-fine:

*Owen Gallagher (Platform Eng)* 2:23 PM
Betting $20 Alder & Finch rotated their TLS cert again without updating intermediate CA chain. Remember October? Checking `ssl_handshake_errors` now.

*Marcus Bell (SRE)* 2:26 PM
Dash link for anyone watching: https://app.datadoghq.com/dashboard/kestrel-wh-882a (ignore the red widget at top left, that metric was deprecated in Q2).

*Nadia Kapoor (PM)* 2:27 PM
Getting a 403 on that Datadog link. Can someone paste a screenshot or numbers? Alder & Finch's VP of Ops is already messaging our CRO.

*Owen Gallagher (Platform Eng)* 2:29 PM
Scratch TLS—only 3 SSL errors all day. Looking at AWS NAT Gateway metrics next. `ErrorPortAllocation` spiked slightly at 11:15 AM, could be ephemeral port exhaustion on `nat-09f3c21a`.

*Samir Patel (Backend)* 2:34 PM
Also seeing Postgres `active_connections` hovering around 78% on `webhooks-rds-primary`. Could be pool starvation locking the status update transaction!

*PagerDuty Bot* [APP] 2:36 PM
[ACKNOWLEDGED] P2 — `webhook-dispatcher-prod` queue depth > 5,000 (acked by @Marcus Bell)
[TRIGGERED] P3 — `webhooks-rds-primary` CPU > 75% for 5m

*Owen Gallagher (Platform Eng)* 2:38 PM
Wait, check Grafana too, Datadog's RDS collector lags by 3 minutes: https://grafana.internal.kestrel.io/d/rds-wh-01/webhooks-pg (need VPN on, obviously).

*Tessa Lin (Support Eng)* 2:39 PM
Update from support queue: two more enterprise accounts (Northstar Medical and Bellwether Parts) just pinged asking why `order.confirmed` callbacks stopped firing around 11 AM. So definitely not isolated to Alder & Finch.

*Marcus Bell (SRE)* 2:41 PM
Quick blast-radius number for @Nadia Kapoor while we dig: Datadog `webhook.delivery.exhausted` counter shows **14,218 failed/dropped deliveries across 19 tenants** between 10:30 AM and 2:30 PM.

*Nadia Kapoor (PM)* 2:43 PM
Oof. 14,200 dropped events across 19 customers?! Do I need to trigger an external status-page incident right now?

*Marcus Bell (SRE)* 2:45 PM
Yeah, post "Degraded Performance — Outbound Webhook Delays." I'm scaling `webhook-dispatcher` replicas from 8 to 16 to try to drain the Redis Celery queue.

*Derek Wu (Frontend)* 2:47 PM
Hey quick question—did somebody break the La Marzocco espresso steamer in the 4th floor kitchen or is the switch just flipped off?

*Tessa Lin (Support Eng)* 2:48 PM
Wrong channel Derek, we are actively in an outage :skull:

*Derek Wu (Frontend)* 2:48 PM
oh my bad!! thought I was in #sf-office :hide-the-pain:

(reactions: laughing x5, facepalm x3)

*Marcus Bell (SRE)* 3:12 PM
Scaling workers to 16 barely dented the backlog—queue depth is still 11,400 and worker CPU is sitting at like 6%?! Why are 16 pods completely idle on CPU while the queue grows?

*Owen Gallagher (Platform Eng)* 3:18 PM
Gotta be blocked on Postgres locks or DNS resolution. Honestly this is why Celery + Redis is a toy for production webhook delivery. We've been duct-taping it for two years.

*Samir Patel (Backend)* 3:22 PM
+1. If we had Kafka with per-tenant topic partitions we wouldn't even be having this conversation.

*Owen Gallagher (Platform Eng)* 3:24 PM
Nobody wants to operate Kafka for 400 req/sec, Samir. Read this before you suggest Kafka again: https://news.ycombinator.com/item?id=39481209 ("You Probably Don't Need Kafka, Just Use Postgres SKIP LOCKED").

*Samir Patel (Backend)* 3:26 PM
Oh boy here comes the HN link :popcorn:

*Devon K.* 3:29 PM
Counter-link from last month's postmortem archive: https://wiki.internal.kestrel.io/postmortems/2026-08-pg-vacuum-bloat — remember what happened when Analytics used Postgres as a high-churn queue and autovacuum fell behind for 14 hours?

*Owen Gallagher (Platform Eng)* 3:31 PM
That was because they forgot partial indexes and never partitioned the table by day! Totally different workload.

*Nadia Kapoor (PM)* 3:34 PM
Love the spirited engineering debate guys, truly, can we please table the database philosophy seminar until Alder & Finch stops calling my cell phone?? :pray:

(reactions: 100 x4, zip_mouth x2)

*Marcus Bell (SRE)* 3:38 PM
Folks, stay on mitigation—backlogs just plateaued and started draining slowly after I bumped Celery concurrency flags and restarted stuck pods, wait no, queue is climbing again. Going to temporarily disable retries for `503` responses? No, that'll actually drop events. Hold on.

*Hana Sato (Backend)* 4:05 PM
Sorry, just got out of a dentist appointment and caught up on the thread. Give me 10 minutes to dump active Celery task traces from the live workers before we restart anything else.

*Marcus Bell (SRE)* 4:22 PM
Update: queue finally started draining around 4:10 PM on its own—now down to 900. Alder & Finch confirms webhooks are flowing again. Marking P2 mitigated, will run full RCA tomorrow morning.

(reactions: pray x6, relieved x4, dumpster-fire x2)

---
### Tuesday, Dec 15, 2026

*Nadia Kapoor (PM)* 9:15 AM
Morning all. Before I send the post-incident note to Alder & Finch and the CRO, I need two things: (1) confirmed customer impact numbers, and (2) why this happened and how we make sure it doesn't happen again before January peak volume.

*Priya Nair (Staff Eng)* 9:28 AM
Wait—hold up on sending Marcus's 14,218 number from yesterday. I just queried `webhook_deliveries` directly in `webhooks-rds-primary` filtered to `env = 'prod'` and `COUNT(DISTINCT event_id)`.
Between 10:30 AM and 4:10 PM yesterday, **1,840 unique production events were delayed (>5 min SLA)** across **6 production tenants**, and **zero events were permanently lost** (all 1,840 eventually delivered with HTTP 200 by 4:35 PM).

*Marcus Bell (SRE)* 9:33 AM
Wait what? Why did my Datadog graph say 14,218 across 19 tenants?!

*Priya Nair (Staff Eng)* 9:37 AM
Because `webhook.delivery.exhausted` increments on every *retry cycle reset*, not unique events, AND our staging/sandbox tenants share that same Datadog tag unless you filter `env:prod`! Thirteen of those 19 tenants were QA/sandbox accounts.

*Nadia Kapoor (PM)* 9:40 AM
Thank goodness I waited! Imagine telling the CRO we dropped 14,200 prod events when zero were lost and 1,840 were delayed. Can someone fix that Datadog dashboard filter?

*Owen Gallagher (Platform Eng)* 9:46 AM
While we're fixing things, let's talk root cause and architecture. Yesterday proved our Python/Celery stack is fundamentally cooked. Every worker thread blocks on sync `requests.post`! If we rewrote the dispatcher daemon in Rust with `tokio` (or Go), one binary could hold 50,000 concurrent HTTP connections in 80 MB of RAM.

*Samir Patel (Backend)* 9:51 AM
Not a Rust rewrite again, Owen :melting_face:. Who on this 9-person team maintains Rust? Go maybe, or we move to AWS SQS FIFO with separate queues per tier + Lambda consumers. Zero queue ops.

*Owen Gallagher (Platform Eng)* 9:54 AM
SQS FIFO caps at 300 msg/sec without high-throughput mode and Lambda cold starts + VPC ENI limits will eat us alive. Postgres transactional outbox with `SELECT ... FOR UPDATE SKIP LOCKED` + a tiny Go worker pool is boring, reliable, and uses the DB we already pay for.

*Devon K.* 9:57 AM
"Just add Redis" -> "Just use Postgres" -> "Just rewrite it in Rust." The circle of platform engineering life. :partyparrot:

*Tessa Lin (Support Eng)* 10:02 AM
Side note: anyone ordering from Mendocino Farms for lunch? Doing a group cart before 11, drop orders in #sf-lunch.

*Derek Wu (Frontend)* 10:03 AM
Oh thank you, grabbing the Peruvian steak sandwich—oops did I post in #eng-platform AGAIN?! Sorry!!

(reactions: crying_laughing x7, banhammer x2)

*Hana Sato (Backend)* 10:09 AM
Hey everyone—before we rewrite the entire dispatcher in Rust or migrate to SQS, **I found the actual root cause from yesterday's worker trace dump.**
Neither TLS, NAT Gateway ports, nor Postgres connection pooling caused the outage.
Here is what actually happened:
1. At 10:26 AM EST, a single customer—**Vanguard Distributors**—pushed a broken ERP deploy that caused their webhook receiver to hang for **28 seconds** before returning **HTTP 503** on every single request.
2. Vanguard generates ~35% of our midday webhook volume. Because our shared Celery/Redis worker pool has **no per-tenant concurrency cap** and a **30-second HTTP timeout**, all 64 worker slots across all 8 pods filled up waiting on Vanguard's 28-second timeouts and immediate retries within 90 seconds.
3. Even when Marcus scaled to 16 pods (128 slots), Vanguard's retry backlog immediately occupied 124 of the 128 slots (**classic head-of-line noisy-neighbor starvation**). That's why worker CPU was 6% while Alder & Finch and 5 other prod tenants sat completely starved in the shared Redis queue!
4. The queue only drained at 4:10 PM because Vanguard rolled back their ERP deploy at 4:07 PM.

(reactions: mindblown x6, 100 x4, saluting_face x5)

*Marcus Bell (SRE)* 10:14 AM
Oh. My. God. That explains the 6% CPU and why scaling pods didn't help at all. Vanguard literally ate every worker slot we threw at it.

*Priya Nair (Staff Eng)* 10:17 AM
Great detective work @Hana Sato. And notice: rewriting in Rust or swapping Redis for Kafka **would not by itself have fixed this** if a single slow tenant can still monopolize shared concurrency or starve fair scheduling.

*Owen Gallagher (Platform Eng)* 10:21 AM
Fair point on concurrency isolation... though async I/O *would* prevent 64 slow sockets from stalling everything. Still think we should ditch Celery/Redis long-term—Redis isn't durable across failovers and we have no clean dead-letter replay UI.

*Samir Patel (Backend)* 10:26 AM
Agreed on durability and replay. Customers also keep asking for self-serve webhook replay beyond our current 72-hour window (Alder & Finch asked for 14 days on their call this morning).

*Nadia Kapoor (PM)* 10:35 AM
Whoa, hold on—14-day replay is a product/storage scope question, not an emergency incident fix. What can we ship *this week* so one broken customer endpoint can never knock out Alder & Finch again, and what goes into a proper RFC?

---
### Wednesday, Dec 16, 2026

*Priya Nair (Staff Eng)* 11:04 AM
Synced with @Hana Sato, @Marcus Bell, and @Nadia Kapoor this morning. Here's where we landed—**partial decision for now so we stop bleeding immediately without rushing a big rewrite:**

**Decided (shipping this sprint, target deploy Fri Dec 18):**
- Add a **per-tenant concurrency semaphore** (Redis-backed, max **4 concurrent in-flight deliveries per tenant**) in the existing Celery dispatcher so no single tenant can consume more than a tiny slice of the pool.
- Drop outbound webhook HTTP timeout from **30s -> 8s** (with 2s connect timeout).
- Add a **per-tenant circuit breaker**: after **10 consecutive 5xx/timeout failures**, pause that tenant's immediate delivery for 60s exponential backoff and shunt events to a per-tenant park queue instead of blocking the shared pool.
- Marcus is fixing the Datadog `webhook.delivery.exhausted` dashboard to filter `env:prod` and count distinct event IDs, plus lowering the PagerDuty queue-depth alert back to 500.

**Explicitly NOT decided yet (deferred to RFC next week):**
- Long-term queue/broker architecture: whether to stay on hardened Redis/Celery, move to a Postgres `SKIP LOCKED` transactional outbox + Go workers, or adopt tiered SQS queues. (Hana & Owen to co-author a 2-page RFC by Dec 23.)
- Extending customer-configurable webhook replay retention beyond 72 hours (e.g., 14-day replay for Enterprise tier)—Nadia needs to size storage cost and demand first.

*Owen Gallagher (Platform Eng)* 11:09 AM
I can live with the semaphore + circuit breaker hotfix as Phase 0. Will bring benchmarks to the RFC next week so we settle the Postgres vs. SQS debate with real numbers instead of vibes.

*Samir Patel (Backend)* 11:12 AM
Works for me. Let's make sure the circuit breaker alerts Support when a tenant trips open for >15 minutes so we proactively tell Vanguard next time instead of finding out from Alder & Finch.

*Hana Sato (Backend)* 11:15 AM
Good call, adding a Slack webhook warning to `#cs-alerts` on sustained circuit-open state. PR going up this afternoon.

(reactions: white_check_mark x5, rocket x3)
