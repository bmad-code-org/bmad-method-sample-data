# Intent: OSM-Aware Traffic Signal Heuristics (or Configurable Synthetic Demand)

## Option A — Self-contained Rust simulation feature ([a-b-street/abstreet #8](https://github.com/a-b-street/abstreet/issues/8))

Auto-generated traffic signal policies in `map_model/src/make/traffic_signals/mod.rs` currently hardcode every phase duration to 30 seconds regardless of road hierarchy.

- Replace the flat 30s heuristic with road-rank-aware / intersection-aware green-time allocation (giving `primary`/`secondary` arterials longer cycles than `residential` cross-streets while keeping pedestrian crossings safe).
- Add deterministic unit and goldenfile tests in `map_model` and `tests` comparing before/after throughput on the minimal Montlake dataset.

## Option B — Configurable synthetic demand model ([a-b-street/abstreet #805](https://github.com/a-b-street/abstreet/issues/805))

The OSM-only home-to-work demand model hardcodes occupancy and mode share from building footprint area, causing unrealistic driver counts outside US suburbs. Honor OSM `building:levels` / `height` tags and expose configurable regional density and mode-split parameters across `map_model/src/make/buildings.rs`, `synthpop/src/make/`, and `cli` / `apps/game`.
