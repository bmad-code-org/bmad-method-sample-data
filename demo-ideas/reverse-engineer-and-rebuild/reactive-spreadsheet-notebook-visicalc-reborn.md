# GridSpark: Reactive Spreadsheet Notebook (VisiCalc / Lotus 1-2-3 Reborn)

*Format: Single video · Demo hook: Typing a live formula into cell `C4`, toggling dependency-arrow mode so glowing arcs trace every downstream cell, and dragging a numeric slider that animates an inline sparkline chart instantaneously*

Before spreadsheets grew into sluggish enterprise behemoths, *VisiCalc* and *Lotus 1-2-3* felt like pure intellectual lightning—instant keyboard navigation, zero mouse hunting, and the electric thrill of changing one assumption and watching an entire financial model recalculate in the blink of an eye. GridSpark reverse-engineers that razor-sharp, keyboard-native grid ethos and fuses it cleanly with modern reactive notebooks: cells can hold plain numbers, classic `SUM`/`IF` formulas, sandboxed JS/Python expressions, JSON tables, or miniature inline sparklines, all recalculating automatically in topological order.

On camera, the "aha" moments come thick and fast. Navigate an entire budget or physics simulation purely via snappy `/` command palettes and arrow keys, hit one hotkey to overlay translucent Bezier dependency arrows directly over the grid so you can *see* the live DAG of your calculations, scrub a cell's number left and right with the mouse wheel to watch downstream sparklines dance in real time, and export the whole workbook as a clean, diffable plain-text file.

Under the hood, it is a super clean systems-engineering gem: a custom formula parser and expression evaluator, a reactive directed acyclic graph (DAG) with incremental dirty-cell propagation and clear circular-reference diagnostics, a virtualized 60fps grid renderer that stays snappy at tens of thousands of cells, and clean sandboxed execution for reactive code cells.
