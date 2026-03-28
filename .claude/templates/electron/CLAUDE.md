# Electron Project

## Stack
- Electron 30+ + TypeScript
- React 19 (or Vue/Svelte) for renderer
- Vite for bundling (electron-vite)
- Tailwind CSS v4
- electron-builder for packaging
- Vitest + Playwright Electron

## Project Structure
```
src/
├── main/                     # Main process (Node.js)
│   ├── index.ts              # App entry, window creation
│   ├── ipc/                  # IPC handlers
│   │   └── file-handlers.ts
│   ├── menu.ts               # Application menu
│   └── updater.ts            # Auto-update logic
├── preload/                  # Preload scripts (bridge)
│   └── index.ts              # contextBridge API exposure
├── renderer/                 # Renderer process (browser)
│   ├── src/
│   │   ├── App.tsx
│   │   ├── components/
│   │   ├── hooks/
│   │   └── lib/
│   └── index.html
resources/                    # App icons, assets
electron.vite.config.ts       # electron-vite configuration
electron-builder.yml          # Packaging configuration
```

## Commands
- `npm run dev` — Dev mode (main + renderer hot reload)
- `npm run build` — Build for production
- `npm run package` — Package as distributable
- `npm run test` — Vitest
- `npm run lint` — ESLint

## Key Conventions
- Main process: Node.js APIs, system access, window management
- Renderer process: web UI (React/Vue/Svelte), no direct Node access
- Preload script: expose safe APIs via `contextBridge.exposeInMainWorld()`
- IPC for main↔renderer communication: `ipcMain.handle()` + `ipcRenderer.invoke()`
- Context isolation: always enabled (security)
- Node integration: always disabled in renderer (security)
- Auto-updates via electron-updater

## Anti-Patterns
- Disabling context isolation or enabling nodeIntegration
- Direct Node.js access from renderer
- Synchronous IPC (use invoke/handle pattern)
- Bundling unnecessary node_modules (increases app size)
- Not code-signing for distribution
