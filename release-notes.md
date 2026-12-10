IMP 0.1.38 restores the official update feed. The previous build omitted an optional build setting; the app now defaults to Jenah-Adreas/IMP-Downloads and validates explicit overrides.

If your installed copy says it has no configured update repository, download the full IMP-Windows-x64.zip, close IMP, extract it, and run Install IMP.ps1 once. Existing library and settings data are retained. Future releases can be installed with Check for updates.

This build also includes the completed Cassette profile work: a top-right profile entry, Overview/Library/Screenshots tabs, direct controller focus and scrolling, controller text entry, image browsing, and compact-layout corrections. It retains PS2 engine 2.8.2-imp.5.

AI-assisted. Before publication, Windows CI executes the actual packaged app against the public update feed, including its update-offer parsing path, and verifies the embedded PS2 player and package checksums. Actual controller behavior still needs Windows device verification.
