# Tactical Table Lite: VTT & Monster Tactics Director

*Format: Series · Demo hook: Clicking an enemy goblin scout on a crisp fog-of-war battlemap and seeing three smart, in-character tactical plays pop up—flanking, kicking over a brazier, or sounding the horn*

Most virtual tabletops make you choose between bloated, laggy spreadsheet monsters and barebones whiteboards—and in either case, tired DMs end up running every monster the same boring way: walk straight toward the nearest fighter and swing until dead. Tactical Table Lite is a snappy, zero-install browser battlemap paired with an agentic encounter director built strictly on open statblocks from **SRD 5.1/5.2 (CC-BY-4.0)** and **Pathfinder 2e (ORC)**.

Drop a map image or quick procedural dungeon layout onto the grid, place tokens, and you immediately get crisp dynamic fog-of-war, initiative tracking, elevation and terrain hazard tags (slick oil, choke points, crumbling ledges), and one-click range templates. When a monster's turn arrives, the Tactics Director reads the actual board geometry and that creature's intelligence, morale, and open statblock abilities to suggest two or three punchy tactical moves—pack wolves trying to isolate a wounded straggler, cowardly bandits ducking behind cover to use ranged crossbows, or an arrogant elemental shoving heroes into lava—while leaving final control 100% in the DM's hands.

From an engineering angle, this pairs clean 2D canvas rendering and raycasted line-of-sight with a fast tactical board evaluator. Computing cover, flanking geometry, threat zones, and movement paths deterministically in code before asking the agent to pick an in-character gambit keeps recommendations fast, legal under the open ruleset, and wildly entertaining to demo live.
