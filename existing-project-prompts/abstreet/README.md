# A/B Street (`a-b-street/abstreet`)

Large **Rust** (98%) real-world OpenStreetMap traffic and urban-planning simulation (~8.2k stars, Apache-2.0, 29-member Cargo workspace) modeling individual cars, bikes, pedestrians, transit, and traffic signals on real city maps, with both a native GUI (`game`, `ltn`) and a **headless HTTP simulation server** (`headless`).

> **Maintenance note:** Upstream moved to successor tools at `abstreet.uk` and is effectively dormant (last push Sep 2025) — ideal for brownfield exercises because upstream will not churn underneath you.

## Upstream target

- **Repository:** `https://github.com/a-b-street/abstreet.git` *(canonical owner is `a-b-street`)*
- **Pinned SHA:** `0964f2931582` (`Update x11-dl to 2.21.0`, 2025-09-10)
- **License:** Apache-2.0
- **Stack:** Rust (98.0%, stable Rust >= 1.71; verified on macOS 15 arm64 with `rustc 1.91+`), 29 Cargo crates
- **Key crates:**
  - Map & sim core: `raw_map`, `convert_osm`, `map_model`, `sim`, `synthpop`, `blockfinding`
  - UI & apps: `widgetry` (2D OpenGL GUI), `map_gui`, `apps/game`, `apps/ltn`, `apps/fifteen_min`, `apps/osm_viewer`
  - Headless & tooling: `headless` (HTTP sim API server), `cli`, `updater`, `abstio`, `tests`

## Clone & baseline setup (macOS)

Prerequisites: Stable Rust toolchain (no extra native libs required unless enabling `--features importer/scenarios` which needs `gdal`).

```bash
mkdir -p ~/bmad-sandboxes/targets
git clone https://github.com/a-b-street/abstreet.git ~/bmad-sandboxes/targets/abstreet
cd ~/bmad-sandboxes/targets/abstreet
git checkout 0964f2931582

# Download minimal map dataset (required before running apps/headless):
cargo run --bin updater -- download --minimal
```

Useful commands (always run from the workspace root!):

- Run GUI traffic sim: `RUST_BACKTRACE=1 cargo run --bin game --release`
- Run headless HTTP simulation server (zero GUI): `cargo run --release --bin headless -- --port=1234`
- Run unit & goldenfile tests: `cargo test` (or targeted `cargo test -p map_model`)
- Run full integration tests (needs minimal `data/`): `cargo test -p tests -- --ignored`
- Lint & format: `cargo clippy` / `cargo fmt`

## Gotchas

- **Zero upstream AI config files:** No `AGENTS.md`, `.claude/`, or `.agents/` — clean slate for `bmad-project-context` and BMad skills.
- **Run binaries from the workspace root:** `abstio/src/abst_paths.rs` searches for `data/` relative to `cwd` rather than `current_exe()` (see [abstreet #1122](https://github.com/a-b-street/abstreet/issues/1122)).
- **First build needs GitHub network access** for git-pinned crate deps (`geom`, `osm2streets`, `glutin`).
- **Avoid `--features importer/scenarios`** unless `brew install gdal` is installed.

## Starters in this folder

| Folder | Entry | Good for testing |
| --- | --- | --- |
| `intents/` | [`intent-traffic-signal-heuristics-and-demand.md`](intents/intent-traffic-signal-heuristics-and-demand.md) | Clean pure-Rust single-story feature ([abstreet #8](https://github.com/a-b-street/abstreet/issues/8) / [abstreet #805](https://github.com/a-b-street/abstreet/issues/805)) |
| `intents/` | [`intent-mode-shift-and-generalized-routing-epic.md`](intents/intent-mode-shift-and-generalized-routing-epic.md) | Ambitious urban-simulation roadmap epic ([abstreet #448](https://github.com/a-b-street/abstreet/issues/448) + [#494](https://github.com/a-b-street/abstreet/issues/494) + [#372](https://github.com/a-b-street/abstreet/issues/372)) |
| `defects/` | [`defect-headless-intersection-panic-and-macos-paths.md`](defects/defect-headless-intersection-panic-and-macos-paths.md) | Verified macOS arm64 zero-GUI panic repro for `DEBUG` ([abstreet #1170](https://github.com/a-b-street/abstreet/issues/1170) / [abstreet #1122](https://github.com/a-b-street/abstreet/issues/1122)) |
