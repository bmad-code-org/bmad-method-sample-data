# BMad Method Sample Data

Curated, purposeful test inputs for **BMad Method v7** (`main`, `dev`, or a local `bmad-bmm` worktree) inside cleanroom sandboxes and Orca worktrees. Every sample earns its place by exercising a concrete skill, workflow transition, or failure mode — from chaotic meeting transcripts and bloated LLM-slop PRDs to crisp 1-page specs, complete v7 initiative trees, and 9 real large open-source codebases.

Upstream open-source repositories are **never vendored here**. Each existing-project folder holds only a `README.md` (upstream URL, pinned commit SHA, macOS setup/test commands, gotchas) plus grounded starter `intents/`, `defects/`, and `plans/`.

---

## Repository layout

```text
bmad-os-sample-data/
├── README.md                    # Start here: layout, sandbox recipes & skill quick-picks
├── index.md                     # Full Skill-to-Sample Utility Matrix & complete catalog
├── greenfield-prompts/          # 31 curated inputs (intents, specs, transcripts, threads, PRDs, slop/contradictions, legacy docs)
│   ├── intents/                 #   Short 2–4 paragraph intents + floor cases (ready for Amelia, Sofia, or Forge)
│   ├── specs/                   #   Clean 1-page specs (greenfield & brownfield, zero fluff)
│   ├── transcripts/             #   Chaotic 6-person launch sync + 1-on-1 discovery interview (bmad-distill)
│   ├── threads/                 #   Noisy incident Slack thread, OSS issue debate, unresolved pricing debate
│   ├── braindumps/              #   Raw founder rant (classic bmad-toolsmith reroute)
│   ├── research/                #   Multi-interview SMB UX research synthesis
│   ├── briefs/                  #   Enterprise strategy brief (paired with maximalist PRD)
│   ├── brds/                    #   Enterprise billing BRD with 6 planted load-bearing contradictions
│   ├── prds/                    #   LLM-slop PRD, junior-PM bad PRD, maximalist shard target, Spanish, IoT, RFC, PRFAQ, SDK
│   ├── legacy-brownfield/       #   Stale legacy wikis & half-finished migration RFCs (doc-vs-doc drift)
│   └── brainstorming-samples/   #   3 curated completed bmad-brainstorming sessions (product, service, BMad modules)
├── existing-project-prompts/    # 9 curated large OSS targets (pinned SHA + README + intents/defects/plans)
│   ├── actual-budget/           #   TS/React/SQLite full-stack monorepo (~409k LOC)
│   ├── fineract/                #   Java/Spring Boot enterprise banking backend (1M+ LOC)
│   ├── lightcraft/              #   Rust/Metal native Lightroom alternative (29 crates)
│   ├── darktable/               #   Classic massive C photography / RAW developer
│   ├── pydantic-ai/             #   Python (99%, ~81 MB) typed AI agent framework
│   ├── thrive/                  #   Godot 4.8 C# evolutionary simulation (bmad-gds + sim)
│   ├── tanks-of-freedom-ii/     #   Godot 4.7 pure GDScript tactical game (bmad-gds)
│   ├── openttd/                 #   Classic massive C++20 transport/economy sim
│   └── abstreet/                #   Rust OpenStreetMap urban traffic simulator
├── demo-ideas/                  # 64 high-impact YouTube/live-demo unstructured intents across 8 categories
│   ├── agentic-and-mcp/         #   10 Bedrock AgentCore, MCP, Pydantic AI & multi-agent demos
│   ├── visual-photo-and-audio/  #   10 WebGPU/WASM photography, synth, map & video tools
│   ├── games-and-playgrounds/   #   10 viral indie hooks (Balatro dice, inventory sim, multi-phone, sonar)
│   ├── tabletop-rpg-and-dm-tools/  # 6 open-system (SRD/ORC/Cairn/Ironsworn) agentic TTRPG & DM tools
│   ├── reverse-engineer-and-rebuild/ # 8 classic apps/games to reverse-engineer & improve (Pharaoh/Caesar III!)
│   ├── non-crud-micro-saas/     #   8 voice/video/PDF boring-niche solo-founder businesses
│   ├── dev-and-power-tools/     #   7 local-first visual developer & debugging tools
│   └── spatial-and-data-toys/   #   5 addictive globe, radar, map & multi-device Show HN experiences
├── mainframe-modernization/     # Zero-new-hardware macOS COBOL/CICS/JCL consulting & training kit
│   ├── gnucobol-sandbox/        #   Self-contained runnable LOANBILL.cbl + sample-txns.dat golden-master demo
│   ├── carddemo/                #   AWS CardDemo (COBOL/CICS/JCL/VSAM/EBCDIC) recon & modernization intents
│   └── cics-genapp/             #   IBM CICS GenApp insurance domain extraction kit
├── sample-initiatives/          # 2 complete v7 initiative trees (1 gold-standard clean, 1 realistically drifted)
│   ├── initiative-clean-field-ops/       #   Passes tickets.py trace (clean: true) + spec_lint (0 findings)
│   └── initiative-messy-partner-portal/  #   Planted trace gaps, PRD/arch contradiction & stale plan (with PURPOSE.md key)
├── non-code-prompts/            # 4 starters for core, creative (Clio) & founder (Nadia) in vaults/studios
│   ├── creative/                #   YouTube series brief, newsletter Voice Bible braindump
│   └── founder/                 #   Pricing/runway decision memo, investor update & Q3 bets
└── training/                    # Personal workshop rehearsal notes & 2-round exercise skeleton
```

---

## How to use this repo

### 1. Cleanroom greenfield run (test `dev` / `main` / first-run onboarding)

Keep sandboxes outside `bmad-code/oss/` and `bmad-code/demos/` so no ancestor `AGENTS.md` or `.agents/` leaks in, and keep global agent dirs free of BMad skills:

```bash
mkdir -p ~/bmad-sandboxes/try-1 && cd ~/bmad-sandboxes/try-1
git init -q -b main

# Optional: copy in a starter prompt (or leave completely empty to test from scratch)
cp /Users/bmad/bmad-code/oss/bmad-os-sample-data/greenfield-prompts/intents/intent-cli-env-diff-guard-2026-12-19/intent.md ./input.md

# Install from your local bmad-bmm worktree (or bmad-code-org/BMAD-METHOD for published main/dev).
# Omit setup.py if you want to test raw first-run onboarding!
npx --yes skills add /path/to/bmad-bmm-worktree -s bmad bmod-method -a claude-code codex -y
```

### 2. Brownfield run (Orca worktree on a curated large OSS repo)

1. Pick a target from [`existing-project-prompts/`](existing-project-prompts/README.md) and clone it **once** into `~/bmad-sandboxes/targets/<target>` at its pinned SHA (following that target's `README.md`).
2. Create a fresh worktree in Orca (or `git worktree add`) for each experiment. On macOS APFS, copy `node_modules` in ~1s with `cp -cR <main-clone>/node_modules ./node_modules` (for Python repos, run `uv sync` instead).
3. Install whichever BMad branch/worktree you want to test directly into that worktree (check the target's `README.md` for upstream `.agents/` or `AGENTS.md` notes).
4. Start blank — **or** drop in one of that target's `intents/`, `defects/`, or `plans/`.

### 3. Mid-flight v7 initiative run (drop in an existing planning tree)

Copy either tree from [`sample-initiatives/`](sample-initiatives/README.md) straight into a sandbox's `_bmad-output/` to test Amelia picking up a `ready-for-dev` story, Sofia refining/replanning a drifted tree, `bmad-review` auditing PRD-vs-architecture contradictions, or `tickets.py status` / `trace`.

---

## Fast skill-to-sample quick-picks

| What you want to test | Go straight to... |
| --- | --- |
| **`bmad-distill` (`purpose=coordination`)** | [`transcript-chaotic-launch-sync-2026-12-19`](greenfield-prompts/transcripts/transcript-chaotic-launch-sync-2026-12-19/transcript.md) *(actions, casual commitments & sneaky reversal)* |
| **`bmad-distill` (`purpose=understanding`)** | [`thread-noisy-incident-and-redesign-2026-12-19`](greenfield-prompts/threads/thread-noisy-incident-and-redesign-2026-12-19/thread.md) or [`prd-llm-slop-oververbose-2026-12-19`](greenfield-prompts/prds/prd-llm-slop-oververbose-2026-12-19/prd.md) |
| **Direct to Amelia (`bmad-agent-dev`)** | [`intent-cli-env-diff-guard-2026-12-19`](greenfield-prompts/intents/intent-cli-env-diff-guard-2026-12-19/intent.md), [`spec-greenfield-sqlite-queue-worker-2026-12-19`](greenfield-prompts/specs/spec-greenfield-sqlite-queue-worker-2026-12-19/spec.md), or [`initiative-clean-field-ops`](sample-initiatives/initiative-clean-field-ops/initiative-clean-field-ops.md) |
| **Critique / Review (`bmad-review`, John, Winston)** | [`brd-contradictory-billing-platform-2026-12-19`](greenfield-prompts/brds/brd-contradictory-billing-platform-2026-12-19/brd.md), [`prd-llm-slop-oververbose-2026-12-19`](greenfield-prompts/prds/prd-llm-slop-oververbose-2026-12-19/prd.md), or [`initiative-messy-partner-portal`](sample-initiatives/initiative-messy-partner-portal/initiative-messy-partner-portal.md) |
| **Sofia (`bmad-agent-po` slicing & validation)** | [`spec-greenfield-field-inspection-app-2026-12-19`](greenfield-prompts/specs/spec-greenfield-field-inspection-app-2026-12-19/spec.md), [`rfc-oss-bigissue-2026-05-17`](greenfield-prompts/prds/rfc-oss-bigissue-2026-05-17/rfc.md), or [`sample-initiatives/`](sample-initiatives/README.md) |
| **Large codebase recon (`bmad-deep-recon`)** | [`existing-project-prompts/`](existing-project-prompts/README.md) (9 live OSS targets) + [`legacy-brownfield/`](greenfield-prompts/legacy-brownfield/legacy-order-fulfillment-wiki-2026-12-19/PURPOSE.md) |
| **Godot 4 games (`bmad-gds`)** | [`existing-project-prompts/thrive/`](existing-project-prompts/thrive/README.md) (C#), [`tanks-of-freedom-ii/`](existing-project-prompts/tanks-of-freedom-ii/README.md) (pure GDScript), or [`demo-ideas/games-and-playgrounds/`](demo-ideas/README.md) |
| **YouTube / Live Demo Builds (64 ideas)** | [`demo-ideas/README.md`](demo-ideas/README.md) — AgentCore/MCP, WebGPU photo/audio, games, open TTRPG/DM tools, reverse-engineer classics (Pharaoh/Caesar III), non-CRUD micro-SaaS |
| **Mainframe Modernization (COBOL/CICS/JCL)** | [`mainframe-modernization/README.md`](mainframe-modernization/README.md) — 3-tier zero-hardware macOS stack (runnable `LOANBILL.cbl`, AWS CardDemo, CICS GenApp, Hercules/TK5) |
| **Non-code (`creative` Clio / `founder` Nadia)** | [`non-code-prompts/`](non-code-prompts/README.md) |

See [`index.md`](index.md) for the complete catalog and skill utility matrix.

## License

MIT. See [LICENSE](LICENSE).
