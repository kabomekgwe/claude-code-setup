---
name: feature-flag
description: Create or manage a feature flag
argument-hint: "<flag-name>"
user-invocable: true
---

# Feature Flag Management

1. **Create flag** named $ARGUMENTS:
   - Add config entry (environment variable or config file)
   - Generate type-safe wrapper function:
   ```typescript
   export function isFeatureEnabled(flag: string): boolean {
     return process.env[`FF_${flag.toUpperCase()}`] === 'true'
   }
   ```
2. **Implement toggle** in code:
   ```typescript
   if (isFeatureEnabled('new-checkout')) {
     // New behavior
   } else {
     // Old behavior (fallback)
   }
   ```
3. **Write tests for BOTH paths**: flag enabled AND flag disabled
4. **Add cleanup TODO**: `// TODO(TICKET-XXX): Remove flag '$ARGUMENTS' by {date+30days}`
5. **Document**: purpose, owner, expected lifetime, rollback instructions
6. **Register** in feature flag registry if one exists
