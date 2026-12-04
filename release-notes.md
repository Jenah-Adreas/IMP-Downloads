Corrected the IMP PS2 menu display path introduced in 0.1.29.

- Opening the IMP menu now restores an ordinary GPU-rendered window instead of leaving it in constant-alpha layered mode.
- Requested a fresh repaint on menu open/close transitions.
- Added menu visibility and position diagnostics to the player log.
- Added a regression check that stale PCSX2 controller pause/menu shortcuts are replaced by IMP's managed bindings.

The native game window remains the player; the custom menu, state gallery, controller settings and FPS controls remain in IMP.

Windows cross-compilation and portable tests passed. Actual controller and overlay visibility need verification on Windows.

Close the PS2 player before updating IMP, then relaunch the game.

The open IMP menu is stacked above the game, including fullscreen. It relinquishes topmost status when another application becomes active or the game is minimized.
