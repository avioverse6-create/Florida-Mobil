# Florida Mobil — offline-first plan

## Target launch experience

The intended player flow is:

1. Open the Florida Mobil app.
2. The game loads without requiring a separate GTA San Andreas installation.
3. Choose a character.
4. Tap **Play** and spawn directly into the open world.

The first milestone is a playable offline prototype. Multiplayer comes later.

## Important technical boundary

A Pawn gamemode is server-side SA-MP code. It does not create a standalone Android game and it does not run the offline world by itself.

The one-app experience therefore depends on selecting or building a compatible Android game runtime and arranging lawful access to all required game assets. This is a blocking technical and licensing dependency; it must be proven before promising a working APK. Do not bundle Rockstar game files unless distribution is explicitly authorized.

## Development stages

### Stage 0 — prove the Android runtime
- Identify a legally usable, GTA-SA-compatible Android runtime/client suitable for the intended experience.
- Verify that it can launch from the Florida Mobil app flow and load the required world assets.
- Verify whether it can suppress ambient pedestrians and traffic. Disabling SA-MP server NPCs alone does not remove client-generated ambient entities.
- Do not claim a one-APK build until this stage is demonstrated.

### Stage 1 — offline prototype
- App launch and loading screen.
- Character selection screen.
- Play button and spawn into the world.
- Basic movement and camera controls through the chosen runtime.
- Save character selection and basic progress locally.
- Empty-world behavior, if supported by the runtime.
- No inventory in this milestone.

### Stage 2 — offline freeroam systems
- Money and player stats.
- Skin/character selection.
- Vehicle spawning and basic vehicle interaction.
- Weapons and basic admin/developer test controls.
- Houses and shops only after the core runtime is stable.
- Local save/load with safe versioned data.

### Stage 3 — multiplayer foundation
- Keep gameplay systems separated from storage/network code so they can later be connected to a server.
- Port or adapt server-authoritative systems to a SA-MP-compatible server where appropriate.
- Add accounts, synchronization, moderation, and persistent online data.
- The online stage requires a running server; the offline prototype does not.

## Repository layout

- `gamemodes/florida.pwn`: future SA-MP server gamemode starter; not the offline game engine.
- `client/`: notes and decisions for the Android runtime/client.
- `docs/`: project plans and technical decisions.

## Current status

Planning only. No Android runtime has been integrated, no APK has been built, and no gameplay has been tested on a device yet.
