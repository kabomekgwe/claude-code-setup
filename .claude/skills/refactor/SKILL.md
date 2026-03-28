---
name: refactor
description: Suggest and apply refactoring improvements to code
argument-hint: "<file-path>"
user-invocable: true
---

# Code Refactoring

1. Read the target file from $ARGUMENTS
2. **Identify code smells**:
   - Long methods (>20 lines)
   - Large classes/modules (>300 lines)
   - Feature envy (method uses other object's data more than its own)
   - Primitive obsession (using primitives instead of small objects)
   - Duplicate code blocks (DRY violation)
   - Deep nesting (>3 levels of indentation)
   - Long parameter lists (>3 params)
   - God function/class (too many responsibilities)
3. **Suggest refactoring patterns**:
   - Extract Method — break long functions into focused helpers
   - Extract Class — split god objects into focused modules
   - Replace Conditional with Polymorphism — eliminate complex if/switch
   - Introduce Parameter Object — group related params
   - Replace Magic Number with Named Constant
4. **Apply changes incrementally**:
   - One refactoring at a time
   - Run tests after each change
   - Verify behavior is unchanged
5. Keep the public API stable unless explicitly changing it
