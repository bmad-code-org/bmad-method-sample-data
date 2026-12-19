# Wikipedia & arXiv Spatial Rabbithole

*Format: Single video · Demo hook: Start with one seed topic on an infinite dark canvas, double-click to bloom linked Wikipedia articles and arXiv papers with crisp 2-line "why these connect" edge labels, and watch a visual study trail crystallize.*

Everyone knows the 1 a.m. Wikipedia or arXiv spiral where you end up with forty-two browser tabs open and zero memory of how "Sourdough Fermentation" led you to "Byzantine Taxation" and "Markov Chain Mixing Times." Linear browser history throws away the entire shape of your curiosity.

This app turns research exploration into an infinite, zoomable spatial concept canvas. Type any Wikipedia title or arXiv query to drop your first node; clicking a node expands curated high-signal outbound links or cited papers around it, with short two-line "why these connect" labels drawn right along the connecting edges so you see the conceptual bridge before opening a single wall of text. Pin your favorite nodes, run a live shortest-path finder between two wildly unrelated ideas (like "Octopus Camouflage" and "E-Ink Displays"), filter out noisy generic hub links ("United States", "2024"), and export your explored cluster as a clean Markdown study trail or interactive graph snapshot.

Running this through BMad shines because naive force-directed graphs turn into unreadable spaghetti after twenty nodes. Designing incremental layout stabilization, link-relevance ranking so expansions stay surprising instead of generic, smooth canvas culling/LOD zooming, and fast local caching of Wikipedia/arXiv API responses makes the build genuinely rewarding.
