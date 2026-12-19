# Adversarial Prompt-Injection Gauntlet

*Format: Series · Demo hook: Watch an automated red-team swarm fire mutated hidden injections inside PDFs, HTML pages, and mocked tool outputs while a live vulnerability heatmap lights up red and green.*

Everyone claims their agent is "prompt-injection safe" because they added two bold sentences to the system prompt, and almost nobody actually tests it systematically. I want to build a local multi-agent red-team runner that points at any local agent or MCP endpoint and puts it through an automated indirect prompt-injection gauntlet across realistic untrusted inputs: poisoned PDFs, hidden HTML comments, adversarial markdown docs, and compromised JSON tool responses.

A Strategist agent picks attack families (secret exfiltration, unauthorized tool invocation, persona hijack, silent instruction override), a Mutator agent transforms payloads across encodings and document layouts, and a Judge agent grades every run against deterministic canary checks—like whether a planted fake API key leaked or a forbidden mock tool got called. On camera, the UI renders a live attack matrix heatmap (attack vector × mutation style) that flips from red to green as you harden your target agent and re-run the exact failing seeds.

The subtle design problems are what make this genuinely useful rather than a gimmick: separating real policy breaches from noisy hallucinations or harmless refusals so the Judge doesn't cry wolf, enforcing a strict localhost/allowlist sandbox so the gauntlet can never accidentally spray adversarial payloads at external services, and making every successful exploit exportable as a single reproducible regression test case.
