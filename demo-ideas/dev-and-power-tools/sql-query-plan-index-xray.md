# SQL Query Plan & Index X-Ray

*Format: Single video · Demo hook: Paste a scary Postgres `EXPLAIN (ANALYZE, BUFFERS, FORMAT JSON)` blob and watch sequential scans, 100x row-estimate lies, and disk sort spills light up in an interactive flame tree.*

Most developers stare at a 90-line text `EXPLAIN ANALYZE` dump the same way they stare at an unformatted stack trace: eyes glaze over, they guess at an index, and they hope the query gets faster. The real culprits—a nested loop exploding because Postgres estimated 12 rows when there were actually 48,000, or a sort spilling 400 MB to temp disk—are buried in indented parentheses and easy to miss.

This browser-based query-plan X-ray turns raw Postgres (and SQLite `EXPLAIN QUERY PLAN`) output into an interactive visual tree and synchronized flame bar where every node's exclusive time, buffer hits/reads, and planner misestimation ratio jump off the screen. Hovering or clicking a hot node highlights the exact SQL clause it corresponds to, explains in plain English why the planner picked a bad join or seq-scan, and renders hypothetical index impact bars—comparing before/after plan trees side by side once you add the index or rewrite the predicate.

Building this with BMad is a blast because it rewards rock-solid parser design and crystal-clear information architecture: computing true exclusive vs. inclusive node timings (accounting for `loops` multipliers, which naive visualizers constantly get wrong), handling CTEs and parallel workers cleanly, and keeping the whole tool 100% client-side so engineers can safely paste production plans.
