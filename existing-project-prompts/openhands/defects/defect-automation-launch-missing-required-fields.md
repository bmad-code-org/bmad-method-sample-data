# Defect: Automation Launch Link Omits Required Config Fields Without Defaults (HTTP 422)

Based on [OpenHands #20827](https://github.com/OpenHands/OpenHands/issues/20827).

## Summary

When opening `/launch?mode=automation&plugin_source=...`, `applySchemaDefaults` in `src/utils/plugin-launch-preflight.ts` omits `config_schema` properties that do not declare a default value. As a result, `PluginLaunchPluginSection` never renders inputs for those fields, and submitting the form sends an incomplete payload that fails installation with HTTP `422`.

## Expected behavior

- Required (and optional) `config_schema` properties without defaults are preserved in the form state and rendered in `PluginLaunchPluginSection` / `PluginLaunchModal`.
- Submission validates required fields client-side before calling the install endpoint and submits user-entered values cleanly.
- Add regression tests in `src/utils/plugin-launch-preflight.test.ts` and the launch section component tests.

## Bonus fast bug starter

- [OpenHands #20786](https://github.com/OpenHands/OpenHands/issues/20786) — `agent-mcp-setup.tsx` calls `useUpdateMcpServer().mutate(...)` without an `onError` handler even though the hook disables the global error toast, so 404/502 MCP toggle failures vanish silently.
