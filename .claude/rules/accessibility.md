---
paths:
  - "src/components/**"
  - "**/*.tsx"
  - "**/*.jsx"
---

# Accessibility Rules

- All form inputs must have associated labels (htmlFor or aria-label)
- Use ARIA landmarks (role="navigation", role="main")
- Maintain focus management for modals/dialogs (trap focus, restore on close)
- Ensure 4.5:1 contrast ratio for normal text, 3:1 for large text
- All functionality must be keyboard accessible
- Announce dynamic content updates with aria-live regions
- Add "Skip to main content" navigation link
- Provide text alternatives for all non-text content
- Maintain heading hierarchy (h1→h2→h3, no skipping)
