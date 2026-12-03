Improved PS2 player window behavior:

- FPS display changes now save for the next launch, without restarting the current game. A pending-change label explains when they will apply.
- Window movement keeps only the newest requested position and avoids resizing the engine when simply moving the window.
- Added a live Windows compositor backing image and stopped showing the startup message after the game display has attached.
- Kept the hidden PCSX2 library window transparent during shutdown.
- Added an Open player window log button for Windows diagnostics.

Validation: Windows cross-compilation and portable UI/policy tests. Actual PCSX2 window behavior still needs verification on Windows.

Close any running PS2 player, update IMP, then launch the game again to use the new player.
