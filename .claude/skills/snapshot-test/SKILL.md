---
name: snapshot-test
description: Generate snapshot tests for UI components
argument-hint: "<component-path>"
user-invocable: true
---

# Generate Snapshot Tests

1. Read the component from $ARGUMENTS
2. Identify all meaningful state combinations:
   - Default state (minimal props)
   - Loading state (isLoading=true)
   - Error state (error message provided)
   - Empty state (no data)
   - Filled state (realistic data)
   - Each size variant (sm, md, lg)
   - Each visual variant (primary, secondary, outline)
   - Disabled state
3. Generate render tests for each combination
4. Use project's framework (React Testing Library + Vitest/Jest)
5. Each test: render component → `expect(container).toMatchSnapshot()`
6. Name snapshots descriptively: `it('renders loading state with spinner')`
7. Place snapshot test next to component: `Button.test.tsx`
