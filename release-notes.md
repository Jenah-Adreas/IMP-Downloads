IMP 0.1.49 brings the retro intro and advanced settings into the fullscreen experience.

- The entry animation uses a pixel IMP wordmark, phosphor glow, CRT scanlines, a terminal opening/ready prompt and segmented progress. Reduced effects keeps a simple reveal.
- The launcher enforces its custom native window chrome before Windows restores styles, suppressing temporary captions, non-client paint and white background erase during fullscreen return.
- Alt+F4 leaves fullscreen and returns to the windowed library. Repeated close events from the same held shortcut are suppressed. Windowed Alt+F4 and explicit Quit keep normal closing behavior.
- Advanced game settings stay in fullscreen. Game, Launch, Artwork, Catalog and Extras use an Afterglow shell with readable forms, section navigation, save/cancel controls and controller focus.
- Controller text entry opens the shared bottom keyboard and writes into the actual focused field. Mouse and physical keyboard input remain usable.
- Provider artwork selection stays in the fullscreen flow. Name/launch/artwork changes retain Save/Cancel behavior; Catalog and Extras retain their immediate-save notice.

108 Windows regression checks and installer recovery passed, including the real native frame policy on a hidden Windows window, close-request handling, all advanced settings sections and controller text entry. Packaged app/update feed, installer and embedded-player checks run before publication. Driver-level transition appearance still needs a hands-on Windows check.

Update from IMP, or extract the full ZIP and run Install IMP.ps1. The PS2 engine remains 2.8.2-imp.5.
