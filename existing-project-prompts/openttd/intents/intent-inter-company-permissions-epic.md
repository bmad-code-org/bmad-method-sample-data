# Challenge Epic Intent: Inter-Company Permissions & Infrastructure Sharing

Based on [OpenTTD Discussion #13498 — RFC: Inter-Company Permissions](https://github.com/OpenTTD/OpenTTD/discussions/13498) (unimplemented RFC).

Design, slice, and implement an asymmetric per-company permission matrix unlocking true multiplayer & AI **infrastructure sharing** and **asset handoffs** without breaking lockstep multiplayer determinism (`docs/desync.md`) or savegame compatibility (`docs/savegame_format.md`):

1. **Permission matrix & UI:** Per-peer-company toggles for road stops/depots, airports/hangars, docks/depots, and rails/stations/depots, plus optional remote start/stop authority for foreign vehicles on your network (`src/company_base.h`, `src/company_cmd.cpp`, `src/company_gui.cpp`).
2. **Pathfinder & signal integration:** Teach `src/pathfinder/yapf/` and `src/train_cmd.cpp` / `src/station_cmd.cpp` to respect shared infrastructure grants cleanly.
3. **Safe revocation semantics:** Revoking exclusive-infrastructure access safely evicts foreign vehicles (teleporting to nearest owner depot or selling if none exists) without corrupting rail reservations, signals, or lockstep sync.
4. **Asset transfers & stipends:** Rectangular "Give Infrastructure" tile transfer tool, in-depot "Transfer Vehicle to Company" handoff, and recurring stipends (`src/economy.cpp`, `src/saveload/`, `src/network/`).

*(Alternative simulation RFC epics: [OpenTTD Discussion #12751](https://github.com/OpenTTD/OpenTTD/discussions/12751) — exploit-proof company share/subsidiary economy; [OpenTTD Discussion #14381](https://github.com/OpenTTD/OpenTTD/discussions/14381) — CargoDist-aware station rating model in `src/linkgraph/`.)*
