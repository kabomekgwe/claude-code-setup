---
name: i18n-check
description: Check internationalization compliance
user-invocable: true
---

# Internationalization Check

1. **Hardcoded strings**: find user-visible text not using i18n functions
   - Grep for string literals in JSX/templates (excluding log messages and internal identifiers)
   - Flag: button labels, headings, error messages, placeholder text
2. **Translation coverage**:
   - Compare keys across locale files (en.json vs fr.json vs de.json)
   - Report missing translations per locale
   - Flag unused translation keys
3. **Formatting**:
   - Dates: using Intl.DateTimeFormat or locale-aware lib? (not hardcoded MM/DD/YYYY)
   - Numbers: using Intl.NumberFormat? (commas, decimals vary by locale)
   - Currency: proper currency formatting per locale?
   - Plurals: handling plural rules? (not just adding "s")
4. **RTL support** (if supporting Arabic/Hebrew):
   - CSS logical properties (margin-inline-start, not margin-left)?
   - No hardcoded LTR assumptions?
5. **String concatenation**: find concatenated strings that break in other languages
   - Flag: `"Hello, " + name` (should use interpolation in translation)
6. Report issues with file:line references
