Native emulation hub and shared controller settings (AI-assisted)

- A visual Emulation hub separates PS2, GameCube/Wii and Switch setup and engine-specific settings.
- Controller selection, all 24 bindings and deadzones are shared across IMP players, with per-game overrides and live in-player saves syncing back to IMP.
- The PS2 controller page adds controller artwork, clearer binding groups and responsive layouts with pinned Save/Back actions.
- Initial native IMP Dolphin and Eden players include an in-window pause/controller menu and isolated save/configuration folders. Existing external emulator profiles continue to work.
- Player packages include the shared SDL input runtime, so controller configuration no longer requires PS2 to be installed first.
- Dolphin exits through the IMP session menu without an extra upstream stop-confirmation window.

Update the PS2 component to 2.8.2-imp.8 in Extensions. For GameCube/Wii or Switch, open Extensions → Emulation, choose the console, download its IMP player package, extract it, then select that folder with Add IMP player. Save settings and add your game folders.

This is the first native Dolphin/Eden integration: port 1 gamepad input is implemented. Advanced motion, rumble and additional controller ports remain follow-up work; real controller/GPU gameplay still needs validation across hardware. Supply your own games and any required system data. Matching engine source, patches and license notices are included in each component archive.
