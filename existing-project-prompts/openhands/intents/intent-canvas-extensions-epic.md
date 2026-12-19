# Challenge Epic Intent: Canvas Extensions & Conversation Resources Inspector

Based on long-horizon roadmap tracking in [OpenHands #16289](https://github.com/OpenHands/OpenHands/issues/16289) (`[Epic] Canvas Extensions`), [OpenHands #19056](https://github.com/OpenHands/OpenHands/issues/19056) (`Conversation Resources View`), and [OpenHands #17055](https://github.com/OpenHands/OpenHands/issues/17055) (`[RFC] Role-Based Access Control for the Agent Canvas`).

Take on one of OpenHands Agent Canvas's multi-story platform roadmap initiatives using the full BMad brownfield pipeline (recon -> architecture -> UX -> Sofia epic slicing -> Amelia `ORCHESTRATE`):

## Option A — Canvas Extensions Cutover & CLI Lifecycle (#16289)
Enable third-party frontend UI/page extensions in Agent Canvas without forking:
1. Cut over extension discovery and data loading from MSW mocks to live backend endpoints with proper React Query cache scoping ([OpenHands #16282](https://github.com/OpenHands/OpenHands/issues/16282), [OpenHands #16283](https://github.com/OpenHands/OpenHands/issues/16283)).
2. Build the `agent-canvas.mjs` extension CLI lifecycle (`list`, `get`, `install`, `validate`, declarative `apply` with interactive enable confirmation, and startup wiring — [OpenHands #16284](https://github.com/OpenHands/OpenHands/issues/16284)–[OpenHands #16286](https://github.com/OpenHands/OpenHands/issues/16286)).
3. Add defense-in-depth boundary guards around untrusted extension manifests and rendering.

## Option B — Conversation Resources View (#19056)
Build a unified live inspector beside the chat input and Automation builder that shows everything the active agent can access (effective profile, LLM, installed skills, MCP servers, secrets, condenser, and verification rules) consistently across Local, Cloud, and ACP backends.
