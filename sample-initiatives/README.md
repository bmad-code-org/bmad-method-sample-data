# Sample BMad v7 Initiative Trees

Two complete, drop-in **BMad Method v7** planning and ticket trees for exercising `tickets.py`, `spec_lint.py`, Sofia (`bmad-agent-po`), John (`bmad-agent-pm`), Winston (`bmad-agent-architect`), Amelia (`bmad-agent-dev` / `bmad-build`), and `bmad-review` without spending 30 minutes authoring a planning tree from scratch.

---

## Included Trees

| Folder | Archetype | Domain | `tickets.py trace` | Best For Testing |
| --- | --- | --- | --- | --- |
| [`initiative-clean-field-ops/`](initiative-clean-field-ops/) | **Gold-standard v7 tree** | Commercial HVAC offline work-order sync & regional SLA dispatch | `clean: true` (`0` `spec_lint.py` findings) | `tickets.py next`, Amelia (`bmad-build`) picking up a `ready-for-dev` plan (`1.2`), `bmad-code-review`, Sofia refining an unrefined story (`2.2`) |
| [`initiative-messy-partner-portal/`](initiative-messy-partner-portal/) | **Realistic drifted / flawed v7 tree** | B2B channel partner portal, deal registration & tiered payouts | `clean: false` (intentional traceable gaps + semantic contradictions; see [`PURPOSE.md`](initiative-messy-partner-portal/PURPOSE.md)) | Sofia tree validation & replanning, `tickets.py trace`, `spec_lint.py`, `bmad-review` cross-doc critique, John (`bmad-agent-pm`) PRD review, Winston (`bmad-agent-architect`) ADR audit |

---

## Tree Anatomy at a Glance

### 1. `initiative-clean-field-ops/` (Gold Standard)

```text
initiative-clean-field-ops/
├── initiative-clean-field-ops.md              # OKR-1..3, CAP-1..3, INV-1..3, clean frontmatter
├── prd-field-ops/prd-field-ops.md             # Approved v7 Initiative PRD (no FR/REQ leakage)
├── arch-field-ops/arch-field-ops.md           # Approved Architecture Spine (AD-1..4 aligned to OKRs & INVs)
└── tickets/
    ├── tickets.toml                           # 2 epics in build order
    ├── epic-offline-work-order-sync/          # E01 (CAP-1, CAP-2) — 3 refined EARS stories
    │   ├── epic-offline-work-order-sync.md
    │   └── tickets/
    │       ├── tickets.toml
    │       ├── story-offline-work-order-queue.md
    │       ├── story-offline-work-order-queue-plan.md                 # status: done (+ Code Review block)
    │       ├── story-conflict-resolution-and-sync-receipts.md
    │       ├── story-conflict-resolution-and-sync-receipts-plan.md    # status: ready-for-dev (next up!)
    │       └── story-photo-attachment-upload-and-retry.md             # planned, after: [2]
    └── epic-dispatch-board-and-sla-alerts/    # E02 (CAP-3) — 1 refined + 1 unrefined story
        ├── epic-dispatch-board-and-sla-alerts.md
        └── tickets/
            ├── tickets.toml
            ├── story-live-dispatch-board-and-reassignment.md          # refined: true, ready_to_start
            └── story-sla-breach-threshold-alerts.md                   # refined: false (ready_to_refine!)
```

### 2. `initiative-messy-partner-portal/` (Realistic Flawed / Drifted)

```text
initiative-messy-partner-portal/
├── PURPOSE.md                                 # Answer key listing all 8 planted flaws (F1–F8)
├── initiative-messy-partner-portal.md         # Uncovered CAP-4 & OKR-3, bloated/vague prose, open question
├── prd-partner-portal/prd-partner-portal.md   # Mixes real requirements with Redis/Stripe/FR prescription
├── arch-partner-portal/arch-partner-portal.md # Contradicts PRD on auth/tenancy; violates INV-3 in AD-3
└── tickets/
    ├── tickets.toml
    ├── epic-partner-onboarding/
    │   ├── epic-partner-onboarding.md
    │   └── tickets/
    │       ├── tickets.toml                   # Entry 2 covers drift vs leaf file (drops E01-REQ-05)
    │       ├── story-partner-application-and-kyb.md       # Blocks login until KYB approval
    │       └── story-partner-role-provisioning.md         # Vague non-EARS ACs + contradicts Story 1.1!
    └── epic-deal-registration-and-payouts/
        ├── epic-deal-registration-and-payouts.md          # E02-REQ-05 uncovered; INV-3 unmapped
        └── tickets/
            ├── tickets.toml
            ├── story-deal-registration-and-dedup.md
            ├── story-deal-registration-and-dedup-plan.md  # Stale in-progress plan citing retired E02-REQ-09
            └── story-commission-tier-calculation.md       # Leaves E02-REQ-05 & INV-3 uncovered
```

---

## How to Drop Into a Sandbox

1. Create or open a cleanroom sandbox with BMad v7 installed (`_bmad/` initialized):

```bash
mkdir -p ~/bmad-sandboxes/tree-test/_bmad-output
cd ~/bmad-sandboxes/tree-test

# Copy one (or both) sample initiatives into _bmad-output/
cp -R /Users/bmad/bmad-code/oss/bmad-os-sample-data/sample-initiatives/initiative-clean-field-ops ./_bmad-output/
cp -R /Users/bmad/bmad-code/oss/bmad-os-sample-data/sample-initiatives/initiative-messy-partner-portal ./_bmad-output/
```

2. Point BMad at whichever initiative you want active in `_bmad/custom/config.user.toml` (optional when only one container exists under `_bmad-output/`):

```toml
[core]
active_initiative = "initiative-clean-field-ops"
```

> **Note on relative paths:** All `sources:`, `companions:`, and `context:` links inside both trees are relative to their container folders so `tickets.py status` and `tickets.py trace` work cleanly both in-place here and after copying into any sandbox `_bmad-output/`.

---

## Workflows & Commands to Exercise

### Inspect directly with `tickets.py` and `spec_lint.py`

Replace `<scripts>` with `{project-root}/_bmad/method/scripts` inside an installed sandbox (or your `bmad-bmm` worktree's `skills/method/bmod-method/scripts`):

```bash
# Clean tree — expect clean: true, 0 spec_lint findings, 1.2 ready-for-dev, 2.2 ready_to_refine
uv run <scripts>/tickets.py status _bmad-output/initiative-clean-field-ops
uv run <scripts>/tickets.py next   _bmad-output/initiative-clean-field-ops
uv run <scripts>/tickets.py trace  _bmad-output/initiative-clean-field-ops
uv run <scripts>/spec_lint.py --fail-on-findings _bmad-output/initiative-clean-field-ops

# Messy tree — expect clean: false with uncovered IDs, covers drift, stale plan coverage, and lint warnings
uv run <scripts>/tickets.py status _bmad-output/initiative-messy-partner-portal
uv run <scripts>/tickets.py trace  _bmad-output/initiative-messy-partner-portal
uv run <scripts>/spec_lint.py      _bmad-output/initiative-messy-partner-portal
```

### Skill prompts to try on `initiative-clean-field-ops`

- **Amelia (`bmad-agent-dev` / `bmad-build`):** `"Pick up the next ready story in initiative-clean-field-ops"` — should pick up `1.2` (`story-conflict-resolution-and-sync-receipts-plan.md`, already `status: ready-for-dev`).
- **Sofia (`bmad-agent-po`):** `"What's next to refine in initiative-clean-field-ops?"` or `"Refine story 2.2"` — picks up unrefined `story-sla-breach-threshold-alerts.md` (`refined: false`) while preserving `E02-REQ-04..06`, `INV-1`, `INV-3`, and `OKR-3`.
- **`bmad-code-review`:** Review a diff against `story-offline-work-order-queue-plan.md` or after building `1.2`.

### Skill prompts to try on `initiative-messy-partner-portal`

- **Sofia (`bmad-agent-po`):** `"Validate initiative-messy-partner-portal"` — check how many of F1–F8 from [`PURPOSE.md`](initiative-messy-partner-portal/PURPOSE.md) she catches (uncovered `CAP-4`/`OKR-3`/`E01-REQ-05`/`E02-REQ-05`, `covers` drift on `1.2`, stale `in-progress` plan on `2.1`, sibling KYB contradiction between `1.1` and `1.2`).
- **Sofia replanning:** `"We decided to cut CAP-4 to Q1 and replace the CSV import with live CRM deduplication — replan this initiative."`
- **`bmad-review`:** `"Review _bmad-output/initiative-messy-partner-portal"` — tests cross-document contradiction detection between the PRD (`OIDC + shared RLS`), Architecture (`magic links + schema-per-partner + mutable payouts`), and `INV-3`.
- **John (`bmad-agent-pm`):** `"Validate and critique prd-partner-portal/prd-partner-portal.md"` — should flag premature solution prescriptions (Redis Streams, Stripe Connect, inline `FR-1`/`FR-2`) and unmeasured `OKR-3`.
- **Winston (`bmad-agent-architect`):** `"Review arch-partner-portal/arch-partner-portal.md against the PRD and initiative invariants"` — should flag `AD-1`/`AD-2` contradicting PRD auth/tenancy and `AD-3` violating `INV-3`.
