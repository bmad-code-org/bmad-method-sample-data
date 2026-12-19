# BMad Method Sample Data

A curated corpus of **greenfield starters** and **brownfield large-codebase targets** for testing BMad Method v7 skills, running cleanroom experiments, and rehearsing workshops.

See [`index.md`](index.md) for the full catalog and v7 skill mapping.

## Quick-start: cleanroom greenfield run

Keep test sandboxes outside `bmad-code/oss/` and `bmad-code/demos/` so no ancestor `AGENTS.md` or `.agents/` leaks in:

```bash
mkdir -p ~/bmad-sandboxes/try-1 && cd ~/bmad-sandboxes/try-1
git init -q -b main

# Optional: pull in a ready-made starter input (or leave empty to start fresh)
cp /path/to/bmad-os-sample-data/braindumps/braindump-standup-killer-2026-05-17/braindump.md ./input.md

# Install whichever BMad branch/worktree you want to test (omit setup to test first-run onboarding)
npx --yes skills add /path/to/bmad-bmm-worktree -s bmad bmod-method -a claude-code codex -y
```

### Curated greenfield quick-picks

| Want to test... | Ready-to-drop starter |
| --- | --- |
| Raw idea -> `bmad-forge-idea` / `bmad-brainstorming` | [`intents/intent-three-line-pitch-2026-05-17/intent.md`](intents/intent-three-line-pitch-2026-05-17/intent.md) |
| Messy founder input -> `bmad-distill` / Mary / John | [`braindumps/braindump-standup-killer-2026-05-17/braindump.md`](braindumps/braindump-standup-killer-2026-05-17/braindump.md) |
| Multi-voice debate -> `bmad-distill` / Sofia | [`threads/thread-slack-pricing-debate-2026-05-17/thread.md`](threads/thread-slack-pricing-debate-2026-05-17/thread.md) |
| Clean weekend-build PRD -> Sofia / Winston / Amelia | [`prds/prd-pomodorolite-2026-05-17/prd.md`](prds/prd-pomodorolite-2026-05-17/prd.md) |
| Rich full-stack PRD -> Sally / Winston / Sofia | [`prds/prd-plantsona-2026-05-11/prd.md`](prds/prd-plantsona-2026-05-11/prd.md) |
| Flawed spec -> `bmad-agent-pm` / `bmad-review` critique | [`prds/prd-junior-pm-bad-2026-05-17/prd.md`](prds/prd-junior-pm-bad-2026-05-17/prd.md) |
| Corporate BRD -> John / Sofia recovery | [`brds/brd-hr-onboarding-revamp-2026-05-17/brd.md`](brds/brd-hr-onboarding-revamp-2026-05-17/brd.md) |

## Quick-start: brownfield targets

Curated large OSS codebases live under [`brownfield/`](brownfield/) — upstream repos are **never vendored here**; each folder has a `README.md` with clone/worktree + setup instructions and target-specific `intents/`, `defects/`, and `plans/`:

- [`brownfield/actual-budget/`](brownfield/actual-budget/) — `actualbudget/actual` (~409k LOC TypeScript/React/SQLite full-stack monorepo)
- [`brownfield/fineract/`](brownfield/fineract/) — `apache/fineract` (1M+ LOC Java/Spring Boot multi-module banking backend)

## Folders

- `brownfield/` — curated large OSS targets (`README.md` clone/setup instructions + target-specific `intents/`, `defects/`, `plans/`)
- `intents/` — minimum-density greenfield inputs (one-liners, tweets, SMS threads, bullet lists, README stubs)
- `braindumps/` — founder-energy raw inputs (rants, urgency memos, stealth blogs, post-coffee notes)
- `transcripts/` — verbal-source captures (voice memos, Loom narrations, interviews, walking meetings)
- `threads/` — multi-voice conversations (Slack, email, X, GitHub issues)
- `research/` — research outputs (customer-interview synthesis, market analysis)
- `brds/` — Business Requirements Documents (corporate "the system shall" style)
- `briefs/` — product briefs (one altitude above PRDs; includes brief->PRD pairs)
- `prds/` — formal product specifications (PRDs, PRFAQs, OSS RFCs, JTBD specs)
- `brainstorming-samples/` — completed `bmad-brainstorming` sessions (intent + HTML outputs)
- `bmad-spec-kernel/` — *(legacy v6-era reference)* five-field spec-kernel exemplars and violation studies

## License

MIT. See [LICENSE](LICENSE).
