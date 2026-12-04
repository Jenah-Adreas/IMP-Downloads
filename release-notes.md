PS2 games now use IMP's integrated engine player, with the menu drawn in the same render pass as the game. This removes the separate menu window that could remain behind when dragging the game.

- Existing PS2 installations upgrade to the integrated engine automatically in the background on first startup. The engine download is approximately 63 MiB; BIOS selection, managed memory cards and save-state folders are retained.
- Home/Escape opens the in-engine menu. Current options: Resume, Save/Load state, Fullscreen and Exit with the engine's resume-state flow.
- Controller mappings and per-game settings configured in IMP continue to apply. The in-game controller editor and FPS toggle are not yet ported; the former Rust resume prompt is replaced by the engine's state-selector/resume flow. Advanced overlay features remain follow-up work.
- The launch helper creates no player window and keeps playtime tracking active while the engine runs.

Close running PS2 players before updating. If the automatic engine download fails, open Extensions → PS2 and use Update PS2 engine / Verify and repair, then save settings.

Validation: Windows app compilation, 59 portable tests, the engine's Windows build/startup/configuration checks, packaged-file hashes, and a Windows fixture verifying the actual shipping bridge owns no window, preserves settings/data and waits for engine exit. Gameplay, controller navigation and dragging still need runtime verification on the user's Windows machine.

The modified GPL-covered engine and corresponding source/build instructions are distributed separately at https://github.com/Jenah-Adreas/IMP-Downloads/releases/tag/ps2-engine-2.8.2-imp.1 . No BIOS or games are included.
