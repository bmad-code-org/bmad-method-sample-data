# Defect: Active Modules List Fails to Update (and Lua Startup Import Race)

## Bug 1 — Active modules list regression ([darktable #23490](https://github.com/darktable-org/darktable/issues/23490))

Two confirmed darkroom UI regressions in `src/libs/modulegroups.c`, `src/develop/develop.c`, and `src/gui/accelerators.c`:

1. Activating a preset via Lua (`dt.gui.action("iop/atrous/preset/clarity 20", 1.000, 0)`) enables the IOP without adding it to the **Active modules** group until toggled off/on.
2. Resetting history on an image that does not require `highlights` can leave the inactive module stuck in **Active modules**.

## Bug 2 — Deterministic CLI repro: Folder import starts before Lua scripts finish loading ([darktable #20717](https://github.com/darktable-org/darktable/issues/20717))

Launching `darktable -d lua /path/to/folder` races Lua script initialization against folder import so `post-import-image` hooks silently miss a large portion of imported images. Great for tracing startup sequencing across `src/common/darktable.c`, `src/lua/init.c`, `src/common/film.c`, and `src/control/jobs/film_jobs.c`.
