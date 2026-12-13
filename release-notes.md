Fixes fullscreen Advanced settings freezing when clicking between sections.

- Removed a UI input-lock deadlock triggered by mouse presses.
- Controller Up/Down follows settings fields through long scrolling forms, including PS2 Launch options, and can return upward.
- Isolated each section’s field state and stopped repeatedly overriding its scroll position.

The PS2 engine and player are unchanged.
