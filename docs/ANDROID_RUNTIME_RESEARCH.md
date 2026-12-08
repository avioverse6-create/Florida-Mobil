# Android runtime research — Florida Mobil

Research note based on public project documentation reviewed on 2026-12-08.

## Decision summary

No reviewed project currently proves the exact Florida Mobil requirement: one standalone APK, offline single-player start, character select, full San Andreas world, no ambient pedestrians/traffic, and no separate GTA SA installation.

The strongest reusable research leads are:
- SA-MP Mobile source (kuzia15): a real Android SA-MP client codebase, but it is a multiplayer client and its documented cache path expects game data. It is not an offline standalone game engine.
- OpenSA: a from-scratch RenderWare-compatible engine that streams San Andreas-format world assets in a browser. It is an interesting engine experiment, but its documented run path is web/Vite/browser, not a proven native Android APK.
- MTA Neon Android ports: a mobile multiplayer client path requiring a legally owned GTA SA Android v2.10 installation and ARM64. This is not a ready-made offline single-player runtime.

## Candidate assessment

### 1. SA-MP Mobile — multiplayer client reference
Repository: https://github.com/kuzia15/SAMP-Mobile

Documented details:
- Android SA-MP client source.
- GTA 2.10 branch supports ARM32 and ARM64; GTA 2.11 branch is ARM64 only.
- README lists /storage/emulated/0/GTA/ as the cache path.
- Project describes itself as a SA-MP mobile client and says it is for educational/research purposes.

Assessment:
- Useful as a reference for Android native integration, touch overlays, and a future online client.
- Not the selected offline engine: a SA-MP client is not equivalent to a standalone single-player game.
- Do not copy or redistribute game binaries/assets from it.

### 2. OpenSA — experimental RenderWare-compatible engine
Repository: https://github.com/Avatarchik/opensa

Documented details:
- TypeScript/Three.js engine with RenderWare-compatible asset handling, world streaming, and Rapier physics.
- Supports San Andreas-format assets such as DFF, TXD, COL, IMG, IPL, and IDE.
- Runs in a browser. Getting-started instructions use Node/npm, Vite, and a local static asset server.
- Requires users to provide their own legitimate game assets; the engine repository does not include Rockstar assets.
- Source code is AGPL-3.0; that license does not cover GTA assets.

Assessment:
- Most interesting route for investigating a genuinely separate offline runtime because it is an engine reimplementation rather than a SA-MP-only client.
- It is not yet a ready Android game or APK. Android WebView packaging, touch controls, offline asset delivery, performance, and feature completeness would all need proof.
- Treat it as a prototype/research candidate only, not a production dependency.

### 3. MTA Neon Android ports — multiplayer alternative
Example repository: https://github.com/officiallprojectgenesis-prog/Genesis-Android

Documented details:
- ARM64 Android MTA:SA client port.
- Requires a legally owned GTA San Andreas Mobile v2.10 copy.
- Repository states it does not include Rockstar game data or proprietary binaries.

Assessment:
- Potential future multiplayer research lead only.
- Does not meet the offline-first requirement by itself and does not remove the need for game assets.

## Recommended technical direction

1. Do not fork a SA-MP client and call it the offline game. Keep gamemodes/florida.pwn as a future online/server component.
2. Run a small proof-of-concept with OpenSA on an Android browser/WebView using only assets the project is legally allowed to use. First prove map rendering, player movement, camera, and local save.
3. In parallel, inspect SA-MP Mobile only for future Android client integration; do not make it the offline foundation.
4. Only after the proof-of-concept succeeds, decide whether to build a native Android wrapper and how the app will lawfully obtain/store game assets.
5. The desired character-select → Play → spawn flow should be implemented in Florida Mobil's own app shell, with the runtime embedded behind it.

## Acceptance checklist for the first device test

- [ ] Installs as one Florida Mobil app package.
- [ ] Starts without a second GTA SA app being installed.
- [ ] Can load the intended world from a lawful asset source.
- [ ] Character selection appears before gameplay.
- [ ] Play spawns the player into the world.
- [ ] Player can walk, rotate camera, and enter a test vehicle.
- [ ] Ambient peds and traffic can be disabled by the runtime.
- [ ] Save/load works offline after closing and reopening the app.
- [ ] No inventory in this milestone.

## Status

Research only. No candidate has yet been integrated, built for Android, or tested on a physical device. A one-APK solution remains unproven.
