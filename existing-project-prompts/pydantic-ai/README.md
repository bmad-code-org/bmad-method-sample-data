# Pydantic AI (`pydantic/pydantic-ai`)

Massive, strictly typed **Python** AI agent framework (~81.4 MB / 99% Python, ~21.8k stars, MIT) by the Pydantic team covering typed agents, multi-provider models, MCP tools, realtime voice, image generation, `pydantic_graph`, and `pydantic_evals`. Clean neutral developer library — ideal for testing BMad on a large modern Python + `uv` + `pytest` + `pyright` codebase.

## Upstream target

- **Repository:** `https://github.com/pydantic/pydantic-ai.git`
- **Pinned SHA:** `a3710ebc14c5` (`Ask Pax auto permissions only about destructive calls ... (#18746)`, 2026-12-19)
- **License:** MIT
- **Stack:** Python (99.1%, `uv`, `pytest`, `ruff`, `pyright`), minimal TypeScript (0.5%)
- **Key directories:**
  - `pydantic_ai_slim/` — core agent framework, models, messages, capabilities, MCP & toolsets
  - `pydantic_graph/` — typed state-machine / graph orchestration package
  - `pydantic_evals/` — evaluation & dataset framework
  - `clai/` — CLI package
  - `tests/`, `examples/`, `docs/`, `agent_docs/`, `scripts/`

## Clone & baseline setup (macOS)

Prerequisite: `uv` (`https://docs.astral.sh/uv/`).

```bash
mkdir -p ~/bmad-sandboxes/targets
git clone https://github.com/pydantic/pydantic-ai.git ~/bmad-sandboxes/targets/pydantic-ai
cd ~/bmad-sandboxes/targets/pydantic-ai
git checkout a3710ebc14c5

# Matches Makefile `install` (reinstalls griffelib cleanly):
uv sync --frozen --all-extras --all-packages --group lint --reinstall-package griffelib
```

Useful verification commands:

- Targeted tests: `uv run pytest tests/<path>`
- Lint & format: `make lint` (`uv run ruff format --check && uv run ruff check`) / `make format`
- Fast incremental typecheck (changed files): `make typecheck-changed` (`uv run python scripts/typecheck_changed.py`)
- Full Pyright typecheck: `make typecheck-pyright`

## Gotchas

- **Upstream ships `AGENTS.md`, `CLAUDE.md`, `.agents/`, `.claude/`, `.gemini/`, and `agent_docs/`:** Clear upstream `.agents/skills/` and `.claude/skills/` in an experiment worktree if you want a pure BMad-only skill set, while keeping `AGENTS.md` / `agent_docs/` when testing realistic brownfield onboarding.
- **Re-sync `uv` in new worktrees:** Python `.venv/bin/*` scripts hardcode absolute paths, so run `uv sync --frozen --all-extras --all-packages --group lint --reinstall-package griffelib` in new worktrees (fast via `uv`'s global cache) instead of copying `.venv`.
- **Keep `--reinstall-package griffelib`:** Per `Makefile`, syncing `griffe` 1.x away can remove `griffelib`'s files unless `--reinstall-package griffelib` is included.

## Starters in this folder

| Folder | Entry | Good for testing |
| --- | --- | --- |
| `intents/` | [`intent-capability-tool-return-metadata-and-egress.md`](intents/intent-capability-tool-return-metadata-and-egress.md) | Tight typed-Python single-story feature ([pydantic-ai #18728](https://github.com/pydantic/pydantic-ai/issues/18728) / [#18755](https://github.com/pydantic/pydantic-ai/issues/18755) / [#18709](https://github.com/pydantic/pydantic-ai/issues/18709)) |
| `intents/` | [`intent-stt-tts-roadmap-and-untrusted-tool-validation-epic.md`](intents/intent-stt-tts-roadmap-and-untrusted-tool-validation-epic.md) | Ambitious Python AI roadmap challenge epics ([pydantic-ai #16396](https://github.com/pydantic/pydantic-ai/issues/16396) / [#4262](https://github.com/pydantic/pydantic-ai/issues/4262) / [#12851](https://github.com/pydantic/pydantic-ai/issues/12851)) |
| `defects/` | [`defect-macos-persistent-shell-kill-hang-and-media-type.md`](defects/defect-macos-persistent-shell-kill-hang-and-media-type.md) | macOS-specific & media-typing `pytest` `DEBUG` bugs ([pydantic-ai #18739](https://github.com/pydantic/pydantic-ai/issues/18739) / [#18727](https://github.com/pydantic/pydantic-ai/issues/18727) / [#18717](https://github.com/pydantic/pydantic-ai/issues/18717)) |
