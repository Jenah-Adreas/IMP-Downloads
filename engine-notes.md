IMP's integrated PS2 engine now provides an IMP-owned retro Game / Display / Controller menu bar while windowed, hidden in fullscreen. The native PCSX2 library/settings menus are not exposed.

Controller settings are accessible from the custom bar and Home/Escape menu. With IMP 0.1.33 or later, both open the exact shared IMP controller desk. Save & apply reloads the running engine's controller bindings without restarting the VM and sends the same global/per-game mapping back to IMP. Input is suppressed in the game menu while the settings desk is open; closing the desk restores the prior pause/fullscreen state. Cancellation leaves the previous mapping intact.

The existing native render window, live green FPS control, IMP icon and shutdown handling are retained. IMP owns component updates. BIOS, memory cards and save states stay in the managed data folder.

The archive contains matching pinned GPL-covered source, binary/text patches, dependency digest, build workflow, license and third-party notices. BUILD-ENGINE.md describes rebuilding without access to IMP's private repository. No BIOS or game images are bundled.

Windows compilation and isolated package startup are automated. Actual gameplay/controller/fullscreen behavior needs verification on the user's Windows system.
