---
name: accessibility-audit
description: Run accessibility audit on the application
user-invocable: true
context: fork
agent: accessibility-tester
---

# Accessibility Audit

1. **Automated scanning**: run axe-core or pa11y on target pages
2. **Manual checks**:
   - **Keyboard**: Tab through all interactive elements — can you reach everything?
   - **Focus visible**: is focus indicator visible on every focusable element?
   - **Screen reader**: are all elements properly announced? (labels, roles, states)
   - **Focus management**: do modals trap focus? Is focus restored on close?
   - **Color contrast**: 4.5:1 for normal text, 3:1 for large text (18px+ or 14px+ bold)
   - **ARIA**: correct roles, states, properties — no redundant ARIA on semantic HTML
   - **Forms**: all inputs have associated labels (htmlFor or aria-label)
   - **Images**: descriptive alt text on informative images, empty alt on decorative
   - **Headings**: proper hierarchy (h1→h2→h3, no skipping levels)
   - **Skip nav**: "Skip to main content" link for keyboard users
3. **Report by severity**:
   - **Critical**: users cannot complete tasks (missing labels, no keyboard access)
   - **Major**: significant barriers (poor contrast, missing alt on key images)
   - **Minor**: best practice violations (heading hierarchy, redundant ARIA)
4. Include remediation guidance and code examples for each issue
