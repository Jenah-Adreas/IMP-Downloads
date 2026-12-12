IMP 0.1.48 fixes fullscreen entry and improves switching back to windowed mode.

- The intro starts only after Windows reports a stable fullscreen viewport. Long resize frames cannot consume its timer before it becomes visible, and the opening click or held button cannot cancel it.
- A clear IMP wordmark stays visible through the reveal. Reduced effects uses a brief, simple fade instead of removing the intro entirely.
- Library-wide artwork preloading starts after the reveal rather than competing with the native resize.
- Fullscreen and windowed return use a short reveal to hide intermediate viewport layouts.
- Switching back parks the controller/session state instead of rebuilding it on the next entry. Fullscreen artwork is released in batches of eight rather than one large texture-destruction burst.
- Thumbnail cache trimming is incremental, cache eviction sorts once instead of repeatedly scanning every entry, and the small desktop cover cache stays warm.
- Desktop cover preparation pauses while fullscreen is active.

93 Windows regression checks and installer recovery passed, including slow viewport changes, held opening input, actual rendered intro frames, rapid re-entry, batched artwork release and the desktop cover cache. Packaged app/update feed, installer recovery and embedded-player checks run before publication. Windows driver-level frame pacing and controller feel still require hands-on validation.

Update from IMP, or extract the full ZIP and run Install IMP.ps1. The PS2 engine remains 2.8.2-imp.5.
