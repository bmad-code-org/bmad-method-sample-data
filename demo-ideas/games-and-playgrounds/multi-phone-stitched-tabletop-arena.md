# Stitched Tabletop Arena: Multi-Phone Shared World

*Format: Series · Demo hook: Laying three phones flat on a desk, swiping one finger across the bezels, and firing a neon air-hockey puck straight from one screen into the next*

Grab two, three, or four phones and tablets, drop them flat on a kitchen table in whatever weird L-shape or bridge layout you want, and join the same browser room. To calibrate the battlefield, you simply drag a single finger across the physical gap between two screens—the app records the exit vector on Device A and the entry vector on Device B, stitches their coordinate spaces together, and suddenly your separate glass slabs become one continuous arena. Pick air hockey, ricochet tank battles, or chaotic marble bowling, and watch objects glide seamlessly across the bezels like a single custom hardware table.

As a live demo, this is pure showstopper magic because the viewer's brain doesn't expect a plain web app to behave like physical hardware. Lifting a phone mid-match to "detach" a moving island, or watching a laser bounce off a bumper on an iPad and score a goal on a phone two feet away, looks unbelievable on an overhead desk camera. It turns an ordinary browser session into an instant party-game prototype anyone watching can try at home with zero app-store friction.

The engineering meat underneath is surprisingly crisp and deeply satisfying to design on stream. You need a lightweight WebSocket or WebRTC host running an authoritative physics loop, sub-50ms clock synchronization so movement across screen boundaries never stutters, and a 2D affine transform graph computed from those swipe-calibration gestures—handling arbitrary screen DPIs, orientations, and physical bezel gaps cleanly.
