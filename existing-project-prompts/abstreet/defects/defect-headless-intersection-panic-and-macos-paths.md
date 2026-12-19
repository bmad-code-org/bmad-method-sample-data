# Defect: Headless Simulation Panics in `IntersectionSimState` (Verified macOS arm64 Repro)

## Bug 1 — Zero-GUI deterministic panic at HEAD ([a-b-street/abstreet #1170](https://github.com/a-b-street/abstreet/issues/1170) / [#1164](https://github.com/a-b-street/abstreet/issues/1164))

Verified reproducible on macOS 15 arm64 at HEAD `0964f29315`:

1. Start `cargo run --release --bin headless -- --port=1234` (after `cargo run --bin updater -- download --minimal`).
2. Run `python3 headless/examples/python_client.py` on the default Montlake map.
3. Around simulated time `10:37:00` after turn-conflict cycle wakeups, the server panics at `sim/src/mechanics/intersection.rs:1039` (`called Option::unwrap() on a None value` in `IntersectionSimState::handle_accepted_conflicts`).

Ideal for repro-first `bmad-agent-dev` `DEBUG` in pure Rust (`sim` + `headless`).

## Bug 2 — CWD-dependent `data/` panic on macOS ([a-b-street/abstreet #1122](https://github.com/a-b-street/abstreet/issues/1122))

Launching binaries from any directory outside the repo root panics at `abstio/src/abst_paths.rs:54` (`Can't find the data/ directory`). Fix path discovery to fall back to `std::env::current_exe()` parent directories and make release wrapper scripts resolve their own directory.
