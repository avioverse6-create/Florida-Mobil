# Florida Mobil — development roadmap

## Stage 1. Server foundation
- [x] Initial Pawn gamemode
- [x] Example server.cfg
- [ ] Compile with a SA-MP 0.3.7-compatible Pawn toolchain
- [ ] Test on a local server
- [ ] Secure RCON and configure administrator access

## Stage 2. Core systems
- [ ] Registration and login
- [ ] Save player money and skin
- [ ] Admin commands: setskin, givemoney, giveweapon
- [ ] Spawn and skin selection
- [ ] Vehicle system
- [ ] Inventory: items, slots, use and drop
- [ ] Persistent database storage

## Stage 3. World
- [ ] Verify server-side NPC bots are disabled
- [ ] Test client-side methods for disabling ambient pedestrians and traffic
- [ ] Configure spawn points and gameplay areas
- [ ] Add shops, houses and activities

## Stage 4. Android client
- [ ] Identify an Android client compatible with the intended SA-MP 0.3.7 protocol
- [ ] Verify modification and redistribution terms
- [ ] Design a single APK/launcher and game-data flow
- [ ] Establish a lawful way for users to obtain original game files
- [ ] Build an APK and test server connectivity

## Technical boundaries
The Pawn gamemode controls server logic. It does not build an Android APK and cannot by itself guarantee removal of client-side ambient NPCs/traffic, modification of the client UI, or delivery of game archives. Those tasks depend on the Android client.
