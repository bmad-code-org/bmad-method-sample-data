# Intent: Add `--parent <sessionID>` to `opencode run` (or Configurable Inline Image Budget)

Based on [anomalyco/opencode #73573](https://github.com/anomalyco/opencode/issues/73573).

## Primary single-story feature — Explicit `--parent` flag on `opencode run` (#73573)

When scripts or subagents invoke `opencode run` from a shell today, they spawn orphaned top-level sessions (`parent_id = NULL`) that clutter session lists and Catch Up unread counts.

Wire `--parent <sessionID>` through the CLI and session layer:

- Accept `--parent <sessionID>` in `packages/cli/src/` (`run` command) and forward it to the existing server `parentID` contract (`packages/protocol/` / `packages/client/` if needed).
- Ensure child runs inherit parent workspace/permission/metadata defaults and deliver completion results cleanly back to the parent session (`packages/core/src/session/`).
- Validate missing or non-existent parent session IDs with a clear non-zero exit error.
- Add deterministic tests in `packages/cli` and `packages/core`.

## Alternative tight core story — Configurable inline image budget (#70484)

Based on [anomalyco/opencode #70484](https://github.com/anomalyco/opencode/issues/70484): `boundImages` in `packages/core/src/session/model-request.ts` hardcodes a 25 MiB trigger (trimming down to 15 MiB), causing slow TTFB on media-heavy gateway sessions. Expose a configurable threshold in `packages/schema/src/` and `packages/core/src/session/model-request.ts` with deterministic trimming tests.
