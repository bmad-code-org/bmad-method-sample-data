# Defect: Auto Sync Crop Contradicts Target Photo's Own Aspect Lock (and 13" macOS Watermark Scroll Clip)

## Bug 1 — Pure-Rust deterministic engine repro ([lightcraft #6238](https://github.com/storytold/lightcraft/issues/6238))

When Auto Sync applies a crop edit that does not change aspect lock (such as `crop.straighten`), each target photo keeps its own aspect lock (e.g., `4:5`) while receiving a crop rect shaped by the active photo's lock — leaving the target photo with a crop rect whose ratio contradicts its displayed aspect lock.

- **Existing weak test:** `auto_sync_of_a_crop_angle_brings_the_active_rect_and_keeps_each_photos_lock` verifies the lock label is preserved without checking the resulting rect's aspect ratio.
- **Modules:** `crates/engine/src/lib.rs`, `crates/engine/src/sync*`, `crates/geom`.
- **Fast repro loop:** `cargo xtask test -p lightcraft-engine -- auto_sync_of_a_crop_angle` (headless, zero fixtures).

## Bug 2 — macOS 13" Export dialog Watermark scroll clip ([lightcraft #5762](https://github.com/storytold/lightcraft/issues/5762) / [lightcraft #6218](https://github.com/storytold/lightcraft/issues/6218))

On compact 13" macOS displays, checking Watermark in the Export dialog clips/hides controls below the image preview (including Graphic Watermark options) with no working scroll access. Reproducible deterministically in `crates/ui-egui/src/dialogs/` via `egui_kittest` or `lightcraft-cli snapshot` at constrained viewport heights.
