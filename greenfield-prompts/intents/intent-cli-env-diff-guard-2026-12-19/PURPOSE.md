# Purpose

- **Target skills:** `bmad-agent-dev` (Amelia `SPEC` -> `BUILD`), `bmad-agent-po` (Sofia), `bmad-forge-idea`
- **Category:** Short greenfield developer-CLI intent (3 paragraphs)
- **Why it is a useful test case:** Pairs a tight, concrete CLI scope with a hard non-negotiable security invariant (never leak secret values in any output channel), deterministic exit-code contracts, and an explicit v1 boundary (offline-only, no cloud secret-manager SDKs).
