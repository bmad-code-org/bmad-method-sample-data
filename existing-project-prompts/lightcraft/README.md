# LightCraft (`storytold/lightcraft`)

Modern, clean-room open-source photo library and non-destructive RAW developer written from scratch in pure **Rust** (~17.1k stars, MIT / Apache-2.0) with a GPU-accelerated `wgpu`/Metal pipeline, 29 layered crates, desktop GUI (`egui`), headless CLI, and built-in MCP server.

## Upstream target

- **Repository:** `https://github.com/storytold/lightcraft.git`
- **Pinned SHA:** `3650f464a191` (`Merge pull request #6219`, 2026-12-19)
- **License:** Dual-licensed MIT OR Apache-2.0 *(brand assets in `docs/brand/` excluded)*
- **Stack:** Rust 1.95+ (97.9%, edition 2024), WGSL shaders, `wgpu`/Metal, `egui`, SQLite catalog
- **Key structure (enforced crate layering via `cargo xtask layers`):**
  - `apps/` — `lightcraft` (desktop GUI), `lightcraft-cli` (render/snapshot/MCP), `lightcraft-web` (WASM)
  - `crates/` (29 crates): L0 `geom`/`color`/`raster` -> L1 `raw`/`codecs`/`meta`/`develop`/`denoise`/`film`/`inpaint`/`faces` -> L2 `pipeline`/`lensdb` -> L3 `catalog`/`gpu`/`preview`/`merge`/`segment` -> L4 `engine` -> L5 `ui-egui`/`mcp` + `testkit`
  - `xtask/`, `ROADMAP.md`, `docs/gaps.md`, `AGENTS.md`

## Clone & baseline setup (macOS Apple Silicon)

Prerequisites: **Rust 1.95+** and Xcode Command Line Tools (`MACOSX_DEPLOYMENT_TARGET=11.0`). First build needs network access for GitHub workspace dependencies (`storytold/craft-libs`, `storytold/egui`, `storytold/winit`).

```bash
mkdir -p ~/bmad-sandboxes/targets
git clone https://github.com/storytold/lightcraft.git ~/bmad-sandboxes/targets/lightcraft
cd ~/bmad-sandboxes/targets/lightcraft
git checkout 3650f464a191
```

Useful commands (always use `cargo xtask` instead of raw `cargo test --workspace`!):

- Run desktop with throwaway in-memory library: `cargo run --release -p lightcraft -- --memory`
- Headless CLI render: `cargo run --release -p lightcraft-cli -- render photo.jpg -o out.jpg --set light.exposure=0.5`
- Fast branch CI (fmt, clippy, changed-crate tests, layers): `cargo xtask ci --quick`
- Targeted crate tests (RAM-aware thread cap): `cargo xtask test -p lightcraft-engine --keep-going`
- Structural checks: `cargo xtask layers`, `cargo xtask roots`, `cargo xtask parity`
- Full CI (+ Metal GPU equivalence): `cargo xtask ci --hardware`

## Gotchas

- **Upstream ships `AGENTS.md` and `CLAUDE.md` (`@AGENTS.md`):** Strict invariants enforced by `xtask`: `#![forbid(unsafe_code)]` (outside `sysmem`/`wincolor`), `#![deny(clippy::unwrap_used)]`, command-first mutations through `crates/engine` (for CLI/MCP parity), strict clean-room rule (never reference GPL photo code), and no committing `.claude/`/`.cursor/`.
- **Do NOT run raw `cargo test --workspace`:** It spawns too many UI test binaries in parallel and OOMs on high-core Macs. Always use `cargo xtask test`.
- **16 GB Mac release linking:** Building `lightcraft` and `lightcraft-cli` concurrently in `--release` (thin LTO) can OOM; use `CARGO_BUILD_JOBS=1 cargo build --release -p lightcraft -p lightcraft-cli`.
- **Keep local prefs clean:** Pass `--memory` or `LIGHTCRAFT_NO_PREFS=1` during testing.

## Starters in this folder

| Folder | Entry | Good for testing |
| --- | --- | --- |
| `intents/` | [`intent-edit-panel-changed-indicators-and-mask-subtract.md`](intents/intent-edit-panel-changed-indicators-and-mask-subtract.md) | Single-story Rust + UI/engine feature ([lightcraft #5674](https://github.com/storytold/lightcraft/issues/5674) / [lightcraft #5726](https://github.com/storytold/lightcraft/issues/5726)) |
| `intents/` | [`intent-lens-profiles-and-memory-epics.md`](intents/intent-lens-profiles-and-memory-epics.md) | Ambitious roadmap challenge epics ([lightcraft #6234](https://github.com/storytold/lightcraft/issues/6234), [lightcraft #329](https://github.com/storytold/lightcraft/issues/329), [lightcraft #5907](https://github.com/storytold/lightcraft/issues/5907)) |
| `defects/` | [`defect-auto-sync-crop-aspect-lock.md`](defects/defect-auto-sync-crop-aspect-lock.md) | Pure-Rust deterministic `DEBUG` ([lightcraft #6238](https://github.com/storytold/lightcraft/issues/6238) / [lightcraft #5762](https://github.com/storytold/lightcraft/issues/5762)) |
