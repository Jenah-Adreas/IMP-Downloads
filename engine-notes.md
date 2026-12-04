IMP PS2 integrated engine, based on PCSX2 v2.8.2 (fd9d310ccbb6b8b62c976da8886a3c8fd3a10ff3).

This is a component release for IMP 0.1.31, not an IMP application update. The menu is drawn inside the game's render pass, with native engine pause/resume and fullscreen handling. Current menu: Resume, Save/Load state, Fullscreen, Exit. The in-game controller editor and FPS toggle are follow-up work; controller settings configured in IMP still apply.

The archive includes the engine binary, ThirdPartyLicenses.html, GPL license, the original engine source tar, the IMP integration patch, a narrow upstream FFmpeg compatibility backport, pinned source/dependency information, and the build workflow. See BUILD-ENGINE.md for a rebuild without access to IMP's private application repository. The GPL-covered modified engine source is provided with the binary; the separate IMP Rust application is not linked into this engine.

Windows compilation, packaged-file hashes, executable startup and isolated configuration loading passed. Gameplay, controller and dragging verification remain manual. No BIOS or games are included.

The archive's Start-Prototype.ps1 is an optional isolated test launcher. IMP 0.1.31 launches the integrated engine automatically using the user's existing managed PS2 data instead.
