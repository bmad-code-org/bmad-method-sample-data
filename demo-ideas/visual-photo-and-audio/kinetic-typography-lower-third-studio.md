# Kinetic Typography & Lower-Third Studio

*Format: Single video · Demo hook: Tweak spring bounce, chromatic glitch, and editorial slide presets across 16:9, 9:16, and 1:1 canvases, then export a razor-sharp transparent overlay straight into your video editor.*

Opening After Effects just to build a clean animated name card, chapter title, or punchy social caption is massive overkill, while built-in NLE text templates almost always look stiff and dated. I want to build a fast browser-based motion-graphics studio dedicated to kinetic typography and lower thirds: pick from expressive motion systems—damped spring physics, editorial masked reveals, retro CRT glitch bursts, or staggered word-by-word kinetic slams—customize fonts, palette, and timing curves, and preview seamlessly across 16:9 YouTube, 9:16 Reels/Shorts, and 1:1 square formats.

The visual hook on camera is flipping one title preset across all three aspect ratios with toggleable platform safe-zone overlays (showing exactly where TikTok/Shorts buttons sit) while live spring-stiffness and stagger sliders reshape the motion instantaneously. Hit Export, and it renders a crisp 60fps transparent WebM (VP9 with alpha) or MP4 overlay you can drag right onto Track 2 of any video timeline.

The classic trap in browser video generators is recording playback in real time via `MediaRecorder`, which drops frames the moment a shader or high-res canvas hiccups. To make exports broadcast-clean, the engine needs deterministic frame-by-frame virtual-clock stepping encoded via WebCodecs or FFmpeg WASM, true alpha-channel preservation (plus an optional clean green/magenta key fallback for editors that choke on VP9 alpha), and rock-solid web-font loading and kerning so exported frames match the live preview pixel for pixel.
