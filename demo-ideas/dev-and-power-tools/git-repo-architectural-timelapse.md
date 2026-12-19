# Git Repo Architectural Timelapse

*Format: Single video · Demo hook: Point it at any local git repo and watch two years of architecture bloom like a living organism—with bug-ridden churn hotspots glowing volcanic red.*

Every engineering team knows which parts of their codebase feel haunted, yet onboarding onto an unfamiliar repository still means reading dry file trees and guessing where the real technical debt lives. Classic tools like Gource look cool for thirty seconds, but they're pure eye candy—they don't tell you which modules are silently rotting under constant bug-fix thrash and rising complexity.

This local developer tool ingests any repo's git history and renders an interactive, scrubbable architectural movie using either a zoomable treemap or a force-directed module graph. As you scrub through releases or hit play, directories grow and split, files pulse when touched, and a composite heat score—churn multiplied by file complexity and bug-fix commit density—lights up the true trouble spots in glowing amber and red. Pause at any commit to inspect the top coupling pairs ("these two files change together 84% of the time"), see bus-factor warnings when one author owns a critical core, and export a clean MP4 or interactive HTML snapshot for architecture reviews.

It's an irresistible BMad build because it blends fast git-history mining and incremental caching (so a 20,000-commit repo doesn't choke the browser) with genuinely smooth 60fps Canvas/WebGL visualization and smart rename tracking so moving a folder doesn't erase its history.
