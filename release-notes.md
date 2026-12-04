PS2 player improvements:

- Toggle FPS / video FPS immediately through the engine's live OSD hotkey, without restarting the game or creating a temporary save state.
- Moved Windows window-tracking hooks onto a dedicated message thread so dragging does not depend on the player's UI loop processing position events.

Windows cross-compilation and portable UI/policy tests passed. Actual PCSX2 hotkey and dragging behavior still need verification on Windows.

Close any running PS2 player before updating IMP, then relaunch the game to load the new player.
