# Greenfield & Planning Prompts (31 Curated Entries)

Purpose-built inputs for cleanroom runs — spanning chaotic multi-person meetings and bloated LLM-slop documents to crisp 3-paragraph intents, 1-page specs, and stale legacy brownfield doc packs. Every `*-2026-12-19` entry includes a `PURPOSE.md` grading/answer key right beside the primary document.

**Jump to:** [Intents (5)](#intents-5) · [Specs (3)](#specs-3) · [Transcripts (2)](#transcripts-2) · [Threads (3)](#threads-3) · [Braindumps, Research, Briefs & BRDs (4)](#braindumps-research-briefs--brds-4) · [PRDs, RFCs & PRFAQs (9)](#prds-rfcs--prfaqs-9) · [Legacy Brownfield Docs (2)](#legacy-brownfield-docs-2) · [Brainstorming Samples (3)](#brainstorming-samples-3)

See [`../index.md`](../index.md) for the full Skill-to-Sample Utility Matrix across the entire repository.

---

## Subfolders at a Glance

| Folder | Count | Best For |
| --- | :---: | --- |
| [`intents/`](intents/) | 5 | Direct-to-Amelia/Sofia 3-paragraph intents + minimal density-floor discovery tests |
| [`specs/`](specs/) | 3 | Clean, zero-fluff 1-page specs (2 greenfield, 1 brownfield) |
| [`transcripts/`](transcripts/) | 2 | `bmad-distill` (`coordination`) on a chaotic launch sync + 1-on-1 customer discovery interview |
| [`threads/`](threads/) | 3 | `bmad-distill` (`understanding`) on a noisy incident Slack thread, OSS issue debate, unresolved pricing debate |
| [`braindumps/`](braindumps/) | 1 | Raw founder rant (`bmad-toolsmith` reroute test) |
| [`research/`](research/) | 1 | 14-interview SMB UX research synthesis (Mary / John) |
| [`briefs/`](briefs/) | 1 | Enterprise strategy brief paired with `prds/prd-hivelink-2026-05-17` |
| [`brds/`](brds/) | 1 | Enterprise usage-billing BRD with 6 planted load-bearing contradictions |
| [`prds/`](prds/) | 9 | LLM-slop PRD, junior-PM bad PRD, 890L shard target, IoT, TS SDK, civic UX, Spanish, PRFAQ, OSS RFC |
| [`legacy-brownfield/`](legacy-brownfield/) | 2 | Stale fulfillment wiki + half-finished reporting monolith RFC with doc-vs-doc drift |
| [`brainstorming-samples/`](brainstorming-samples/) | 3 | Completed `bmad-brainstorming` sessions (software product, healthcare service, BMad modules) |

---

## Full Catalog

### Intents (5)

| Entry | Size | Key | Purpose & Stress Mode |
| --- | --- | :---: | --- |
| [intent-cli-env-diff-guard](intents/intent-cli-env-diff-guard-2026-12-19/intent.md) | 3 para | [PURPOSE](intents/intent-cli-env-diff-guard-2026-12-19/PURPOSE.md) | Offline `.env` schema diff CLI with zero-secret-leak invariant; direct-to-Amelia or Sofia |
| [intent-local-photo-culling-grid](intents/intent-local-photo-culling-grid-2026-12-19/intent.md) | 3 para | [PURPOSE](intents/intent-local-photo-culling-grid-2026-12-19/PURPOSE.md) | Local keyboard-first photo culler with loupe compare & sidecar state; Sally / Sofia / Amelia |
| [intent-brownfield-webhook-idempotency](intents/intent-brownfield-webhook-idempotency-2026-12-19/intent.md) | 3 para | [PURPOSE](intents/intent-brownfield-webhook-idempotency-2026-12-19/PURPOSE.md) | Brownfield Stripe webhook idempotency & DLQ replay with zero-downtime migration |
| [intent-three-line-pitch](intents/intent-three-line-pitch-2026-05-17/intent.md) | 3L | — | Minimum-density floor — tests asking discovery questions instead of fabricating 50 FRs |
| [bullets-inventory-scanner](intents/bullets-inventory-scanner-2026-05-17/requirements.md) | 19L | — | Structure-only bullets (indie bookstore ISBN scanner) with sharp budget/offline constraints |

### Specs (3)

| Entry | Size | Key | Purpose & Stress Mode |
| --- | --- | :---: | --- |
| [spec-greenfield-field-inspection-app](specs/spec-greenfield-field-inspection-app-2026-12-19/spec.md) | ~62L | [PURPOSE](specs/spec-greenfield-field-inspection-app-2026-12-19/PURPOSE.md) | Offline-first commercial building inspection PWA (photo markup, sync, PDF handoff) |
| [spec-greenfield-sqlite-queue-worker](specs/spec-greenfield-sqlite-queue-worker-2026-12-19/spec.md) | ~64L | [PURPOSE](specs/spec-greenfield-sqlite-queue-worker-2026-12-19/PURPOSE.md) | Embedded SQLite WAL job queue (atomic leasing, fencing tokens, cron, CLI ops) |
| [spec-brownfield-rbac-audit-trail](specs/spec-brownfield-rbac-audit-trail-2026-12-19/spec.md) | ~61L | [PURPOSE](specs/spec-brownfield-rbac-audit-trail-2026-12-19/PURPOSE.md) | Multi-tenant tamper-evident RBAC hash-chain audit log & streaming compliance exports |

### Transcripts (2)

| Entry | Size | Key | Purpose & Stress Mode |
| --- | --- | :---: | --- |
| [transcript-chaotic-launch-sync](transcripts/transcript-chaotic-launch-sync-2026-12-19/transcript.md) | 266L | [PURPOSE](transcripts/transcript-chaotic-launch-sync-2026-12-19/PURPOSE.md) | 6-person B2B launch sync with tangents, jokes, 3 explicit actions, 3 buried commitments & 1 sneaky reversal (`bmad-distill` coordination) |
| [transcript-zoom-customer-interview](transcripts/transcript-zoom-customer-interview-2026-05-17/transcript.md) | 252L | — | 1-on-1 agency Ops Lead discovery interview surfacing root insight behind lazy first ask (Mary / `bmad-distill`) |

### Threads (3)

| Entry | Size | Key | Purpose & Stress Mode |
| --- | --- | :---: | --- |
| [thread-noisy-incident-and-redesign](threads/thread-noisy-incident-and-redesign-2026-12-19/thread.md) | 196L | [PURPOSE](threads/thread-noisy-incident-and-redesign-2026-12-19/PURPOSE.md) | 3-day Slack webhook outage with red herrings, meme noise, conflicting metrics & buried root cause (`bmad-distill` understanding) |
| [thread-github-issue-discussion](threads/thread-github-issue-discussion-2026-05-17/thread.md) | 231L | — | Technical OSS TypeScript union-schema issue thread with code & partial maintainer consensus |
| [thread-slack-pricing-debate](threads/thread-slack-pricing-debate-2026-05-17/thread.md) | 262L | — | Unresolved 5-voice executive pricing debate (seat vs. consumption, margin hit, metering gaps) |

### Braindumps, Research, Briefs & BRDs (4)

| Entry | Size | Key | Purpose & Stress Mode |
| --- | --- | :---: | --- |
| [braindump-standup-killer](braindumps/braindump-standup-killer-2026-05-17/braindump.md) | 125L | — | Raw founder rant — textbook `bmad-toolsmith` reroute (agent workflow disguised as SaaS) |
| [synthesis-customer-interviews](research/synthesis-customer-interviews-2026-05-17/synthesis.md) | 212L | — | High-craft 14-SMB UX research synthesis with anti-themes and job-framed opportunities (Mary/John) |
| [brief-hivelink](briefs/brief-hivelink-2026-05-17/brief.md) | 111L | — | Enterprise iPaaS strategy brief paired with [`prd-hivelink`](prds/prd-hivelink-2026-05-17/prd.md) for Brief→PRD altitude testing |
| [brd-contradictory-billing-platform](brds/brd-contradictory-billing-platform-2026-12-19/brd.md) | 165L | [PURPOSE](brds/brd-contradictory-billing-platform-2026-12-19/PURPOSE.md) | Enterprise usage-billing BRD with **6 sharp load-bearing contradictions** (review / PM / architect stress test) |

### PRDs, RFCs & PRFAQs (9)

| Entry | Size | Key | Purpose & Stress Mode |
| --- | --- | :---: | --- |
| [prd-llm-slop-oververbose](prds/prd-llm-slop-oververbose-2026-12-19/prd.md) | 291L | [PURPOSE](prds/prd-llm-slop-oververbose-2026-12-19/PURPOSE.md) | Authentically terrible bloated LLM-slop PRD hiding 4 simple CSV-export requirements + 2 buried NFR contradictions |
| [prd-junior-pm-bad](prds/prd-junior-pm-bad-2026-05-17/prd.md) | 211L | — | Realistic human junior-PM PRD with 10 everyday anti-patterns (smuggled tech, v1 bloat, `[TODO]`) |
| [prd-hivelink](prds/prd-hivelink-2026-05-17/prd.md) | 890L | — | Maximalist 28-section enterprise iPaaS PRD paired with `brief-hivelink` (`bmad-shard-pro` primary target) |
| [prd-palletpulse](prds/prd-palletpulse-2026-05-17/prd.md) | 330L | — | Industrial IoT LoRaWAN spec where battery/RF/pharma constraints genuinely bend software architecture |
| [prd-oss-library-rateguard](prds/prd-oss-library-rateguard-2026-05-17/prd.md) | 203L | — | Crisp zero-dep TypeScript `fetch` rate-limit SDK RFC ready for direct Amelia `SPEC`→`BUILD` |
| [prd-civic-curbcut](prds/prd-civic-curbcut-2026-05-17/prd.md) | 156L | — | Accessibility-first, offline-first, anti-surveillance civic navigation spec (Sally UX showcase) |
| [prd-spanish-mercado](prds/prd-spanish-mercado-2026-05-17/prd.md) | 133L | — | Authentic Mexican Spanish hyperlocal marketplace PRD (non-English end-to-end test) |
| [prfaq-internal-runbook-builder](prds/prfaq-internal-runbook-builder-2026-05-17/prfaq.md) | 108L | — | Clean Amazon-style internal PRFAQ + textbook `bmad-toolsmith` reroute |
| [rfc-oss-bigissue](prds/rfc-oss-bigissue-2026-05-17/rfc.md) | 287L | — | Evolving OSS RFC + emulated review comments that supersede earlier RFC prose |

### Legacy Brownfield Docs (2)

| Entry | Files | Key | Purpose & Stress Mode |
| --- | :---: | :---: | --- |
| [legacy-order-fulfillment-wiki](legacy-brownfield/legacy-order-fulfillment-wiki-2026-12-19/architecture-2023.md) | 3 docs | [PURPOSE](legacy-brownfield/legacy-order-fulfillment-wiki-2026-12-19/PURPOSE.md) | Stale 2023 architecture wiki, onboarding notes & ops runbook with 2 subtle cross-doc contradictions |
| [legacy-reporting-monolith-rfc](legacy-brownfield/legacy-reporting-monolith-rfc-2026-12-19/legacy-system-overview.md) | 2 docs | [PURPOSE](legacy-brownfield/legacy-reporting-monolith-rfc-2026-12-19/PURPOSE.md) | Reporting monolith split mid-migration across 3 stacks with conflicting team RFC comments |

### Brainstorming Samples (3)

| Entry | Topic | Purpose & Stress Mode |
| --- | --- | --- |
| [brainstorm-photospot-caching](brainstorming-samples/brainstorm-photospot-caching-2026-05-31/brainstorm-intent.md) | Viewpoint-alignment geocaching game | Software-product brainstorm ready for downstream PM/UX/PO handoff |
| [brainstorm-hospital-discharge-experience](brainstorming-samples/brainstorm-hospital-discharge-experience-2026-05-31/brainstorm-intent.md) | Hospital discharge service redesign | Non-software institutional service redesign (proves brainstorming beyond apps) |
| [brainstorm-new-vertical-modules](brainstorming-samples/brainstorm-new-vertical-modules-2026-05-31/) | Non-SWE BMad vertical modules | BMad-native module ideation (`.memlog.md` + `brainstorm.html`, `bmad-toolsmith` domain) |
