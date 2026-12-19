# Analog Film Stock & Halation Lab

*Format: Single video · Demo hook: Drag a split-curtain slider across a crisp digital night photo as WebGPU blooms fiery red-orange highlight halation, physical film grain, and a live RGB parade histogram at 60fps.*

Most browser photo filters are just lazy CSS contrast tweaks that make images look muddy instead of genuinely analog. I want to build a browser-native darkroom lab powered by WebGPU compute/fragment shaders that models real film-stock behavior: 3D LUT color emulation (inspired by classic tungsten cine, daylight portrait, and punchy slide stocks), luminance-dependent film grain, shadow/highlight split-toning, and true optical highlight halation around bright streetlights and neon signs.

The whole workspace should feel like a tactile color-grading suite: drop in any photo, drag a buttery split-curtain before/after divider across the frame, watch a live GPU-computed RGB parade histogram respond in real time as you tweak sliders, and save or export your look either as a shareable JSON recipe or a standard `.cube` 3D LUT that loads straight into DaVinci Resolve or Lightroom.

The fun engineering traps make this a killer single-video build: doing halation properly in linear light (thresholding specular highlights, running a multi-pass separable red-orange scatter blur, and tone-mapping back to display gamma) so it never looks like a cheap sRGB drop shadow, keeping interactive scrubbing locked at 60fps on 24MP photos via a proxy preview texture while rendering full-resolution PNG/JPEG exports cleanly on demand, and gracefully handling browsers without WebGPU via a WebGL2 fallback or clear capability banner.
