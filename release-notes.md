Controller desk polish:

- Navigate with the D-pad or left stick, select with A, go back with B, clear a focused binding with X, and save/apply with Start. Focus is visible and follows controls into view while scrolling.
- Device selection, global/per-game mapping choice, deadzone adjustment, remapping and Save/Cancel support controller input. Left/right adjusts a focused deadzone value. Mouse and keyboard can take over normally.
- "Edit all 24 bindings" now has Back controls at both ends. B/Escape returns to the controller overview without losing edits; it closes/cancels the desk only from the overview. During remapping, B and Start remain assignable; Escape/Home cancels capture.
- Buttons held when opening the desk or returning focus must be released before activating controls.
- On Windows, opening controller settings no longer forces the game out of fullscreen and back. The desk uses normal owned-window behavior over the native game window. The game pauses while settings are open and retains its previous pause state afterward.

Close PS2 players before updating. IMP downloads the matching engine component once. BIOS, memory cards, save states and existing mappings are retained. Controller changes still sync to IMP and apply without restarting the game.

Controller behavior/layout checks and Windows build/startup checks are automated. Real controller navigation, window ownership and exclusive-fullscreen behavior still need testing on your Windows device.

Matching GPL-covered engine source and patches ship with component 2.8.2-imp.4.
