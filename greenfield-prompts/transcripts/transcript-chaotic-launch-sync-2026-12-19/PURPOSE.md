# Test Purpose & Ground-Truth Key

- **Target skills:** `bmad-distill --set workflow.purpose=coordination`, `bmad-agent-po` (Sofia)
- **Resolved debate:** Auto-PO release at Jan 12 launch -> defaults to **draft-only (manual approval)** for all fleets; only **Ridgeway Freight** and **Heartland Cold Chain** may opt into `auto_po_release` after passing Devon's telemetry checklist ($1,500 per-PO ceiling).
- **Unresolved debate:** Post-launch ownership of broken Samsara/Geotab odometer feeds (Support, Field Ops, and Platform Eng all refuse; punted to Tuesday after ticket data lands).
- **Explicit actions (3):** (1) **Devon Patel** — telemetry checklist + `auto_po_release` runbook by Tue Dec 22; (2) **Greg Osei** — draft-only rollout notice & QBR reset to Ridgeway/Heartland by Wed Dec 23; (3) **Naomi Brooks** — 30-day Samsara/Geotab ticket export by root cause in `#launch-pm-v24` by Mon Dec 21 5 PM.
- **Buried casual commitments (3):** (1) **Carla Mendez** — quick one-pager on retry dead-letter limits before flying out Thu; (2) **Tomás Herrera** — check whether Bramble Transport still runs ancient Geotab firmware on reefers; (3) **Rachel Kim** — ping Legal on whether the opt-in checklist needs a contract addendum or email ack.
- **Sneaky reversal:** Early tentative decision (~[05:32]) to hold existing 40 beta fleets' ledger migration until **Jan 18** is quietly reversed (~[23:05]) to migrate on **Jan 12** using Devon's newly merged idempotent dual-write shim (PR 4812) to satisfy Heartland's Jan 15 audit cutoff.
