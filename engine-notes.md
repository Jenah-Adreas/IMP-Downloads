IMP PS2 integrated engine 2.8.2-imp.2 (AI-assisted), based on PCSX2 v2.8.2.

- Native windowed System/Settings/View/Tools/Help menus use the engine's supported in-process Qt game frame and hide in fullscreen.
- Home/Escape menu now includes Show/Hide FPS tracker. It uses live native metrics, a green tint, updates without restarting and persists between launches.
- Shutdown no longer explicitly shows the hidden library window. Accepted exit hides surfaces while writes finish, cancels fullscreen restoration and keeps library selection hidden during teardown.
- The exact Discord IMP logo is embedded in the executable, runtime window icon and installed icon.
- Stock self-updates and library-view actions are hidden in the player. IMP manages verified component upgrades.

The archive includes the GPL license, third-party notices, full original engine source, integration and compatibility patches, source/dependency/icon provenance, and build workflow. BUILD-ENGINE.md explains rebuilding without access to the private IMP application repository. No BIOS or game files are included.

This is a component release, not the IMP application updater target. IMP 0.1.32 installs this version side by side with earlier engines while keeping the saved-data folder. Global launch/controller settings remain managed by IMP; native Game Properties exposes engine per-game settings.

Windows engine build and packaged startup/configuration checks passed. Gameplay and GPU/window interaction still require runtime verification on Windows.
