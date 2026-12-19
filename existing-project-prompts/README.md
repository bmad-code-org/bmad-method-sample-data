# Existing-Project Prompts (Brownfield Targets)

Curated large open-source repositories paired with starter inputs for testing BMad Method workflows (`bmad-deep-recon`, `bmad-project-context`, Mary, John, Winston, Sally, Sofia, Amelia, `bmad-code-review`, and `bmad-gds`) and rehearsing brownfield workshops.

Upstream repositories are **never vendored here**. Each folder holds:

- `README.md` — upstream URL, pinned commit SHA, stack overview, macOS clone/worktree setup & test commands, and repo-specific gotchas (including upstream `AGENTS.md` / `.agents/` / AI-contribution policies).
- `intents/` — single-story feature intents **and** far-out multi-story roadmap challenge epics grounded in live open issues/RFCs.
- `defects/` — verified open bugs ready for repro-first `bmad-agent-dev` `DEBUG` or `bmad-deep-recon`.
- `plans/` *(where present)* — pre-baked v7 story specs ready to feed straight into `bmad-agent-dev` `BUILD` or `bmad-code-review`.

---

## Curated targets (9)

### Full-Stack & Enterprise

| Target | Upstream Repo | Pinned SHA | Stack & Scale | Highlights |
| --- | --- | --- | --- | --- |
| [`actual-budget/`](actual-budget/) | `actualbudget/actual` | `1de9968` | TS / React / Express / SQLite / CRDT (~409k LOC) | Fast local build (`:5006`), zero Docker, built-in sample dataset |
| [`fineract/`](fineract/) | `apache/fineract` | `a3c0bc61b3` | Java / Spring Boot / Gradle (1M+ LOC) | Massive regulated enterprise backend; great for `bmad-deep-recon` & Winston |

### Photography & RAW Editing

| Target | Upstream Repo | Pinned SHA | Stack & Scale | Highlights |
| --- | --- | --- | --- | --- |
| [`lightcraft/`](lightcraft/) | `storytold/lightcraft` | `3650f464a191` | Pure Rust + `wgpu`/Metal (29 crates, ~17k stars) | Native macOS Lightroom alternative with CLI, MCP server, strict layering, and `--memory` mode |
| [`darktable/`](darktable/) | `darktable-org/darktable` | `40ec7be30184` | Classic C (87%) + Lua + GTK3 (~13.7k stars) | Massive legacy C Lightroom Classic equivalent with `darktable-cli` & cmocka tests |

### Python Agentic AI Framework

| Target | Upstream Repo | Pinned SHA | Stack & Scale | Highlights |
| --- | --- | --- | --- | --- |
| [`pydantic-ai/`](pydantic-ai/) | `pydantic/pydantic-ai` | `a3710ebc14c5` | **Python (99%, ~81 MB)**, `uv` / `pytest` / `pyright` (~21.8k stars) | Strictly typed multi-provider agent framework (`pydantic_ai_slim`, `pydantic_graph`, `pydantic_evals`), neutral MIT library |

### Godot 4 Games (for `bmad-gds`)

| Target | Upstream Repo | Pinned SHA | Stack & Scale | Highlights |
| --- | --- | --- | --- | --- |
| [`thrive/`](thrive/) | `Revolutionary-Games/Thrive` | `66e906ceca2b` | Godot 4.8 .NET / C# (85%) + Arch ECS + Jolt | Massive evolutionary simulation (`v2.0.0` Multicellular done -> 3D Macroscopic/Aware epic); fast headless xUnit suite |
| [`tanks-of-freedom-ii/`](tanks-of-freedom-ii/) | `P1X-in/tanks-of-freedom-ii` | `5d3329c2faa0` | Godot 4.7.2, **98.7% pure strictly-typed GDScript** | Complete turn-based tactical strategy game with in-repo GDD (`docs/DESIGN.md`), AI brains, map editor, and multiplayer |

### Simulation

| Target | Upstream Repo | Pinned SHA | Stack & Scale | Highlights |
| --- | --- | --- | --- | --- |
| [`openttd/`](openttd/) | `OpenTTD/OpenTTD` | `f541b67a9d81` | Classic C++20 (~87%) + Squirrel scripts | Massive transport/economy sim, 100% open assets (OpenGFX), Catch2 + CTest *(local only — no LLM PRs upstream)* |
| [`abstreet/`](abstreet/) | `a-b-street/abstreet` | `0964f2931582` | Pure Rust (98%, 29 crates) | Real-world OpenStreetMap traffic sim with zero-GUI `headless` HTTP server & dormant upstream (zero churn) |
