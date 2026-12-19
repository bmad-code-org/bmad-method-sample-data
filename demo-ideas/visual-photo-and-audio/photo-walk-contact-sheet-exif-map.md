# Photo Walk Contact Sheet & EXIF Map

*Format: Single video · Demo hook: Drop a folder of vacation or street-shoot JPEGs into the browser and watch your walking route draw itself on a map, reveal your real lens habits, and assemble a printable 12-photo zine contact sheet.*

Every photographer thinks they shoot "mostly 50mm wide open," until they actually look at their metadata. I want a 100% local, zero-upload browser app where you drag in a folder from a weekend photo walk and immediately get three things: an interactive route map plotting where each shot was taken, a crisp breakdown of your real shooting habits (focal length distribution, aperture sweet spots, shutter speed, ISO, time-of-day bursts), and a curated printable 12-photo zine contact sheet.

Visually, this shines on camera because the moment you drop a folder, pins ripple across the map connected in chronological order, clicking any pin highlights its filmstrip frame, and switching to the Contact Sheet tab arranges your top 12 picks onto an analog-style 35mm proof sheet complete with frame numbers, focal length, aperture, and shutter captions ready to export as a high-res print PDF or PNG.

The sneaky edge cases come straight from real cameras: normalizing 35mm-equivalent focal length across full-frame, APS-C, and iPhone files so the chart doesn't lie, handling mirrorless cameras that don't embed GPS by letting you drop an optional GPX track to geotag frames by timestamp, respecting EXIF orientation tags and timezone offsets, and keeping every single byte strictly client-side so personal location history never touches a server.
