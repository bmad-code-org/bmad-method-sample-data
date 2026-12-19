# Challenge Epic Intent: Streaming Wire-vs-Durable Event Separation, MCP 2.x, or Prompt Registry

Three live multi-story Python architecture epics tracked directly on `OpenHands/software-agent-sdk`:

## Option A — Streaming: Separate Wire Format from Durable Event Record ([software-agent-sdk #4671](https://github.com/OpenHands/software-agent-sdk/issues/4671))
Refactor `openhands-sdk` and `openhands-agent-server` so live streaming wire frames are cleanly decoupled from durable trajectory/event persistence without breaking replay, client deserialization (`clients/typescript`), or mid-stream crash recovery.

## Option B — MCP 2026-07-28 Spec Upgrade ([software-agent-sdk #6017](https://github.com/OpenHands/software-agent-sdk/issues/6017))
Upgrade to `mcp 2.x` / `fastmcp 4.x` with stateless MCP support, `server/discover`, and per-request `_meta` propagation across `openhands-tools`, `openhands-sdk`, and `openhands-agent-server`.

## Option C — System-Prompt Section Registry & Variant Strategies ([software-agent-sdk #3606](https://github.com/OpenHands/software-agent-sdk/issues/3606)) or Built-in ACP Harness Parity ([software-agent-sdk #4820](https://github.com/OpenHands/software-agent-sdk/issues/4820))
Design a composable prompt-section registry with pluggable variant strategies (`#3606`), or expand built-in ACP harness adapters (`#4820` covering Kimi, OpenCode, Pi, Hermes, Antigravity).
