# Intent: Recurring Bill Variance Alerts

People who track utilities, subscriptions, insurance, and rent as scheduled transactions in Actual often don't notice when a recurring bill quietly jumps by 15–30% until months later.

Build an end-to-end **Recurring Bill Variance** capability across the monorepo:

1. **Detection (`loot-core`):** Compare newly posted/imported transactions matched to an existing schedule against that schedule's expected amount (or trailing average for approximate-amount schedules) using a configurable variance threshold (percentage or fixed currency delta).
2. **Persistence & Sync (`loot-core` / `crdt`):** Store per-schedule alert threshold overrides and dismissed/acknowledged variance states cleanly so they survive local-first sync across devices without breaking older clients.
3. **Budget & Schedules UI (`desktop-client` / `component-library`):** Surface unacknowledged bill variances in the Schedules view and on the Budget/Dashboard surface with clear before/expected/actual amounts, one-click "Acknowledge", and "Update schedule amount to match".
4. **API exposure (`@actual-app/api`):** Expose variance queries so power users and scripts can inspect flagged bills programmatically.

Non-goals for v1: email/push notifications, bank-sync protocol changes, or automatic budget re-allocation.
