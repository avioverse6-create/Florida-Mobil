#include <a_samp>

#define COLOR_WHITE  0xFFFFFFFF
#define COLOR_GREEN  0x33CC33FF
#define COLOR_YELLOW 0xFFFF00FF
#define COLOR_RED    0xFF4444FF

#define SPAWN_X 1958.3783
#define SPAWN_Y 1343.1572
#define SPAWN_Z 15.3746
#define SPAWN_A 269.1425

main()
{
    print("----------------------------------");
    print(" Florida Mobil - Freeroam");
    print("----------------------------------");
}

public OnGameModeInit()
{
    SetGameModeText("Florida Freeroam");
    ShowPlayerMarkers(1);
    ShowNameTags(1);
    SetWorldTime(12);
    SetWeather(10);
    UsePlayerPedAnims();

    // Starter spawn class. Skin selection will be expanded later.
    AddPlayerClass(0, SPAWN_X, SPAWN_Y, SPAWN_Z, SPAWN_A, 0, 0, 0, 0, 0, 0);

    print("[Florida] Gamemode initialized.");
    return 1;
}

public OnGameModeExit()
{
    print("[Florida] Gamemode stopped.");
    return 1;
}

public OnPlayerConnect(playerid)
{
    SendClientMessage(playerid, COLOR_GREEN, "Welcome to Florida Freeroam!");
    SendClientMessage(playerid, COLOR_WHITE, "Type /help to see player commands.");
    return 1;
}

public OnPlayerSpawn(playerid)
{
    SetPlayerPos(playerid, SPAWN_X, SPAWN_Y, SPAWN_Z);
    SetPlayerFacingAngle(playerid, SPAWN_A);
    SetCameraBehindPlayer(playerid);
    return 1;
}

// Reads one space-separated command argument. Returns 1 if a token was found.
stock GetToken(const source[], token[], token_size, &index)
{
    new length = 0;

    while (source[index] == ' ')
    {
        index++;
    }

    if (source[index] == '\0')
    {
        token[0] = '\0';
        return 0;
    }

    while (source[index] != ' ' && source[index] != '\0')
    {
        if (length < token_size - 1)
        {
            token[length++] = source[index];
        }
        index++;
    }

    token[length] = '\0';
    return 1;
}

stock SendAdminOnlyMessage(playerid)
{
    SendClientMessage(playerid, COLOR_RED, "You must be logged in as RCON admin to use this command.");
    SendClientMessage(playerid, COLOR_WHITE, "Log in with: /rcon login YOUR_RCON_PASSWORD");
    return 1;
}

public OnPlayerCommandText(playerid, cmdtext[])
{
    new index = 0;
    new command[24];
    new arg1[24];
    new arg2[24];
    new arg3[24];

    GetToken(cmdtext, command, sizeof(command), index);

    if (!strcmp(command, "/help", true))
    {
        SendClientMessage(playerid, COLOR_YELLOW, "Florida Freeroam commands:");
        SendClientMessage(playerid, COLOR_WHITE, "/help - show player commands");
        SendClientMessage(playerid, COLOR_WHITE, "/spawn - return to spawn");
        SendClientMessage(playerid, COLOR_WHITE, "/rules - server rules");
        SendClientMessage(playerid, COLOR_WHITE, "Admins: /adminhelp (RCON login required)");
        return 1;
    }

    if (!strcmp(command, "/spawn", true))
    {
        SetPlayerPos(playerid, SPAWN_X, SPAWN_Y, SPAWN_Z);
        SetPlayerFacingAngle(playerid, SPAWN_A);
        SetCameraBehindPlayer(playerid);
        SendClientMessage(playerid, COLOR_GREEN, "You have been teleported to spawn.");
        return 1;
    }

    if (!strcmp(command, "/rules", true))
    {
        SendClientMessage(playerid, COLOR_YELLOW, "Florida Freeroam rules:");
        SendClientMessage(playerid, COLOR_WHITE, "1. Respect other players.");
        SendClientMessage(playerid, COLOR_WHITE, "2. Do not use cheats or exploit bugs.");
        SendClientMessage(playerid, COLOR_WHITE, "3. Follow staff instructions.");
        return 1;
    }

    if (!strcmp(command, "/adminhelp", true))
    {
        if (!IsPlayerAdmin(playerid)) return SendAdminOnlyMessage(playerid);

        SendClientMessage(playerid, COLOR_YELLOW, "Florida admin commands (RCON):");
        SendClientMessage(playerid, COLOR_WHITE, "/setskin [playerid] [skinid]");
        SendClientMessage(playerid, COLOR_WHITE, "/givemoney [playerid] [amount]");
        SendClientMessage(playerid, COLOR_WHITE, "/giveweapon [playerid] [weaponid] [ammo]");
        SendClientMessage(playerid, COLOR_WHITE, "/veh [modelid] [color1] [color2]");
        return 1;
    }

    if (!strcmp(command, "/setskin", true))
    {
        if (!IsPlayerAdmin(playerid)) return SendAdminOnlyMessage(playerid);
        if (!GetToken(cmdtext, arg1, sizeof(arg1), index) ||
            !GetToken(cmdtext, arg2, sizeof(arg2), index))
        {
            return SendClientMessage(playerid, COLOR_YELLOW, "Usage: /setskin [playerid] [skinid]");
        }

        new targetid = strval(arg1);
        new skinid = strval(arg2);

        if (!IsPlayerConnected(targetid))
            return SendClientMessage(playerid, COLOR_RED, "That player is not connected.");
        if (skinid < 0 || skinid > 311)
            return SendClientMessage(playerid, COLOR_RED, "Skin ID must be between 0 and 311.");

        SetPlayerSkin(targetid, skinid);
        SendClientMessage(playerid, COLOR_GREEN, "Player skin updated.");
        if (targetid != playerid)
            SendClientMessage(targetid, COLOR_GREEN, "An administrator changed your skin.");
        return 1;
    }

    if (!strcmp(command, "/givemoney", true))
    {
        if (!IsPlayerAdmin(playerid)) return SendAdminOnlyMessage(playerid);
        if (!GetToken(cmdtext, arg1, sizeof(arg1), index) ||
            !GetToken(cmdtext, arg2, sizeof(arg2), index))
        {
            return SendClientMessage(playerid, COLOR_YELLOW, "Usage: /givemoney [playerid] [amount]");
        }

        new targetid = strval(arg1);
        new amount = strval(arg2);

        if (!IsPlayerConnected(targetid))
            return SendClientMessage(playerid, COLOR_RED, "That player is not connected.");
        if (amount < 1 || amount > 1000000)
            return SendClientMessage(playerid, COLOR_RED, "Amount must be between 1 and 1000000.");

        GivePlayerMoney(targetid, amount);
        SendClientMessage(playerid, COLOR_GREEN, "Money has been given.");
        if (targetid != playerid)
            SendClientMessage(targetid, COLOR_GREEN, "An administrator gave you money.");
        return 1;
    }

    if (!strcmp(command, "/giveweapon", true))
    {
        if (!IsPlayerAdmin(playerid)) return SendAdminOnlyMessage(playerid);
        if (!GetToken(cmdtext, arg1, sizeof(arg1), index) ||
            !GetToken(cmdtext, arg2, sizeof(arg2), index) ||
            !GetToken(cmdtext, arg3, sizeof(arg3), index))
        {
            return SendClientMessage(playerid, COLOR_YELLOW, "Usage: /giveweapon [playerid] [weaponid] [ammo]");
        }

        new targetid = strval(arg1);
        new weaponid = strval(arg2);
        new ammo = strval(arg3);

        if (!IsPlayerConnected(targetid))
            return SendClientMessage(playerid, COLOR_RED, "That player is not connected.");
        if (weaponid < 1 || weaponid > 46)
            return SendClientMessage(playerid, COLOR_RED, "Weapon ID must be between 1 and 46.");
        if (ammo < 1 || ammo > 10000)
            return SendClientMessage(playerid, COLOR_RED, "Ammo must be between 1 and 10000.");

        GivePlayerWeapon(targetid, weaponid, ammo);
        SendClientMessage(playerid, COLOR_GREEN, "Weapon has been given.");
        if (targetid != playerid)
            SendClientMessage(targetid, COLOR_GREEN, "An administrator gave you a weapon.");
        return 1;
    }

    if (!strcmp(command, "/veh", true))
    {
        if (!IsPlayerAdmin(playerid)) return SendAdminOnlyMessage(playerid);
        if (!GetToken(cmdtext, arg1, sizeof(arg1), index) ||
            !GetToken(cmdtext, arg2, sizeof(arg2), index) ||
            !GetToken(cmdtext, arg3, sizeof(arg3), index))
        {
            return SendClientMessage(playerid, COLOR_YELLOW, "Usage: /veh [modelid] [color1] [color2]");
        }

        new modelid = strval(arg1);
        new color1 = strval(arg2);
        new color2 = strval(arg3);

        if (modelid < 400 || modelid > 611)
            return SendClientMessage(playerid, COLOR_RED, "Vehicle model ID must be between 400 and 611.");
        if (color1 < 0 || color1 > 255 || color2 < 0 || color2 > 255)
            return SendClientMessage(playerid, COLOR_RED, "Vehicle colors must be between 0 and 255.");

        new Float:x, Float:y, Float:z, Float:angle;
        GetPlayerPos(playerid, x, y, z);
        GetPlayerFacingAngle(playerid, angle);

        new vehicleid = CreateVehicle(modelid, x + 3.0, y + 3.0, z, angle, color1, color2, -1);
        if (vehicleid == INVALID_VEHICLE_ID)
            return SendClientMessage(playerid, COLOR_RED, "Could not create that vehicle.");

        LinkVehicleToInterior(vehicleid, GetPlayerInterior(playerid));
        SetVehicleVirtualWorld(vehicleid, GetPlayerVirtualWorld(playerid));
        PutPlayerInVehicle(playerid, vehicleid, 0);
        SendClientMessage(playerid, COLOR_GREEN, "Vehicle created.");
        return 1;
    }

    return 0;
}
