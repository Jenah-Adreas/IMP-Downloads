IMP 0.1.46 refines fullscreen navigation and input handoff.

- Library controller navigation follows actual game rows. Up reaches Sort / Filter only after the first row, even during fast scrolling. Short final rows and side edges stay inside the grid.
- Cover artwork fills its rounded frame with a centered crop, removing layout gaps above and below mismatched source images.
- Keyboard navigation keeps its selection highlight and keyboard prompts while hiding the pointer. Real mouse movement restores mouse control; duplicate pointer-position events do not steal focus.
- Moving between mouse and controller continues from the hovered control. An idle or held controller does not keep repeating commands after mouse/keyboard takes control.
- Analog navigation uses engage/release hysteresis and diagonal axis bias, keeping the initial delay and steady held repeat without thumb jitter restarting movement. D-pad release does not engage stick drift.
- Search, filters and the side menu preserve the exact underlying Library selection and scroll position. Background navigation is disabled while overlays are open.

76 Windows UI/input/regression checks and installer recovery passed before packaging. Home, Library, Activity, Profile, Search, quick menu and capture layouts are reviewed at couch and compact sizes. Packaged updater, installer and embedded-player checks run before publication. Physical-controller latency and real-game focus handoff still need hands-on Windows validation.

Update from IMP, or extract the full ZIP and run Install IMP.ps1. The PS2 engine remains 2.8.2-imp.5.
