# Challenge Epic Intent: Headless Simulation & Replays — OR Tactical AI Overhaul & 5th Faction

Two rich multi-story **`bmad-gds`** challenge epics grounded directly in `docs/DESIGN.md`, `docs/MANUAL.md`, and live repo state:

## Option A — Headless Deterministic Simulation, Replay Viewer & AI Balance Suite
Anchored on [tanks-of-freedom-ii #40](https://github.com/P1X-in/tanks-of-freedom-ii/issues/40), [tanks-of-freedom-ii #11](https://github.com/P1X-in/tanks-of-freedom-ii/issues/11), and prior headless exploration ([tanks-of-freedom-ii PR #39](https://github.com/P1X-in/tanks-of-freedom-ii/pull/39)):
1. Decouple `GameBoard` rule resolution and AI turns from camera/animation `await`s (`scenes/board/board.gd`, `scenes/board/logic/ai/ai.gd`).
2. Add seeded `sim_rng` + serialized turn/command log and leak-free board teardown.
3. Wire GUT headless unit/skirmish regression tests.
4. Build an in-game match replay viewer, multiplayer desync state checksums, and a headless AI-vs-AI map balance runner.

## Option B — Tactical AI Overhaul (Difficulty Tiers & Coordination) + 5th Faction / Scenario Depth
Anchored on `scenes/board/logic/ai/` (currently single-tier greedy heuristic brains with hardcoded `EXPLORE_DISTANCE = 16`, `UNITS_HARD_LIMIT = 5`, `FAILSAFE = 4`), `docs/DESIGN.md` (which defines **Obsidian Night / Team Black** as a 5th faction with lore/theme but no playable roster), and `docs/MANUAL.md` (unimplemented `Unit tag` scenario triggers):
1. Design difficulty profiles + threat-map / focus-fire / objective-aware AI (`scenes/board/logic/ai/brains/`, `pathfinder.gd`, `collector.gd`).
2. Expose AI difficulty in skirmish/campaign setup (`scenes/ui/`, `scripts/services/match_setup.gd`).
3. Implement `Unit tag` triggers and richer victory conditions in `scenes/map_editor/story/` and `scenes/board/logic/scripting/`.
4. Expand playable faction/ability/Fog-of-War depth across `scenes/tiles/units/` and `scenes/abilities/`.
