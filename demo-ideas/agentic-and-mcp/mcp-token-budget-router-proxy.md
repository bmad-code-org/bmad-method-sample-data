# MCP Token-Budget Router Proxy

*Format: Single video · Demo hook: A live split-screen meter watching prompt-token bloat plunge by 80%+ as dozens of heavy MCP servers collapse into tiny on-demand domain stubs.*

Anyone who has wired five or six MCP servers into an agent knows the pain: before the user even says "hello," 40,000 tokens of giant JSON tool schemas are already burned on every single turn, inflating latency, wrecking context windows, and confusing tool selection. I want to build a lightweight local MCP router proxy that sits in front of any set of upstream stdio or Streamable HTTP MCP servers and fixes this transparently.

Instead of dumping 120 raw tool definitions into the client, the proxy advertises a handful of tiny domain stubs—like `github_tools`, `postgres_tools`, or `calendar_tools`—plus a compact search/hydrate tool. The moment the model signals it needs a domain, the proxy dynamically hydrates only the relevant full schemas for that task and proxies the real calls upstream. Alongside the CLI proxy, a crisp local web dashboard streams a live before-and-after comparison: naive schema footprint vs. hydrated active footprint, tokens saved per turn, and estimated dollar savings.

The interesting technical wrinkles live in MCP protocol behavior: different clients cache `tools/list` aggressively, so the proxy needs both clean `notifications/tools/list_changed` refreshes and a fallback stub-invocation mode for clients that ignore dynamic tool updates. It also needs guardrails against hydration thrashing (constantly loading and unloading schemas), accurate per-server token accounting, and near-zero routing overhead so the proxy never becomes the bottleneck it was built to cure.
