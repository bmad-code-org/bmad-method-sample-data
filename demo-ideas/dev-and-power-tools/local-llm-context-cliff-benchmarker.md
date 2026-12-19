# Local LLM Context-Cliff Benchmarker

*Format: Series · Demo hook: Run a live side-by-side gauntlet across two local Ollama/MLX models and watch tokens-per-second sag, RAM climb, and needle-in-a-haystack recall fall off a cliff as context stretches from 4k to 128k.*

Every local model release advertises a shiny "128K context window!" badge, and developers blindly load massive codebases or transcripts into Ollama or MLX wondering why answers suddenly get dumb and sluggish at 32K tokens. Synthetic leaderboard scores don't tell you how a specific quantization behaves on *your* actual Mac or GPU—where KV-cache memory pressure starts swapping, how time-to-first-token explodes, and the exact token depth where recall quietly collapses.

This benchmarker runs repeatable, apples-to-apples probes against local Ollama, MLX, llama.cpp, or OpenAI-compatible API endpoints across escalating context lengths. For each step, it measures time-to-first-token, sustained generation tok/s, peak memory/VRAM usage, and multi-needle recall accuracy across beginning, middle, and end positions—streaming live results into an interactive dashboard of throughput curves, recall heatmaps (the classic green-to-red context-cliff grid), and a side-by-side model comparator with exportable benchmark cards.

As a BMad project, this has real engineering teeth: deterministic haystack/needle corpus generation that avoids prompt-caching cheats (unless you explicitly toggle cache benchmarking), accurate streaming timing instrumentation, clean adapter abstractions across local runtimes, and resilient resume-on-crash when a huge context OOMs a local server.
