# BMad Method Sample Data

Curated **greenfield prompts**, **large existing-project targets**, and **workshop rehearsal notes** for testing BMad Method v7 (`main`, `dev`, or a local `bmad-bmm` worktree) inside cleanroom sandboxes and Orca worktrees.

Upstream open-source codebases are **never vendored here**. Each existing-project folder holds only a `README.md` (repo URL, pinned commit SHA, macOS setup/test commands, gotchas) plus ready-to-drop starter `intents/`, `defects/`, and `plans/`.

---

## Repository layout

```text
bmad-os-sample-data/
├── README.md                    # Start here: layout + cleanroom & worktree recipes
├── index.md                     # Complete catalog + v7 skill-to-starter lookup
├── greenfield-prompts/          # Ready-to-drop inputs for empty cleanroom projects
│   ├── intents/                 #   Minimal one-liners, tweets, bullets, README stubs
│   ├── braindumps/              #   Raw founder rants, memos, Discord/blog dumps
│   ├── transcripts/             #   Voice memos, interviews, meeting transcripts
│   ├── threads/                 #   Slack, email, X, and GitHub issue threads
│   ├── research/                #   Customer interview syntheses
│   ├── brds/                    #   Corporate "the system shall" BRDs
│   ├── briefs/                  #   Product briefs (including brief -> PRD pairs)
│   ├── prds/                    #   Formal PRDs, PRFAQs, RFCs, JTBD specs, bad-PRD tests
│   └── brainstorming-samples/   #   Completed bmad-brainstorming sessions (intent + HTML)
├── existing-project-prompts/    # 11 curated large OSS brownfield targets (by domain)
│   ├── actual-budget/           #   TS/React/SQLite full-stack monorepo (~409k LOC)
│   ├── fineract/                #   Java/Spring Boot enterprise banking backend (1M+ LOC)
│   ├── lightcraft/              #   Rust/Metal native Lightroom alternative
│   ├── darktable/               #   Classic massive C photography / RAW developer
│   ├── openhands/               #   TS/React 19 Agent Canvas (AI agent workspace)
│   ├── openhands-sdk/           #   Python (90%) AI agent SDK, tools & Agent Server
│   ├── opencode/                #   Rust + TS/Bun AI coding agent (CLI/TUI/Rune desktop)
│   ├── thrive/                  #   Godot 4.8 C# evolutionary simulation (bmad-gds + sim)
│   ├── tanks-of-freedom-ii/     #   Godot 4.7 pure GDScript tactical game (bmad-gds)
│   ├── openttd/                 #   Classic massive C++20 transport/economy sim
│   └── abstreet/                #   Rust OpenStreetMap urban traffic simulator
├── non-code-prompts/            # Starters for core, creative (Clio) & founder (Nadia)
│   ├── creative/                #   YouTube series brief, newsletter Voice Bible braindump
│   └── founder/                 #   Pricing/runway decision memo, investor update & bets
├── training/                    # Personal workshop rehearsal outlines & exercise notes
└── legacy/                      # Archived early-v6 reference studies (bmad-spec-kernel/)
```

---

## How to use this repo

### 1. Cleanroom greenfield run (empty project -> test `dev` / `main` / onboarding)

Keep sandboxes outside `bmad-code/oss/` and `bmad-code/demos/` so no ancestor `AGENTS.md` or `.agents/` leaks in, and keep global agent dirs free of BMad skills:

```bash
mkdir -p ~/bmad-sandboxes/try-1 && cd ~/bmad-sandboxes/try-1
git init -q -b main

# Optional: copy in a starter prompt (or leave completely empty to test from scratch)
cp /Users/bmad/bmad-code/oss/bmad-os-sample-data/greenfield-prompts/braindumps/braindump-standup-killer-2026-05-17/braindump.md ./input.md

# Install from your local bmad-bmm worktree (or bmad-code-org/BMAD-METHOD for published main/dev).
# Omit setup.py if you want to test raw first-run BMad onboarding!
npx --yes skills add /path/to/bmad-bmm-worktree -s bmad bmod-method -a claude-code codex -y
```

### 2. Brownfield run (Orca worktree on a curated large OSS repo)

1. Pick a target from [`existing-project-prompts/`](existing-project-prompts/README.md) and clone it **once** into `~/bmad-sandboxes/targets/<target>` at its pinned SHA (following that target's `README.md`).
2. Create a fresh worktree in Orca (or `git worktree add`) for each experiment. On macOS APFS, copy heavy dependency folders in ~1s with `cp -cR <main-clone>/node_modules ./node_modules`.
3. Install whichever BMad branch/worktree you want to test directly into that worktree (check the target's `README.md` for upstream `.agents/` or `AGENTS.md` notes).
4. Start completely blank — **or** drop in one of that target's starter `intents/`, `defects/`, or `plans/` files.

---

## Quick-pick starters

### Greenfield quick-picks

| Want to test... | Ready-to-drop starter |
| --- | --- |
| Raw idea -> `bmad-forge-idea` / `bmad-brainstorming` | [`greenfield-prompts/intents/intent-three-line-pitch-2026-05-17/intent.md`](greenfield-prompts/intents/intent-three-line-pitch-2026-05-17/intent.md) |
| Messy founder input -> `bmad-distill` / Mary / John | [`greenfield-prompts/braindumps/braindump-standup-killer-2026-05-17/braindump.md`](greenfield-prompts/braindumps/braindump-standup-killer-2026-05-17/braindump.md) |
| Multi-voice debate -> `bmad-distill` / Sofia | [`greenfield-prompts/threads/thread-slack-pricing-debate-2026-05-17/thread.md`](greenfield-prompts/threads/thread-slack-pricing-debate-2026-05-17/thread.md) |
| Clean weekend-build PRD -> Sofia / Winston / Amelia | [`greenfield-prompts/prds/prd-pomodorolite-2026-05-17/prd.md`](greenfield-prompts/prds/prd-pomodorolite-2026-05-17/prd.md) |
| Rich full-stack PRD -> Sally / Winston / Sofia | [`greenfield-prompts/prds/prd-plantsona-2026-05-11/prd.md`](greenfield-prompts/prds/prd-plantsona-2026-05-11/prd.md) |
| Flawed spec -> `bmad-agent-pm` / `bmad-review` critique | [`greenfield-prompts/prds/prd-junior-pm-bad-2026-05-17/prd.md`](greenfield-prompts/prds/prd-junior-pm-bad-2026-05-17/prd.md) |
| Corporate BRD -> John / Sofia recovery | [`greenfield-prompts/brds/brd-hr-onboarding-revamp-2026-05-17/brd.md`](greenfield-prompts/brds/brd-hr-onboarding-revamp-2026-05-17/brd.md) |

### Existing-project & non-code quick-picks

- **Existing-project targets (11):** See [`existing-project-prompts/README.md`](existing-project-prompts/README.md) across **Full-Stack/Enterprise**, **Photography/RAW**, **Agentic AI (TS + Python + Rust)**, **Godot 4 (`bmad-gds`)**, and **Simulation** — each with single-story features, repro-first bugs, and ambitious long-horizon roadmap challenge epics.
- **Non-code prompts (`core`, `creative`, `founder`):** See [`non-code-prompts/README.md`](non-code-prompts/README.md) for Clio (Creative Director) and Nadia (Founder Advisor) starters tailored to non-coding repos like vaults and studios.

---

## License

MIT. See [LICENSE](LICENSE).
