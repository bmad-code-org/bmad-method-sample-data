# Abyssal Ping: Blind Sonar Submarine Stealth

*Format: Single video · Demo hook: Triggering a sonar pulse in pitch-black water that blooms across jagged cave walls—and lights up a massive silhouette turning right toward you*

You pilot a fragile research sub through a flooded trench where the canvas is almost completely black. You have no headlights, only passive hydrophone blips and an active sonar button. Tap sonar and an expanding cyan wavefront sweeps outward, painting phosphor-green outlines of canyon walls, sunken wreckage, and drifting mines that linger for two tense seconds before fading back into darkness. The catch is that everything down here has ears: every active ping announces your exact position to patrolling deep-sea leviathans, forcing you to decide between flying blind on memory or risking one more pulse to find the exit lock.

This idea punches way above its weight visually and emotionally without needing complex 3D art. A crisp 2D canvas, moody phosphor decay trails, directional audio cues, and subtle hull-creak particles create immediate horror-stealth atmosphere in the first ten seconds of gameplay. On video, the tension is palpable—you can watch the wave ripple, spot the faint silhouette of a predator lurking two turns ahead, cut engines to silent running, and drift past on pure inertia while its heavy bass heartbeat fades away.

Under the hood, it is a fantastic playground for clean geometry and AI systems. You get 2D raycasted acoustic wave propagation with realistic echo reflections off cave polygons, a fading spatial memory buffer for drawn contours, and a sound-propagation stealth AI where creatures investigate the *source* of your last loud ping rather than cheating with omniscient player coordinates.
