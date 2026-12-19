# Local E2EE Mobile Agent Remote

*Format: Series · Demo hook: Scan a terminal QR code with your phone, walk away from your desk, and review live diffs with one-tap Approve/Stop controls while a dumb relay never sees a single byte of plaintext.*

Long-running local coding and research agents always seem to pause for a permission check or hit a weird loop two minutes after you step away to grab coffee. I want to build a zero-trust, end-to-end encrypted mobile web remote that pairs with a local CLI daemon via a one-time QR code, letting you monitor live agent progress, inspect syntax-highlighted diffs, answer clarifying questions, and slam a big red Stop button right from your phone's browser—with no native app install required.

On camera, holding up a phone next to the laptop terminal and tapping "Approve Migration" or "Emergency Stop" while the local agent reacts instantaneously feels immediately tangible and useful. Even better, we can include a tiny "Relay Inspector" debug pane showing the raw encrypted blobs passing through the WebSocket relay so viewers can visually verify that the relay server has zero access to prompts, code diffs, or file paths.

The tricky constraints make this an awesome architecture showcase: doing real WebCrypto key exchange from the QR payload with forward-secret session keys and instant single-click device revocation, surviving mobile Safari background sleep and Wi-Fi-to-cellular handoffs without dropping or duplicating pending approval prompts, making unified code diffs actually readable on a narrow phone screen, and wiring the Stop signal to interrupt local agent execution immediately rather than politely queuing behind a 60-second tool call.
