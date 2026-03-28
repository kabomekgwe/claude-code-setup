# Expo (React Native) Project

## Stack
- Expo SDK 52+ + React Native + TypeScript (strict)
- Expo Router (file-based navigation)
- NativeWind (Tailwind for React Native)
- TanStack Query for server state
- Zod for validation
- Jest + React Native Testing Library

## Project Structure
```
app/                          # Expo Router (file-based routes)
├── _layout.tsx               # Root layout (navigation container)
├── index.tsx                 # Home screen
├── (tabs)/                   # Tab navigator group
│   ├── _layout.tsx           # Tab layout config
│   ├── home.tsx
│   ├── search.tsx
│   └── profile.tsx
├── [id].tsx                  # Dynamic route
├── settings/
│   └── index.tsx
└── +not-found.tsx            # 404 screen
src/
├── components/               # Shared UI components
├── hooks/                    # Custom hooks
├── lib/                      # Utilities, API client
├── types/                    # TypeScript types
├── constants/                # Theme, config
assets/                       # Images, fonts
```

## Commands
- `npx expo start` — Dev server (Metro)
- `npx expo run:ios` — Build and run on iOS
- `npx expo run:android` — Build and run on Android
- `eas build` — Cloud build for stores
- `eas submit` — Submit to App Store / Play Store
- `npm run test` — Jest tests
- `npm run lint` — ESLint

## Key Conventions
- Expo Router for file-based navigation (like Next.js but for mobile)
- `_layout.tsx` for navigation configuration (Stack, Tabs, Drawer)
- `(group)` folders for navigation groups without URL segments
- NativeWind: `className="flex-1 bg-white p-4"` (Tailwind classes)
- Handle offline: cache data, queue mutations, sync when online
- Use `expo-secure-store` for sensitive data (not AsyncStorage)
- Platform-specific files: `Component.ios.tsx` / `Component.android.tsx`

## Anti-Patterns
- ScrollView for long lists (use FlatList/FlashList)
- Inline styles everywhere (use NativeWind or StyleSheet.create)
- Ignoring keyboard avoidance on forms
- Not testing on real devices before release
- Blocking the JS thread with heavy computation (use worklets/native modules)
