---
paths:
  - "src/mobile/**"
  - "ios/**"
  - "android/**"
  - "**/*.swift"
  - "**/*.kt"
---

# Mobile Rules

- Handle offline gracefully — queue actions, show cached data, sync when online
- Minimize bundle/binary size
- Test on real devices (not just simulators)
- Support at least 2 OS versions back
- Use platform-native navigation patterns
- Respect system dark mode and accessibility settings
- Handle interruptions (phone calls, notifications, backgrounding)
- Implement deep linking for all key screens
- Lazy load images with placeholders
