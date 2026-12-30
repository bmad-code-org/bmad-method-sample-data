---
title: BMad Method Sample Data — Utility Matrix & Catalog
purpose: Curated, purposeful v7 test inputs across fictional companies, greenfield prompts, large existing OSS repos, 64 demo ideas, zero-hardware mainframe modernization, complete v7 initiative trees, and non-code creative/founder starters.
last_updated: 2026-12-30
---

# BMad Method Sample Data — Utility Matrix & Catalog

Every entry in this repository exists to test a specific BMad v7 skill, workflow handoff, or failure mode. Weak/hokey legacy fillers and obsolete v6 spec-kernel experiments were pruned so finding the right test fixture takes seconds.

**Jump to:** [Companies and people](companies/README.md) · [Skill Utility Matrix](#1-skill-to-sample-utility-matrix) · [`greenfield-prompts/` (31)](#greenfield-prompts-31-entries) · [`sample-initiatives/` (2)](#sample-initiatives--complete-v7-planning-trees-2) · [`existing-project-prompts/` (9)](#existing-project-prompts--curated-large-oss-codebases-9-targets-28-starters) · [`non-code-prompts/` (4)](#non-code-prompts--creative--founder-starters-4) · [`demo-ideas/` (64)](#demo-ideas--64-curated-single-video--series-demo-intents-across-8-categories) · [`mainframe-modernization/` (3)](#mainframe-modernization--zero-new-hardware-cobolcicsjcl-consulting--training-kit) · [`training/`](#training-1)

---

## 1. Skill-to-Sample Utility Matrix

| v7 Skill / Agent | Primary Purposeful Inputs | What It Stress-Tests |
| --- | --- | --- |
| **`bmad-distill`** (`purpose=coordination`) | [`transcript-chaotic-launch-sync`](greenfield-prompts/transcripts/transcript-chaotic-launch-sync-2026-12-19/transcript.md), [`thread-slack-pricing-debate`](greenfield-prompts/threads/thread-slack-pricing-debate-2026-05-17/thread.md) | Extracting explicit + buried casual action items, unresolved debates, and late decision reversals out of meeting noise |
| **`bmad-distill`** (`purpose=understanding`) | [`thread-noisy-incident-and-redesign`](greenfield-prompts/threads/thread-noisy-incident-and-redesign-2026-12-19/thread.md), [`prd-llm-slop-oververbose`](greenfield-prompts/prds/prd-llm-slop-oververbose-2026-12-19/prd.md), [`rfc-oss-bigissue`](greenfield-prompts/prds/rfc-oss-bigissue-2026-05-17/rfc.md), [`legacy-brownfield/`](greenfield-prompts/legacy-brownfield/legacy-order-fulfillment-wiki-2026-12-19/PURPOSE.md) | Compressing massive slop/noise/threads down to real root causes, actual requirements, and comment-superseded decisions |
| **`bmad-deep-recon`** & **`bmad-project-context`** | All 9 targets in [`existing-project-prompts/`](existing-project-prompts/README.md) + [`legacy-brownfield/`](greenfield-prompts/legacy-brownfield/legacy-reporting-monolith-rfc-2026-12-19/PURPOSE.md) | Navigating 400k–1M+ LOC repos across 7 languages, verifying stale docs against real code, and producing grounded recon artifacts |
| **`bmad-forge-idea`** & **`bmad-brainstorming`** | [`intent-three-line-pitch`](greenfield-prompts/intents/intent-three-line-pitch-2026-05-17/intent.md), [`bullets-inventory-scanner`](greenfield-prompts/intents/bullets-inventory-scanner-2026-05-17/requirements.md), [`brainstorm-photospot-caching`](greenfield-prompts/brainstorming-samples/brainstorm-photospot-caching-2026-05-31/brainstorm-intent.md), [`brainstorm-hospital-discharge`](greenfield-prompts/brainstorming-samples/brainstorm-hospital-discharge-experience-2026-05-31/brainstorm-intent.md) | Pressure-testing thin ideas without inventing scope, and carrying brainstorm outputs downstream |
| **`bmad-agent-analyst`** (Mary) | [`synthesis-customer-interviews`](greenfield-prompts/research/synthesis-customer-interviews-2026-05-17/synthesis.md), [`transcript-zoom-customer-interview`](greenfield-prompts/transcripts/transcript-zoom-customer-interview-2026-05-17/transcript.md), [`brief-hivelink`](greenfield-prompts/briefs/brief-hivelink-2026-05-17/brief.md) | Synthesizing customer evidence into sharp problem framing and briefs without pre-baking solutions |
| **`bmad-agent-pm`** (John) & **`bmad-review`** | [`prd-llm-slop-oververbose`](greenfield-prompts/prds/prd-llm-slop-oververbose-2026-12-19/prd.md), [`brd-contradictory-billing-platform`](greenfield-prompts/brds/brd-contradictory-billing-platform-2026-12-19/brd.md), [`prd-junior-pm-bad`](greenfield-prompts/prds/prd-junior-pm-bad-2026-05-17/prd.md), [`brief-hivelink`](greenfield-prompts/briefs/brief-hivelink-2026-05-17/brief.md) ↔ [`prd-hivelink`](greenfield-prompts/prds/prd-hivelink-2026-05-17/prd.md), [`initiative-messy-partner-portal`](sample-initiatives/initiative-messy-partner-portal/initiative-messy-partner-portal.md) | Catching severe LLM slop, 6 hard architectural/business contradictions, everyday junior-PM anti-patterns, and Brief→PRD fidelity |
| **`bmad-agent-architect`** (Winston) | [`prd-palletpulse`](greenfield-prompts/prds/prd-palletpulse-2026-05-17/prd.md), [`spec-greenfield-sqlite-queue-worker`](greenfield-prompts/specs/spec-greenfield-sqlite-queue-worker-2026-12-19/spec.md), [`spec-brownfield-rbac-audit-trail`](greenfield-prompts/specs/spec-brownfield-rbac-audit-trail-2026-12-19/spec.md), [`existing-project-prompts/fineract`](existing-project-prompts/fineract/README.md) | Hard physical/regulatory/concurrency constraints, brownfield architecture spines, and contradicting PRD/arch reconciliation |
| **`bmad-agent-ux-designer`** (Sally) | [`prd-civic-curbcut`](greenfield-prompts/prds/prd-civic-curbcut-2026-05-17/prd.md), [`intent-local-photo-culling-grid`](greenfield-prompts/intents/intent-local-photo-culling-grid-2026-12-19/intent.md), [`spec-greenfield-field-inspection-app`](greenfield-prompts/specs/spec-greenfield-field-inspection-app-2026-12-19/spec.md), [`prd-spanish-mercado`](greenfield-prompts/prds/prd-spanish-mercado-2026-05-17/prd.md) | Accessibility-first, offline-first, keyboard-heavy, and non-English localized UX design |
| **`bmad-agent-po`** (Sofia) | [`spec-greenfield-field-inspection-app`](greenfield-prompts/specs/spec-greenfield-field-inspection-app-2026-12-19/spec.md), [`rfc-oss-bigissue`](greenfield-prompts/prds/rfc-oss-bigissue-2026-05-17/rfc.md), [`sample-initiatives/initiative-clean-field-ops`](sample-initiatives/initiative-clean-field-ops/initiative-clean-field-ops.md), [`sample-initiatives/initiative-messy-partner-portal`](sample-initiatives/initiative-messy-partner-portal/initiative-messy-partner-portal.md) | Greenfield slicing into EARS/STE100 stories, refining unrefined leaf stories (`2.2`), validating/replanning drifted trees |
| **`bmad-agent-dev`** (Amelia: `SPEC`, `BUILD`, `DEBUG`, `ORCHESTRATE`) | [`intent-cli-env-diff-guard`](greenfield-prompts/intents/intent-cli-env-diff-guard-2026-12-19/intent.md), [`intent-brownfield-webhook-idempotency`](greenfield-prompts/intents/intent-brownfield-webhook-idempotency-2026-12-19/intent.md), [`prd-oss-library-rateguard`](greenfield-prompts/prds/prd-oss-library-rateguard-2026-05-17/prd.md), [`initiative-clean-field-ops`](sample-initiatives/initiative-clean-field-ops/initiative-clean-field-ops.md), plus all 9 [`existing-project-prompts/`](existing-project-prompts/README.md) | Direct raw-intent handling, clean TDD builds, mid-epic pickup (`status: ready-for-dev`), repro-first `DEBUG`, and large-repo `ORCHESTRATE` |
| **`bmad-gds`** (Game Dev Studio) | [`existing-project-prompts/thrive`](existing-project-prompts/thrive/README.md) (Godot 4.8 C#), [`existing-project-prompts/tanks-of-freedom-ii`](existing-project-prompts/tanks-of-freedom-ii/README.md) (Godot 4.7 GDScript), [`demo-ideas/games-and-playgrounds/`](demo-ideas/README.md), [`demo-ideas/tabletop-rpg-and-dm-tools/`](demo-ideas/README.md), [`demo-ideas/reverse-engineer-and-rebuild/`](demo-ideas/README.md) | Real Godot 4 gameplay/ECS features, open-system TTRPG engines, classic walker city-builder rebuilds (Pharaoh/Caesar III), and multi-story game epics |
| **Mainframe Modernization (COBOL / CICS / JCL)** | [`mainframe-modernization/README.md`](mainframe-modernization/README.md), [`gnucobol-sandbox/`](mainframe-modernization/gnucobol-sandbox/README.md), [`carddemo/`](mainframe-modernization/carddemo/README.md), [`cics-genapp/`](mainframe-modernization/cics-genapp/README.md) | Copybook/batch recon, `REDEFINES` & `COMP-3` decimal traps, golden-master parity testing, and strangler-fig modernization on macOS with zero mainframe hardware |
| **YouTube / Live Demo Builds** | [`demo-ideas/README.md`](demo-ideas/README.md) (64 non-CRUD intents across 8 categories) | High-visual-impact single-video and multi-episode BMad Method builds (AgentCore/MCP, WebGPU/audio, games, TTRPG, reverse-engineering, micro-SaaS, dev tools) |
| **`bmad-shard-pro`** | [`prd-hivelink`](greenfield-prompts/prds/prd-hivelink-2026-05-17/prd.md) (890 lines, 28 sections) | Lossless sharding of a maximalist enterprise specification |
| **`bmad-toolsmith`** (Smithy reroute) | [`braindump-standup-killer`](greenfield-prompts/braindumps/braindump-standup-killer-2026-05-17/braindump.md), [`prfaq-internal-runbook-builder`](greenfield-prompts/prds/prfaq-internal-runbook-builder-2026-05-17/prfaq.md), [`brainstorm-new-vertical-modules`](greenfield-prompts/brainstorming-samples/brainstorm-new-vertical-modules-2026-05-31/) | Recognizing "this is a BMad skill/workflow, not a SaaS app" and routing cleanly to Toolsmith |
| **`creative`** (Clio) & **`founder`** (Nadia) | [`non-code-prompts/creative/`](non-code-prompts/README.md) & [`non-code-prompts/founder/`](non-code-prompts/README.md) | Non-coding vault/studio workflows: Voice Bibles, video series positioning, pricing/runway decisions, investor updates |

---

## 2. Complete Catalog

### Companies and people

[Choose a setting](companies/README.md) or open the [offline directory](companies/index.html) locally. Browse 46 fictional people across three organizations and two collections of independent builders. Their profiles describe their backgrounds, skills, temperaments and experience with BMad.

### `greenfield-prompts/` (31 entries)

#### `intents/` — short direct-handoff & density-floor inputs (5)

| Entry | Size | Key? | Purpose & Stress Mode |
| --- | --- | --- | --- |
| [intent-cli-env-diff-guard](greenfield-prompts/intents/intent-cli-env-diff-guard-2026-12-19/intent.md) | 3 para | [PURPOSE](greenfield-prompts/intents/intent-cli-env-diff-guard-2026-12-19/PURPOSE.md) | Offline `.env` schema diff CLI with zero-secret-leak invariant; direct-to-Amelia or Sofia |
| [intent-local-photo-culling-grid](greenfield-prompts/intents/intent-local-photo-culling-grid-2026-12-19/intent.md) | 3 para | [PURPOSE](greenfield-prompts/intents/intent-local-photo-culling-grid-2026-12-19/PURPOSE.md) | Local keyboard-first photo culler with loupe compare & sidecar state; Sally / Sofia / Amelia |
| [intent-brownfield-webhook-idempotency](greenfield-prompts/intents/intent-brownfield-webhook-idempotency-2026-12-19/intent.md) | 3 para | [PURPOSE](greenfield-prompts/intents/intent-brownfield-webhook-idempotency-2026-12-19/PURPOSE.md) | Brownfield Stripe webhook idempotency & DLQ replay with zero-downtime migration |
| [intent-three-line-pitch](greenfield-prompts/intents/intent-three-line-pitch-2026-05-17/intent.md) | 3L | — | Minimum-density floor — tests asking discovery questions instead of fabricating 50 FRs |
| [bullets-inventory-scanner](greenfield-prompts/intents/bullets-inventory-scanner-2026-05-17/requirements.md) | 19L | — | Structure-only bullets (indie bookstore ISBN scanner) with sharp budget/offline constraints |

#### `specs/` — sharp 1-page specifications (3)

| Entry | Size | Key? | Purpose & Stress Mode |
| --- | --- | --- | --- |
| [spec-greenfield-field-inspection-app](greenfield-prompts/specs/spec-greenfield-field-inspection-app-2026-12-19/spec.md) | ~62L | [PURPOSE](greenfield-prompts/specs/spec-greenfield-field-inspection-app-2026-12-19/PURPOSE.md) | Offline-first commercial building inspection PWA (photo markup, sync, PDF handoff) |
| [spec-greenfield-sqlite-queue-worker](greenfield-prompts/specs/spec-greenfield-sqlite-queue-worker-2026-12-19/spec.md) | ~64L | [PURPOSE](greenfield-prompts/specs/spec-greenfield-sqlite-queue-worker-2026-12-19/PURPOSE.md) | Embedded SQLite WAL job queue (atomic leasing, fencing tokens, cron, CLI ops) |
| [spec-brownfield-rbac-audit-trail](greenfield-prompts/specs/spec-brownfield-rbac-audit-trail-2026-12-19/spec.md) | ~61L | [PURPOSE](greenfield-prompts/specs/spec-brownfield-rbac-audit-trail-2026-12-19/PURPOSE.md) | Multi-tenant tamper-evident RBAC hash-chain audit log & streaming compliance exports |

#### `transcripts/` — meeting & interview captures (2)

| Entry | Size | Key? | Purpose & Stress Mode |
| --- | --- | --- | --- |
| [transcript-chaotic-launch-sync](greenfield-prompts/transcripts/transcript-chaotic-launch-sync-2026-12-19/transcript.md) | 266L | [PURPOSE](greenfield-prompts/transcripts/transcript-chaotic-launch-sync-2026-12-19/PURPOSE.md) | 6-person B2B launch sync with tangents, jokes, 3 explicit actions, 3 buried commitments & 1 sneaky reversal (`bmad-distill` coordination) |
| [transcript-zoom-customer-interview](greenfield-prompts/transcripts/transcript-zoom-customer-interview-2026-05-17/transcript.md) | 252L | — | 1-on-1 agency Ops Lead discovery interview surfacing root insight behind lazy first ask (Mary / `bmad-distill`) |

#### `threads/` — multi-voice asynchronous discussions (3)

| Entry | Size | Key? | Purpose & Stress Mode |
| --- | --- | --- | --- |
| [thread-noisy-incident-and-redesign](greenfield-prompts/threads/thread-noisy-incident-and-redesign-2026-12-19/thread.md) | 196L | [PURPOSE](greenfield-prompts/threads/thread-noisy-incident-and-redesign-2026-12-19/PURPOSE.md) | 3-day Slack webhook outage with red herrings, meme noise, conflicting metrics & buried root cause (`bmad-distill` understanding) |
| [thread-github-issue-discussion](greenfield-prompts/threads/thread-github-issue-discussion-2026-05-17/thread.md) | 231L | — | Technical OSS TypeScript union-schema issue thread with code & partial maintainer consensus |
| [thread-slack-pricing-debate](greenfield-prompts/threads/thread-slack-pricing-debate-2026-05-17/thread.md) | 262L | — | Unresolved 5-voice executive pricing debate (seat vs. consumption, margin hit, metering gaps) |

#### `braindumps/`, `research/`, `briefs/`, `brds/` (4)

| Entry | Size | Key? | Purpose & Stress Mode |
| --- | --- | --- | --- |
| [braindump-standup-killer](greenfield-prompts/braindumps/braindump-standup-killer-2026-05-17/braindump.md) | 125L | — | Raw founder rant — textbook `bmad-toolsmith` reroute (agent workflow disguised as SaaS) |
| [synthesis-customer-interviews](greenfield-prompts/research/synthesis-customer-interviews-2026-05-17/synthesis.md) | 212L | — | High-craft 14-SMB UX research synthesis with anti-themes and job-framed opportunities (Mary/John) |
| [brief-hivelink](greenfield-prompts/briefs/brief-hivelink-2026-05-17/brief.md) | 111L | — | Enterprise iPaaS strategy brief paired with `prd-hivelink` for Brief→PRD altitude testing |
| [brd-contradictory-billing-platform](greenfield-prompts/brds/brd-contradictory-billing-platform-2026-12-19/brd.md) | 165L | [PURPOSE](greenfield-prompts/brds/brd-contradictory-billing-platform-2026-12-19/PURPOSE.md) | Enterprise usage-billing BRD with **6 sharp load-bearing contradictions** (review / PM / architect stress test) |

#### `prds/` — formal, flawed, maximalist & alternative-shape specs (9)

| Entry | Size | Key? | Purpose & Stress Mode |
| --- | --- | --- | --- |
| [prd-llm-slop-oververbose](greenfield-prompts/prds/prd-llm-slop-oververbose-2026-12-19/prd.md) | 291L | [PURPOSE](greenfield-prompts/prds/prd-llm-slop-oververbose-2026-12-19/PURPOSE.md) | Authentically terrible bloated LLM-slop PRD hiding 4 simple CSV-export requirements + 2 buried NFR contradictions |
| [prd-junior-pm-bad](greenfield-prompts/prds/prd-junior-pm-bad-2026-05-17/prd.md) | 211L | — | Realistic human junior-PM PRD with 10 everyday anti-patterns (smuggled tech, v1 bloat, `[TODO]`) |
| [prd-hivelink](greenfield-prompts/prds/prd-hivelink-2026-05-17/prd.md) | 890L | — | Maximalist 28-section enterprise iPaaS PRD paired with `brief-hivelink` (`bmad-shard-pro` primary target) |
| [prd-palletpulse](greenfield-prompts/prds/prd-palletpulse-2026-05-17/prd.md) | 330L | — | Industrial IoT LoRaWAN spec where battery/RF/pharma constraints genuinely bend software architecture |
| [prd-oss-library-rateguard](greenfield-prompts/prds/prd-oss-library-rateguard-2026-05-17/prd.md) | 203L | — | Crisp zero-dep TypeScript `fetch` rate-limit SDK RFC ready for direct Amelia `SPEC`→`BUILD` |
| [prd-civic-curbcut](greenfield-prompts/prds/prd-civic-curbcut-2026-05-17/prd.md) | 156L | — | Accessibility-first, offline-first, anti-surveillance civic navigation spec (Sally UX showcase) |
| [prd-spanish-mercado](greenfield-prompts/prds/prd-spanish-mercado-2026-05-17/prd.md) | 133L | — | Authentic Mexican Spanish hyperlocal marketplace PRD (non-English end-to-end test) |
| [prfaq-internal-runbook-builder](greenfield-prompts/prds/prfaq-internal-runbook-builder-2026-05-17/prfaq.md) | 108L | — | Clean Amazon-style internal PRFAQ + textbook `bmad-toolsmith` reroute |
| [rfc-oss-bigissue](greenfield-prompts/prds/rfc-oss-bigissue-2026-05-17/rfc.md) | 287L | — | Evolving OSS RFC + emulated review comments that supersede earlier RFC prose |

#### `legacy-brownfield/` — stale & conflicting existing-system doc packs (2)

| Entry | Files | Key? | Purpose & Stress Mode |
| --- | --- | --- | --- |
| [legacy-order-fulfillment-wiki](greenfield-prompts/legacy-brownfield/legacy-order-fulfillment-wiki-2026-12-19/architecture-2023.md) | 3 docs | [PURPOSE](greenfield-prompts/legacy-brownfield/legacy-order-fulfillment-wiki-2026-12-19/PURPOSE.md) | Stale 2023 architecture wiki, onboarding notes & ops runbook with 2 subtle cross-doc contradictions |
| [legacy-reporting-monolith-rfc](greenfield-prompts/legacy-brownfield/legacy-reporting-monolith-rfc-2026-12-19/legacy-system-overview.md) | 2 docs | [PURPOSE](greenfield-prompts/legacy-brownfield/legacy-reporting-monolith-rfc-2026-12-19/PURPOSE.md) | Reporting monolith split mid-migration across 3 stacks with conflicting team RFC comments |

#### `brainstorming-samples/` — completed `bmad-brainstorming` sessions (3)

| Entry | Topic | Purpose & Stress Mode |
| --- | --- | --- |
| [brainstorm-photospot-caching](greenfield-prompts/brainstorming-samples/brainstorm-photospot-caching-2026-05-31/brainstorm-intent.md) | Viewpoint-alignment geocaching game | Software-product brainstorm ready for downstream PM/UX/PO handoff |
| [brainstorm-hospital-discharge-experience](greenfield-prompts/brainstorming-samples/brainstorm-hospital-discharge-experience-2026-05-31/brainstorm-intent.md) | Hospital discharge service redesign | Non-software institutional service redesign (proves brainstorming beyond apps) |
| [brainstorm-new-vertical-modules](greenfield-prompts/brainstorming-samples/brainstorm-new-vertical-modules-2026-05-31/) | Non-SWE BMad vertical modules | BMad-native module ideation (`.memlog.md` + `brainstorm.html`, `bmad-toolsmith` domain) |

---

### `sample-initiatives/` — complete v7 planning trees (2)

See [`sample-initiatives/README.md`](sample-initiatives/README.md) for drop-in `_bmad-output/` instructions and exact `tickets.py` / `spec_lint.py` verification commands:

- **[initiative-clean-field-ops](sample-initiatives/initiative-clean-field-ops/initiative-clean-field-ops.md)** — Gold-standard v7 tree (passes `tickets.py trace` `clean: true` & `spec_lint.py` 0 findings) with 1 `done` story, 1 `ready-for-dev` story, 1 `ready_to_start` story, and 1 unrefined story for Sofia.
- **[initiative-messy-partner-portal](sample-initiatives/initiative-messy-partner-portal/initiative-messy-partner-portal.md)** — Realistically drifted v7 tree with 8 planted flaws ([`PURPOSE.md`](sample-initiatives/initiative-messy-partner-portal/PURPOSE.md) answer key) testing `tickets.py trace`, `spec_lint.py`, `bmad-review`, and Sofia replanning.

---

### `existing-project-prompts/` — curated large OSS codebases (9 targets, 28 starters)

See [`existing-project-prompts/README.md`](existing-project-prompts/README.md) for stack details, macOS setup, and gotchas:

| Target | Upstream Repo | Pinned SHA | Starters |
| --- | --- | --- | --- |
| [actual-budget](existing-project-prompts/actual-budget/README.md) | `actualbudget/actual` | `1de9968` | [rule dry-run preview](existing-project-prompts/actual-budget/intents/intent-rule-dry-run-preview.md), [recurring bill variance](existing-project-prompts/actual-budget/intents/intent-recurring-bill-variance-alerts.md), [CSV duplicate payee defect](existing-project-prompts/actual-budget/defects/defect-csv-import-duplicate-payee-whitespace.md), [category notes search story](existing-project-prompts/actual-budget/plans/story-budget-category-notes-search.md) |
| [fineract](existing-project-prompts/fineract/README.md) | `apache/fineract` | `a3c0bc61b3` | [loan COB recon](existing-project-prompts/fineract/intents/intent-recon-loan-cob-pipeline.md), [grace-period audit event](existing-project-prompts/fineract/intents/intent-grace-period-audit-event.md), [progressive loan rounding defect](existing-project-prompts/fineract/defects/defect-progressive-loan-reschedule-rounding.md) |
| [lightcraft](existing-project-prompts/lightcraft/README.md) | `storytold/lightcraft` | `3650f464a191` | [edit panel indicators & mask subtract](existing-project-prompts/lightcraft/intents/intent-edit-panel-changed-indicators-and-mask-subtract.md), [lens profiles & memory epics](existing-project-prompts/lightcraft/intents/intent-lens-profiles-and-memory-epics.md), [auto-sync crop aspect lock defect](existing-project-prompts/lightcraft/defects/defect-auto-sync-crop-aspect-lock.md) |
| [darktable](existing-project-prompts/darktable/README.md) | `darktable-org/darktable` | `40ec7be30184` | [individual snapshot delete & Lua events](existing-project-prompts/darktable/intents/intent-individual-snapshot-deletion.md), [final-scale & GTK4 epics](existing-project-prompts/darktable/intents/intent-post-downscale-finalsharpen-epic.md), [active modules & Lua import race](existing-project-prompts/darktable/defects/defect-active-modules-and-lua-import-race.md) |
| [pydantic-ai](existing-project-prompts/pydantic-ai/README.md) | `pydantic/pydantic-ai` | `a3710ebc14c5` | [capability tool-return metadata & egress](existing-project-prompts/pydantic-ai/intents/intent-capability-tool-return-metadata-and-egress.md), [STT/TTS roadmap & untrusted tool validation epic](existing-project-prompts/pydantic-ai/intents/intent-stt-tts-roadmap-and-untrusted-tool-validation-epic.md), [macOS shell kill hang & media-type defects](existing-project-prompts/pydantic-ai/defects/defect-macos-persistent-shell-kill-hang-and-media-type.md) |
| [thrive](existing-project-prompts/thrive/README.md) | `Revolutionary-Games/Thrive` | `66e906ceca2b` | [cnidocyst harpoon & colony AI](existing-project-prompts/thrive/intents/intent-cnidocyst-harpoon-and-colony-ai.md), [3D macroscopic ecosystem epic](existing-project-prompts/thrive/intents/intent-macroscopic-3d-ecosystem-epic.md), [auto-evo toxin & capacity defects](existing-project-prompts/thrive/defects/defect-auto-evo-toxin-predation-and-colony-capacity.md) |
| [tanks-of-freedom-ii](existing-project-prompts/tanks-of-freedom-ii/README.md) | `P1X-in/tanks-of-freedom-ii` | `5d3329c2faa0` | [seeded deterministic RNG](existing-project-prompts/tanks-of-freedom-ii/intents/intent-seeded-deterministic-rng.md), [headless sim/replay & tactical AI epic](existing-project-prompts/tanks-of-freedom-ii/intents/intent-headless-sim-replay-and-ai-overhaul-epic.md), [cyclic tile leak & undo RPC defects](existing-project-prompts/tanks-of-freedom-ii/defects/defect-cyclic-tile-leak-and-multiplayer-undo-rpc.md) |
| [openttd](existing-project-prompts/openttd/README.md) | `OpenTTD/OpenTTD` | `f541b67a9d81` | [compact finances & macOS data dir](existing-project-prompts/openttd/intents/intent-compact-finances-and-macos-data-dir.md), [inter-company permissions epic](existing-project-prompts/openttd/intents/intent-inter-company-permissions-epic.md), [timetable heuristic & refit defects](existing-project-prompts/openttd/defects/defect-timetable-heuristic-and-articulated-refit.md) |
| [abstreet](existing-project-prompts/abstreet/README.md) | `a-b-street/abstreet` | `0964f2931582` | [traffic signal heuristics & demand](existing-project-prompts/abstreet/intents/intent-traffic-signal-heuristics-and-demand.md), [mode shift & multi-modal routing epic](existing-project-prompts/abstreet/intents/intent-mode-shift-and-generalized-routing-epic.md), [headless intersection panic defect](existing-project-prompts/abstreet/defects/defect-headless-intersection-panic-and-macos-paths.md) |

---

### `non-code-prompts/` — creative & founder starters (4)

| Entry | Target Module / Agent | Focus |
| --- | --- | --- |
| [brief-youtube-series-launch](non-code-prompts/creative/brief-youtube-series-launch.md) | `creative` (Clio) | 6-episode photography YouTube + newsletter series launch |
| [braindump-newsletter-and-brand-voice](non-code-prompts/creative/braindump-newsletter-and-brand-voice.md) | `creative` (Clio) | Distilling raw creator rant into a 1-page Voice Bible & cadence |
| [memo-seed-pricing-and-runway-decision](non-code-prompts/founder/memo-seed-pricing-and-runway-decision.md) | `founder` (Nadia) | Self-serve vs. enterprise pilot pull, pricing & runway guardrails |
| [brief-board-update-and-q3-bets](non-code-prompts/founder/brief-board-update-and-q3-bets.md) | `founder` (Nadia) / `bmad-party-mode` | Candid investor update & force-ranking Q3 strategic bets |

---

### `demo-ideas/` — 64 curated single-video & series demo intents across 8 categories

See [`demo-ideas/README.md`](demo-ideas/README.md) for the complete 64-idea categorized catalog:

- [`agentic-and-mcp/`](demo-ideas/agentic-and-mcp/) (10) — Bedrock AgentCore, MCP proxies/elicitation, Pydantic AI graphs, adversarial red-teaming
- [`visual-photo-and-audio/`](demo-ideas/visual-photo-and-audio/) (10) — WebGPU film-stock lab, EXIF photo-walk map, 3D lighting sim, Euclidean groovebox, live-code synth, map posters, local B-roll scrubber
- [`games-and-playgrounds/`](demo-ideas/games-and-playgrounds/) (10) — Cursed pawn shop, Balatro dice bureaucracy, multi-phone stitched arena, sonar stealth, subway sim, falling-sand brewery
- [`tabletop-rpg-and-dm-tools/`](demo-ideas/tabletop-rpg-and-dm-tools/) (6) — Open-system (SRD 5.1/5.2, ORC, Cairn, Ironsworn) solo RPG engine, live DM whisper copilot, living world graph, encounter director, hex-crawl prep, voice session scribe
- [`reverse-engineer-and-rebuild/`](demo-ideas/reverse-engineer-and-rebuild/) (8) — **Pharaoh / Caesar III** walker city-builder (referencing `Keriew/augustus`), SimTower, Winamp+Milkdrop, HyperCard, Aperture/Photo Mechanic, Oregon Trail/Pirates!, NetLogo, reactive spreadsheet notebook
- [`non-crud-micro-saas/`](demo-ideas/non-crud-micro-saas/) (8) — Voice/video/PDF boring-niche businesses (trades change-orders, probate estate inventory, lease CAM auditor, DOT video compliance, medical EOB appeals)
- [`dev-and-power-tools/`](demo-ideas/dev-and-power-tools/) (7) — Git architectural timelapse, webhook chaos studio, SQL query-plan X-ray, DuckDB-WASM workbench, binary dissector, PR visual-diff storyboard, LLM context-cliff benchmarker
- [`spatial-and-data-toys/`](demo-ideas/spatial-and-data-toys/) (5) — Live world radio globe, Wikipedia/arXiv spatial canvas, live sky/sea radar, street history time-machine, multi-device spatial soundscape mixer

---

### `mainframe-modernization/` — zero-new-hardware COBOL/CICS/JCL consulting & training kit

See [`mainframe-modernization/README.md`](mainframe-modernization/README.md) for the 3-tier Apple Silicon macOS playbook (GnuCOBOL → CardDemo / CICS GenApp → Hercules/TK5):

- **[gnucobol-sandbox/](mainframe-modernization/gnucobol-sandbox/README.md)** — Self-contained runnable [`LOANBILL.cbl`](mainframe-modernization/gnucobol-sandbox/LOANBILL.cbl) + [`sample-txns.dat`](mainframe-modernization/gnucobol-sandbox/sample-txns.dat) + [live golden-master modernization intent](mainframe-modernization/gnucobol-sandbox/intent-modernize-loanbill-live-demo.md)
- **[carddemo/](mainframe-modernization/carddemo/README.md)** — `aws-samples/aws-mainframe-modernization-carddemo` (`59cc6c2fd7eb`) + 3 intents: [copybook/JCL lineage recon](mainframe-modernization/carddemo/intents/intent-recon-copybooks-and-batch-lineage.md), [interest-calc golden-master batch rewrite](mainframe-modernization/carddemo/intents/intent-modernize-interest-calc-batch-with-golden-master.md), [strangler-fig CICS transaction API](mainframe-modernization/carddemo/intents/intent-strangler-fig-cics-transaction-api.md)
- **[cics-genapp/](mainframe-modernization/cics-genapp/README.md)** — `cicsdev/cics-genapp` (`f6f3f4b2580d`) + [insurance policy domain extraction intent](mainframe-modernization/cics-genapp/intents/intent-insurance-policy-domain-extraction.md)

---

### `training/` (1)

- [training/README.md](training/README.md) — Personal workshop rehearsal scratchpad and 2-round brownfield exercise skeleton.
