---
id: 2
type: story
title: "SLA breach threshold alerts"
parent: epic-dispatch-board-and-sla-alerts
covers:
  - E02-REQ-04
  - E02-REQ-05
  - E02-REQ-06
okrs:
  - OKR-3
invariants:
  - INV-1
  - INV-3
context:
  - ../../arch-field-ops/arch-field-ops.md
after:
  - "1.1"
refined: false
hitl: false
risk: medium
---

# SLA breach threshold alerts

## Description

The SLA worker evaluates server UTC deadlines, dispatches 45-minute pre-breach warnings with 30-second SMS fallback, and records acknowledgment telemetry.

## Requirements

Verify: Create a Priority-1 job 44 minutes from `sla_due_at`, block web push, verify SMS fallback arrives within 30 s, and acknowledge the alert.

## References

- parent — ../epic-dispatch-board-and-sla-alerts.md, section Requirements
- architecture — ../../arch-field-ops/arch-field-ops.md (AD-1, AD-4)
