# Intent: Compact Significant-Figure Finances Formatting (or Configurable macOS Data Directory)

## Option A — Economy UI + formatting unit-test story ([OpenTTD #15594](https://github.com/OpenTTD/OpenTTD/issues/15594))

Late-game company finances display 7–10 digit exact amounts that blur while unpaused and imply false precision under transfer accounting.

- Format displayed finances figures to 3–4 significant digits (e.g., `$123M`, `$12.3M`, `$1.23M`) with consistent scale/decimal precision across comparable figures (avoiding jarring `$1M` next to `$999k`).
- Preserve exact full-precision values on hover tooltips.
- Touchpoints: `src/company_gui.cpp`, `src/currency.cpp`, `src/strings.cpp`, `src/lang/english.txt`, and Catch2 unit tests in `src/tests/`.

## Option B — macOS data directory override ([OpenTTD #10125](https://github.com/OpenTTD/OpenTTD/issues/10125))

macOS hardcodes the personal data dir to `~/Documents/OpenTTD`, triggering heavy iCloud Drive sync churn during autosaves and testing. Add a clean user override (config/env/CLI or `~/Library/Application Support/OpenTTD` fallback) across `src/fileio.cpp`, `src/os/macosx/`, `src/openttd.cpp`, and `docs/directory_structure.md`.
