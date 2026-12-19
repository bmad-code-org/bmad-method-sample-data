# Defect: `PATCH /api/project/:id` Accepts Unvalidated Canonical Paths Without Remapping Worktrees or Sessions

Based on [anomalyco/opencode #73553](https://github.com/anomalyco/opencode/issues/73553) (labeled `reproduced`, `version/v2`).

## Summary

`PATCH /api/project/:projectID` forwards `canonical` straight to `Project.update`, which overwrites `worktree` without:
1. Verifying that the target path exists and is a directory,
2. Checking for collisions against other unarchived projects, or
3. Transactionally remapping associated `worktree` and `session` rows.

As a result, existing sessions disappear from per-directory listings and the previous project row is swept after 1 hour.

## Likely files

- `packages/protocol/src/groups/project.ts`
- `packages/core/src/project.ts`
- `packages/core/src/session/sql.ts` & `packages/core/src/session/store.ts`
- `packages/schema/src/project.ts`

*(Remember macOS SQLite 3.39.4 compatibility rules in `packages/core/AGENTS.md`!)*

## Bonus reproduced bug — Node.js `HTTPS_PROXY` ignored ([opencode #67295](https://github.com/anomalyco/opencode/issues/67295))

Running `@opencode/server` under Node.js v24 ignores `HTTPS_PROXY` because vendored `undici` lacks a proxy-aware dispatcher and the Codex WebSocket channel opens raw `node:net`/`node:tls` instead of using `packages/core/src/effect/websocket-constructor/websocket-constructor.node.ts`.
