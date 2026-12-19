# Intent: Public Capability Tool-Return Metadata (or `CDPBrowser` WebRTC Egress Block)

## Option A — Core typed-Python API design story ([pydantic-ai #18728](https://github.com/pydantic/pydantic-ai/issues/18728))

Capabilities in `pydantic_ai_slim` need a clean, public, statically-typed contract to declare tool-return metadata they read back from message history rather than relying on private conventions.

- Design and implement the public metadata declaration mechanism under `pydantic_ai_slim/` (`area:capabilities`).
- Ensure strict `pyright` compliance (`make typecheck-changed`), clean serialization/deserialization across message history replay, and thorough `pytest` coverage under `tests/`.

## Option B — Browser-egress security story ([pydantic-ai #18755](https://github.com/pydantic/pydantic-ai/issues/18755))

Under an enforced egress policy in `CDPBrowser`, block `RTCPeerConnection` (WebRTC) and other non-HTTP page APIs that could bypass HTTP egress allowlists, with deterministic tests proving bypasses are blocked while permitted HTTP requests still succeed.

*(Alternative capability consistency story: [pydantic-ai #18709](https://github.com/pydantic/pydantic-ai/issues/18709) — make operator-authority state and `on_change='append'` instructions consistent.)*
