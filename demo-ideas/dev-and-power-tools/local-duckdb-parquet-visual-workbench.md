# Local DuckDB & Parquet Visual Workbench

*Format: Series · Demo hook: Drag a 2 GB Parquet or CSV file straight into a browser tab with zero backend and watch instant column sparklines, visual filter chips, and side-by-side SQL + natural-language queries fly at sub-second speed.*

Whenever someone drops a fat 1.5 GB CSV export or a folder of Parquet partitions in Slack, Excel immediately freezes and spins forever, while firing up a Python notebook just to check null rates, date ranges, and top categories feels like hauling out a chainsaw to slice a bagel. People want the speed of DuckDB with the instant tactile feedback of a modern visual explorer—without uploading sensitive company data to someone else's cloud.

This 100% local browser workbench runs DuckDB-WASM under the hood so you can drag in massive Parquet, CSV, or JSONL files and immediately see a virtualized table crowned with mini distribution sparklines, cardinality badges, and null-percentage bars on every column header. Click any histogram bar to add live visual filter chips that rewrite the underlying SQL query in real time—or switch to the split-screen SQL + natural-language assistant pane to ask questions, inspect the generated query before running it, and pin clean SVG/PNG chart snapshots to a shareable exploration strip.

It's a killer BMad series because browser-scale data engineering forces real craft: streaming/chunked memory management inside Web Workers so the UI thread stays silky at 60fps, safe query cancellation when someone accidentally triggers a Cartesian join, and bidirectional sync between visual filter chips and editable SQL.
