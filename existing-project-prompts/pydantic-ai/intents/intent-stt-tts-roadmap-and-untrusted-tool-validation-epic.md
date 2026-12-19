# Challenge Epic Intent: Speech-to-Text & Text-to-Speech Roadmap — OR Untrusted Tool Output Validation

Two ambitious multi-story Python architecture epics tracked live on `pydantic/pydantic-ai`:

## Option A — Speech-to-Text & Text-to-Speech Roadmap ([pydantic-ai #16396](https://github.com/pydantic/pydantic-ai/issues/16396))
Design and build a unified, typed multi-provider STT/TTS pipeline across `pydantic_ai_slim`:
1. Model & message abstractions for audio transcription and speech synthesis without breaking existing multimodal message histories.
2. Provider adapters (e.g., OpenAI, Gemini, ElevenLabs/Deepgram) with streaming support, typed settings, and usage/cost accounting.
3. End-to-end deterministic unit/mock tests and documentation/examples.

## Option B — Strict Runtime Validation for Untrusted Tool Outputs & MCP Security ([pydantic-ai #4262](https://github.com/pydantic/pydantic-ai/issues/4262) + [#12851](https://github.com/pydantic/pydantic-ai/issues/12851))
Build strict runtime schema/policy validation and behavioral security guardrails around untrusted tool and MCP server outputs (RFC 9334 aligned) across `pydantic_ai_slim` toolsets and MCP adapters, without degrading developer ergonomics or `pyright` inference.
