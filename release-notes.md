IMP 0.1.47 rebuilds fullscreen game pages and refines console browsing.

- Game pages use a full-width wallpaper across the upper half of the screen. Home, Library and Activity tabs are hidden; IMP, profile and clock stay in their familiar positions over the wallpaper.
- A clearer title, last-played information and Play/Return controls lead into readable game information and controller-accessible lower sections. Overview shortcuts use the same focus path as other controls, removing manual-scroll/focus competition.
- Library Browse / Sort and Filter dialogs use the Afterglow typography, rounded rows, clear current values and selected-value checkmarks.
- Library covers and landscape thumbnails preload asynchronously and stay resident during fullscreen. Visible requests retain priority. Cover memory is released when fullscreen exits and thumbnail cache returns to its normal budget.
- A short CRT power-on intro plays on fullscreen entry, skips on input and respects Reduced effects. Focus recovery does not replay it.
- The default profile icon now includes a complete person silhouette.
- WASD navigates like the arrow keys while text fields retain normal letter input.
- Running games show explicit Return to game and Close game actions in game details and the quick menu. Home can return directly to the running game. Supported XInput controllers show wired/battery status.
- Launch presentation fades in and shows preparation/waiting status and elapsed time, retaining cancel, retry and return restoration.
- Fullscreen CPU-update and scheduling-interval diagnostics are recorded asynchronously in data/logs/fullscreen-performance.log. These are not GPU presentation/FPS measurements.

86 Windows regression, layout, artwork-residency and CPU-update checks plus installer recovery passed before packaging. Packaged app/updater, installer and embedded-player checks run before publication. Actual GPU frame pacing, controller feel and real-game focus handoff still require hands-on Windows validation.

Update from IMP, or extract the full ZIP and run Install IMP.ps1. The PS2 engine remains 2.8.2-imp.5.
