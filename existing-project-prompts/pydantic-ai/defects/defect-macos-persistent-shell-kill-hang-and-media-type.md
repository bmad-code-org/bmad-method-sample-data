# Defect: macOS Persistent-Shell Kill Hang (and Media-Type Replay Bugs)

## Bug 1 — macOS-specific deterministic `pytest` hang ([pydantic-ai #18739](https://github.com/pydantic/pydantic-ai/issues/18739))

On macOS, `test_persistent_shell_kill_in_same_turn_delivers_completion_once` hangs because killing a PID as a process group fails/misbehaves on macOS and can leave its wait loop running indefinitely.

- **Why it's great for `DEBUG`:** Reproduces right on macOS via targeted `uv run pytest -k test_persistent_shell_kill_in_same_turn_delivers_completion_once` with zero external API keys needed.

## Bug 2 — Multimodal `media_type` bugs (zero API keys, pure unit-test repro)

- **[pydantic-ai #18727](https://github.com/pydantic/pydantic-ai/issues/18727):** Anthropic force-downloaded images should read an explicit `media_type` without accessing a private attribute and avoid sending an unsupported fallback type.
- **[pydantic-ai #18717](https://github.com/pydantic/pydantic-ai/issues/18717):** Replaying a message history containing `BinaryImage(media_type='image/None')` sends invalid `data:image/None` to OpenAI Responses.
