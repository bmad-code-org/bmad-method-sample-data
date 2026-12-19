# OpenTTD (`OpenTTD/OpenTTD`)

Legendary, massive **C++20** open-source transport & economy simulation (~8.6k stars, ~87% C++, 100% open assets via OpenGFX). Spans pathfinding (`yapf`), multi-commodity CargoDist flow graphs (`linkgraph`), lockstep multiplayer, Squirrel AI/GameScript runtime, NewGRF modding, Catch2 unit tests, and Squirrel regression suites.

> **Upstream AI policy warning:** `OpenTTD` ships an explicit `AGENTS.md` stating they **do not accept LLM-generated PRs or issues**. Use this repo strictly for local BMad experiments, training, and private forks — never submit AI-generated work upstream.

## Upstream target

- **Repository:** `https://github.com/OpenTTD/OpenTTD.git`
- **Pinned SHA:** `f541b67a9d81` (`Update: Translations from eints`, 2026-12-19)
- **License:** GPL-2.0
- **Stack:** C++20 (87.4%), C (9.3%), CMake + Ninja, Squirrel scripts, Obj-C++ Cocoa backend, Catch2 (`openttd_test`) + CTest regressions
- **Key directories:**
  - `src/` — `economy.cpp`, `pathfinder/yapf/`, `linkgraph/`, `train_*`, `roadveh_*`, `station_*`, `order_*`, `timetable_*`, `industry_*`, `town_*`, `newgrf/`, `saveload/`, `network/`, `script/`, `tests/`
  - `regression/` — Squirrel AI/GS end-to-end regression suites
  - `docs/` — `linkgraph.md`, `desync.md`, `savegame_format.md`, `directory_structure.md`

## Clone & baseline setup (macOS Apple Silicon)

Prerequisites: Xcode Command Line Tools + Homebrew deps + **OpenGFX** base graphics set:

```bash
brew install cmake ninja xz libpng lzo opusfile soxr

# OpenGFX base graphics (required for GUI and CTest regression targets):
mkdir -p ~/Documents/OpenTTD/baseset
curl -L https://cdn.openttd.org/opengfx-releases/0.6.0/opengfx-0.6.0-all.zip -o /tmp/opengfx.zip
unzip /tmp/opengfx.zip -d ~/Documents/OpenTTD/baseset && rm /tmp/opengfx.zip

mkdir -p ~/bmad-sandboxes/targets
git clone https://github.com/OpenTTD/OpenTTD.git ~/bmad-sandboxes/targets/openttd
cd ~/bmad-sandboxes/targets/openttd
git checkout f541b67a9d81
```

Configure, build, test, and run (must be out-of-source!):

```bash
cmake -B build -G Ninja \
  -DCMAKE_BUILD_TYPE=RelWithDebInfo \
  -DCMAKE_PREFIX_PATH="$(brew --prefix)"
cmake --build build -j "$(sysctl -n hw.logicalcpu)"

# Fast Catch2 unit tests:
./build/openttd_test

# Full CTest suite (Catch2 + Squirrel regressions):
ctest --test-dir build --output-on-failure -j "$(sysctl -n hw.logicalcpu)" --timeout 120

# Launch GUI (or headless dedicated server with -D):
./build/openttd
```

## Gotchas

- **In-source CMake builds fail by design:** Always use `-B build`.
- **Use `RelWithDebInfo`:** Default `Debug` builds are slow; `RelWithDebInfo` keeps symbols while running smoothly.
- **OpenGFX is mandatory:** Without a base graphics set in `~/Documents/OpenTTD/baseset/`, `./build/openttd` and `regression_*` CTest targets fail.
- **Upstream `AGENTS.md`:** Strictly forbids submitting LLM-generated PRs upstream. Local experiments only.
- **GRFCodec on PATH:** If installed locally, pass `-DGRFCODEC_EXECUTABLE="" -DNFORENUM_EXECUTABLE=""` so builds don't dirty tracked `.grf` files.

## Starters in this folder

| Folder | Entry | Good for testing |
| --- | --- | --- |
| `intents/` | [`intent-compact-finances-and-macos-data-dir.md`](intents/intent-compact-finances-and-macos-data-dir.md) | Tight C++20 single-story feature ([OpenTTD #15594](https://github.com/OpenTTD/OpenTTD/issues/15594) / [OpenTTD #10125](https://github.com/OpenTTD/OpenTTD/issues/10125)) |
| `intents/` | [`intent-inter-company-permissions-epic.md`](intents/intent-inter-company-permissions-epic.md) | Legendary multi-story simulation RFC epic ([OpenTTD Discussion #13498](https://github.com/OpenTTD/OpenTTD/discussions/13498)) |
| `defects/` | [`defect-timetable-heuristic-and-articulated-refit.md`](defects/defect-timetable-heuristic-and-articulated-refit.md) | Pure-vanilla C++ simulation bugs for `DEBUG` ([OpenTTD #12980](https://github.com/OpenTTD/OpenTTD/issues/12980) / [OpenTTD #11034](https://github.com/OpenTTD/OpenTTD/issues/11034)) |
