# Indie Video Music Cue-Sheet Packer

*Format: Single video · Demo hook: Drop a messy NLE timeline XML/EDL and mixed audio track in, and watch every music span, matched license receipt, and scary red "uncleared track" warning map onto a broadcast-ready cue sheet.*

Indie filmmakers, documentary editors, and agencies finishing a YouTube doc or streaming delivery all hit the same soul-crushing wall at 2 a.m. before lock: the distributor demands a frame-accurate music cue sheet listing every single needle drop, exact timecode in/out, duration, usage type (background instrumental vs. visual vocal), composer, publisher, PRO affiliation, and ISRC/license proof. Editors end up scrubbing Premiere or DaVinci timelines by hand, hunting through email receipts from three stock-music sites, and praying they didn't leave a temp track buried under an interview.

This tool ingests standard EDL, FCPXML, or Premiere XML timelines alongside the audio mix and a folder of license PDFs/CSVs. It detects and reconciles every music span—catching unlabeled stems or temp clips that aren't named cleanly in the timeline—matches them against your license folder and metadata, flags any uncleared or missing-PRO cues in screaming red on a visual timeline bar, and exports distributor-ready CSV/PDF cue sheets plus a neatly zipped license-proof binder.

What makes this a great BMad build is the real-world parsing discipline: drop-frame vs. non-drop-frame timecode math (`29.97 DF` will ruin your day if you get it wrong), overlapping crossfades and repeated stingers, and reconciling timeline clip names against messy stock-site PDF receipts without silently misattributing a track.
