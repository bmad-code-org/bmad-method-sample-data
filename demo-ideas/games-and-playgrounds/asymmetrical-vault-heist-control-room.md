# Split-Screen Caper: Asymmetrical Vault Heist

*Format: Series · Demo hook: Side-by-side capture where the infiltrator creeps down a blind hallway while the control-room partner yells "freeze—laser sweeps in three seconds!"*

This is a two-player asymmetrical co-op heist designed around classic spy-movie radio chatter. Player 1 is the boots-on-the-ground infiltrator navigating a sleek top-down vault with a narrow flashlight cone, muffled footsteps, and zero knowledge of what is behind locked doors. Player 2 sits on a companion browser tab or tablet playing the "guy in the chair," staring at a stylized architectural blueprint packed with live camera feeds, sweeping laser timetables, guard patrol loops, and circuit-breaker wiring diagrams—except Player 2 can't directly see Player 1's exact sprite and has to track them via motion-sensor pings and verbal callouts.

On video, asymmetrical co-op is comedy and tension gold. Splitting the screen so viewers see both the claustrophobic stealth view and the cluttered hacker terminal creates instant dramatic irony—especially when the hacker accidentally flips the wrong junction box, kills the hallway lights, and has to frantically guide their blindfolded partner around a startled guard before the backup generator kicks in.

Technically, this is a tight, focused showcase for real-time state synchronization with asymmetric visibility projections. Both clients connect to one lightweight authoritative server simulating guards, lasers, doors, and power grids, while each client renders a completely different filtered view of the exact same world state—complete with interactive hacking mini-panels that mutate vault hardware in real time.
