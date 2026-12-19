# Local Semantic Video B-Roll Scrubber

*Format: Series · Demo hook: Point it at a chaotic folder of 200 unnamed `C0412.MP4` camera clips, type "overhead shot of hands typing," and jump straight to the exact three seconds in any video—then export an EDL/FCPXML timeline.*

Every video creator has a graveyard of hard drives full of cryptic `DJI_0084.MP4` and `A003_C019.MOV` clips where finding one five-second B-roll shot takes half an hour of scrubbing in Finder. I want to build a 100% local semantic B-roll indexer and scrubber that ingests a messy shoot folder, extracts smart scene-change keyframes and local speech transcripts, embeds them locally, and gives you an instant visual search bar across both what's *seen* and what's *said*.

Demoing this feels like a superpower: you type "close up soldering iron sparks," "wide shot walking across crosswalk," or "explaining why latency spikes," and a fast hover-scrubbing storyboard pops up with highlighted timecode pills inside each clip. Clicking any hit starts playback right on that moment, lets you mark quick In/Out selects with `I` and `O`, and exports a clean EDL or FCPXML file that drops straight into DaVinci Resolve, Premiere, or Final Cut Pro.

The hard engineering problems make this a great multi-episode series: avoiding brutal decode times on 4K H.265/ProRes footage by using FFmpeg scene-cut keyframe extraction and lightweight preview proxies, fusing visual CLIP/SigLIP scores with Whisper transcript matches cleanly in one ranked list, handling variable frame rate (VFR) iPhone clips carefully so exported FCPXML timecodes never drift by several seconds in the NLE, and supporting fast incremental re-indexing whenever you dump new camera cards into the folder.
