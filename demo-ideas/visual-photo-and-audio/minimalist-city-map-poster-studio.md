# Minimalist City Map Poster Studio

*Format: Single video · Demo hook: Type any city, drop in your marathon GPX trace, flip through editorial color palettes, and watch a gallery-worthy vector wall poster assemble itself ready for 24x36 printing.*

Those minimalist framed city-street posters sell for $60+ on Etsy, and most online generators either lock high-res downloads behind paywalls or spit out blurry raster JPEGs. I want to build an open, craft-obsessed browser studio that pulls real road, waterway, rail, and park geometry from OpenStreetMap, lets you optionally overlay a personal GPX run, bike ride, or road-trip track in a bold accent color, and renders crisp editorial wall art with curated palettes and Swiss-inspired typography.

On camera, searching a neighborhood in Tokyo, Lisbon, or Chicago, toggling from Midnight Blueprint to Warm Risograph to Bauhaus Paper, fine-tuning line weights by road hierarchy, and panning/framing the exact crop inside a realistic poster mockup looks ridiculously satisfying. When the composition is right, exporting produces a true high-DPI print-ready SVG or PDF complete with optional bleed and crop marks.

The tricky constraints are where thoughtful architecture pays off: respecting Overpass API rate limits with local IndexedDB caching of fetched bounding boxes so tweaking styles or typography never spams OSM, getting road-class simplification and line-weight scaling right so dense historic cores stay crisp instead of turning into an ink blot, handling map projection aspect ratio cleanly across latitudes so circles and city blocks don't stretch weirdly, and outlining or embedding fonts cleanly so exported SVGs don't fall back to Arial at the print shop.
