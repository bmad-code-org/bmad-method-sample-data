# OpenHands Software Agent SDK (`OpenHands/software-agent-sdk`)

Large, modular **Python** (90% Python / ~19.7 MB + 9% TypeScript client) AI agent runtime, tool framework, workspace abstraction, and Agent Server powering OpenHands V1 (MIT, `uv`-managed). Fills the dedicated large **Python agentic codebase** slot alongside the TypeScript/React [`openhands`](../openhands/README.md) Agent Canvas.

## Upstream target

- **Repository:** `https://github.com/OpenHands/software-agent-sdk.git`
- **Pinned SHA:** `e677905b39d1` (`chore(deps): bump @openrouter/sdk ... (#7653)`, 2026-12-19)
- **License:** MIT
- **Stack:** Python (90.0%, `uv >= 0.8.13`, `ruff`, `pytest`, pre-commit), TypeScript (8.9% in `clients/typescript`)
- **Key directories:**
  - `openhands-sdk/` — core agent loop, LLM wrapper, streaming, conversation state, events, trajectories
  - `openhands-tools/` — built-in tool implementations & MCP tool adapters
  - `openhands-workspace/` — local & containerized workspace runtimes
  - `openhands-agent-server/` — HTTP/WebSocket agent server, profiles, projects, API routes
  - `clients/typescript/` — typed TS client consumed by Agent Canvas
  - `tests/`, `examples/`, `scripts/`

## Clone & baseline setup (macOS)

Prerequisite: `uv >= 0.8.13` (Docker is optional — only needed for Docker runtime integration tests, not unit tests).

```bash
mkdir -p ~/bmad-sandboxes/targets
git clone https://github.com/OpenHands/software-agent-sdk.git ~/bmad-sandboxes/targets/openhands-sdk
cd ~/bmad-sandboxes/targets/openhands-sdk
git checkout e677905b39d1
uv sync --dev
```

Useful verification commands:

- Run targeted pytest suites: `uv run pytest tests/<path>`
- Lint & format (`ruff`): `uv run ruff check` / `uv run ruff format --check`
- Full repo setup via Makefile: `make build` / `make lint` / `make format`

## Gotchas

- **Upstream ships `AGENTS.md` and `.agents/`:** Clear upstream `.agents/skills/` in an experiment worktree if you want a pure BMad-only skill set, while keeping `AGENTS.md` when testing realistic brownfield onboarding.
- **Note Python `.venv` paths in worktrees:** Unlike `node_modules`, Python `.venv/bin/*` scripts embed absolute paths — run `uv sync --dev` inside new worktrees (fast thanks to `uv`'s global hardlink/CoW cache) rather than `cp -cR`ing `.venv`.

## Starters in this folder

| Folder | Entry | Good for testing |
| --- | --- | --- |
| `intents/` | [`intent-extensible-goal-loop-and-mcp-pinning.md`](intents/intent-extensible-goal-loop-and-mcp-pinning.md) | Clean pure-Python agentic single-story feature ([software-agent-sdk #7651](https://github.com/OpenHands/software-agent-sdk/issues/7651) / [#7432](https://github.com/OpenHands/software-agent-sdk/issues/7432) / [#6938](https://github.com/OpenHands/software-agent-sdk/issues/6938)) |
| `intents/` | [`intent-streaming-event-record-and-acp-parity-epic.md`](intents/intent-streaming-event-record-and-acp-parity-epic.md) | Ambitious Python agent-architecture roadmap epics ([software-agent-sdk #4671](https://github.com/OpenHands/software-agent-sdk/issues/4671), [#6017](https://github.com/OpenHands/software-agent-sdk/issues/6017), [#3606](https://github.com/OpenHands/software-agent-sdk/issues/3606)) |
| `defects/` | [`defect-trajectory-export-truncation-and-streaming-errors.md`](defects/defect-trajectory-export-truncation-and-streaming-errors.md) | Fast pure-Python `pytest` `DEBUG` starters ([software-agent-sdk #7517](https://github.com/OpenHands/software-agent-sdk/issues/7517), [#7588](https://github.com/OpenHands/software-agent-sdk/issues/7588), [#7606](https://github.com/OpenHands/software-agent-sdk/issues/7606)) |
