The PS2 game's native window is now the IMP PS2 Player.

- Removed the separate IMP frame that the game display followed during dragging, along with its movement queue and positioning hooks.
- Restored native Windows movement, resizing, minimize and maximize on the game display.
- Home/Escape opens the existing IMP menu over the game; Resume returns to the game window. Save/load galleries and controller settings remain in that menu.
- Fullscreen now operates on the game window. FPS toggling remains live without a restart.
- Startup errors reveal the IMP error screen.

Use Exit game in the IMP menu for IMP's managed resume-state flow. Closing the native title bar uses the engine's own shutdown path.

Validated with Windows cross-compilation and portable tests. Actual movement and overlay behavior require a Windows runtime check.

Close any running PS2 player, update IMP, and relaunch the game to use the new player.
