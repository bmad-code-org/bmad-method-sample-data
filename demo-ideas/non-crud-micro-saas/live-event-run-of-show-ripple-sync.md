# Live Event Run-of-Show Ripple Sync

*Format: Series · Demo hook: Drag "Cocktail Hour" 25 minutes late on a master wedding timeline and watch downstream cues ripple automatically while the DJ, caterer, and photographer each get tailored, offline-ready updates.*

Every wedding planner, conference producer, and live-show stage manager works off a gorgeous color-coded spreadsheet that dies five minutes after the doors open. The florist is stuck in traffic, speeches run twenty minutes long, and suddenly the coordinator is sprint-texting six different vendors while nobody knows whether the kitchen is still holding hot entrees or if the photographer's sunset window just evaporated.

This app replaces the static PDF schedule with a live dependency-aware run-of-show board. Blocks can be linked with hard anchors ("Venue noise curfew at 10:00 PM—cannot move") or flexible ripples ("Dinner starts 10 minutes after grand entrance"), so when you drag one delayed segment on your phone, every downstream cue recalculates instantly and highlights buffer crunches in amber or red before you commit the shift. Hitting "Broadcast Shift" pushes role-filtered SMS or instant mobile-web nudges—so the caterer only sees kitchen/service timing changes, not DJ lighting notes—and every vendor's personal view caches locally as an offline PWA for dead-zone barns and hotel basements.

As a BMad series, this gives you juicy real-time architecture without boiling the ocean: constraint propagation and conflict resolution on the timeline graph, idempotent diff notifications so vendors aren't spammed while you're mid-drag, and clean offline-sync reconnection when a coordinator walks back into cell range.
