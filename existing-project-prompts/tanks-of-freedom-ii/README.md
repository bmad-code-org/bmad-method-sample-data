# Tanks of Freedom II (`P1X-in/tanks-of-freedom-ii`)

Complete, shipped open-source **Godot 4.7.2** turn-based tactical strategy game written in **98.7% pure strictly-typed GDScript** (294 `.gd` scripts, 661 `.tscn` scenes, 7 campaigns, AI brains, map/story editor, and multiplayer, plus an in-repo GDD in `docs/DESIGN.md`). Ideal for testing **`bmad-gds`** on idiomatic GDScript with zero `.NET`/C# toolchain overhead.

## Upstream target

- **Repository:** `https://github.com/P1X-in/tanks-of-freedom-ii.git`
- **Pinned SHA:** `5d3329c2faa0` (`Merge branch 'main'`, 2026-11-04, game v1.0.9)
- **License:** MIT code (`LICENSE.md`; audio/fonts/icons under CC BY-SA/CC0/OFL)
- **Stack:** Godot Engine 4.7.2 (standard GDScript edition — no `.NET`), GDScript (98.7%), GDShader (0.2%), Python 3 (translation scripts)
- **Key directories:**
  - `scenes/` — `abilities/`, `board/` (`logic/ai/`, `logic/events/`, `logic/scripting/`, `ui/`), `board_multiplayer/`, `board_online/`, `map/`, `map_editor/`, `tiles/`, `ui/`, `main_menu/`
  - `scripts/services/` — 14 autoload singletons (`state`/`match_setup.gd`, `map_manager.gd`, `campaign.gd`, `saves_manager.gd`, `multiplayer.gd`, `settings.gd`, etc.)
  - `assets/` (`campaigns/`, `maps/`, `units/`, `buildings/`, `translations/`)
  - `docs/` (`DESIGN.md` full GDD, `MANUAL.md` map/story editor guide)

## Clone & baseline setup (macOS)

Prerequisite: **Godot Engine 4.7.2-stable** (standard GDScript build; avoid opening in Godot 4.8+ to prevent mass resource-upgrade diffs).

```bash
mkdir -p ~/bmad-sandboxes/targets
git clone https://github.com/P1X-in/tanks-of-freedom-ii.git ~/bmad-sandboxes/targets/tanks-of-freedom-ii
cd ~/bmad-sandboxes/targets/tanks-of-freedom-ii
git checkout 5d3329c2faa0
```

Useful commands (assuming `godot` on `PATH` or `/Applications/Godot.app/Contents/MacOS/Godot`):

- First-time headless import: `godot --headless --path . --import`
- Launch game: `godot --path .`
- Open Godot editor: `godot --path . -e`
- Headless script-load & leak diagnostic: `godot --headless --path . --quit --verbose`

## Gotchas

- **Zero upstream AI config files:** Clean slate for `bmad-project-context` and BMad skills (no `AGENTS.md`, `.claude/`, or `.agents/`).
- **Strict static typing enforced as errors:** `project.godot` sets `untyped_declaration=2` and `inferred_declaration=2`. Every new/edited `.gd` file must use explicit static types (no untyped vars or `:=` from `Variant`).
- **Track `.uid` sidecars cleanly:** Godot 4.4+ tracks `*.gd.uid` files in git; create/rename scripts carefully so UIDs stay valid.
- **No test runner installed yet:** Adding GUT (`addons/gut`) is a great early story if you want automated headless regression tests.

## Starters in this folder

| Folder | Entry | Good for testing |
| --- | --- | --- |
| `intents/` | [`intent-seeded-deterministic-rng.md`](intents/intent-seeded-deterministic-rng.md) | Clean `bmad-gds` gameplay/engine story ([tanks-of-freedom-ii #40](https://github.com/P1X-in/tanks-of-freedom-ii/issues/40)) |
| `intents/` | [`intent-headless-sim-replay-and-ai-overhaul-epic.md`](intents/intent-headless-sim-replay-and-ai-overhaul-epic.md) | Ambitious `bmad-gds` multi-story challenge epics (Headless Sim + Replays, or Tactical AI + 5th Faction) |
| `defects/` | [`defect-cyclic-tile-leak-and-multiplayer-undo-rpc.md`](defects/defect-cyclic-tile-leak-and-multiplayer-undo-rpc.md) | Verified HEAD bugs for `DEBUG` ([tanks-of-freedom-ii #11](https://github.com/P1X-in/tanks-of-freedom-ii/issues/11) + multiplayer undo RPC desync) |
