# Challenge Epic Intent: OS-Level Execution Sandboxing & Model-Assisted Permissions

Based on [anomalyco/opencode #48411](https://github.com/anomalyco/opencode/issues/48411) (`[FEATURE]: Better execution permissions and sandboxing`), alongside `specs/v2/identities.md` and [anomalyco/opencode #64073](https://github.com/anomalyco/opencode/issues/64073).

Take on a full multi-story agentic systems epic across OpenCode's V2 stack (recon -> architecture -> Sofia epic slicing -> Amelia `ORCHESTRATE`):

## Option A — Sandboxed Execution & Reviewer Model (#48411)
1. **In-session permission mode UX:** Surface the active permission posture and support fast switching across `packages/protocol`, `packages/tui`, and `packages/desktop`.
2. **OS-level tool sandboxing:** Constrain filesystem, network, and subprocess execution even for approved tool calls (`packages/core/src/tool/`, `packages/process-daemon`, macOS Seatbelt / Linux sandbox adapters).
3. **Optional model-assisted reviewer:** Route `ask`-mode tool invocations through a configurable fast reviewer model returning `auto-approve` / `ask` / `deny` with auditable rationales (`packages/schema`, `packages/core`, `packages/protocol`).

## Option B — Foreground vs. Background Subagent Execution (#64073)
Design and build synchronous foreground vs. asynchronous background subagent dispatch while preserving `specs/v2/session.md` process-local drain and crash-recovery invariants.

## Option C — Enterprise Identities & Gateway SSO Phase 2 (`specs/v2/identities.md`)
Implement the unshipped Phase 2 items listed in `specs/v2/identities.md`: per-consumer `{ id, scope }`, OAuth Device Authorization Grant, 401 token-renewal retry, RFC 8693 token exchange, and `{identity:<id>}` in MCP headers.
