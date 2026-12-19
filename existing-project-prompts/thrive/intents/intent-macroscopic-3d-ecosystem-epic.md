# Challenge Epic Intent: 3D Macroscopic / Aware Stage Playable Ecosystem Vertical Slice

Now that [Thrive v2.0.0](https://github.com/Revolutionary-Games/Thrive/releases/tag/v2.0.0) completed the Multicellular Stage (stage 2 of 9), upstream focus has pivoted to **3.x — the 3D Macroscopic / Aware Stage**. The repo already contains a 3D metaball editor (`src/macroscopic_stage/editor/`, `DualContourer.cs`), 3D camera/movement (`MacroscopicCamera.cs`, `PlayerMacroscopicInput.cs`), skeletal `CreatureAI.cs`, and `AwareStageStarter.tscn`, making it an awesome multi-story `bmad-gds` challenge epic:

## Proposed Multi-Story Vertical Slice (grounded in open `stage:macroscopic` / `stage:aware` issues)

1. **Living Ecosystem Spawning & Entity Limits:** Re-implement creature spawning, despawning, and population caps ([Thrive #4405](https://github.com/Revolutionary-Games/Thrive/issues/4405)).
2. **Macroscopic Speciation & Editor Math:** Improve macroscopic species comparison ([Thrive #6482](https://github.com/Revolutionary-Games/Thrive/issues/6482)), fix MP cost prediction inconsistencies ([Thrive #7369](https://github.com/Revolutionary-Games/Thrive/issues/7369)), and fix metaball reparenting gaps ([Thrive #6672](https://github.com/Revolutionary-Games/Thrive/issues/6672)).
3. **3D Creature Feel & Camera Polish:** Fix 3D look camera getting stuck ([Thrive #4315](https://github.com/Revolutionary-Games/Thrive/issues/4315)), add mouse-look crosshair ([Thrive #4205](https://github.com/Revolutionary-Games/Thrive/issues/4205)), and wire underwater environmental blur ([Thrive #4229](https://github.com/Revolutionary-Games/Thrive/issues/4229)).

## Alternative Sci-Fi RTS Challenge Epic — Space Stage Fleet & Construction Loop
Take on the prototype `src/space_stage/` RTS loop anchored on [Thrive #4382](https://github.com/Revolutionary-Games/Thrive/issues/4382) (fleet left-click move order), [Thrive #5227](https://github.com/Revolutionary-Games/Thrive/issues/5227), and [Thrive #5018](https://github.com/Revolutionary-Games/Thrive/issues/5018).
