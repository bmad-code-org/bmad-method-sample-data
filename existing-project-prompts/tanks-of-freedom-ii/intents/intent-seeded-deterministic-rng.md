# Intent: Deterministic Per-Match Simulation RNG & Seeded Skirmishes

Based on [P1X-in/tanks-of-freedom-ii #40](https://github.com/P1X-in/tanks-of-freedom-ii/issues/40).

Today gameplay randomness (`AbstractAIBuildingBrain._select_random_spawn_point()` calling `Array.shuffle()` and `CollateralManager` calling global `randi()`/`randf()`) shares Godot's unseeded global RNG stream with cosmetic effects like `scenes/camera.gd` screen shake and `scenes/board/board.gd` random soundtrack selection.

Introduce a clean per-match seeded simulation RNG:

- Own a dedicated `RandomNumberGenerator` instance on match/board state (`scenes/board/logic/state.gd` / `scenes/board/board.gd`), initialized from a match seed.
- Route gameplay-affecting randomness (`scenes/board/logic/collateral.gd`, `scenes/board/logic/ai/brains/abstract_building_brain.gd`, etc.) through the match RNG while leaving purely cosmetic effects on the global RNG.
- Persist the match seed and RNG state in `scripts/services/saves_manager.gd` and synchronize the match seed in `scenes/board_multiplayer/board_multiplayer.gd`.
- Honor `project.godot`'s strict GDScript static-typing error rules (`untyped_declaration=2`, `inferred_declaration=2`).

*(Alternative gameplay UX story grounded in HEAD: upgrade v1.0.8's hidden single-move `R`-key undo in `scenes/board/board.gd` into a turn-local undo stack with HUD button and guards against attacks/captures/scripted triggers.)*
