# Brownfield Targets

Curated large open-source repositories paired with starter inputs for testing BMad Method workflows (`bmad-deep-recon`, `bmad-project-context`, Sofia, Winston, Sally, Amelia, `bmad-code-review`) and rehearsing brownfield workshops.

Upstream repositories are **never vendored here**. Each folder holds only:

- `README.md` — upstream URL, pinned commit SHA, stack overview, clone/worktree setup commands, and repo-specific gotchas (such as upstream `.claude/` or `AGENTS.md` files).
- `intents/` — raw feature or epic intents tailored to that codebase (start at discovery/planning or jump to `bmad-agent-dev` `SPEC`).
- `defects/` — bug reports and investigation prompts for `bmad-agent-dev` `DEBUG` or `bmad-deep-recon`.
- `plans/` — pre-baked v7 story specs ready to feed straight into `bmad-agent-dev` `BUILD` when you want to skip planning.
- `training/` *(optional)* — facilitator notes or exercise prompts as workshops evolve.

## Available targets

| Target | Upstream Repo | Pinned SHA | Stack & Scale | Best For |
| --- | --- | --- | --- | --- |
| [`actual-budget/`](actual-budget/) | `actualbudget/actual` | `1de9968` | TypeScript/React/Express/SQLite monorepo (~400k LOC, Yarn 4) | Full-stack brownfield features, UI+API changes, multi-story epics, fast local build (`:5006`) |
| [`fineract/`](fineract/) | `apache/fineract` | `a3c0bc61b3` | Java/Spring Boot/Gradle multi-module banking backend (1M+ LOC) | `bmad-deep-recon`, `bmad-project-context`, enterprise architecture, regulated domain modeling |

## Quick workflow (Orca / clean worktree)

1. Clone the target repo once somewhere outside `bmad-code/oss/` and `bmad-code/demos/` (for example `~/bmad-sandboxes/targets/<target>`) at the pinned SHA listed in its `README.md`, and run its dependency setup once.
2. Create a fresh worktree (in Orca or via `git worktree add`) for each experiment.
3. Install whichever BMad branch/worktree you want to test (`main`, `dev`, or your local `bmad-bmm` worktree path) directly into that worktree — keep global agent skill dirs free of BMad so nothing leaks across experiments.
4. Optionally copy one starter file from `intents/`, `defects/`, or `plans/` into the worktree (or start completely blank).
