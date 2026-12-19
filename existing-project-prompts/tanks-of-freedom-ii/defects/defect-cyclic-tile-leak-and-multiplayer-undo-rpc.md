# Defect: Cyclic `RefCounted` Tile Memory Leak (and Multiplayer Undo RPC Desync)

## Bug 1 — Open memory leak across match reloads & exit ([tanks-of-freedom-ii #11](https://github.com/P1X-in/tanks-of-freedom-ii/issues/11))

Restarting missions leaks dozens of MB per reload, and `godot --headless --path . --quit --verbose` reports leaked `scenes/map/tile.gd` and `tile_fragment.gd` instances.

- **Verified root cause at HEAD:** `AbstractMapTile` (`scenes/map/tile.gd`) extends `RefCounted` and holds strong bidirectional `neighbours: Dictionary[String, AbstractMapTile]` references wired in `scenes/map/model.gd` (`connect_neightbours()`), forming reference cycles that are never broken on map teardown (`scenes/map/map.gd`).
- **Fix scope:** Break neighbor/fragment cycles explicitly on teardown (or use `WeakRef` / index-based lookup in `model.gd`) and verify clean teardown with `--verbose`.

## Bug 2 — Verified HEAD defect: Multiplayer Undo broadcasts End Turn instead of Undo

In `scenes/board_multiplayer/board_multiplayer.gd` (around lines 300–308), `_undo_unit_move()` runs `super._undo_unit_move()` locally and then invokes `_notify_end_turn.rpc()` instead of the adjacent `_notify_undo_unit_move.rpc()`, immediately desyncing remote peers by ending the turn while the local client undoes a move.
