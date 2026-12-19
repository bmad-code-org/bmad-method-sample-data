# PulseDeck: Classic Skinnable DSP Player & WebGPU Shader Visualizer (Winamp + Milkdrop Reborn)

*Format: Single video · Demo hook: Dropping an MP3 onto a razor-sharp compact player, dragging a 10-band EQ slider with zero latency, and watching a live WebGPU Milkdrop-style fractal tunnel pulse to the bassline at 120fps*

Remember when playing music on your computer felt instant, tactile, and joyful—a tiny 275-pixel window that launched in a blink, played local audio files gaplessly without nagging you for a subscription, let you snap on wild community skins, and opened a hypnotic *Milkdrop* shader portal that made your speakers feel twice as loud? This clean-room rebuild captures the exact speed-first spirit of classic *Winamp* + *Milkdrop* using modern web/desktop audio APIs, original custom skins, and zero legacy baggage.

As a live build demo, the visual and auditory payoff is immediate. Within minutes you have a compact, keyboard-driven player with magnetic dockable windows (main deck, parametric EQ, playlist editor), instant drag-and-drop local folder scanning, and a real-time FFT spectrum analyzer feeding a live-editable WebGPU/GLSL feedback-buffer visualizer. Watching beat-detection algorithms warp luminous plasma ribbons on screen—and hot-reloading a brand-new visualizer preset mid-song without dropping a single audio sample—is peak developer eye candy.

Under the hood, the real craft is precision audio DSP and GPU rendering discipline. You are building a clean Web Audio / AudioWorklet graph for true gapless playback, biquad parametric EQ filters, smooth RMS/peak metering, real-time beat and onset detection, and a ping-pong framebuffer shader pipeline that safely runs user-authored reactive presets at locked frame rates.
