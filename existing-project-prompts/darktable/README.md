# Darktable (`darktable-org/darktable`)

Massive classic **C** open-source photography workflow application and non-destructive RAW developer (~13.7k stars, ~87% C) — the open-source counterpart to Lightroom Classic (Lighttable DAM + modular Darkroom pixelpipe + Lua scripting + optional ONNX/CoreML AI & MCP modules).

## Upstream target

- **Repository:** `https://github.com/darktable-org/darktable.git`
- **Pinned SHA:** `40ec7be30184` (`Add entry for 5.8.0 to appdata file`, 2026-12-19)
- **License:** GPL-3.0
- **Stack:** C (87.1%), Lua 5.4 (5.0%), C++ (3.2%), CMake, Ninja, GTK3, SQLite, OpenCL/CoreML
- **Key directories:**
  - `src/iop/` — image-operation (pixelpipe) processing modules
  - `src/views/` — top-level UI views (lighttable, darkroom, map, print, slideshow, tethering)
  - `src/libs/` — side-panel utility modules (snapshots, modulegroups, history, export, collect, masks)
  - `src/develop/` — pixelpipe engine, blend/masks, development state
  - `src/common/` — SQLite catalog/DAM, OpenCL, color management, EXIF, image cache
  - `src/gui/`, `src/dtgtk/`, `src/bauhaus/` — GTK3 UI shell & custom widgets
  - `src/lua/`, `src/ai/`, `src/mcp/`, `src/cli/`
  - `src/tests/` (`unittests/` via cmocka, `integration/` pixel-diff suite) & `dev-doc/`

## Clone & baseline setup (macOS Apple Silicon, macOS 15+)

```bash
mkdir -p ~/bmad-sandboxes/targets
git clone https://github.com/darktable-org/darktable.git ~/bmad-sandboxes/targets/darktable
cd ~/bmad-sandboxes/targets/darktable
git checkout 40ec7be30184

# Skip the ~1 GB integration test images submodule unless running pixel-diff tests:
git submodule init
git config submodule.src/tests/integration.update none
git submodule update

# Install Homebrew dependencies (.ci/Brewfile):
./packaging/macosx/1_install_hb_dependencies.sh
```

Build & test commands (matching upstream CI):

```bash
cmake -S . -B build -G Ninja \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_INSTALL_PREFIX="$PWD/install" \
  -DBUILD_TESTING=ON \
  -DDONT_USE_INTERNAL_LIBRAW=ON \
  -DUSE_GRAPHICSMAGICK=OFF \
  -DUSE_IMAGEMAGICK=ON \
  -DUSE_AI=ON
cmake --build build
ctest --test-dir build --output-on-failure
cmake --build build --target install
```

Fast headless smoke test (no GUI needed):

```bash
./install/bin/darktable-cli --width 1000 --height 1000 --hq true --apply-custom-presets false \
  data/pixmaps/256x256/darktable.png /tmp/dt-smoke.png --core --disable-opencl
```

Run isolated macOS GUI (keeps any personal library untouched):

```bash
./packaging/macosx/3_make_hb_darktable_package.sh
build/macosx/package/darktable.app/Contents/MacOS/darktable \
  --configdir /tmp/dt-config --cachedir /tmp/dt-cache
```

## Gotchas

- **Upstream ships `AGENTS.md` and `CLAUDE.md`:** Darktable maintains a detailed root `AGENTS.md` (with build rules, `dev-doc/` references, and per-commit bisect discipline) plus `CLAUDE.md` (`@AGENTS.md`). Respect upstream `AGENTS.md` and put local overrides in `AGENTS.local.md`.
- **Disable GraphicsMagick on Homebrew:** Homebrew's `graphicsmagick` breaks bundle relocation; always pass `-DUSE_GRAPHICSMAGICK=OFF -DUSE_IMAGEMAGICK=ON`.
- **Clean build dir across branch switches:** Wipe `build/` when dependencies or CMake options change.
- **OpenCL on macOS:** Apple's OpenCL stack differs from Linux/Windows; use `--core --disable-opencl` for deterministic CPU verification in `darktable-cli`.

## Starters in this folder

| Folder | Entry | Good for testing |
| --- | --- | --- |
| `intents/` | [`intent-individual-snapshot-deletion.md`](intents/intent-individual-snapshot-deletion.md) | Focused C/GTK + Lua single-story feature ([darktable #22299](https://github.com/darktable-org/darktable/issues/22299) / [darktable #21482](https://github.com/darktable-org/darktable/issues/21482)) |
| `intents/` | [`intent-post-downscale-finalsharpen-epic.md`](intents/intent-post-downscale-finalsharpen-epic.md) | Ambitious pixelpipe / GTK4 / DAM roadmap challenge epic ([darktable #13682](https://github.com/darktable-org/darktable/issues/13682) / [darktable #15920](https://github.com/darktable-org/darktable/issues/15920)) |
| `defects/` | [`defect-active-modules-and-lua-import-race.md`](defects/defect-active-modules-and-lua-import-race.md) | Repro-first C `DEBUG` & recon ([darktable #23490](https://github.com/darktable-org/darktable/issues/23490) / [darktable #20717](https://github.com/darktable-org/darktable/issues/20717)) |
