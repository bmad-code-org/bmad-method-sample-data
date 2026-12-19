# Defect: Auto-Evo Toxin Predation Ignores Organelle Upgrades (and Multicellular Capacity Mismatch)

## Bug 1 — Fast pure-C# xUnit repro ([Thrive #7668](https://github.com/Revolutionary-Games/Thrive/issues/7668))

`src/auto-evo/simulation/SimulationCache.cs` reads `RunnableProcesses` directly from the base organelle definition instead of applying organelle upgrades (e.g., `src/microbe_stage/organelle_components/ToxinUpgrades.cs`), skewing auto-evo toxin predation scoring.

- **Why it's ideal for `DEBUG`:** Runs headlessly in seconds with `dotnet run --project Scripts -- test --godot false` — no Godot editor or native libraries required.

## Bug 2 — Editor vs. Gameplay capacity mismatch ([Thrive #7578](https://github.com/Revolutionary-Games/Thrive/issues/7578))

A fully grown multicellular creature's actual max storage capacity diverges from what the editor predicts (likely specialization bonus mismatch across `src/multicellular_stage/CellBodyPlanInternalCalculations.cs`, `src/microbe_stage/ColonyCompoundBag.cs`, and `src/microbe_stage/systems/ColonyStatsUpdateSystem.cs`). The GitHub issue includes a repro save (`storageFromNumber.zip`).
