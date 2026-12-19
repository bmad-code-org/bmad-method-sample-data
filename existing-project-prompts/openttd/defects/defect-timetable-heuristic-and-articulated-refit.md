# Defect: Timetable Heuristic Traps Vehicles After Clearing Travel Times (and Zero-Capacity Articulated Refit Bug)

## Bug 1 — Pure-vanilla 4-step repro ([OpenTTD #12980](https://github.com/OpenTTD/OpenTTD/issues/12980))

Create any vehicle with 2 stops, set a large travel time, then clear the travel time (or Ctrl-click Clear Time): the vehicle remains stuck in a timetabled state ("running early/late") and stalls at stations due to `UpdateVehicleTimetable()` heuristics and bulk clear-time flags.

- **Subsystems:** `src/timetable_cmd.cpp`, `src/timetable_gui.cpp`, `src/order_cmd.cpp`.

## Bug 2 — Zero-capacity leading articulated refit short-circuit ([OpenTTD #11034](https://github.com/OpenTTD/OpenTTD/issues/11034))

`HandleStationRefit` in `src/economy.cpp` short-circuits station auto-refits when a 0-capacity leading articulated vehicle part already matches the target cargo type (0-capacity parts don't update cargo on refit). Touchpoints: `src/economy.cpp`, `src/articulated_vehicles.cpp`, `src/vehicle_cmd.cpp`.

*(Bonus road-vehicle simulation bug: [OpenTTD #10028](https://github.com/OpenTTD/OpenTTD/issues/10028) — road vehicle overtaking stalls when multiple vehicles follow closely in `src/roadveh_cmd.cpp`.)*
