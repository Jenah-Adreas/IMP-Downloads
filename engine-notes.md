The Windows IMP controller desk now uses normal ownership by the native game window. Opening settings no longer forces fullscreen exit/re-entry or recreates the game surface. Play pauses while the desk is open and retains its prior pause state afterward. IMP 0.1.34 provides controller focus/navigation, device choice, deadzone adjustment, remapping and a proper Back flow from the complete bindings list. Save & apply remains live and syncs to IMP.

The game renderer remains native; this does not introduce a game wrapper window or movement tracking. The existing IMP menu bar, in-engine Home/Escape menu, green FPS display and shutdown handling remain in place. BIOS, memory cards and state files are retained.

Matching pinned GPL-covered engine source, integration patches, dependency hash, workflow and license/third-party notices are bundled. BUILD-ENGINE.md describes rebuilding independently. No BIOS or game files are included.

Windows compilation and isolated startup checks passed. Actual hardware/controller behavior and exclusive-fullscreen interaction require verification on the user's Windows device.
