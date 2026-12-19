# Studio Lighting Diagram & Shadow Simulator

*Format: Series · Demo hook: Drag a softbox, rim light, and window-blind gobo around a 3D portrait bust and watch real-time eye catchlights, cheek shadows, and an auto-generated printable shoot diagram update together.*

Setting up portrait or YouTube studio lighting usually involves twenty minutes of hauling heavy stands around just to realize your key light is too high or your hair light is spilling onto the backdrop. I want to build a 3D browser lighting simulator where you place realistic studio gear—softboxes, octaboxes, hard fresnels, V-flat reflectors, flags, colored gels, and gobos—around a high-detail 3D head/bust and preview the resulting shadows, highlight roll-off, and eye catchlights live.

The layout splits between a camera-perspective portrait preview and an interactive top-down studio floor plan, so dragging a light on the 2D diagram or orbiting in 3D keeps both views locked in sync. Once you dial in a classic Rembrandt, clamshell, or dramatic split-light setup, one click exports a clean, printable studio lighting diagram (SVG/PDF) showing light positions, stand heights, modifier types, gel colors, and relative f-stop power ratios you can hand straight to a gaffer or bring to set.

The tough problems are mostly optical and ergonomic: faking physically plausible soft area-light penumbras and inverse-square falloff without bringing WebGL/Three.js to its knees, showing accurate modifier shapes inside the subject's eye catchlights, keeping 3D light dragging intuitive instead of letting boom arms fly wildly off into space, and generating clean vector floor-plan exports that stay legible even when four lights and two flags are clustered tightly together.
