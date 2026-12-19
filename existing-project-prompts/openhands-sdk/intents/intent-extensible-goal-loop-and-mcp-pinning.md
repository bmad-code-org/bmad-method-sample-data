# Intent: Extensible Goal Completion Loop (or Opt-In MCP Tool Pinning / Retry Jitter)

## Option A — Core agent-loop feature ([software-agent-sdk #7651](https://github.com/OpenHands/software-agent-sdk/issues/7651))

Replace the current Goal controller with one clean, extensible loop for completion checks and structured feedback inside `openhands-sdk/`:

- Decouple completion predicates and feedback generators from hardcoded controller branches so callers can register custom verification/check plugins cleanly.
- Preserve deterministic event recording, conversation state serialization, and existing unit tests across `openhands-sdk` and `openhands-agent-server`.

## Option B — Security-focused MCP feature ([software-agent-sdk #7432](https://github.com/OpenHands/software-agent-sdk/issues/7432))

Add opt-in cryptographic/hash pinning of MCP tool definitions (`openhands-tools` / `openhands-sdk`) so any unexpected schema or description mutation after user approval is detected and blocked before tool invocation.

## Option C — Tight resilience story ([software-agent-sdk #6938](https://github.com/OpenHands/software-agent-sdk/issues/6938))

LLM retry backoff currently has no jitter, risking synchronized retry storms against capacity-limited backends. Add deterministic, testable jitter to retry scheduling in `openhands-sdk`.
