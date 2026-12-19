# Challenge Epic Intent: Export Final-Scale Rework & Post-Downscale Sharpening (or GTK4 Modernization)

Based on long-horizon roadmap tracking in Milestone [6.0](https://github.com/darktable-org/darktable/milestone/45) and pinned epics:

## Option A — Final-Scale Rework & Post-Downscale Sharpening ([darktable #13682](https://github.com/darktable-org/darktable/issues/13682))
High-priority pixelpipe & color-management challenge spanning `src/iop/`, `src/develop/`, `src/libs/export.c`, and OpenCL:
1. Re-architect export downscaling (`finalscale`) so downstream output-resolution operations can run reliably after resizing.
2. Introduce a hidden post-downscale sharpening IOP (`finalsharpen`) wired into export settings and presets.
3. Preserve color-pipeline accuracy, CPU/OpenCL parity, and headless pixel-diff integration tests.

## Option B — Partial Presets & Non-Destructive Styles ([darktable #23121](https://github.com/darktable-org/darktable/issues/23121) + [darktable #15805](https://github.com/darktable-org/darktable/issues/15805))
Redesign how styles and partial presets compose and preserve preset provenance in the SQLite DAM without breaking existing XMP sidecars or library databases.

## Option C — GTK4 UI Migration Slice ([darktable #15920](https://github.com/darktable-org/darktable/issues/15920) + [darktable #19596](https://github.com/darktable-org/darktable/issues/19596))
Take a bounded view or `src/dtgtk/` / `src/bauhaus/` widget subsystem through a GTK3 -> GTK4 architectural recon and migration slice.
