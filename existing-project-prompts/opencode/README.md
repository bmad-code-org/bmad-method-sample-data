# OpenCode (`anomalyco/opencode`)

Massive, fast-moving open-source AI coding agent (~234k stars, MIT) combining a **TypeScript / Bun / Effect v4** core/server/CLI/TUI spine with **Rust** native workspaces (Rune GPU desktop app, native `cli-rs`, and `ai-rs`). Includes living V2 architecture specs in `specs/v2/`.

## Upstream target

- **Repository:** `https://github.com/anomalyco/opencode.git`
- **Default branch:** `dev`
- **Pinned SHA:** `509e814fbf9e` (`perf(desktop): scope projection wanted and full-projection checks per session`, 2026-12-19)
- **License:** MIT
- **Stack:** Rust (43.1%), TypeScript (32.8% — Bun + Turborepo + Effect v4 + Drizzle SQLite), MDX (20.7%)
- **Key directories:**
  - `packages/` (TS V2 spine): `schema` -> `core` & `protocol` -> `server`; `client` (generated TS + Rust client) -> `sdk`; `cli`, `tui`, `ui`, `theme`, `locale`, `plugin`, `plugins/*`, `ai`, `codemode`, `effect-drizzle-sqlite`, `process-daemon`, `simulation`
  - `packages/desktop/` (Rune native GPU / WebGPU Rust app), `packages/cli-rs/` (`opencode-native` Rust CLI), `packages/ai-rs/`
  - `specs/v2/` — living architecture specs (`session.md`, `tools.md`, `push.md`, `event-stream-architecture.md`, `identities.md`, `provider-policy.md`)

## Clone & baseline setup

Prerequisites: **Bun `>= 1.4.4`** (for TS packages) and **Rust `1.99.1`** (pinned in `packages/desktop/rust-toolchain.toml` & `packages/cli-rs/rust-toolchain.toml` if building desktop/Rust crates or running `client` codegen).

```bash
mkdir -p ~/bmad-sandboxes/targets
git clone https://github.com/anomalyco/opencode.git ~/bmad-sandboxes/targets/opencode
cd ~/bmad-sandboxes/targets/opencode
git checkout 509e814fbf9e
bun install
```

Useful verification commands (always run tests **inside a package**, not from root):

- Run dev CLI/TUI: `bun dev [directory]` (or `bun run dev:live [directory]` against an existing background server)
- Run server: `bun dev serve --port 4096`
- Run per-package tests: `cd packages/core && bun run test` (same for `packages/tui`, `packages/cli`)
- Run per-package typecheck: `cd packages/core && bun typecheck`
- Monorepo lint + typecheck: `bun run check`
- Regenerate client after `protocol`/`server` changes: `cd packages/client && bun run generate`
- Fast macOS Rune desktop dev loop: `cd packages/desktop && scripts/dev-fast.sh`

## Gotchas

- **Extensive upstream `AGENTS.md` tree (18 files):** Root `AGENTS.md` + 17 nested `AGENTS.md` files + `packages/desktop/CLAUDE.md` + `.opencode/` dogfood config. No `.agents/` or `.claude/` dirs exist at root, so BMad skills install cleanly alongside upstream `AGENTS.md`.
- **Root `bun test` intentionally exits 1:** Always `cd` into the affected package (e.g., `cd packages/core && bun run test`).
- **macOS SQLite 3.39.4 compatibility rule:** `bun:sqlite` on macOS loads system `libsqlite3.dylib` (older than Linux CI's bundled SQLite); `packages/core/AGENTS.md` bans SQL features newer than SQLite 3.39.4 and requires additive-only schema migrations.
- **Desktop `--release` trap:** Plain `cargo build --release` in `packages/desktop` uses fat LTO (~25–60 min, ~10 GB RAM); always use `scripts/dev-fast.sh` or `--profile release-quick`.
- **Keep `packages/ai` and `packages/ai-rs` in sync** if editing provider/model logic.

## Starters in this folder

| Folder | Entry | Good for testing |
| --- | --- | --- |
| `intents/` | [`intent-cli-run-parent-session.md`](intents/intent-cli-run-parent-session.md) | Clean single-story CLI + core feature ([opencode #73573](https://github.com/anomalyco/opencode/issues/73573) / [opencode #70484](https://github.com/anomalyco/opencode/issues/70484)) |
| `intents/` | [`intent-execution-sandboxing-and-permissions-epic.md`](intents/intent-execution-sandboxing-and-permissions-epic.md) | Ambitious multi-story agentic roadmap epic ([opencode #48411](https://github.com/anomalyco/opencode/issues/48411) / [opencode #64073](https://github.com/anomalyco/opencode/issues/64073)) |
| `defects/` | [`defect-patch-project-unvalidated-canonical-path.md`](defects/defect-patch-project-unvalidated-canonical-path.md) | Reproduced V2 bugs for `DEBUG` ([opencode #73553](https://github.com/anomalyco/opencode/issues/73553) / [opencode #67295](https://github.com/anomalyco/opencode/issues/67295)) |
