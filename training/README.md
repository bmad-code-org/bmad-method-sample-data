# Training & Workshop Rehearsal Notes

Personal scratchpad for rehearsing live brownfield and greenfield BMad workshops before ever packaging anything for external attendees.

## Classic 2-Round Brownfield Exercise Skeleton

1. **Pick a fast-building target** from [`../existing-project-prompts/`](../existing-project-prompts/README.md) (recommended for live sessions: `actual-budget` for TypeScript/React, `lightcraft` for Rust/photography, `tanks-of-freedom-ii` for Godot 4 GDScript, or `openhands` in `dev:mock` mode).
2. **Round 1 — Raw prompt baseline (15–20 min):** Spin up worktree A with no BMad skills; paste a starter from `intents/` or `defects/` and observe where bare prompting guesses conventions, misses callers, or leaves hidden regressions.
3. **Round 2 — Full BMad brownfield loop (25–35 min):** Spin up worktree B with BMad installed; run `bmad-project-context` / `bmad-deep-recon` -> Sofia (or Amelia `SPEC`) -> Amelia `BUILD` with review depth -> `bmad-code-review`, and compare diffs, test coverage, and architectural fit side by side.

Add dated session outlines, timing notes, or target-specific walkthroughs right in this folder as you rehearse.
