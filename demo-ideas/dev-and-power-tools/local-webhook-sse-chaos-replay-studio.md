# Local Webhook & SSE Chaos Replay Studio

*Format: Single video · Demo hook: Capture a real Stripe or GitHub webhook locally, then fire a 5-event chaos storm—duplicates, out-of-order deliveries, 429s, and mid-stream SSE drops—and watch your handler survive or crumble live.*

Webhooks and Server-Sent Events almost always work cleanly on the happy path during local development, then blow up in production the first time Stripe sends `invoice.paid` twice in 40 milliseconds, delivers `subscription.updated` before `customer.created`, or drops an SSE connection halfway through a token stream. Developers usually test this by manually copy-pasting giant `curl` commands and hoping their idempotency logic actually holds.

This local-first capture and chaos studio sits in front of your localhost server, recording incoming webhook payloads, headers, signatures, and live SSE event streams into a crisp timeline you can edit and replay endlessly. With one click you can clone a captured sequence into a chaos scenario—injecting duplicate deliveries, shuffling arrival order, simulating slow-drip byte latency, returning transient 429/503 responses, or severing an SSE stream mid-chunk—while a side-by-side response diff view flags every non-idempotent state mutation, status-code regression, or leaked 500 error.

What makes this shine as a BMad demo is how immediately practical and visually clear it is for developers: handling raw body preservation for HMAC signature re-signing on edited payloads, accurate streaming chunk replay for SSE, and deterministic chaos seeds so a nasty race condition can be replayed identically until the fix turns green.
