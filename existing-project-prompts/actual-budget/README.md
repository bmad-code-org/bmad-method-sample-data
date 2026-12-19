# Actual Budget (`actualbudget/actual`)

Large, local-first personal finance monorepo spanning a React web client, shared accounting/CRDT engine, Express/SQLite sync server, component library, API SDK, and CLI. Builds fast locally with zero Docker required and includes a built-in demo/sample budget dataset.

## Upstream target

- **Repository:** `https://github.com/actualbudget/actual.git`
- **Pinned SHA:** `1de9968` (`:electron: Show the welcome screen when opened for the first time (#9996)`)
- **License:** MIT
- **Scale:** ~2,540 files / ~409k LOC across `packages/`
- **Key packages:**
  - `packages/loot-core/` — core accounting engine, SQLite/AQL queries, rules, importers, budget calculations, and server handlers (`src/server/`)
  - `packages/desktop-client/` — React web UI (`src/components/`)
  - `packages/component-library/` — shared UI primitives
  - `packages/crdt/` — local-first sync CRDT
  - `packages/sync-server/` — Express/SQLite sync server
  - `packages/api/` and `packages/cli/` — headless API SDK and CLI

## Clone & baseline setup

```bash
mkdir -p ~/bmad-sandboxes/targets
git clone https://github.com/actualbudget/actual.git ~/bmad-sandboxes/targets/actual-budget
cd ~/bmad-sandboxes/targets/actual-budget
git checkout 1de9968
yarn install
```

Useful verification commands inside the repo:

- Build browser + sync server: `yarn build:server` (or `yarn build:browser`)
- Run dev stack locally (serves on `http://localhost:5006`): `yarn start:server-dev`
- Run workspace tests: `yarn workspace @actual-app/loot-core test` or `yarn test`

## Spinning up an experiment worktree (Orca or git)

```bash
git -C ~/bmad-sandboxes/targets/actual-budget worktree add \
  ~/bmad-sandboxes/actual-exp-1 -b exp/try-1 1de9968

# macOS APFS fast zero-disk copy of node_modules (~1s instead of re-installing 1.4 GB):
cp -cR ~/bmad-sandboxes/targets/actual-budget/node_modules ~/bmad-sandboxes/actual-exp-1/node_modules
```

Then install whichever BMad state you want to test into `~/bmad-sandboxes/actual-exp-1`:

```bash
cd ~/bmad-sandboxes/actual-exp-1
# From local bmad-bmm worktree (or use bmad-code-org/BMAD-METHOD for published main/dev):
npx --yes skills add /path/to/bmad-bmm-worktree -s bmad bmod-method bmad-deep-recon bmad-agent-po bmad-agent-dev bmad-code-review -a claude-code codex -y
```

## Gotchas

- **Upstream repo ships its own agent configs:** Commit `1de9968` already contains `.agents/`, `.claude/`, `.codex/`, `.cursor/`, and a ~19 KB `AGENTS.md`.
  - Keep `AGENTS.md` when testing realistic brownfield onboarding (`bmad-project-context` / `bmad-deep-recon`).
  - If you want a clean BMad-only skill environment in an experiment worktree, clear upstream `.agents/skills` and `.claude/skills` (or `.claude/`) before installing BMad skills so upstream skills/commands don't mix with BMad.
- **Dev server port:** `yarn start:server-dev` binds to `:5006`; stop earlier runs before starting a second worktree server.

## Starters in this folder

| Folder | Entry | Good for testing |
| --- | --- | --- |
| `intents/` | [`intent-rule-dry-run-preview.md`](intents/intent-rule-dry-run-preview.md) | Single-story brownfield feature (Sofia or Amelia `SPEC` -> `BUILD` + review) |
| `intents/` | [`intent-recurring-bill-variance-alerts.md`](intents/intent-recurring-bill-variance-alerts.md) | Full multi-story epic (Mary/John/Winston/Sally/Sofia -> Amelia `ORCHESTRATE`) |
| `defects/` | [`defect-csv-import-duplicate-payee-whitespace.md`](defects/defect-csv-import-duplicate-payee-whitespace.md) | Repro-first debugging (`bmad-agent-dev` `DEBUG`) |
| `plans/` | [`story-budget-category-notes-search.md`](plans/story-budget-category-notes-search.md) | Jump straight to `bmad-agent-dev` `BUILD` or `bmad-code-review` without planning |
