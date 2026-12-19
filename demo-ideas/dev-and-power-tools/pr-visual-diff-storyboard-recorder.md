# PR Visual Diff Storyboard Recorder

*Format: Single video · Demo hook: Point one CLI command at `main` vs. your feature branch and watch a self-contained HTML storyboard appear with synchronized desktop/mobile before-after sliders, accessibility diffs, and network deltas.*

Code reviewers spend twenty minutes squinting at CSS and React diffs trying to mentally render what changed on screen—and PR authors spend another ten minutes taking awkward screenshots, pasting them into GitHub, and completely forgetting to check mobile width, keyboard focus, or whether a subtle refactor just fired three duplicate API calls on page load.

This local developer tool takes two git refs (or two running URLs) plus a short list of routes/states, spins up headless Playwright across desktop, tablet, and mobile viewports, and captures a synchronized visual storyboard into a single static HTML pack you can open locally or attach to a PR. Each route card offers an interactive curtain-wipe slider and pixel-diff overlay comparing `base` vs. `head`, paired with structured diffs of the accessibility tree (missing labels, broken heading order, contrast drops), console errors/warnings, and network request counts/payload sizes.

What makes this a sharp BMad demo is tackling the flakiness that kills naive screenshot tools: deterministic font/animation freezing, masking dynamic timestamps or avatars so diffs don't scream false positives, orchestrating clean worktree/server startup and teardown for both refs, and bundling everything into a crisp zero-dependency report viewer.
