# Live Sky & Sea Telemetry Radar

*Format: Series · Demo hook: Watch live aircraft, passing satellites, and coastal ships glide across a crisp dark tactical map—then scrub backward in time and tilt into a 3D altitude-profile ribbon as an airliner descends through a custom geofence.*

Flight trackers and marine radar sites usually feel either cluttered with banner ads or locked behind paywalls, and almost none of them let you combine sky, orbit, and sea telemetry in one clean workspace where you can draw your own watch zones and replay an interesting hour of traffic.

This app merges open live telemetry feeds—ADS-B aircraft positions, TLE-propagated satellite passes (like the ISS and weather sats), and coastal AIS vessel streams (with a built-in recorded replay dataset so offline demos never stall)—onto a sleek vector tactical map. Click any moving blip to inspect its callsign, heading, speed, and live trail, tilt the camera to view a 3D altitude-profile curtain for departures and approaches, and draw custom polygon geofences that trigger live alerts ("heavy cargo jet entered coastal sector" or "ISS visible pass overhead in 6 minutes") with timestamped event playback.

As a BMad series, this packs tons of fun spatial engineering into an immediately visual package: smooth dead-reckoning interpolation between sparse 5-second radar ticks so icons glide rather than teleport, SGP4 orbital propagation in the browser, clean point-in-polygon geofence state transitions (enter/dwell/exit without alert spam), and record-and-replay session persistence.
