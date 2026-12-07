# Accessibility

Build on the [shared controls and theme](design_system.md). Check changes with the keyboard on web and with a screen reader when the platform is relevant to the change.

- Give icon-only actions a meaningful tooltip or semantic label. Label fields and associate validation errors with the input they describe.
- Preserve visible focus and logical traversal. Check that dialogs receive focus and that the user can return to the action that opened them.
- Pair status colors with readable labels. Check contrast and touch targets for the controls users must operate.
- Verify that larger text and narrower windows leave actions and content reachable, including scrollable tables and dialogs.
- Provide an accessible description of meaningful custom-painted content when native semantics are unavailable. Keep decorative content from adding redundant announcements.
- Verify that loading, empty, error, and success states are understandable. Keep retry or correction actions reachable by keyboard.

Use widget tests for labels, interactions, or layout regressions where appropriate. See [testing](testing.md).
