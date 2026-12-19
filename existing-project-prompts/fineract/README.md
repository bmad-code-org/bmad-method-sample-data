# Apache Fineract (`apache/fineract`)

Large, multi-module Java / Spring Boot / Gradle enterprise core banking platform (loans, progressive loan schedules, savings, accounting, Close-of-Business batch jobs, Avro eventing, RBAC security). Ideal for testing `bmad-deep-recon`, `bmad-project-context`, Winston (architecture), and regulated brownfield planning/investigation.

## Upstream target

- **Repository:** `https://github.com/apache/fineract.git`
- **Pinned SHA:** `a3c0bc61b3` (`Merge pull request #6611`)
- **License:** Apache-2.0
- **Scale:** Multi-module Gradle workspace (`fineract-core`, `fineract-loan`, `fineract-progressive-loan`, `fineract-savings`, `fineract-accounting`, `fineract-cob`, `fineract-command*`, `fineract-avro-schemas`, `fineract-security`, `fineract-provider`, etc.)

## Clone & baseline setup

```bash
mkdir -p ~/bmad-sandboxes/targets
git clone https://github.com/apache/fineract.git ~/bmad-sandboxes/targets/fineract
cd ~/bmad-sandboxes/targets/fineract
git checkout a3c0bc61b3
```

Useful verification commands (requires JDK 21+):

- Compile a focused module quickly: `./gradlew :fineract-progressive-loan:test` or `./gradlew :fineract-loan:compileJava`
- Skip heavy integration tests when iterating locally: `./gradlew check -x test`

## Spinning up an experiment worktree (Orca or git)

```bash
git -C ~/bmad-sandboxes/targets/fineract worktree add \
  ~/bmad-sandboxes/fineract-exp-1 -b exp/try-1 a3c0bc61b3
```

Then install whichever BMad state you want to test into `~/bmad-sandboxes/fineract-exp-1`:

```bash
cd ~/bmad-sandboxes/fineract-exp-1
npx --yes skills add /path/to/bmad-bmm-worktree -s bmad bmod-method bmad-deep-recon bmad-project-context bmad-agent-architect bmad-agent-po bmad-agent-dev -a claude-code codex -y
```

## Gotchas

- **Upstream repo ships its own `.claude/` and `AGENTS.md`:** Check `.claude/` in new worktrees if you want pure BMad-only skill isolation; keep `AGENTS.md` when testing realistic brownfield discovery.
- **Build weight:** Full Gradle test runs are heavy. Prefer `bmad-deep-recon`, `bmad-project-context`, architecture/planning, or targeted single-module unit tests (`:fineract-progressive-loan:test`, `:fineract-loan:test`) for fast interactive loops.

## Starters in this folder

| Folder | Entry | Good for testing |
| --- | --- | --- |
| `intents/` | [`intent-recon-loan-cob-pipeline.md`](intents/intent-recon-loan-cob-pipeline.md) | `bmad-deep-recon` & `bmad-project-context` on a massive enterprise codebase |
| `intents/` | [`intent-grace-period-audit-event.md`](intents/intent-grace-period-audit-event.md) | Regulated brownfield feature planning (Sofia + Winston + Amelia) |
| `defects/` | [`defect-progressive-loan-reschedule-rounding.md`](defects/defect-progressive-loan-reschedule-rounding.md) | Deep codebase investigation / `bmad-agent-dev` `DEBUG` |
