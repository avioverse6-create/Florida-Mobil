# Admin setup (first prototype)

The initial admin commands use SA-MP's built-in RCON administrator check (`IsPlayerAdmin`). This is deliberately simpler and safer than adding an unauthenticated `/makeadmin` command.

## Setup

1. Open your server configuration file.
2. Replace `CHANGE_THIS_TO_A_LONG_RANDOM_PASSWORD` in `rcon_password` with a unique, long password.
3. Do not share the password or commit it to GitHub.
4. Start the server.
5. In-game, log in with:

```text
/rcon login YOUR_RCON_PASSWORD
```

6. Use `/adminhelp` to see the available commands.

## Commands

- `/setskin [playerid] [skinid]`
- `/givemoney [playerid] [amount]`
- `/giveweapon [playerid] [weaponid] [ammo]`
- `/veh [modelid] [color1] [color2]`

The prototype limits money grants to 1,000,000 per command and ammo to 10,000 per command. Skin IDs are checked against 0–311, weapon IDs against 1–46, vehicle model IDs against 400–611, and colors against 0–255.

## Important

- RCON login grants broad server control. Keep the password private.
- These commands are a prototype and have not yet been compiled or tested against a running server.
- Do not use the example RCON password on a public server.
