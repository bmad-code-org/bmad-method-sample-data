# Browser Workflow Compiler

*Format: Series · Demo hook: Run a task once with a slow, expensive browser agent, watch it compile into a sub-second deterministic Playwright script, then break a button selector on purpose to watch it self-heal just that step.*

Computer-use and browser agents are magical the first time they navigate a clunky web portal, and completely impractical the fiftieth time when you are paying 15 LLM round-trips and 45 seconds of latency to repeat the exact same clicks. I want to build a browser workflow compiler: you describe a multi-step web workflow in plain English, an exploratory LLM browser agent figures out how to complete it on the first run, and once it succeeds, a compiler distills the trace into a clean, parameterized, cached Playwright script.

On every subsequent run, the compiled script executes with zero LLM calls at native Playwright speed—while a live telemetry header shows the dramatic drop in run time and token cost (say, 38 seconds and $0.14 down to 1.4 seconds and $0.00). Then comes the best part of the demo: we deliberately rename a CSS class or move a button in our local demo web app, re-run the compiled workflow, and watch the runtime catch the broken selector, wake up the LLM *only* for that single failed step, verify the repair, and hot-patch the cached script for future runs.

The hard engineering problems are what separate a clever prototype from a real tool: inferring which values in a recorded trace are dynamic parameters (dates, search queries, form inputs) versus fixed UI actions, preferring resilient ARIA role/label locators over brittle DOM paths, and guaranteeing that mid-workflow LLM recovery never double-submits an earlier mutating step like a payment or form post.
