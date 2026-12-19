# Table Whisper: Live DM Copilot

*Format: Series · Demo hook: Speaking a messy mid-session improvisation out loud and watching a quiet sidebar card pop up with the exact open-SRD rule plus a gentle note that the blacksmith went missing two sessions ago*

Every Game Master knows the panic of running a live game—online or around a kitchen table—when players unexpectedly skip your carefully prepped dungeon and decide to interrogate a random dockworker about grappling rules. Table Whisper sits unobtrusively on a second screen or tablet, listening to live voice transcription or quick two-word DM jots, and surfaces bite-sized helper cards without ever interrupting the flow or trying to hijack the narrative.

Built exclusively on open RPG rulesets (**SRD 5.1/5.2 CC-BY-4.0**, **Pathfinder 2e ORC**, and **Cairn CC-BY-SA 4.0**), the copilot handles the four things DMs actually scramble for mid-scene: instant open-rules lookups with exact action costs, one-click NPC/tavern/rumor improvisation that matches your campaign's tone, quick balanced open-license statblocks when a bar fight breaks out, and quiet continuity alerts ("heads up—you told them the harbor master had a wooden leg in Session 3"). Watching it catch a live continuity slip on camera while staying totally calm and glanceable is pure gold for any TTRPG viewer.

The engineering craft here is all about latency, restraint, and scoped retrieval. Instead of dumping walls of text, a lightweight streaming listener extracts entity mentions and rules questions, runs fast local semantic search over the open rules corpus and your campaign memory store, and ranks only the top one or two highest-signal whisper cards so the DM stays locked in on their players.
