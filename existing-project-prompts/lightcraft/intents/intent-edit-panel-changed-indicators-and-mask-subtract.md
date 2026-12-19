# Intent: Edit Panel Changed-Section Indicators (or Mask-from-Mask Subtraction)

## Option A — Tight UI + develop story: Mark changed Edit panel sections ([lightcraft #5674](https://github.com/storytold/lightcraft/issues/5674))

Collapsed Edit panel sections currently give no visual cue that they hold non-default adjustments.

- Add per-section non-default predicates in `crates/develop/src/settings.rs`.
- Render a small accent-colored dot (e.g., 6 pt) right after each modified section's title in `crates/ui-egui/src/panels/` with an accessible label (`"Changed"` via AccessKit / `src/i18n.rs`), leaving the right edge clear for a future bypass toggle.
- Update the indicator live when the last adjustment in a section is reset, and cover it with headless UI tests in `crates/ui-egui/src/tests/`.

## Option B — Full-stack photography feature: Subtracting masks from each other ([lightcraft #5726](https://github.com/storytold/lightcraft/issues/5726))

Allow subtracting an existing mask from another selected mask (Lightroom-style) rather than rebuilding the subtracted shape from scratch. Exercises LightCraft's strict layered & command-first architecture across `crates/develop` (mask stack model), `crates/pipeline` + `crates/gpu` (CPU/WGSL parity), `crates/engine` (`src/cmd/` + undo + MCP), and `crates/ui-egui`.
