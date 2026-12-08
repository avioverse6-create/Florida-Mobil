# Florida Mobil — Android SA-MP client decision

Updated: 2026-12-08

## Direction

Florida Mobil is to be based on an existing Android SA-MP mobile client, not a new GTA map or a new game engine.

Target player flow:
1. Install Florida Mobil.
2. Open it.
3. First launch checks the game runtime and data.
4. The in-app installer downloads only files from a lawful, authorized source, verifies checksums, and extracts them to the app's private game-data directory.
5. Show the character selection / Florida Mobil entry screen.
6. Start the San Andreas world.
7. Connect to the Florida Mobil SA-MP server when online is enabled.

## Candidate client

Primary codebase to evaluate: https://github.com/kuzia15/SAMP-Mobile

The repository describes Android SA-MP clients for GTA:SA Android 2.10, with ARM64 and ARMv7 branches. It is a closer technical starting point for modern Android than building a client from scratch.

Important constraints from its published project information:
- The Android client is not the GTA:SA game itself.
- Runtime/game data is not included as redistributable Rockstar content.
- Its documented data preparation can require Android GTA:SA runtime files and game data; some SA-MP-specific resources may require PC SA-MP files.
- Its version/branch requirements must be checked before integrating. Do not assume compatibility with every GTA:SA Android release or every SA-MP 0.3.7 server.
- Review the repository's exact license and notices before copying, modifying, or distributing any source or binary.

Secondary reference: https://sampmobile.com/
Its public setup guide describes an Android launcher with an in-app Installation step that downloads game files. This is a useful reference for the first-run UX, not proof that its launcher can be rebranded or bundled into Florida Mobil.

## Required engineering work

- [ ] Pin a specific Android client repository, branch, and commit.
- [ ] Confirm its license permits the planned modification and distribution.
- [ ] Build an unmodified test APK from source and verify it on an ARM64 Android phone.
- [ ] Verify it connects to a test SA-MP 0.3.7-compatible server.
- [ ] Verify which exact game-data files and Android runtime version it requires.
- [ ] Implement a first-run downloader only for files we are authorized to host/distribute; otherwise provide a lawful import/acquisition flow.
- [ ] Verify checksum, free space, interrupted-download resume, extraction, and missing-file recovery.
- [ ] Add Florida Mobil branding and character-selection flow after the base client works.
- [ ] Test whether client-side ambient pedestrians and traffic can be disabled. Server-side maxnpc 0 alone does not remove GTA:SA's locally generated ambient population.
- [ ] Add the Florida Mobil server after the client is stable.

## Scope decisions

- Full original San Andreas world is the target; do not create a replacement map.
- Offline-first remains the desired launch experience, but SA-MP itself is a multiplayer client. A true offline mode may require a separate single-player/local mode and must be proven rather than assumed.
- No inventory system for now.
- No copyrighted GTA:SA game archives, proprietary APKs, signing keys, or passwords are to be committed to this repository.

## Honest status

This is an integration decision and engineering checklist, not a built APK. The repository currently does not contain a working Android client or game data. Do not describe Florida Mobil as installable until an APK has actually been built and tested.
