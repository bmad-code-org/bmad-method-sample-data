# Challenge Epic Intent: Peak-Memory Panorama/Export Optimization or Open Lens Profile System

Grounded directly in LightCraft's `ROADMAP.md`, `docs/gaps.md`, and live multi-story epics:

## Option A — Peak-Memory Panorama Merge & Sharpened Export Epic ([lightcraft #6234](https://github.com/storytold/lightcraft/issues/6234))
A crisp, measurable 3-story systems performance epic across `crates/merge`, `crates/pipeline`, and `crates/engine`:
1. Skip full image+alpha clone when Boundary Warp is off ([lightcraft #6231](https://github.com/storytold/lightcraft/issues/6231)).
2. Normalize blend pyramids in-place ([lightcraft #6232](https://github.com/storytold/lightcraft/issues/6232)).
3. Bound ~40 bytes/pixel temporary storage during output sharpening ([lightcraft #6233](https://github.com/storytold/lightcraft/issues/6233)).
Includes profiling peak RSS/wall-clock time and proving pixel-exact output parity.

*(Companion performance epic: [lightcraft #5907](https://github.com/storytold/lightcraft/issues/5907) — 5-story epic reducing background CPU usage across `ui-egui`, `preview`, `faces`, and `engine`.)*

## Option B — Beta-Blocking Architecture Epic: Own Lens Profile System & Calibration Wizard ([lightcraft #329](https://github.com/storytold/lightcraft/issues/329), `ROADMAP.md` #7 / `docs/gaps.md` Gap 8B)
Design and slice an open curve-based lens profile format (distortion, chromatic aberration, vignetting across focal length & aperture), a multi-source profile picker (`in-file` / `lensdb` / `custom`), and an in-app calibration wizard + JSON exporter across `crates/lensdb`, `crates/pipeline`, `crates/gpu`, `crates/engine`, and `crates/ui-egui`.

## Option C — Pinned UI Token Consistency Epic ([lightcraft #5675](https://github.com/storytold/lightcraft/issues/5675))
Coordinate type-role migration ([lightcraft #5664](https://github.com/storytold/lightcraft/issues/5664)), spacing-scale adoption ([lightcraft #5665](https://github.com/storytold/lightcraft/issues/5665)), and migrating ~112 hard-coded colors to theme tokens ([lightcraft #5666](https://github.com/storytold/lightcraft/issues/5666)).
