PS2 player improvements:

- Restored the native System/Settings/View/Tools/Help menu bar for windowed play. It belongs to the game frame and hides in fullscreen.
- Added Show/Hide FPS tracker to the Home/Escape menu. The engine counter uses a green tint, changes live without restarting, and retains its setting across launches.
- Corrected shutdown paths that could explicitly show the hidden library window. Accepted shutdown hides the game surfaces while saves finish and prevents fullscreen restoration.
- Replaced player window and executable icons with the exact IMP logo configured on Discord.
- Kept engine updates under IMP rather than the stock PCSX2 updater.

Close running PS2 players before updating. IMP will download the matching engine component once, preserving your managed BIOS, memory cards and state files. Configure global launch/controller settings in IMP; native Game Properties exposes the engine's per-game settings.

Windows compilation and startup/configuration checks are automated. Actual gameplay, dragging and shutdown still require verification on Windows.

Matching GPL-covered engine source, patches and build instructions are supplied with component 2.8.2-imp.2.
