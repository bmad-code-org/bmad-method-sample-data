# Open Chronicle: Deterministic Solo Tabletop RPG Engine

*Format: Series · Demo hook: Rolling a live d20 in the sidebar, watching the deterministic engine tick down torches and HP, and seeing the AI Game Master weave the exact miss into tense dungeon prose*

Solo tabletop RPGs powered purely by chat LLMs almost always drift into soft wish-fulfillment—hit points quietly heal themselves, inventory slots vanish, and every dangerous roll gets hand-waved into a cinematic win. Open Chronicle fixes that by splitting the Game Master in two: a strict, deterministic rules kernel built entirely on open systems—supporting **Cairn (CC-BY-SA 4.0)**, **Ironsworn (CC-BY-4.0)**, and **SRD 5.2 (CC-BY-4.0)** with zero proprietary IP—paired with an agentic narrator that only describes outcomes the engine actually rolled and committed to state.

On camera, the side-by-side layout makes the difference immediately obvious. On the left sits a tactile character sheet, inventory grid, countdown clocks, and an audible dice-and-oracle log; on the right flows moody atmospheric narration and quick action prompts. When you attempt a reckless leap over a crumbling bridge in Cairn, the engine runs the exact DEX save, applies fatigue directly to an inventory slot, advances the wandering-monster hazard die, and hands the strict state delta to the narrator so consequences actually bite.

Under the hood, this is an awesome demonstration of tool-using agents wrapped around an immutable state machine. Every turn emits a structured event log—dice seed, rule citation from the open SRD/Cairn ruleset, state diff, and scene summary—giving you full campaign rewind, branching "what if" replays, and verifiable rules fidelity that tabletop purists can actually trust.
