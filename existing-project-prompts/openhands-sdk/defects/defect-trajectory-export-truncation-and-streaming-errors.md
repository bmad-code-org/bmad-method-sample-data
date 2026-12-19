# Defect: Trajectory Export Truncates Input Journal When Output Points to Same File

## Bug 1 — Clean, fast pure-Python `DEBUG` repro ([software-agent-sdk #7517](https://github.com/OpenHands/software-agent-sdk/issues/7517))

When trajectory export's output path resolves to the same file as the input trajectory journal (including via symlinks or relative paths), opening the output file for writing truncates the input journal before reading it, destroying the recorded trajectory.

- Write a deterministic `pytest` repro first (same path and symlink alias).
- Fix safely (reject same-file overwrite or stage to a sibling temp file + atomic replace) without breaking normal exports.

## Bonus fast Python bugs

- **[software-agent-sdk #7588](https://github.com/OpenHands/software-agent-sdk/issues/7588):** `DELETE /api/agent-profiles/{name}` racing a rename moves the active pointer off a profile that still exists.
- **[software-agent-sdk #7606](https://github.com/OpenHands/software-agent-sdk/issues/7606):** `LLM.acompletion` delays `on_token` callbacks and drops previously yielded chunks when a synchronous stream raises an error.
- **[software-agent-sdk #7583](https://github.com/OpenHands/software-agent-sdk/issues/7583):** Auto-title on the agent's LLM overwrites `per_turn_token`, causing Canvas's context ring to display the title call instead of the turn's real token usage.
