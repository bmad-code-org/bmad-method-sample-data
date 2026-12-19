# Intent: Colony-Aware Microbe AI (or Cnidocyst Harpoon Organelle)

## Option A — Pure C#/ECS AI simulation feature (zero art/LFS blockers): Colony-aware microbe AI ([Thrive #2348](https://github.com/Revolutionary-Games/Thrive/issues/2348))

Today NPC microbe AI (`src/microbe_stage/systems/MicrobeAISystem.cs`) evaluates colony members as isolated individual cells. Extend the AI to understand multicellular colonies:

- Compute colony-level threat/size and aggregate capabilities instead of single-cell metrics.
- Update target selection, hunting, and fleeing heuristics for both solo cells encountering colonies and colonies hunting/fleeing other organisms.
- Cover core scoring and decision logic with fast headless xUnit tests (`test/code_tests/`) and `test/microbe_stage.tests/`.

## Option B — Active gameplay mechanic (`bmad-gds` showcase): Cnidocyst harpoon organelle ([Thrive #7216](https://github.com/Revolutionary-Games/Thrive/issues/7216))

The 3D asset is already merged; build the gameplay/ECS half of the multicellular **Cnidocyst** external organelle: an active ability that fires a harpoon projectile, attaches to a hit physics body, and reels it in (`simulation_parameters/microbe_stage/organelles.json`, `src/microbe_stage/organelle_components/`, `src/microbe_stage/systems/`, `src/multicellular_stage/`).

*(Alternative UI+simulation feature: [Thrive #5277](https://github.com/Revolutionary-Games/Thrive/issues/5277) — preview auto-evo population survival after a patch migration.)*
