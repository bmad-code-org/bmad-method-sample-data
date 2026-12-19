# Polyrhythm Euclidean Groovebox

*Format: Single video · Demo hook: Concentric spinning polygons fire hypnotic polyrhythmic drums and synth chords every time a vertex crosses the playhead, with live scale morphing and one-click WAV/MIDI export.*

Euclidean rhythms—distributing `k` beats as evenly as possible across `n` steps—are one of the coolest intersections of math and music, and they look absolutely mesmerizing when drawn as nested rotating geometric shapes. I want to build a tactile browser groovebox powered by WebAudio and Canvas where each track is a concentric glowing polygon (say, a 5-over-16 kick, a 7-over-12 rimshot, a 3-over-8 bass pulse, and a shimmering pentatonic chord arpeggio) firing synthesized notes the instant a glowing vertex crosses 12 o'clock.

On camera, dragging sliders to morph a triangle into a pentagon, rotating phase offsets, shifting tempo, or flipping the harmonic scale from Dorian to Lydian while the sound and geometry immediately lock into a fresh groove is pure eye-and-ear candy. When you stumble onto a killer loop, one button renders a clean loopable WAV file and a multi-track MIDI file so you can drop your jam straight into Ableton or Logic.

The make-or-break constraint in any browser instrument is timing rock-solidness: never scheduling audio from `requestAnimationFrame` or `setInterval`, and instead building a proper WebAudio lookahead scheduler synced tightly to `AudioContext.currentTime` so the beat stays dead-accurate even if the Canvas drops a frame. Changing step counts, pulse counts, or scales mid-playback also has to quantize smoothly without zipper clicks or stuck synth envelopes, and offline WAV export needs to render the exact same synthesis patch deterministically.
