# BMad Method Sample Data

Curated, purposeful test inputs for **BMad Method v7** (`main`, `dev`, or a local `bmad-bmm` worktree) inside cleanroom sandboxes and worktrees. Every sample exercises a concrete skill, workflow transition, or failure mode — from chaotic meeting transcripts and bloated LLM-slop PRDs to crisp 1-page specs, complete v7 initiative trees, 64 camera-ready demo ideas, 9 real large open-source codebases, and a zero-hardware mainframe modernization kit.

Upstream open-source repositories are **never vendored here**. Each existing-project or mainframe target folder holds only a `README.md` (upstream URL, pinned commit SHA, macOS setup/test commands, gotchas) plus grounded starter `intents/`, `defects/`, and `plans/`.

---

## Browse by Section

| Section | Contents | Go here when you want to… |
| --- | :---: | --- |
| **[`index.md`](index.md)** | Full matrix + catalog | Match a specific BMad v7 skill/agent to its best test fixtures in seconds |
| **[`companies/`](companies/README.md)** | 3 organizations · 9 independent builders | [Download the single HTML directory](companies/index.html) to browse fictional people and org charts offline. [See how to update the shared copy](companies/README.md#maintaining-the-directory). |
| **[`greenfield-prompts/`](greenfield-prompts/README.md)** | 31 entries (11 types) | Test cleanroom planning, `bmad-distill`, slop/contradiction critique, direct-to-Amelia intents, 1-page specs, and stale legacy doc packs |
| **[`existing-project-prompts/`](existing-project-prompts/README.md)** | 9 OSS repos (28 starters) | Run `bmad-deep-recon`, brownfield planning, `DEBUG`, or `bmad-gds` on real 400k–1M+ LOC codebases across 7 languages |
| **[`demo-ideas/`](demo-ideas/README.md)** | 64 intents (8 categories) | Pick a high-visual-impact YouTube/live-demo build (AgentCore/MCP, WebGPU/audio, games, open TTRPG/DM tools, reverse-engineer classics like *Pharaoh*/*Caesar III*, non-CRUD micro-SaaS, dev tools) |
| **[`mainframe-modernization/`](mainframe-modernization/README.md)** | 3-tier kit (5 intents + COBOL) | Demo or train on LLM-assisted COBOL/CICS/JCL modernization on macOS with zero mainframe hardware (runnable `LOANBILL.cbl`, AWS CardDemo, CICS GenApp, Hercules/TK5) |
| **[`sample-initiatives/`](sample-initiatives/README.md)** | 2 full v7 trees | Drop a ready-made `_bmad-output/` planning tree into a sandbox (1 gold-standard clean tree, 1 realistically drifted tree with `PURPOSE.md` answer key) |
| **[`non-code-prompts/`](non-code-prompts/README.md)** | 4 starters | Exercise `core-tools`, `creative` (Clio), and `founder` (Nadia) outside software repos (vaults, studios, strategy memos) |
| **[`training/`](training/README.md)** | Workshop skeleton | Rehearse live 2-round greenfield/brownfield sessions (raw prompt baseline vs. BMad workflow) |

---

## Fast Skill-to-Sample Quick-Picks

| What you want to test | Go straight to… |
| --- | --- |
| **`bmad-distill` (`purpose=coordination`)** | [`transcript-chaotic-launch-sync-2026-12-19`](greenfield-prompts/transcripts/transcript-chaotic-launch-sync-2026-12-19/transcript.md) *(actions, casual commitments & sneaky reversal)* |
| **`bmad-distill` (`purpose=understanding`)** | [`thread-noisy-incident-and-redesign-2026-12-19`](greenfield-prompts/threads/thread-noisy-incident-and-redesign-2026-12-19/thread.md) or [`prd-llm-slop-oververbose-2026-12-19`](greenfield-prompts/prds/prd-llm-slop-oververbose-2026-12-19/prd.md) |
| **Direct to Amelia (`bmad-agent-dev`)** | [`intent-cli-env-diff-guard-2026-12-19`](greenfield-prompts/intents/intent-cli-env-diff-guard-2026-12-19/intent.md), [`spec-greenfield-sqlite-queue-worker-2026-12-19`](greenfield-prompts/specs/spec-greenfield-sqlite-queue-worker-2026-12-19/spec.md), or [`initiative-clean-field-ops`](sample-initiatives/initiative-clean-field-ops/initiative-clean-field-ops.md) |
| **Critique / Review (`bmad-review`, John, Winston)** | [`brd-contradictory-billing-platform-2026-12-19`](greenfield-prompts/brds/brd-contradictory-billing-platform-2026-12-19/brd.md), [`prd-llm-slop-oververbose-2026-12-19`](greenfield-prompts/prds/prd-llm-slop-oververbose-2026-12-19/prd.md), or [`initiative-messy-partner-portal`](sample-initiatives/initiative-messy-partner-portal/initiative-messy-partner-portal.md) |
| **Sofia (`bmad-agent-po` slicing & validation)** | [`spec-greenfield-field-inspection-app-2026-12-19`](greenfield-prompts/specs/spec-greenfield-field-inspection-app-2026-12-19/spec.md), [`rfc-oss-bigissue-2026-05-17`](greenfield-prompts/prds/rfc-oss-bigissue-2026-05-17/rfc.md), or [`sample-initiatives/`](sample-initiatives/README.md) |
| **Large codebase recon (`bmad-deep-recon`)** | [`existing-project-prompts/`](existing-project-prompts/README.md) (9 live OSS targets) + [`legacy-brownfield/`](greenfield-prompts/legacy-brownfield/legacy-order-fulfillment-wiki-2026-12-19/PURPOSE.md) |
| **Godot 4 games (`bmad-gds`)** | [`existing-project-prompts/thrive/`](existing-project-prompts/thrive/README.md) (C#), [`tanks-of-freedom-ii/`](existing-project-prompts/tanks-of-freedom-ii/README.md) (GDScript), or [`demo-ideas/games-and-playgrounds/`](demo-ideas/games-and-playgrounds/) |
| **YouTube / Live Demo Builds (64 ideas)** | [`demo-ideas/README.md`](demo-ideas/README.md) — AgentCore/MCP, WebGPU/audio, games, open TTRPG/DM tools, reverse-engineer classics (*Pharaoh*/*Caesar III*), non-CRUD micro-SaaS |
| **Mainframe Modernization (COBOL/CICS/JCL)** | [`mainframe-modernization/README.md`](mainframe-modernization/README.md) — 3-tier zero-hardware macOS stack (runnable `LOANBILL.cbl`, AWS CardDemo, CICS GenApp, Hercules/TK5) |
| **Non-code (`creative` Clio / `founder` Nadia)** | [`non-code-prompts/`](non-code-prompts/README.md) |

See [`index.md`](index.md) for the complete Skill-to-Sample Utility Matrix and full catalog.

---

## How to Use This Repo

### 1. Cleanroom greenfield run (test `dev`, `main`, or first-run onboarding)

Keep sandboxes outside any directory that already contains an `AGENTS.md` or `.agents/` folder so no ancestor instructions leak in:

```bash
export SAMPLE_DATA=/path/to/bmad-method-sample-data

mkdir -p ~/bmad-sandboxes/try-1 && cd ~/bmad-sandboxes/try-1
git init -q -b main

# Optional: copy in a starter prompt (or leave completely empty to test from scratch)
cp "$SAMPLE_DATA/greenfield-prompts/intents/intent-cli-env-diff-guard-2026-12-19/intent.md" ./input.md

# Install from a local BMAD-METHOD worktree (or bmad-code-org/BMAD-METHOD for published main/dev).
# Omit setup.py if you want to test raw first-run onboarding.
npx --yes skills add /path/to/BMAD-METHOD -s bmad bmod-method -a claude-code codex -y
```

### 2. Brownfield run (worktree on a curated large OSS repo)

1. Pick a target from [`existing-project-prompts/`](existing-project-prompts/README.md) and clone it **once** into `~/bmad-sandboxes/targets/<target>` at its pinned SHA (following that target's `README.md`).
2. Create a fresh `git worktree` (or Orca worktree) for each experiment. On macOS APFS, copy `node_modules` in ~1s with `cp -cR <main-clone>/node_modules ./node_modules` (for Python repos, run `uv sync` instead).
3. Install whichever BMad branch/worktree you want to test directly into that worktree (check the target's `README.md` for upstream `.agents/` or `AGENTS.md` notes).
4. Start blank — **or** drop in one of that target's `intents/`, `defects/`, or `plans/`.

### 3. Mid-flight v7 initiative run (drop in an existing planning tree)

Copy either tree from [`sample-initiatives/`](sample-initiatives/README.md) straight into a sandbox's `_bmad-output/` to test Amelia picking up a `ready-for-dev` story, Sofia refining/replanning a drifted tree, `bmad-review` auditing PRD-vs-architecture contradictions, or `tickets.py status` / `trace`.

---

## License

MIT. See [LICENSE](LICENSE).
