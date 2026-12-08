# Android client selection — implementation notes

## Selected technical reference

Evaluate this project first:
https://github.com/XiaoNiaoa/samp-mobile

It documents a native Android SA-MP client for GTA:SA Android v2.10, with Java launcher + C++ native library, ARM64/ARMv7 builds, and a bundled-APK packaging mode.

Why it is the closest match:
- It explicitly documents a bundled APK flow: install, extract game data on first launch, then play.
- It has a launcher and native multiplayer client, rather than only a Pawn server gamemode.
- It documents the runtime/data prerequisites and packaging scripts.

## Non-negotiable prerequisites

The upstream project documentation says the build needs:
- GTA:SA Android v2.10 package/runtime files.
- GTA:SA Android game data (OBB or complete package) for map, models, animations, and textures.
- PC GTA:SA + SA-MP 0.3.7 files for SA-MP-specific assets such as SAMP.img / SAMP.ide / SAMPCOL.img and TextDraw textures.
- Android build tools: JDK, Android SDK/NDK, CMake, and Gradle.

These proprietary game files are not included in the open-source repository. We must not pretend they are already inside the source or available for free download. Florida Mobil must not redistribute Rockstar game files without authorization.

## Can this be built without the user's PC?

Potentially, the Android project source can be built by a remote CI runner or another authorized build machine; the user does not necessarily need to own a PC. However, CI does not solve the missing proprietary inputs. A lawful source for the required GTA:SA v2.10 runtime and game data is still needed, and the PC SA-MP asset requirement must be verified or replaced with a lawful compatible workflow.

Do not start a build workflow that expects absent files, and do not publish an APK containing proprietary game assets.

## Next engineering sequence

1. Inspect upstream license, NOTICE, branch, and build scripts.
2. Confirm whether its required PC SA-MP asset inputs are mandatory for a minimal mobile client or can be omitted.
3. Identify an authorized way to obtain the Android v2.10 runtime/game data.
4. Only then configure a reproducible remote build.
5. Build and test a clean client APK without bundled proprietary data first.
6. Implement Florida Mobil branding and first-run setup UI.
7. Add the bundled-data installer only for assets we are authorized to distribute or for a user-provided local package.
8. Test the target phone, full San Andreas map, SA-MP 0.3.7 protocol compatibility, and ambient traffic/pedestrian suppression.

## Product requirements preserved

- One Florida Mobil app as the desired final user experience.
- First launch should perform setup in-app; no manual file-manager work if a lawful installer flow is possible.
- Character selection, then Play.
- Full original San Andreas map.
- Empty ambient world except online players.
- Offline-first is a separate feature requirement; SA-MP multiplayer client alone does not provide an offline single-player mode.
- No inventory for now.

## Status

This file records a candidate and its real prerequisites. It is not a compiled APK. The project still needs authorized game-data inputs and a reproducible Android build before it can be installed or tested.
