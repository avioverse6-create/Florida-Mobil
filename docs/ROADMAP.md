# Florida Mobil — development roadmap

## Stage 1. Server foundation
- [x] Initial Pawn gamemode
- [x] Example server.cfg
- [ ] Compile with a SA-MP 0.3.7-compatible Pawn toolchain
- [ ] Test on a local server
- [ ] Secure RCON and configure administrator access

## Stage 2. First gameplay
- [x] Basic player commands and Los Santos spawn
- [x] GTA SA skin class selection (10 standard skin IDs using the SA-MP class-selection flow)
- [x] Ammu-Nation shop: pistol, shotgun and body armor
- [x] 24/7 market: water and burger health recovery
- [x] Binco clothing point: purchase and immediately apply selected skin
- [x] Starter cash and money display
- [x] RCON admin tools for player moderation, money, weapons, skins, vehicles, health, time and weather
- [ ] Validate all commands in a running SA-MP 0.3.7 server
- [ ] Save player money, skin and purchased items between sessions
- [ ] Vehicle ownership and persistence
- [ ] Add further stores, houses and activities

## Stage 3. Original San Andreas world and mobile client
- [ ] Integrate a licensed/authorized Android GTA:SA runtime and original game data
- [ ] Confirm the client renders the complete original San Andreas map, models, roads, interiors and textures
- [ ] Verify SA-MP 0.3.7 protocol compatibility on a test server
- [ ] Verify original GTA SA HUD and touch controls on the target Android device
- [ ] Implement Florida Mobil launcher and first-run game-data setup
- [ ] Implement a polished character-select → Play flow
- [ ] Test client-side removal of ambient pedestrians and traffic
- [ ] Build and physically test the Florida Mobil APK

## Deferred by request
- Inventory system is intentionally not being developed yet.
- Registration/login is deferred for now, per user request.

## Technical boundaries
The Pawn gamemode provides server-side gameplay and the standard SA-MP skin-selection flow. It does not contain GTA:SA map assets, render the HUD, or provide an Android game client. The complete original world and native HUD must come from a compatible Android GTA:SA runtime/client and legally obtained game data. `maxnpc 0` only disables server-side NPC bots; it does not remove client-generated pedestrians or traffic.
