# Thrive (`Revolutionary-Games/Thrive`)

Massive, ambitious open-source **Godot 4.8 (.NET / C#)** evolutionary simulation game (~3.9k stars, v2.0.0 Multicellular Stage complete, Arch ECS + JoltPhysics GDExtension + JSON simulation parameters). Hits **both** `bmad-gds` (Godot 4 game dev) and large-scale **simulation** in one real codebase.

## Upstream target

- **Repository:** `https://github.com/Revolutionary-Games/Thrive.git` *(note the hyphen in `Revolutionary-Games`)*
- **Pinned SHA:** `66e906ceca2b` (`Fixed the credits update script for the new wiki`, 2026-12-18; right after `v2.0.0`)
- **License:** GPL-3.0-or-later (with dynamic-mod linking exception)
- **Stack:** Godot 4.8 .NET, C# (85.3%, `.NET 11.0` / C# 15), GDScript (8.0%), C++ (5.5% — JoltPhysics & GDExtension), Arch ECS, xUnit + gdUnit4
- **Key directories:**
  - `src/` — stage-grouped C# & Godot scenes (`microbe_stage/`, `multicellular_stage/`, `macroscopic_stage/`, `awakening_stage/`, `society_stage/`, `industrial_stage/`, `space_stage/`, `ascension_stage/`, `auto-evo/`, `engine/`, `saving/`, `modding/`, `native/`, `extension/`)
  - `simulation_parameters/` — JSON balance/organelle/stage definitions + `Constants.cs`
  - `test/` — `code_tests/` (fast headless xUnit, no Godot needed) + `*.tests/` (gdUnit4 headless Godot)
  - `Scripts/`, `doc/` (`architecture.md`, `setup_instructions.md`, `testing.md`, `auto_evo.md`)

## Clone & baseline setup (macOS Apple Silicon)

Prerequisites:
1. **Godot 4.8 .NET** (`/Applications/Godot_mono.app`) with **both** `Godot` and `GodotSharp` symlinked onto `PATH`:
   ```bash
   mkdir -p ~/bin && cd ~/bin
   ln -s /Applications/Godot_mono.app/Contents/MacOS/Godot godot-mono
   ln -s /Applications/Godot_mono.app/Contents/Resources/GodotSharp GodotSharp
   ```
2. **.NET 11.0 SDK** (`arm64` macOS installer matching `global.json`).
3. **Git LFS >= 2.8.0** (`brew install git-lfs && git lfs install`) — mandatory for `assets/`.

```bash
mkdir -p ~/bmad-sandboxes/targets
git clone --recursive https://github.com/Revolutionary-Games/Thrive.git ~/bmad-sandboxes/targets/thrive
cd ~/bmad-sandboxes/targets/thrive
git checkout 66e906ceca2b

# Build C# BEFORE opening Godot (prevents Godot stripping C# scene properties):
dotnet build

# Fetch precompiled native libs (Jolt physics + GDExtension):
dotnet run --project Scripts -- native Fetch Install
```

Verification commands:

- Fast code-only xUnit tests (zero Godot/native libs needed): `dotnet run --project Scripts -- test --godot false`
- Filtered xUnit run: `dotnet run --project Scripts -- test --godot false --filter "FullyQualifiedName~DifficultyTests"`
- Headless gdUnit4 Godot tests: `dotnet run --project Scripts -- test --godot true --godot-reruns 1`
- Format/lint/compile check: `dotnet run --project Scripts -- check --diff-only`

## Gotchas

- **Upstream ships `AGENTS.md`:** Points to `doc/` architecture/ECS/testing guides and `dotnet run --project Scripts -- check --diff-only`. Upstream `CONTRIBUTING.md` allows AI coding assistance locally but bans AI-generated PR text, issues, and in-game text/translations.
- **Close Godot before `git checkout` / `git pull`:** Saving scenes while C# hot-reload is broken strips C# properties and signal connections.
- **Always symlink `GodotSharp` beside `godot-mono`:** Otherwise CLI runs fail with `.NET Assemblies not found`.
- **Clone with `--recursive` + Git LFS** and avoid spaces in the checkout path. Non-team contributors cannot push modified LFS binary assets upstream.
- **macOS quirks:** Debug GDExtension loading isn't supported on macOS yet ([Thrive #5727](https://github.com/Revolutionary-Games/Thrive/issues/5727)); editor uses release native libs.

## Starters in this folder

| Folder | Entry | Good for testing |
| --- | --- | --- |
| `intents/` | [`intent-cnidocyst-harpoon-and-colony-ai.md`](intents/intent-cnidocyst-harpoon-and-colony-ai.md) | `bmad-gds` gameplay/ECS feature ([Thrive #7216](https://github.com/Revolutionary-Games/Thrive/issues/7216) / [Thrive #2348](https://github.com/Revolutionary-Games/Thrive/issues/2348)) |
| `intents/` | [`intent-macroscopic-3d-ecosystem-epic.md`](intents/intent-macroscopic-3d-ecosystem-epic.md) | Massive 3.x roadmap challenge epic ([Thrive #4405](https://github.com/Revolutionary-Games/Thrive/issues/4405) + 3D Macroscopic/Aware vertical slice) |
| `defects/` | [`defect-auto-evo-toxin-predation-and-colony-capacity.md`](defects/defect-auto-evo-toxin-predation-and-colony-capacity.md) | Pure-C# deterministic xUnit `DEBUG` ([Thrive #7668](https://github.com/Revolutionary-Games/Thrive/issues/7668) / [Thrive #7578](https://github.com/Revolutionary-Games/Thrive/issues/7578)) |
