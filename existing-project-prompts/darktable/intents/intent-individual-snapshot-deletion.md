# Intent: Individual Snapshot Deletion (or Lua DAM Change Events)

Based on [darktable #22299](https://github.com/darktable-org/darktable/issues/22299) (Milestone 6.0).

## Primary single-story feature — Per-snapshot delete (#22299)

In darktable's Darkroom, the Snapshots panel currently only allows clearing **all** snapshots at once. Add a per-snapshot delete action so photographers can remove an individual snapshot without discarding the rest of their comparison set:

- Add a delete control per snapshot row in `src/libs/snapshots.c` using darktable's existing `dtgtk` button/icon conventions and theme CSS (`data/themes/`).
- Clean up the removed snapshot's cached surface/state and update selection/split-view comparison state cleanly if the deleted snapshot was active.
- Ensure Lua bindings (`src/lua/`) stay consistent if snapshots are listed or manipulated via script.

## Alternative headless-testable C->Lua story — Expose DAM change events (#21482)

Based on [darktable #21482](https://github.com/darktable-org/darktable/issues/21482): internal C signals (`DT_SIGNAL_*`) already fire when tags, geotags, metadata, star ratings, or color labels change in lighttable, but none are registered with `dt_lua_event_add`. Wire them cleanly in `src/lua/events.c`, `src/lua/init.c`, and `src/control/signal.h` with cmocka unit tests under `src/tests/unittests/lua/`.
