# Visual QA Self-Healing Frontend Loop

*Format: Single video · Demo hook: Playwright MCP snaps broken mobile, tablet, and desktop layouts, catches overlapping buttons by bounding box, patches the CSS, and replays the fix as a frame-by-frame filmstrip.*

Agents are great at writing unit tests that pass while the actual web page looks completely mangled on an iPhone screen. I want to build a visual QA and self-healing loop where an agent drives a real headless browser via Playwright MCP across three locked viewports—mobile (390px), tablet (768px), and desktop (1440px)—and hunts down layout bugs automatically before patching the frontend code and re-verifying.

Instead of relying purely on vague vision-model vibes, the runner pairs screenshots with deterministic DOM geometry checks: bounding-box overlap detection, horizontal scroll overflow, clipped text containers, and off-screen interactive targets. Every fix cycle captures a before/after snapshot across all three viewports and appends it to a live filmstrip viewer in a companion dashboard so viewers can scrub through iteration 1, 2, and 3 watching an overlapping nav bar and crushed pricing card heal themselves in real time.

The classic failure mode to solve is CSS whack-a-mole, where fixing a mobile wrap silently breaks the desktop grid—so every single patch has to re-pass all viewports simultaneously before it counts. We also have to distinguish intentional overlaps (like sticky headers, notification badges, or open modals) from real collisions, cap retry loops so a deep structural HTML problem escalates cleanly to a human instead of thrashing, and keep each iteration tied to a clean, revertible diff.
