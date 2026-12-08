# Florida Mobil — first-launch game data setup

## Agreed product flow

Florida Mobil should be the player's single entry point:

1. Install Florida Mobil.
2. Open it and see the Florida Mobil welcome screen.
3. The app checks whether required game data is present.
4. If data is missing, show a clear download/import screen with progress, storage estimate, retry, and verification.
5. After valid data is ready, show character selection.
6. Tap Play and enter the San Andreas world.

The player should not have to browse Android folders manually during the normal supported flow.

## Technical reality

The Android SA-MP client source project `SA-MP-Android/App` says that it loads the GTA:SA engine at runtime and does not include game files. Its README lists Android 8.0+ and recommends at least 2 GB RAM. Source: https://github.com/SA-MP-Android/App

The SA-MP Mobile launcher guide describes downloading and verifying additional game files during first launch. Source: https://sampmobile.com.br/en/guide

This confirms that an automatic setup screen is technically a normal launcher pattern. It does NOT mean Florida Mobil may host or redistribute Rockstar's proprietary game data without authorization.

## Data acquisition modes

Implement only a lawful mode:

- **Authorized hosted data:** download files from a source Florida Mobil has explicit permission to distribute, then verify checksums before activation.
- **User-provided/imported data:** let the player select a supported archive or copy from a legitimately obtained installation; guide the player through the process and verify required files.
- **No data available:** explain what is missing and do not enter gameplay or silently fetch files from unofficial mirrors.

Do not hardcode unofficial download mirrors or ship GTA archives, `libGTASA.so`, OBB files, or other proprietary game content in this repository or APK without distribution rights.

## Client compatibility gate

Before integrating a client, prove all of the following on an Android device:

- It runs on the target Android version and CPU ABI.
- It connects to the intended SA-MP 0.3.7-compatible server/protocol. Do not assume a client labeled SA-MP Mobile is automatically compatible with every 0.3.7 server.
- It can be legally modified and embedded/rebranded for Florida Mobil under its license and any third-party terms.
- It can launch using the supported data acquisition flow above.
- It supports the required character selection and gameplay UI.
- It can suppress ambient pedestrians and traffic client-side, not merely server NPC bots.

## Product milestones

### A. Launcher shell
- Florida Mobil branding and launch screen.
- Data presence check.
- Download/import progress and checksum verification.
- Clear error/retry states.
- Character selection screen after successful setup.

### B. Mobile client integration
- Select a client only after the compatibility gate passes.
- Integrate the game view behind the Florida Mobil launcher flow.
- Test touch controls, camera, spawn, and full map.

### C. Florida Freeroam
- Empty-world configuration where supported.
- Local/offline behavior only if the selected client/runtime genuinely supports it; otherwise label the first build honestly as online-only.
- Future server connection and persistent accounts.

## Current status

This is an implementation specification, not a built launcher or APK. The repository currently contains a starter Pawn gamemode and planning documents. No Android client has yet been integrated, and no APK has been produced or tested.
