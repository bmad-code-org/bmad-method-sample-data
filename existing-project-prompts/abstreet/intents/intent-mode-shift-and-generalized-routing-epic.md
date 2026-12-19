# Challenge Epic Intent: Long-Term Mode Shift & Generalized Multi-Modal Routing

Based on [a-b-street/abstreet #448](https://github.com/a-b-street/abstreet/issues/448) (*Mode shift*), [a-b-street/abstreet #494](https://github.com/a-b-street/abstreet/issues/494) (*More realistic static routing*), and [a-b-street/abstreet #372](https://github.com/a-b-street/abstreet/issues/372) (*Public transit*).

Today A/B Street simulates only fixed short-term demand — adding bike lanes or bus lanes never causes people to switch modes. Build a realistic long-term **mode shift / induced demand** simulation loop across `map_model`, `synthpop`, `sim`, `headless`, and `apps/game`:

1. **Generalized multi-factor routing (`#494`):** Replace travel-time-only pathfinding with configurable `RoutingProfile` costs across driving, cycling, walking, and transit (signal waits, unprotected turns, bike stress/door-zone risk, elevation).
2. **Per-person mode choice & re-evaluation (`#448`):** Model person preferences and car-ownership constraints in `synthpop`, re-evaluating trip mode choices after street edits with trip caching to avoid contraction-hierarchy bottlenecks.
3. **Public transit & comparative analytics (`#372`):** Extend transit assignment / transit-signal priority and expose before/after "short-term vs. long-term mode shift" metrics in `apps/game` and `headless`.
