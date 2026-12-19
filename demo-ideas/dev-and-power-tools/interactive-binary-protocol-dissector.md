# Interactive Binary Protocol Dissector

*Format: Single video · Demo hook: Drop in a PNG, `.pcap` packet, or custom IoT wire payload alongside a tiny declarative struct spec, edit a single byte live, and watch bit-level color highlights and CRC checksums recalculate on the fly.*

Debugging binary formats—custom hardware telemetry packets, game-server wire frames, PNG chunks, or legacy fixed-width protocols—usually means juggling a dead hex editor in one window, a scratchpad calculator in another, and a stale wiki doc while counting byte offsets on your fingers. One wrong endianness assumption or bitmask shift costs half an afternoon.

This visual dissector pairs an interactive hex + ASCII + binary bit-grid view with a compact, human-readable struct spec (think lightweight Kaitai-style YAML/DSL for integers, endianness, bitfields, length-prefixed arrays, tagged unions, and CRC/checksums). Clicking any decoded field in the parsed tree highlights its exact bits in the hex pane in vivid color—and editing any field or raw byte immediately re-evaluates dependent length prefixes and checksums while showing the exact byte diff against the original payload, complete with one-click copy as hex, Python bytes, or C array.

On camera, watching someone mutate a real PNG header or custom sensor frame and seeing bitfields shift and the CRC32 snap back to valid is pure developer catnip. Under the hood, BMad gets to flex on clean DSL parsing, non-byte-aligned bit-cursor math, safe bounds checking against truncated/malformed payloads, and reactive bidirectional editing.
