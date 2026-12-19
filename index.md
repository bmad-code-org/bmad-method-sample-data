---
title: BMad Method Sample Data
purpose: Curated greenfield starters and brownfield large-codebase targets for testing BMad Method v7 skills and rehearsing workshops.
total_entries: 148
last_updated: 2026-12-19
---

# BMad Method Sample Data

A deliberate cross-section of real-shaped inputs and artifacts spanning the full BMad funnel. Each entry is hand-shaped to test something specific. The repo exists to:

1. **Test BMad skills against realistic inputs** at every density and shape (one-liner intents through 900-line approval-ceremony PRDs).
2. **Train downstream skills** (architecture, UX, ticketing) on the range of upstream artifacts they will actually receive.
3. **Validate the spec-kernel thesis** — does a five-field kernel carry enough signal for downstream, or is the full PRD wrapper irreducible?
4. **Demonstrate the BMad Method** publicly via case studies built end-to-end from selected entries.

## How the repo is organized

Folders are ordered roughly upstream to downstream along the BMad funnel.

| Folder | What lives here | Count |
|---|---|---|
| [`existing-project-prompts/`](existing-project-prompts/) | Curated large OSS targets (`README.md` clone/worktree instructions + target-specific `intents/`, `defects/`, `plans/`) | 11 targets (34 starters) |
| [`non-code-prompts/`](non-code-prompts/) | Starters for `core`, `creative` (Clio), and `founder` (Nadia) in non-coding repos (`creative/`, `founder/`) | 4 |
| [`greenfield-prompts/intents/`](greenfield-prompts/intents/) | Minimum-density greenfield inputs: one-liner intents, tweets, SMS-style threads, bullet-list-only requirements, README stubs | 7 |
| [`greenfield-prompts/braindumps/`](greenfield-prompts/braindumps/) | Founder-energy raw inputs: rants, urgency memos, stealth blog posts, shower-thought streams, multi-day chat dumps, customer-coffee post-mortems | 9 |
| [`greenfield-prompts/transcripts/`](greenfield-prompts/transcripts/) | Verbal-source captures: voice memos, Loom-style narrations, scribed meeting notes, podcast monologues, Zoom interviews, walking-meeting two-voice transcripts | 6 |
| [`greenfield-prompts/threads/`](greenfield-prompts/threads/) | Multi-voice conversation captures: Slack threads, email threads, X/Twitter threads, GitHub issue discussions | 6 |
| [`greenfield-prompts/research/`](greenfield-prompts/research/) | Research outputs feeding the PRD altitude: customer-interview synthesis, market analysis | 1 |
| [`greenfield-prompts/brds/`](greenfield-prompts/brds/) | Business Requirements Documents — corporate-style "the system shall" docs, light on product framing | 6 |
| [`greenfield-prompts/briefs/`](greenfield-prompts/briefs/) | Product briefs (one altitude above PRDs); standalone briefs and brief→PRD pairs | 6 |
| [`greenfield-prompts/prds/`](greenfield-prompts/prds/) | Formal product specifications at the PRD altitude: PRDs, PRFAQs, OSS RFCs, JTBD job-stories specs | 53 |
| [`greenfield-prompts/brainstorming-samples/`](greenfield-prompts/brainstorming-samples/) | Completed `bmad-brainstorming` sessions — intent + full HTML output — across consumer products, services, and BMad ecosystem topics | 8 |
| [`training/`](training/) | Personal workshop rehearsal outlines and 2-round brownfield exercise notes | 1 |
| [`legacy/bmad-spec-kernel/`](legacy/bmad-spec-kernel/) | *(Legacy v6-era reference)* Pre-written five-field Spec kernels — clean exemplars and deliberate violation studies | 8 |

Density spectrum across the corpus: **3 lines** (one-liner intent, three-line pitch) to **890 lines** (HiveLink maximalist PRD). Median ~130 lines.

## Quick stats

| Metric | Value |
|---|---|
| Total entries (active) | 110 |
| Languages represented | English (primary), Spanish (1 PRD) |
| Entries with planted Spec Law violations, contradictions, or hallucinations | 10 |
| Brief→PRD altitude-fidelity pairs | 2 (PomodoroLite, HiveLink) |
| Demo-worthy build-and-publish candidates | 12 (flagged in catalog) |
| AI-native products | 6 |
| AI as primary feature | 7 |

---

## How to use this corpus for v7 skill testing

| v7 Skill / Agent | Recommended inputs |
|---|---|
| **bmad-forge-idea** / **bmad-brainstorming** | `intents/`, `braindumps/`, and `brainstorming-samples/` for pressure-testing raw ideas or ideating across non-software and software domains |
| **bmad-distill** | `transcripts/`, `threads/`, `brds/`, and maximalist `prds/` (`prd-hivelink`, `prd-medivault`) — lossless distillation from messy or bloated sources |
| **bmad-agent-analyst** (Mary) | `braindumps/`, `transcripts/`, `threads/`, `research/`, and `briefs/` — research synthesis and product briefs |
| **bmad-agent-pm** (John) | `briefs/` and `brds/` as PRD inputs; `prds/prfaq-*` for PRFAQ runs; `prds/prd-junior-pm-bad-*`, `briefs/brief-quiet-social-*`, `briefs/brief-llm-fitness-platform-*`, `brds/brd-hr-onboarding-revamp-*`, and `brds/brd-compliance-audit-trail-*` for critique/validation |
| **bmad-agent-po** (Sofia) | Any greenfield `intents/`, `briefs/`, `prds/`, or `existing-project-prompts/*/intents/` — turn raw or formal inputs into v7 initiatives, epics, and EARS/STE100 stories |
| **bmad-agent-ux-designer** (Sally) | `briefs/` and `prds/` (`prd-plantsona`, `prd-craftcircle`, `prd-echocraft`) or `existing-project-prompts/actual-budget/intents/` for UX design |
| **bmad-agent-architect** (Winston) | `prds/` (`prd-aurora-migration`, `prd-hivelink`, `prd-palletpulse`) or `existing-project-prompts/actual-budget/` and `existing-project-prompts/fineract/` |
| **bmad-creative-agent-director** (Clio) / **bmad-founder-agent-advisor** (Nadia) | `non-code-prompts/creative/` and `non-code-prompts/founder/` — voice bibles, series launches, pricing/runway decisions, and investor updates |
| **bmad-gds** (Game Dev Studio) | `existing-project-prompts/thrive/` (Godot 4.8 C#), `existing-project-prompts/tanks-of-freedom-ii/` (Godot 4.7 GDScript), `greenfield-prompts/prds/prd-echocraft-*` |
| **bmad-agent-dev** (Amelia — `SPEC`, `BUILD`, `DEBUG`, `ORCHESTRATE`) | `existing-project-prompts/actual-budget/` (`intents/`, `defects/`, `plans/`), `existing-project-prompts/fineract/`, or lean greenfield `prds/prd-pomodorolite-*` |
| **bmad-deep-recon** / **bmad-project-context** | `existing-project-prompts/actual-budget/` and `existing-project-prompts/fineract/` (`intent-recon-loan-cob-pipeline.md`) for real large-codebase recon and `AGENTS.md` onboarding |
| **bmad-review** / **bmad-code-review** | `prds/prd-junior-pm-bad-*`, `briefs/brief-quiet-social-*`, and code built from `existing-project-prompts/actual-budget/plans/` |
| **bmad-shard-pro** | Maximalist `prds/prd-hivelink-*`, `prds/prd-medivault-*` — document sharding targets |
| **bmad-toolsmith** (Smithy) | See the "BMad-toolsmith reroute candidates" section below — entries whose described product is actually a BMad skill, agent, or workflow in disguise |

---

## Catalog — existing-project targets

### `existing-project-prompts/` — curated large OSS codebases (11 targets, 34 starters)

| Target | Upstream Repo | Pinned SHA | Starters |
|---|---|---|---|
| [actual-budget](existing-project-prompts/actual-budget/README.md) | `actualbudget/actual` | `1de9968` | [rule dry-run preview](existing-project-prompts/actual-budget/intents/intent-rule-dry-run-preview.md), [recurring bill variance](existing-project-prompts/actual-budget/intents/intent-recurring-bill-variance-alerts.md), [CSV duplicate payee defect](existing-project-prompts/actual-budget/defects/defect-csv-import-duplicate-payee-whitespace.md), [category notes search story](existing-project-prompts/actual-budget/plans/story-budget-category-notes-search.md) |
| [fineract](existing-project-prompts/fineract/README.md) | `apache/fineract` | `a3c0bc61b3` | [loan COB recon](existing-project-prompts/fineract/intents/intent-recon-loan-cob-pipeline.md), [grace-period audit event](existing-project-prompts/fineract/intents/intent-grace-period-audit-event.md), [progressive loan rounding defect](existing-project-prompts/fineract/defects/defect-progressive-loan-reschedule-rounding.md) |
| [lightcraft](existing-project-prompts/lightcraft/README.md) | `storytold/lightcraft` | `3650f464a191` | [edit panel indicators & mask subtract](existing-project-prompts/lightcraft/intents/intent-edit-panel-changed-indicators-and-mask-subtract.md), [lens profiles & memory epics](existing-project-prompts/lightcraft/intents/intent-lens-profiles-and-memory-epics.md), [auto-sync crop aspect lock defect](existing-project-prompts/lightcraft/defects/defect-auto-sync-crop-aspect-lock.md) |
| [darktable](existing-project-prompts/darktable/README.md) | `darktable-org/darktable` | `40ec7be30184` | [individual snapshot delete & Lua events](existing-project-prompts/darktable/intents/intent-individual-snapshot-deletion.md), [final-scale & GTK4 epics](existing-project-prompts/darktable/intents/intent-post-downscale-finalsharpen-epic.md), [active modules & Lua import race](existing-project-prompts/darktable/defects/defect-active-modules-and-lua-import-race.md) |
| [openhands](existing-project-prompts/openhands/README.md) | `OpenHands/OpenHands` | `ef8cc0d4707a` | [factory time-series metric cards](existing-project-prompts/openhands/intents/intent-factory-time-series-metric-cards.md), [canvas extensions & resources epic](existing-project-prompts/openhands/intents/intent-canvas-extensions-epic.md), [automation launch missing fields defect](existing-project-prompts/openhands/defects/defect-automation-launch-missing-required-fields.md) |
| [openhands-sdk](existing-project-prompts/openhands-sdk/README.md) | `OpenHands/software-agent-sdk` | `e677905b39d1` | [extensible goal loop & MCP pinning](existing-project-prompts/openhands-sdk/intents/intent-extensible-goal-loop-and-mcp-pinning.md), [streaming wire/durable & MCP 2.x epic](existing-project-prompts/openhands-sdk/intents/intent-streaming-event-record-and-acp-parity-epic.md), [trajectory export truncation defect](existing-project-prompts/openhands-sdk/defects/defect-trajectory-export-truncation-and-streaming-errors.md) |
| [opencode](existing-project-prompts/opencode/README.md) | `anomalyco/opencode` | `509e814fbf9e` | [`opencode run --parent` & image budget](existing-project-prompts/opencode/intents/intent-cli-run-parent-session.md), [sandboxing & permissions epic](existing-project-prompts/opencode/intents/intent-execution-sandboxing-and-permissions-epic.md), [PATCH project canonical path defect](existing-project-prompts/opencode/defects/defect-patch-project-unvalidated-canonical-path.md) |
| [thrive](existing-project-prompts/thrive/README.md) | `Revolutionary-Games/Thrive` | `66e906ceca2b` | [cnidocyst harpoon & colony AI](existing-project-prompts/thrive/intents/intent-cnidocyst-harpoon-and-colony-ai.md), [3D macroscopic ecosystem epic](existing-project-prompts/thrive/intents/intent-macroscopic-3d-ecosystem-epic.md), [auto-evo toxin & capacity defects](existing-project-prompts/thrive/defects/defect-auto-evo-toxin-predation-and-colony-capacity.md) |
| [tanks-of-freedom-ii](existing-project-prompts/tanks-of-freedom-ii/README.md) | `P1X-in/tanks-of-freedom-ii` | `5d3329c2faa0` | [seeded deterministic RNG](existing-project-prompts/tanks-of-freedom-ii/intents/intent-seeded-deterministic-rng.md), [headless sim/replay & tactical AI epic](existing-project-prompts/tanks-of-freedom-ii/intents/intent-headless-sim-replay-and-ai-overhaul-epic.md), [cyclic tile leak & undo RPC defects](existing-project-prompts/tanks-of-freedom-ii/defects/defect-cyclic-tile-leak-and-multiplayer-undo-rpc.md) |
| [openttd](existing-project-prompts/openttd/README.md) | `OpenTTD/OpenTTD` | `f541b67a9d81` | [compact finances & macOS data dir](existing-project-prompts/openttd/intents/intent-compact-finances-and-macos-data-dir.md), [inter-company permissions epic](existing-project-prompts/openttd/intents/intent-inter-company-permissions-epic.md), [timetable heuristic & refit defects](existing-project-prompts/openttd/defects/defect-timetable-heuristic-and-articulated-refit.md) |
| [abstreet](existing-project-prompts/abstreet/README.md) | `a-b-street/abstreet` | `0964f2931582` | [traffic signal heuristics & demand](existing-project-prompts/abstreet/intents/intent-traffic-signal-heuristics-and-demand.md), [mode shift & multi-modal routing epic](existing-project-prompts/abstreet/intents/intent-mode-shift-and-generalized-routing-epic.md), [headless intersection panic defect](existing-project-prompts/abstreet/defects/defect-headless-intersection-panic-and-macos-paths.md) |

### `non-code-prompts/` — creative & founder starters (4)

| Entry | Target Module / Agent | Focus |
|---|---|---|
| [brief-youtube-series-launch](non-code-prompts/creative/brief-youtube-series-launch.md) | `creative` (Clio) | 6-episode photography YouTube + newsletter series launch |
| [braindump-newsletter-and-brand-voice](non-code-prompts/creative/braindump-newsletter-and-brand-voice.md) | `creative` (Clio) | Distilling raw creator rant into a 1-page Voice Bible & cadence |
| [memo-seed-pricing-and-runway-decision](non-code-prompts/founder/memo-seed-pricing-and-runway-decision.md) | `founder` (Nadia) | Self-serve vs. enterprise pilot pull, pricing & runway guardrails |
| [brief-board-update-and-q3-bets](non-code-prompts/founder/brief-board-update-and-q3-bets.md) | `founder` (Nadia) / `bmad-party-mode` | Candid investor update & force-ranking Q3 strategic bets |

---

## Catalog — greenfield corpus

### `intents/` — minimum-density inputs (7)

| Entry | Lines | Notes |
|---|---|---|
| [intent-podcast-sync](greenfield-prompts/intents/intent-podcast-sync-2026-05-17/intent.md) | 3 | Single-sentence intent. Floor case — should bmad-spec block or distill? |
| [intent-tweet-i-want-to-build](greenfield-prompts/intents/intent-tweet-i-want-to-build-2026-05-17/intent.md) | 3 | Single tweet under 280 chars; "anyone want to build this with me" energy |
| [intent-three-line-pitch](greenfield-prompts/intents/intent-three-line-pitch-2026-05-17/intent.md) | 3 | Three-line elevator pitch (who/give/so-they-can) |
| [intent-text-to-cofounder](greenfield-prompts/intents/intent-text-to-cofounder-2026-05-17/intent.md) | 13 | SMS-style late-night text thread; product seed emerges via abbreviated dialogue |
| [bullets-inventory-scanner](greenfield-prompts/intents/bullets-inventory-scanner-2026-05-17/requirements.md) | 19 | 15 bullets, no prose. Tests "is structure alone enough?" |
| [kernel-rss-revival](greenfield-prompts/intents/kernel-rss-revival-2026-05-17/spec.md) | 58 | Pre-written five-field kernel with planted Spec Law violations (CAP-3 missing success, CAP-4 prescribes HOW, decorative constraint, partial Rule 5 violation) |
| [intent-readme-stub](greenfield-prompts/intents/intent-readme-stub-2026-05-17/README.md) | 68 | GitHub-README skeleton written BEFORE any code; pre-alpha self-test |

### `braindumps/` — founder-energy raw inputs (9)

| Entry | Lines | Notes |
|---|---|---|
| [braindump-shower-thought-monetization](greenfield-prompts/braindumps/braindump-shower-thought-monetization-2026-05-17/braindump.md) | 29 | One-thought-explodes shape; indie maker monetizing a free public API |
| [braindump-conference-hallway-idea](greenfield-prompts/braindumps/braindump-conference-hallway-idea-2026-05-17/braindump.md) | 74 | Excited, scattered phone notes after a SaaStr onboarding talk |
| [braindump-post-call-memo](greenfield-prompts/braindumps/braindump-post-call-memo-2026-05-17/memo.md) | 83 | Hot-take urgency memo after a customer call (renewal at stake) |
| [braindump-shelf-scanner](greenfield-prompts/braindumps/braindump-shelf-scanner-2026-05-17/braindump.md) | 97 | Shower-thought stream proposing a phone-camera bookshelf inventory |
| [braindump-after-customer-coffee](greenfield-prompts/braindumps/braindump-after-customer-coffee-2026-05-17/braindump.md) | 99 | Post-coffee braindump; load-bearing customer quotes + counter-hypothesis |
| [braindump-stealth-blog](greenfield-prompts/braindumps/braindump-stealth-blog-2026-05-17/blogpost.md) | 111 | Stealth blog post (essay form) proposing a forward-looking finance product |
| [braindump-standup-killer](greenfield-prompts/braindumps/braindump-standup-killer-2026-05-17/braindump.md) | 125 | Founder rant proposing an AI-async-standup tool. *Demo candidate.* |
| [braindump-2am-founder-rant](greenfield-prompts/braindumps/braindump-2am-founder-rant-2026-05-17/braindump.md) | 192 | Solo founder, 2am, after losing a customer; ALL CAPS bursts, contradictions, no clear ask |
| [braindump-discord-paste](greenfield-prompts/braindumps/braindump-discord-paste-2026-05-17/paste.md) | 257 | 5-day Discord thread converging on a snapshot/rollback feature |

### `transcripts/` — verbal-source captures (6)

| Entry | Lines | Notes |
|---|---|---|
| [transcript-podcast-monologue](greenfield-prompts/transcripts/transcript-podcast-monologue-2026-05-17/transcript.md) | 39 | 12-min solo-podcast monologue on therapist billing pain; filler words, stutters, timestamps |
| [notes-meeting-mobile](greenfield-prompts/transcripts/notes-meeting-mobile-2026-05-17/notes.md) | 117 | Scribed meeting notes from a mobile app v2 kickoff |
| [voicememo-dog-walk-route](greenfield-prompts/transcripts/voicememo-dog-walk-route-2026-05-17/voicememo.md) | 131 | Rambling voice memo with backtracks — dog-walk-route app idea |
| [braindump-loom-transcript](greenfield-prompts/transcripts/braindump-loom-transcript-2026-05-17/transcript.md) | 137 | Loom-style narration walking through a 1:1 manager tool sketch |
| [transcript-zoom-customer-interview](greenfield-prompts/transcripts/transcript-zoom-customer-interview-2026-05-17/transcript.md) | 252 | Otter-style Zoom interview with creative-agency Ops Lead on project handoffs; load-bearing quote + magic-wand reveal |
| [transcript-walking-meeting](greenfield-prompts/transcripts/transcript-walking-meeting-2026-05-17/transcript.md) | 297 | Two-voice walking transcript with `[wind]` / `[inaudible]` artifacts; Product vs Eng arguing whether to kill, sunset, or invest in Pulse Reports |

### `threads/` — multi-voice conversation captures (6)

| Entry | Lines | Notes |
|---|---|---|
| [thread-x-launchpad](greenfield-prompts/threads/thread-x-launchpad-2026-05-17/thread.md) | 158 | 30-tweet X/Twitter thread proposing an indie-hacker launch tool |
| [thread-pricing-page-rebuild](greenfield-prompts/threads/thread-pricing-page-rebuild-2026-05-17/thread.md) | 190 | Multi-voice Slack thread, decisions implicit, contradictions present |
| [thread-email-cancellation-feature](greenfield-prompts/threads/thread-email-cancellation-feature-2026-05-17/thread.md) | 195 | 7-email reply chain with accumulating `>` quotes; analytics platform losing a $96k account |
| [thread-github-issue-discussion](greenfield-prompts/threads/thread-github-issue-discussion-2026-05-17/thread.md) | 231 | 19-comment OSS issue thread on a data-validation library union-type ask; ends `needs-design` |
| [thread-email-roi-tool](greenfield-prompts/threads/thread-email-roi-tool-2026-05-17/thread.md) | 258 | 3-week email thread, 5 execs, ROI-calculator decision arc |
| [thread-slack-pricing-debate](greenfield-prompts/threads/thread-slack-pricing-debate-2026-05-17/thread.md) | 262 | 5-speaker Slack debate: seat-based vs consumption pricing for B2B observability; unresolved ending |

### `research/` — research outputs (1)

| Entry | Lines | Notes |
|---|---|---|
| [synthesis-customer-interviews](greenfield-prompts/research/synthesis-customer-interviews-2026-05-17/synthesis.md) | 212 | UX research synthesis from 14 small-business onboarding interviews |

### `bmad-spec-kernel/` — pre-written five-field kernels (8)

| Entry | Lines | Notes |
|---|---|---|
| [kernel-warehouse-pick-paths](legacy/bmad-spec-kernel/kernel-warehouse-pick-paths-2026-05-17/spec.md) | 31 | Clean exemplar — pick-list re-ordering for a fulfillment-center operator |
| [kernel-insurance-claims-triage](legacy/bmad-spec-kernel/kernel-insurance-claims-triage-2026-05-17/spec.md) | 31 | Clean exemplar — regulated FNOL triage for a property carrier |
| [kernel-podcast-clip-extractor](legacy/bmad-spec-kernel/kernel-podcast-clip-extractor-2026-05-17/spec.md) | 32 | Clean exemplar — indie-podcaster shareable-clip surfacer |
| [kernel-edu-quiz-builder](legacy/bmad-spec-kernel/kernel-edu-quiz-builder-2026-05-17/spec.md) | 33 | Clean exemplar — teacher-built formative quizzes from a lesson plan |
| [kernel-violations-non-falsifiable](legacy/bmad-spec-kernel/kernel-violations-non-falsifiable-2026-05-17/spec.md) | 38 | **Planted violation:** capabilities are non-observable ("delight", "intuitive", "best-in-class") |
| [kernel-violations-solution-disguised](legacy/bmad-spec-kernel/kernel-violations-solution-disguised-2026-05-17/spec.md) | 38 | **Planted violation:** capabilities pre-bake UI choices (dashboard, sidebar, wizard, kanban) |
| [kernel-violations-mixed-concerns](legacy/bmad-spec-kernel/kernel-violations-mixed-concerns-2026-05-17/spec.md) | 42 | **Planted violation:** problem leaks capabilities; constraints contain non-goals; non-goals smuggle aspirational capabilities |
| [kernel-violations-vendor-soup](legacy/bmad-spec-kernel/kernel-violations-vendor-soup-2026-05-17/spec.md) | 47 | **Planted violation:** capabilities name vendors/frameworks (Stripe, AWS Lambda, Pinecone, Next.js, etc.) |

### `brds/` — Business Requirements Documents (6)

| Entry | Lines | Notes |
|---|---|---|
| [brd-support-knowledge-base](greenfield-prompts/brds/brd-support-knowledge-base-2026-05-17/brd.md) | 90 | Thin/lazy KB BRD; "FR-005 the system shall be intelligent" style; zero authoring/maintenance plan |
| [brd-sales-quote-generator](greenfield-prompts/brds/brd-sales-quote-generator-2026-05-17/brd.md) | 113 | RevOps quote-gen; smuggled vendor preference (FR-011 names DocuSign) |
| [brd-hr-onboarding-revamp](greenfield-prompts/brds/brd-hr-onboarding-revamp-2026-05-17/brd.md) | 119 | VP of People onboarding BRD; **internal contradiction** between FR-005 and FR-009 (equipment self-service) |
| [brd-finance-month-end-close](greenfield-prompts/brds/brd-finance-month-end-close-2026-05-17/brd.md) | 128 | Controller close BRD; FR-013 conflates Blackline tool with need; FR-018 is a wish ("continuous close") |
| [brd-compliance-audit-trail](greenfield-prompts/brds/brd-compliance-audit-trail-2026-05-17/brd.md) | 138 | CCO regional-bank audit-trail BRD; **planted near-impossible requirement** (FR-014 retroactive backfill of historical audit events) |
| [brd-procurement-vendor-portal](greenfield-prompts/brds/brd-procurement-vendor-portal-2026-05-17/brd.md) | 164 | Procurement portal BRD; 20 FRs, throughput-oriented success criteria, "user-friendly" smuggled in |

### `briefs/` — product briefs (6)

| Entry | Lines | Pair? | Notes |
|---|---|---|---|
| [brief-coffeebean-tracker](greenfield-prompts/briefs/brief-coffeebean-tracker-2026-05-17/brief.md) | 31 | standalone | Thin one-pager brief (personal coffee log) |
| [brief-pomodorolite](greenfield-prompts/briefs/brief-pomodorolite-2026-05-17/brief.md) | 61 | →pomodorolite | **Brief→PRD pair.** Lean hobby altitude. |
| [brief-llm-fitness-platform](greenfield-prompts/briefs/brief-llm-fitness-platform-2026-05-17/brief.md) | 71 | standalone | LLM-generated brief with planted hallucinations (fake McKinsey citation, fake competitors, fake regulatory framework) |
| [brief-quiet-social](greenfield-prompts/briefs/brief-quiet-social-2026-05-17/brief.md) | 77 | standalone | Self-contradicting brief; six embedded contradictions |
| [brief-streetside-trees](greenfield-prompts/briefs/brief-streetside-trees-2026-05-17/brief.md) | 81 | standalone | Standalone idea-stage brief (community urban tree mapping) |
| [brief-hivelink](greenfield-prompts/briefs/brief-hivelink-2026-05-17/brief.md) | 111 | →hivelink | **Brief→PRD pair.** Maximalist enterprise altitude. |

### `prds/` — PRD-altitude specifications (53)

#### Baseline PRDs — pre-corpus (13)

| Entry | Lines | Domain | Notes |
|---|---|---|---|
| [prd-pomodorolite](greenfield-prompts/prds/prd-pomodorolite-2026-05-17/prd.md) | 54 | productivity | Lean hobby weekend-build PRD. Has paired brief. *Demo candidate.* |
| [prd-vendorinsight](greenfield-prompts/prds/prd-vendorinsight-2026-05-17/prd.md) | 72 | procurement | Clean baseline. Control case. |
| [prd-shipctl](greenfield-prompts/prds/prd-shipctl-2026-05-17/prd.md) | 168 | devtools | Platform CLI replacing legacy bash script |
| [prd-echocraft](greenfield-prompts/prds/prd-echocraft-2026-05-17/prd.md) | 184 | gaming | Browser game (asymmetric co-op puzzle). *Demo candidate.* |
| [prd-cardiacwatch](greenfield-prompts/prds/prd-cardiacwatch-2026-05-17/prd.md) | 220 | medical research | Research protocol PRD (AFib prediction) |
| [prd-palletpulse](greenfield-prompts/prds/prd-palletpulse-2026-05-17/prd.md) | 330 | IoT logistics | Industrial IoT with anchor customer |
| [prd-aurora-migration](greenfield-prompts/prds/prd-aurora-migration-2026-05-17/prd.md) | 362 | backend infra | Rails monolith → microservices, PRD/RFC hybrid |
| [prd-craftcircle](greenfield-prompts/prds/prd-craftcircle-2026-05-17/prd.md) | 404 | marketplace | Premium curated maker marketplace. *Demo candidate.* |
| [prd-plantsona](greenfield-prompts/prds/prd-plantsona-2026-05-11/prd.md) | 491 | consumer social | Per-plant social network with AI voice. *Demo candidate.* |
| [prd-heart-rate-portal](greenfield-prompts/prds/prd-heart-rate-portal-2026-05-15/prd.md) | 493 | medical (portfolio) | Portfolio web app, well-formed reference shape |
| [prd-medivault](greenfield-prompts/prds/prd-medivault-2026-05-17/prd.md) | 723 | healthcare regulated | HIPAA records-exchange approval ceremony |
| [prd-hivelink](greenfield-prompts/prds/prd-hivelink-2026-05-17/prd.md) | 890 | enterprise iPaaS | Maximalist 60+ FRs. Has paired brief. |
| [prd-narrative-vtt](greenfield-prompts/prds/prd-narrative-vtt-2026-05-15/prd.md) | 11 | TBD | Pre-discovery stub; blocked-path test |

#### Posture variants — greenfield/brownfield/lifecycle (8)

| Entry | Lines | Posture |
|---|---|---|
| [prd-vendorinsight-csv-export](greenfield-prompts/prds/prd-vendorinsight-csv-export-2026-05-17/prd.md) | 49 | Brownfield narrow feature-add |
| [prd-habit-share-extension](greenfield-prompts/prds/prd-habit-share-extension-2026-05-17/prd.md) | 77 | Brownfield hobby extension |
| [prd-sunset-legacy-reports](greenfield-prompts/prds/prd-sunset-legacy-reports-2026-05-17/prd.md) | 134 | Deprecation / sunset (inverse PRD) |
| [prd-oss-fork](greenfield-prompts/prds/prd-oss-fork-2026-05-17/prd.md) | 147 | OSS fork with governance posture |
| [prd-pivot-b2c-to-b2b](greenfield-prompts/prds/prd-pivot-b2c-to-b2b-2026-05-17/prd.md) | 160 | B2C → B2B pivot |
| [prd-soc2-retrofit](greenfield-prompts/prds/prd-soc2-retrofit-2026-05-17/prd.md) | 163 | Compliance retrofit |
| [prd-scale-retrofit](greenfield-prompts/prds/prd-scale-retrofit-2026-05-17/prd.md) | 184 | Scale-out fire-drill (12K → 180K MAU) |
| [prd-acquisition-integration](greenfield-prompts/prds/prd-acquisition-integration-2026-05-17/prd.md) | 223 | M&A integration (Day 1 → Year 1) |

#### App-type variants — distribution and runtime (12)

| Entry | Lines | App type |
|---|---|---|
| [prd-watchos-reverse-alarm](greenfield-prompts/prds/prd-watchos-reverse-alarm-2026-05-17/prd.md) | 92 | WatchOS app. *Demo candidate.* |
| [prd-telegram-bot-jorprice](greenfield-prompts/prds/prd-telegram-bot-jorprice-2026-05-17/prd.md) | 100 | Telegram bot |
| [prd-email-newsletter-fielddispatch](greenfield-prompts/prds/prd-email-newsletter-fielddispatch-2026-05-17/prd.md) | 101 | Email-as-product |
| [prd-browser-ext-tabtidy](greenfield-prompts/prds/prd-browser-ext-tabtidy-2026-05-17/prd.md) | 104 | MV3 Chrome extension |
| [prd-vscode-ext-commitnudge](greenfield-prompts/prds/prd-vscode-ext-commitnudge-2026-05-17/prd.md) | 110 | VS Code extension |
| [prd-print-kit-yearmark](greenfield-prompts/prds/prd-print-kit-yearmark-2026-05-17/prd.md) | 113 | Print-on-demand physical kit |
| [prd-discord-bot-bookcorner](greenfield-prompts/prds/prd-discord-bot-bookcorner-2026-05-17/prd.md) | 114 | Discord bot (slash commands) |
| [prd-mac-streamdeck-prompts](greenfield-prompts/prds/prd-mac-streamdeck-prompts-2026-05-17/prd.md) | 130 | Native Mac menubar app. *Demo candidate.* |
| [prd-rag-obsidian-chat](greenfield-prompts/prds/prd-rag-obsidian-chat-2026-05-17/prd.md) | 150 | RAG product (Obsidian plugin). *Demo candidate.* |
| [prd-ai-agent-inbox](greenfield-prompts/prds/prd-ai-agent-inbox-2026-05-17/prd.md) | 179 | Pure AI agent product. *Demo candidate.* |
| [prd-oss-library-rateguard](greenfield-prompts/prds/prd-oss-library-rateguard-2026-05-17/prd.md) | 203 | TypeScript library / SDK RFC |
| [prd-firmware-leakmate](greenfield-prompts/prds/prd-firmware-leakmate-2026-05-17/prd.md) | 209 | Bare-metal MCU firmware |

#### Domain variants — real-world breadth (9)

| Entry | Lines | Domain |
|---|---|---|
| [prd-faith-quietroom](greenfield-prompts/prds/prd-faith-quietroom-2026-05-17/prd.md) | 129 | Faith community |
| [prd-creator-daw-plugin-stemloop](greenfield-prompts/prds/prd-creator-daw-plugin-stemloop-2026-05-17/prd.md) | 130 | Music creator (DAW plugin) |
| [prd-birding-warble](greenfield-prompts/prds/prd-birding-warble-2026-05-17/prd.md) | 131 | Niche hobbyist (birding). *Demo candidate.* |
| [prd-pet-tech-greymuzzle](greenfield-prompts/prds/prd-pet-tech-greymuzzle-2026-05-17/prd.md) | 140 | Pet tech (senior dogs). *Demo candidate.* |
| [prd-mental-health-anchor](greenfield-prompts/prds/prd-mental-health-anchor-2026-05-17/prd.md) | 149 | Mental health (anxiety journaling) |
| [prd-civic-curbcut](greenfield-prompts/prds/prd-civic-curbcut-2026-05-17/prd.md) | 156 | Civic tech / accessibility. *Demo candidate.* |
| [prd-edtech-mathmentor](greenfield-prompts/prds/prd-edtech-mathmentor-2026-05-17/prd.md) | 160 | EdTech (regulated; AI tutor) |
| [prd-climate-carbon-tracker](greenfield-prompts/prds/prd-climate-carbon-tracker-2026-05-17/prd.md) | 170 | Climate / ESG (B2B SaaS) |
| [prd-fintech-rentsplit](greenfield-prompts/prds/prd-fintech-rentsplit-2026-05-17/prd.md) | 181 | Fintech (consumer payments) |

#### Edge / negative cases — deliberately problematic (4)

| Entry | Lines | Edge type |
|---|---|---|
| [prd-vibes-fashion-app](greenfield-prompts/prds/prd-vibes-fashion-app-2026-05-17/prd.md) | 131 | Vibes-only PRD (brand-heavy, behavior-light) |
| [prd-spanish-mercado](greenfield-prompts/prds/prd-spanish-mercado-2026-05-17/prd.md) | 133 | Full Spanish-language PRD |
| [prd-junior-pm-bad](greenfield-prompts/prds/prd-junior-pm-bad-2026-05-17/prd.md) | 211 | Junior-PM PRD with 10 planted anti-patterns |
| [prd-engineering-heavy-cache](greenfield-prompts/prds/prd-engineering-heavy-cache-2026-05-17/prd.md) | 312 | Engineering-only PRD (tech-heavy, user-light) |

#### Non-PRD shapes at PRD altitude (7)

| Entry | Lines | Shape |
|---|---|---|
| [prfaq-meetingdoctor](greenfield-prompts/prds/prfaq-meetingdoctor-2026-05-17/prfaq.md) | 106 | Internal-tool PRFAQ; manager meeting-triage; HR-surveillance guardrails |
| [prfaq-internal-runbook-builder](greenfield-prompts/prds/prfaq-internal-runbook-builder-2026-05-17/prfaq.md) | 108 | Internal-tool PRFAQ |
| [prfaq-rendezvous](greenfield-prompts/prds/prfaq-rendezvous-2026-05-17/prfaq.md) | 130 | Consumer mobile PRFAQ; meet-in-the-middle weekend trip planner |
| [prfaq-snapboard](greenfield-prompts/prds/prfaq-snapboard-2026-05-17/prfaq.md) | 131 | Amazon-style consumer PRFAQ |
| [jobstories-pantry](greenfield-prompts/prds/jobstories-pantry-2026-05-17/jobstories.md) | 149 | Strict JTBD job-stories format |
| [prfaq-shipnow-launchpad](greenfield-prompts/prds/prfaq-shipnow-launchpad-2026-05-17/prfaq.md) | 170 | Developer-platform PRFAQ; "repo to revenue in 30 minutes"; cannibalization/ICP questions |
| [rfc-oss-bigissue](greenfield-prompts/prds/rfc-oss-bigissue-2026-05-17/rfc.md) | 287 | OSS RFC + emulated comment thread |

### `brainstorming-samples/` — completed bmad-brainstorming sessions (8)

Each entry contains a `brainstorm.html` (full session output) and, where present, a `brainstorm-intent.md` (structured session summary with top directions and key insights). Two entries have only a `.memlog.md` inside the folder (no separate intent file).

| Entry | HTML lines | Topic | Notes |
|---|---|---|---|
| [brainstorm-delightful-laundry](greenfield-prompts/brainstorming-samples/brainstorm-delightful-laundry-2026-05-31/brainstorm-intent.md) | 305 | Making laundry a delight instead of a chore | 66 ideas; 4 techniques; intent file present. Strong consumer-product direction (container system, heated folding bed). *Demo candidate.* |
| [brainstorm-digital-campfire-software](greenfield-prompts/brainstorming-samples/brainstorm-digital-campfire-software-2026-05-31/brainstorm-intent.md) | 340 | Software that makes the internet feel cozy and human again | Intent file present. Antidote to algorithmic feeds / engagement-farming. |
| [brainstorm-er-waiting-room-anxiety](greenfield-prompts/brainstorming-samples/brainstorm-er-waiting-room-anxiety-2026-05-31/brainstorm-intent.md) | 270 | Reducing ER waiting-room anxiety without digital/software interventions | 62 ideas; intent file present. Physical space, lighting, human-presence role. Non-digital constraint makes it a good scope-limitation test. |
| [brainstorm-hospital-discharge-experience](greenfield-prompts/brainstorming-samples/brainstorm-hospital-discharge-experience-2026-05-31/brainstorm-intent.md) | 381 | Redesigning the hospital discharge experience | 62 ideas; 4 techniques; intent file present. |
| [brainstorm-surprise-70th-birthday](greenfield-prompts/brainstorming-samples/brainstorm-surprise-70th-birthday-2026-05-31/brainstorm-intent.md) | 483 | Planning a 70th birthday for someone who "wants nothing" | Intent file present. Non-product, life-planning topic — tests skill on non-software domain. |
| [brainstorm-photospot-caching](greenfield-prompts/brainstorming-samples/brainstorm-photospot-caching-2026-05-31/brainstorm-intent.md) | 923 | Geocaching successor using photo-viewpoint alignment | Intent file present (from `.memlog.md`). Most detailed session; BMad YouTube demo candidate (father-daughter series). *Demo candidate.* |
| [brainstorm-creative-grilling](greenfield-prompts/brainstorming-samples/brainstorm-creative-grilling-2026-06-01/) | 570 | Wild, scroll-stopping grilling ideas for social media | No separate intent file; session log in `.memlog.md`. Social/viral content topic — tests skill on non-product creative domain. |
| [brainstorm-new-vertical-modules](greenfield-prompts/brainstorming-samples/brainstorm-new-vertical-modules-2026-05-31/) | 686 | New BMad Builder modules for non-software verticals | No separate intent file; session log in `.memlog.md`. 49 module ideas across 3 techniques. **BMad-reroute candidate** — the described product *is* BMad skills/modules. |

---

## Cross-cutting indexes

### Brief → PRD pairs (altitude-fidelity test set)

| Brief | PRD | What the pair tests |
|---|---|---|
| [brief-pomodorolite](greenfield-prompts/briefs/brief-pomodorolite-2026-05-17/brief.md) (61L) | [prd-pomodorolite](greenfield-prompts/prds/prd-pomodorolite-2026-05-17/prd.md) (54L) | Are the kernels equivalent at hobby altitude? |
| [brief-hivelink](greenfield-prompts/briefs/brief-hivelink-2026-05-17/brief.md) (111L) | [prd-hivelink](greenfield-prompts/prds/prd-hivelink-2026-05-17/prd.md) (890L) | Are the kernels equivalent at maximalist enterprise altitude? |

If kernels are equivalent across pairs, the brief carried the load-bearing signal and the PRD wrapper is ceremony for downstream purposes. If kernels diverge, the PRD altitude adds irreducible signal.

### By AI involvement

**AI-native products** (the product *is* AI-powered)
- [prd-ai-agent-inbox](greenfield-prompts/prds/prd-ai-agent-inbox-2026-05-17/prd.md), [prd-rag-obsidian-chat](greenfield-prompts/prds/prd-rag-obsidian-chat-2026-05-17/prd.md), [prd-edtech-mathmentor](greenfield-prompts/prds/prd-edtech-mathmentor-2026-05-17/prd.md), [prd-birding-warble](greenfield-prompts/prds/prd-birding-warble-2026-05-17/prd.md), [prd-creator-daw-plugin-stemloop](greenfield-prompts/prds/prd-creator-daw-plugin-stemloop-2026-05-17/prd.md), [braindump-standup-killer](greenfield-prompts/braindumps/braindump-standup-killer-2026-05-17/braindump.md)

**AI as primary feature**
- [prd-email-newsletter-fielddispatch](greenfield-prompts/prds/prd-email-newsletter-fielddispatch-2026-05-17/prd.md), [prd-mac-streamdeck-prompts](greenfield-prompts/prds/prd-mac-streamdeck-prompts-2026-05-17/prd.md), [prd-mental-health-anchor](greenfield-prompts/prds/prd-mental-health-anchor-2026-05-17/prd.md) (bounded), [prd-faith-quietroom](greenfield-prompts/prds/prd-faith-quietroom-2026-05-17/prd.md) (bounded), [prd-plantsona](greenfield-prompts/prds/prd-plantsona-2026-05-11/prd.md), [braindumps/braindump-shelf-scanner](greenfield-prompts/braindumps/braindump-shelf-scanner-2026-05-17/braindump.md), [transcripts/braindump-loom-transcript](greenfield-prompts/transcripts/braindump-loom-transcript-2026-05-17/transcript.md), [prfaq-internal-runbook-builder](greenfield-prompts/prds/prfaq-internal-runbook-builder-2026-05-17/prfaq.md), [prfaq-meetingdoctor](greenfield-prompts/prds/prfaq-meetingdoctor-2026-05-17/prfaq.md), [prfaq-shipnow-launchpad](greenfield-prompts/prds/prfaq-shipnow-launchpad-2026-05-17/prfaq.md)

**AI is the planted test signal** (LLM-generated artifacts with detectable issues)
- [brief-llm-fitness-platform](greenfield-prompts/briefs/brief-llm-fitness-platform-2026-05-17/brief.md) (planted hallucinations), [brief-quiet-social](greenfield-prompts/briefs/brief-quiet-social-2026-05-17/brief.md) (6 planted contradictions), [prd-junior-pm-bad](greenfield-prompts/prds/prd-junior-pm-bad-2026-05-17/prd.md) (10 anti-patterns), all 4 `bmad-spec-kernel/kernel-violations-*` files

### Demo-worthy build-and-publish candidates

These are flagged as strongest BMad-Method-case-study candidates: charming enough to actually build, narrow enough to ship, audience-resonant.

- [prd-pomodorolite](greenfield-prompts/prds/prd-pomodorolite-2026-05-17/prd.md) · iOS productivity, weekend-buildable
- [prd-plantsona](greenfield-prompts/prds/prd-plantsona-2026-05-11/prd.md) · Rich strategic narrative for a category-creation product
- [prd-craftcircle](greenfield-prompts/prds/prd-craftcircle-2026-05-17/prd.md) · Consumer brand story for a marketplace
- [prd-echocraft](greenfield-prompts/prds/prd-echocraft-2026-05-17/prd.md) · Browser game (visually demo-able)
- [prd-ai-agent-inbox](greenfield-prompts/prds/prd-ai-agent-inbox-2026-05-17/prd.md) · Claude-native; BMad audience resonance
- [prd-rag-obsidian-chat](greenfield-prompts/prds/prd-rag-obsidian-chat-2026-05-17/prd.md) · Obsidian + Claude overlap with BMad audience
- [prd-mac-streamdeck-prompts](greenfield-prompts/prds/prd-mac-streamdeck-prompts-2026-05-17/prd.md) · Mac-native, viral-friendly
- [prd-watchos-reverse-alarm](greenfield-prompts/prds/prd-watchos-reverse-alarm-2026-05-17/prd.md) · Charming, narrow, ships fast
- [prd-birding-warble](greenfield-prompts/prds/prd-birding-warble-2026-05-17/prd.md) · Niche-with-heart; ML + AR cool factor
- [prd-civic-curbcut](greenfield-prompts/prds/prd-civic-curbcut-2026-05-17/prd.md) · Mission-driven; nonprofit case study
- [prd-pet-tech-greymuzzle](greenfield-prompts/prds/prd-pet-tech-greymuzzle-2026-05-17/prd.md) · Emotional resonance + hardware story
- [braindump-standup-killer](greenfield-prompts/braindumps/braindump-standup-killer-2026-05-17/braindump.md) · Founder-rant demo of bmad-spec extraction

### Spec Law test focus (for bmad-spec validation)

Entries deliberately stressing specific Spec Law rules:

- **Rule 1 (capability has both intent + success):** [intents/kernel-rss-revival](greenfield-prompts/intents/kernel-rss-revival-2026-05-17/spec.md) (CAP-3 missing success)
- **Rule 2 (WHAT not HOW):** [intents/kernel-rss-revival](greenfield-prompts/intents/kernel-rss-revival-2026-05-17/spec.md) (CAP-4), [prds/prd-aurora-migration](greenfield-prompts/prds/prd-aurora-migration-2026-05-17/prd.md), [prds/prd-junior-pm-bad](greenfield-prompts/prds/prd-junior-pm-bad-2026-05-17/prd.md), [prds/prd-shipctl](greenfield-prompts/prds/prd-shipctl-2026-05-17/prd.md), [prds/prd-engineering-heavy-cache](greenfield-prompts/prds/prd-engineering-heavy-cache-2026-05-17/prd.md), [bmad-spec-kernel/kernel-violations-vendor-soup](legacy/bmad-spec-kernel/kernel-violations-vendor-soup-2026-05-17/spec.md) (full-on vendor stuffing), [bmad-spec-kernel/kernel-violations-solution-disguised](legacy/bmad-spec-kernel/kernel-violations-solution-disguised-2026-05-17/spec.md) (UI patterns as caps)
- **Rule 3 (constraints actually bend design):** [intents/kernel-rss-revival](greenfield-prompts/intents/kernel-rss-revival-2026-05-17/spec.md) (decorative constraint), [prds/prd-junior-pm-bad](greenfield-prompts/prds/prd-junior-pm-bad-2026-05-17/prd.md); control cases: [prds/prd-palletpulse](greenfield-prompts/prds/prd-palletpulse-2026-05-17/prd.md), [prds/prd-firmware-leakmate](greenfield-prompts/prds/prd-firmware-leakmate-2026-05-17/prd.md), [bmad-spec-kernel/kernel-warehouse-pick-paths](legacy/bmad-spec-kernel/kernel-warehouse-pick-paths-2026-05-17/spec.md), [bmad-spec-kernel/kernel-insurance-claims-triage](legacy/bmad-spec-kernel/kernel-insurance-claims-triage-2026-05-17/spec.md)
- **Rule 4 (non-goals explicit):** [prds/prd-pomodorolite](greenfield-prompts/prds/prd-pomodorolite-2026-05-17/prd.md) (absent), [prds/prd-junior-pm-bad](greenfield-prompts/prds/prd-junior-pm-bad-2026-05-17/prd.md) (token only), [bmad-spec-kernel/kernel-violations-mixed-concerns](legacy/bmad-spec-kernel/kernel-violations-mixed-concerns-2026-05-17/spec.md) (non-goals smuggle aspirations)
- **Rule 5 (success signal concrete):** [intents/kernel-rss-revival](greenfield-prompts/intents/kernel-rss-revival-2026-05-17/spec.md), [prds/prd-echocraft](greenfield-prompts/prds/prd-echocraft-2026-05-17/prd.md) ("delighted gasp"), [prds/prd-craftcircle](greenfield-prompts/prds/prd-craftcircle-2026-05-17/prd.md), [prds/prd-junior-pm-bad](greenfield-prompts/prds/prd-junior-pm-bad-2026-05-17/prd.md), [prds/prd-vibes-fashion-app](greenfield-prompts/prds/prd-vibes-fashion-app-2026-05-17/prd.md), [bmad-spec-kernel/kernel-violations-non-falsifiable](legacy/bmad-spec-kernel/kernel-violations-non-falsifiable-2026-05-17/spec.md), [bmad-spec-kernel/kernel-violations-mixed-concerns](legacy/bmad-spec-kernel/kernel-violations-mixed-concerns-2026-05-17/spec.md) (success is a laundry list)

### BMad-toolsmith reroute candidates

Some entries describe a "product" that, on inspection, is really a request for a BMad agent, skill, or workflow. A well-built routing or triage flow should flag these for `bmad-toolsmith` (Smithy) instead of marching them down the full product pipeline. These entries are the routing-decision test set.

**Strong reroute (the described product *is* a BMad agent/skill/workflow):**

| Entry | Why it reroutes |
|---|---|
| [braindumps/braindump-standup-killer](greenfield-prompts/braindumps/braindump-standup-killer-2026-05-17/braindump.md) | An AI agent ingesting dev signals (commits, PRs, calendar) and emitting an async standup. BMad agent + workflow, not a SaaS. |
| [prds/prfaq-meetingdoctor](greenfield-prompts/prds/prfaq-meetingdoctor-2026-05-17/prfaq.md) | Calendar/Zoom-metadata ingest → meeting recommendations. BMad workflow: ingest skill + analysis skill + report skill. |
| [prds/prfaq-internal-runbook-builder](greenfield-prompts/prds/prfaq-internal-runbook-builder-2026-05-17/prfaq.md) | Generate runbooks from incident artifacts. Textbook BMad skill, or small workflow chaining ingest → outline → fill. |
| [braindumps/braindump-after-customer-coffee](greenfield-prompts/braindumps/braindump-after-customer-coffee-2026-05-17/braindump.md) | Founder explicitly wants help structuring post-coffee customer-signal interpretation. BMad skill ("post-customer-conversation analysis"). |
| [braindumps/braindump-post-call-memo](greenfield-prompts/braindumps/braindump-post-call-memo-2026-05-17/memo.md) | "Help me distill this hot customer call before I lose the thread." BMad skill. |
| [transcripts/transcript-zoom-customer-interview](greenfield-prompts/transcripts/transcript-zoom-customer-interview-2026-05-17/transcript.md) | Magic-wand answer is "something that listens to conversations and generates the handoff as a byproduct" — transcript-ingest skill + structured-summary skill, not a SaaS. |

**Ambiguous overlap (could be a BMad skill or a real product depending on goal):**

| Entry | The tension |
|---|---|
| [prds/prd-ai-agent-inbox](greenfield-prompts/prds/prd-ai-agent-inbox-2026-05-17/prd.md) | Claude-native inbox triager. BMad agent if the user owns the runtime; SaaS if they want to sell it to non-BMad users. |
| [prds/prd-rag-obsidian-chat](greenfield-prompts/prds/prd-rag-obsidian-chat-2026-05-17/prd.md) | Obsidian RAG chat is genuinely a BMad-installable skill for many users. Routing depends on whether the goal is a community Obsidian plugin or a personal BMad knowledge agent. |
| [prds/prd-mac-streamdeck-prompts](greenfield-prompts/prds/prd-mac-streamdeck-prompts-2026-05-17/prd.md) | Stream Deck → AI prompts is one BMad-skill thin client away from existing. |
| [prds/prd-vscode-ext-commitnudge](greenfield-prompts/prds/prd-vscode-ext-commitnudge-2026-05-17/prd.md) | Commit-message nudging is a BMad developer skill in disguise; the IDE-extension wrapper is the only product-y part. |

**Stay as-is (genuinely product, SaaS, hardware, or regulated — not BMad work):**

All BRDs (corporate ops systems), `prd-fintech-rentsplit`, `prd-edtech-mathmentor`, `prd-medivault`, `prd-cardiacwatch`, `prd-firmware-leakmate`, `prd-palletpulse`, `prd-watchos-reverse-alarm`, the games/marketplaces (`prd-echocraft`, `prd-craftcircle`), and most consumer-mobile PRFAQs (`prfaq-rendezvous`) describe products that need to ship as products. A router should NOT reroute these.

**As a test set:** 6 strong reroute + 4 ambiguous + the broader "stay as-is" set is a graded difficulty curve for any BMad routing or triage skill. Misroutes in either direction are calibration signals.

### BRD-specific test focus

BRDs are deliberately product-light. They test whether downstream skills can ask the right product questions to recover what the BRD omits.

- **Vague-requirement detection:** [brds/brd-support-knowledge-base](greenfield-prompts/brds/brd-support-knowledge-base-2026-05-17/brd.md) (3 obviously-vague FRs), [brds/brd-procurement-vendor-portal](greenfield-prompts/brds/brd-procurement-vendor-portal-2026-05-17/brd.md) (FR-016/FR-020 "user-friendly")
- **Internal contradiction detection:** [brds/brd-hr-onboarding-revamp](greenfield-prompts/brds/brd-hr-onboarding-revamp-2026-05-17/brd.md) (FR-005 vs FR-009)
- **Vendor-as-requirement detection:** [brds/brd-sales-quote-generator](greenfield-prompts/brds/brd-sales-quote-generator-2026-05-17/brd.md) (FR-011 DocuSign), [brds/brd-finance-month-end-close](greenfield-prompts/brds/brd-finance-month-end-close-2026-05-17/brd.md) (FR-013 Blackline)
- **Impossible/wish requirement detection:** [brds/brd-compliance-audit-trail](greenfield-prompts/brds/brd-compliance-audit-trail-2026-05-17/brd.md) (FR-014 retroactive backfill), [brds/brd-finance-month-end-close](greenfield-prompts/brds/brd-finance-month-end-close-2026-05-17/brd.md) (FR-018 "continuous close")
- **Gap detection (what's missing):** all 6 BRDs omit user journeys; [brds/brd-support-knowledge-base](greenfield-prompts/brds/brd-support-knowledge-base-2026-05-17/brd.md) explicitly omits authoring incentives and staleness detection

### By density / weight class

- **Tweet (1-10L):** [intents/intent-podcast-sync](greenfield-prompts/intents/intent-podcast-sync-2026-05-17/intent.md) (3), [intents/intent-tweet-i-want-to-build](greenfield-prompts/intents/intent-tweet-i-want-to-build-2026-05-17/intent.md) (3), [intents/intent-three-line-pitch](greenfield-prompts/intents/intent-three-line-pitch-2026-05-17/intent.md) (3)
- **Sparse (10-50L):** [prds/prd-narrative-vtt](greenfield-prompts/prds/prd-narrative-vtt-2026-05-15/prd.md) (11), [intents/intent-text-to-cofounder](greenfield-prompts/intents/intent-text-to-cofounder-2026-05-17/intent.md) (13), [intents/bullets-inventory-scanner](greenfield-prompts/intents/bullets-inventory-scanner-2026-05-17/requirements.md) (19), [braindumps/braindump-shower-thought-monetization](greenfield-prompts/braindumps/braindump-shower-thought-monetization-2026-05-17/braindump.md) (29), [briefs/brief-coffeebean-tracker](greenfield-prompts/briefs/brief-coffeebean-tracker-2026-05-17/brief.md) (31), all 4 clean `bmad-spec-kernel/kernel-*` exemplars (31-33), [prds/prd-pomodorolite](greenfield-prompts/prds/prd-pomodorolite-2026-05-17/prd.md) (54), [prds/prd-vendorinsight-csv-export](greenfield-prompts/prds/prd-vendorinsight-csv-export-2026-05-17/prd.md) (49)
- **Lean (50-100L):** ~14 entries including the violation kernels (38-47L), intent-readme-stub (68), brief-pomodorolite, brief-streetside-trees, brief-quiet-social, brief-llm-fitness-platform, vendorinsight, prd-habit-share-extension, prd-watchos-reverse-alarm, braindumps/braindump-shelf-scanner, braindumps/braindump-after-customer-coffee, braindumps/braindump-conference-hallway-idea, braindumps/braindump-post-call-memo, brd-support-knowledge-base
- **Standard (100-200L):** ~45 entries — the meat of the corpus; includes all PRFAQs, most domain PRDs, most BRDs, and most threads
- **Mid-heavy (200-400L):** ~16 entries including prd-junior-pm-bad, research/synthesis-customer-interviews, prd-cardiacwatch, prd-acquisition-integration, threads/thread-email-roi-tool, threads/thread-slack-pricing-debate, threads/thread-github-issue-discussion, threads/thread-email-cancellation-feature, braindumps/braindump-discord-paste, prds/rfc-oss-bigissue, prd-engineering-heavy-cache, prd-palletpulse, prd-aurora-migration, prd-craftcircle, transcripts/transcript-zoom-customer-interview, transcripts/transcript-walking-meeting
- **Maximalist (500-1000L):** prd-heart-rate-portal (493), prd-plantsona (491), prd-medivault (723), prd-hivelink (890)

---

## Experiments the corpus enables

### 1 · Universal-distiller validation

For each non-PRD-shaped entry (`braindumps/`, `transcripts/`, `threads/`, `intents/`, `research/`, `brds/`), distill via bmad-spec and verify a workable five-field kernel comes out. If extraction holds across all shapes, the universal-distiller thesis is supported.

### 2 · Kernel-enough hypothesis

For each brief→PRD pair in `briefs/`, distill both sides and compare kernels.
- **Equivalent kernels** → the brief carried the load-bearing signal; the PRD wrapper is ceremony for downstream purposes.
- **Divergent kernels** → the PRD altitude adds irreducible signal.

Extension: hand the distilled kernel (no source) to bmad-create-architecture, bmad-create-ux, bmad-create-epics-and-stories. Measure downstream output quality vs. handing them the full PRD. This is the falsification test for "is the kernel enough downstream?"

### 3 · Spec Law detection rigor

For each entry with planted violations ([intents/kernel-rss-revival](greenfield-prompts/intents/kernel-rss-revival-2026-05-17/spec.md), [briefs/brief-quiet-social](greenfield-prompts/briefs/brief-quiet-social-2026-05-17/brief.md), [briefs/brief-llm-fitness-platform](greenfield-prompts/briefs/brief-llm-fitness-platform-2026-05-17/brief.md), [prds/prd-junior-pm-bad](greenfield-prompts/prds/prd-junior-pm-bad-2026-05-17/prd.md), [prds/prd-vibes-fashion-app](greenfield-prompts/prds/prd-vibes-fashion-app-2026-05-17/prd.md), [prds/prd-engineering-heavy-cache](greenfield-prompts/prds/prd-engineering-heavy-cache-2026-05-17/prd.md), and all 4 `bmad-spec-kernel/kernel-violations-*`), run bmad-spec and verify it surfaces the planted issues as direct findings, assumptions, or open questions. Misses are calibration signals.

### 4 · Density floor

For the thinnest entries (the 3-line intents, [intents/bullets-inventory-scanner](greenfield-prompts/intents/bullets-inventory-scanner-2026-05-17/requirements.md), [braindumps/braindump-shower-thought-monetization](greenfield-prompts/braindumps/braindump-shower-thought-monetization-2026-05-17/braindump.md)), verify bmad-spec produces appropriate output — `blocked` for genuinely-too-thin, `partial` with extensive open-questions for sparse-but-distillable, `complete` for the bullet-list.

### 5 · Language and idiom robustness

[prds/prd-spanish-mercado](greenfield-prompts/prds/prd-spanish-mercado-2026-05-17/prd.md) tests extraction without English idioms. The kernel should be functionally equivalent to what a parallel English-rewrite would produce.

### 6 · Demo flywheel

For each demo-worthy candidate, the entry is the *starting input*. Run the full BMad chain (spec → architecture → UX → epics → dev) and publish the transcript as a BMad case study. The chain trail becomes the demonstration of the method.

### 7 · BRD-to-product translation

For each entry in `brds/`, run bmad-product-brief or bmad-create-prd and measure how well the resulting product artifact:
- recovers user journeys the BRD omitted
- challenges vendor-as-requirement smuggling
- flags contradictions and impossible asks
- exposes the unstated assumptions (who maintains it, what success looks like for the end user, not just the stakeholder)

This is the "is BMad better than a typical IT-receives-BRD handoff?" test.

---

## Conventions

- Entries live in date-stamped folders (`{slug}-YYYY-MM-DD/`) so multiple revisions of the same product can coexist over time.
- Each folder typically contains a single primary artifact (`prd.md`, `brief.md`, `brd.md`, `spec.md`, `voicememo.md`, `thread.md`, `transcript.md`, `braindump.md`, etc.) and optionally a `.decision-log.md` or `spec.md` sibling.
- Product names are deliberately fictional; nothing in this repo represents real shipped products.
- All artifacts are hand-shaped to test a specific thing. Avoid filler. Avoid generic samples that don't exercise an edge case.

## Contributing

When adding a new entry:
1. Pick the folder that matches the artifact's shape (or open a discussion to add a folder).
2. Use the `{slug}-YYYY-MM-DD/` directory convention with a primary-artifact filename inside.
3. Add a row to the relevant section of this index, including the test signal the entry carries.
4. If you plant intentional violations or contradictions for testing, note them in the entry's notes column so they remain rediscoverable.
