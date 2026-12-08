#include <a_samp>

#define COLOR_WHITE  0xFFFFFFFF
#define COLOR_GREEN  0x33CC33FF
#define COLOR_YELLOW 0xFFFF00FF
#define COLOR_RED    0xFF4444FF
#define COLOR_ORANGE 0xFF9900FF

#define SPAWN_X 1958.3783
#define SPAWN_Y 1343.1572
#define SPAWN_Z 15.3746
#define SPAWN_A 269.1425

// Los Santos Ammu-Nation entrance area.
#define SHOP_X 1368.75
#define SHOP_Y -1279.75
#define SHOP_Z 13.55
#define SHOP_RANGE 5.0

new bool:gPlayerFrozen[MAX_PLAYERS];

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

    AddPlayerClass(0, SPAWN_X, SPAWN_Y, SPAWN_Z, SPAWN_A, 0, 0, 0, 0, 0, 0);
    print("[Florida] Freeroam gamemode initialized.");
    CreatePickup(1274, 1, SHOP_X, SHOP_Y, SHOP_Z, 0);
    print("[Florida] Weapon and medical shop: Los Santos Ammu-Nation area.");
    return 1;
}

public OnGameModeExit()
{
    print("[Florida] Gamemode stopped.");
    return 1;
}

public OnPlayerConnect(playerid)
{
    gPlayerFrozen[playerid] = false;
    ResetPlayerMoney(playerid);
    GivePlayerMoney(playerid, 2500);
    SendClientMessage(playerid, COLOR_GREEN, "Welcome to Florida Mobil Freeroam!");
    SendClientMessage(playerid, COLOR_WHITE, "Type /help for commands. Visit the Los Santos Ammu-Nation marker area for /shop.");
    return 1;
}

public OnPlayerDisconnect(playerid, reason)
{
    gPlayerFrozen[playerid] = false;
    return 1;
}

public OnPlayerSpawn(playerid)
{
    SetPlayerPos(playerid, SPAWN_X, SPAWN_Y, SPAWN_Z);
    SetPlayerFacingAngle(playerid, SPAWN_A);
    SetCameraBehindPlayer(playerid);
    return 1;
}

stock GetToken(const source[], token[], token_size, &index)
{
    new length = 0;
    while (source[index] == ' ') index++;

    if (source[index] == '\0')
    {
        token[0] = '\0';
        return 0;
    }

    while (source[index] != ' ' && source[index] != '\0')
    {
        if (length < token_size - 1) token[length++] = source[index];
        index++;
    }
    token[length] = '\0';
    return 1;
}

stock SendAdminOnlyMessage(playerid)
{
    SendClientMessage(playerid, COLOR_RED, "RCON admin access required.");
    SendClientMessage(playerid, COLOR_WHITE, "Login with /rcon login YOUR_RCON_PASSWORD");
    return 1;
}

stock bool:IsValidTarget(playerid, targetid)
{
    if (targetid < 0 || targetid >= MAX_PLAYERS || !IsPlayerConnected(targetid))
    {
        SendClientMessage(playerid, COLOR_RED, "That player is not connected.");
        return false;
    }
    return true;
}

public OnPlayerCommandText(playerid, cmdtext[])
{
    new index = 0;
    new command[24], arg1[24], arg2[24], arg3[24];
    GetToken(cmdtext, command, sizeof(command), index);

    if (!strcmp(command, "/help", true))
    {
        SendClientMessage(playerid, COLOR_YELLOW, "Florida Mobil - player commands:");
        SendClientMessage(playerid, COLOR_WHITE, "/spawn - return to Los Santos spawn");
        SendClientMessage(playerid, COLOR_WHITE, "/shop - view nearby Ammu-Nation shop");
        SendClientMessage(playerid, COLOR_WHITE, "/buy [pistol/shotgun/armor/medkit] - buy an item near the shop");
        SendClientMessage(playerid, COLOR_WHITE, "/money - show your current cash");
        SendClientMessage(playerid, COLOR_WHITE, "/rules - server rules");
        SendClientMessage(playerid, COLOR_WHITE, "Admins: /adminhelp (RCON login required)");
        return 1;
    }

    if (!strcmp(command, "/spawn", true))
    {
        SetPlayerPos(playerid, SPAWN_X, SPAWN_Y, SPAWN_Z);
        SetPlayerFacingAngle(playerid, SPAWN_A);
        SetCameraBehindPlayer(playerid);
        SendClientMessage(playerid, COLOR_GREEN, "Returned to Los Santos spawn.");
        return 1;
    }

    if (!strcmp(command, "/money", true))
    {
        new cash = GetPlayerMoney(playerid);
        new message[64];
        format(message, sizeof(message), "Cash: $%d", cash);
        SendClientMessage(playerid, COLOR_GREEN, message);
        return 1;
    }

    if (!strcmp(command, "/rules", true))
    {
        SendClientMessage(playerid, COLOR_YELLOW, "Florida Mobil rules:");
        SendClientMessage(playerid, COLOR_WHITE, "1. Respect other players.");
        SendClientMessage(playerid, COLOR_WHITE, "2. Do not cheat or exploit bugs.");
        SendClientMessage(playerid, COLOR_WHITE, "3. Follow staff instructions.");
        return 1;
    }

    if (!strcmp(command, "/shop", true))
    {
        if (!IsPlayerInRangeOfPoint(playerid, SHOP_RANGE, SHOP_X, SHOP_Y, SHOP_Z))
            return SendClientMessage(playerid, COLOR_ORANGE, "Go to the Los Santos Ammu-Nation shop area first.");

        SendClientMessage(playerid, COLOR_YELLOW, "AMMU-NATION - SHOP CATALOG:");
        SendClientMessage(playerid, COLOR_WHITE, "/buy pistol - $500 (weapon 22, 100 ammo)");
        SendClientMessage(playerid, COLOR_WHITE, "/buy shotgun - $1200 (weapon 25, 40 ammo)");
        SendClientMessage(playerid, COLOR_WHITE, "/buy armor - $750 (full armor)");
        SendClientMessage(playerid, COLOR_WHITE, "/buy medkit - $300 (restore health)");
        return 1;
    }

    if (!strcmp(command, "/buy", true))
    {
        if (!IsPlayerInRangeOfPoint(playerid, SHOP_RANGE, SHOP_X, SHOP_Y, SHOP_Z))
            return SendClientMessage(playerid, COLOR_ORANGE, "You must be at the Los Santos Ammu-Nation shop to buy items.");

        if (!GetToken(cmdtext, arg1, sizeof(arg1), index))
            return SendClientMessage(playerid, COLOR_YELLOW, "Usage: /buy [pistol/shotgun/armor/medkit]");

        if (!strcmp(arg1, "pistol", true))
        {
            if (GetPlayerMoney(playerid) < 500) return SendClientMessage(playerid, COLOR_RED, "You need $500.");
            GivePlayerMoney(playerid, -500);
            GivePlayerWeapon(playerid, 22, 100);
            SendClientMessage(playerid, COLOR_GREEN, "Bought a pistol for $500.");
            return 1;
        }
        if (!strcmp(arg1, "shotgun", true))
        {
            if (GetPlayerMoney(playerid) < 1200) return SendClientMessage(playerid, COLOR_RED, "You need $1200.");
            GivePlayerMoney(playerid, -1200);
            GivePlayerWeapon(playerid, 25, 40);
            SendClientMessage(playerid, COLOR_GREEN, "Bought a shotgun for $1200.");
            return 1;
        }
        if (!strcmp(arg1, "armor", true))
        {
            if (GetPlayerMoney(playerid) < 750) return SendClientMessage(playerid, COLOR_RED, "You need $750.");
            GivePlayerMoney(playerid, -750);
            SetPlayerArmour(playerid, 100.0);
            SendClientMessage(playerid, COLOR_GREEN, "Bought full body armor for $750.");
            return 1;
        }
        if (!strcmp(arg1, "medkit", true))
        {
            if (GetPlayerMoney(playerid) < 300) return SendClientMessage(playerid, COLOR_RED, "You need $300.");
            GivePlayerMoney(playerid, -300);
            SetPlayerHealth(playerid, 100.0);
            SendClientMessage(playerid, COLOR_GREEN, "Used a medkit for $300. Health restored.");
            return 1;
        }
        return SendClientMessage(playerid, COLOR_RED, "Unknown item. Use /shop to see the catalog.");
    }

    if (!strcmp(command, "/adminhelp", true))
    {
        if (!IsPlayerAdmin(playerid)) return SendAdminOnlyMessage(playerid);
        SendClientMessage(playerid, COLOR_YELLOW, "Florida Mobil admin commands (RCON):");
        SendClientMessage(playerid, COLOR_WHITE, "/setskin [id] [skin], /givemoney [id] [amount], /giveweapon [id] [weapon] [ammo]");
        SendClientMessage(playerid, COLOR_WHITE, "/veh [model] [color1] [color2], /heal [id], /fix, /flip");
        SendClientMessage(playerid, COLOR_WHITE, "/sethealth [id] [0-100], /setarmour [id] [0-100]");
        SendClientMessage(playerid, COLOR_WHITE, "/kick [id], /freeze [id], /unfreeze [id]");
        SendClientMessage(playerid, COLOR_WHITE, "/goto [id], /gethere [id], /settime [0-23], /setweather [0-255]");
        return 1;
    }

    if (!strcmp(command, "/setskin", true))
    {
        if (!IsPlayerAdmin(playerid)) return SendAdminOnlyMessage(playerid);
        if (!GetToken(cmdtext, arg1, sizeof(arg1), index) || !GetToken(cmdtext, arg2, sizeof(arg2), index))
            return SendClientMessage(playerid, COLOR_YELLOW, "Usage: /setskin [playerid] [skinid]");
        new targetid = strval(arg1), skinid = strval(arg2);
        if (!IsValidTarget(playerid, targetid)) return 1;
        if (skinid < 0 || skinid > 311) return SendClientMessage(playerid, COLOR_RED, "Skin ID must be 0-311.");
        SetPlayerSkin(targetid, skinid);
        SendClientMessage(playerid, COLOR_GREEN, "Skin updated.");
        return 1;
    }

    if (!strcmp(command, "/givemoney", true))
    {
        if (!IsPlayerAdmin(playerid)) return SendAdminOnlyMessage(playerid);
        if (!GetToken(cmdtext, arg1, sizeof(arg1), index) || !GetToken(cmdtext, arg2, sizeof(arg2), index))
            return SendClientMessage(playerid, COLOR_YELLOW, "Usage: /givemoney [playerid] [amount]");
        new targetid = strval(arg1), amount = strval(arg2);
        if (!IsValidTarget(playerid, targetid)) return 1;
        if (amount < 1 || amount > 1000000) return SendClientMessage(playerid, COLOR_RED, "Amount must be 1-1000000.");
        GivePlayerMoney(targetid, amount);
        SendClientMessage(playerid, COLOR_GREEN, "Money given.");
        return 1;
    }

    if (!strcmp(command, "/giveweapon", true))
    {
        if (!IsPlayerAdmin(playerid)) return SendAdminOnlyMessage(playerid);
        if (!GetToken(cmdtext, arg1, sizeof(arg1), index) || !GetToken(cmdtext, arg2, sizeof(arg2), index) || !GetToken(cmdtext, arg3, sizeof(arg3), index))
            return SendClientMessage(playerid, COLOR_YELLOW, "Usage: /giveweapon [playerid] [weaponid] [ammo]");
        new targetid = strval(arg1), weaponid = strval(arg2), ammo = strval(arg3);
        if (!IsValidTarget(playerid, targetid)) return 1;
        if (weaponid < 1 || weaponid > 46 || ammo < 1 || ammo > 10000)
            return SendClientMessage(playerid, COLOR_RED, "Weapon ID must be 1-46 and ammo 1-10000.");
        GivePlayerWeapon(targetid, weaponid, ammo);
        SendClientMessage(playerid, COLOR_GREEN, "Weapon given.");
        return 1;
    }

    if (!strcmp(command, "/veh", true))
    {
        if (!IsPlayerAdmin(playerid)) return SendAdminOnlyMessage(playerid);
        if (!GetToken(cmdtext, arg1, sizeof(arg1), index) || !GetToken(cmdtext, arg2, sizeof(arg2), index) || !GetToken(cmdtext, arg3, sizeof(arg3), index))
            return SendClientMessage(playerid, COLOR_YELLOW, "Usage: /veh [modelid] [color1] [color2]");
        new modelid = strval(arg1), color1 = strval(arg2), color2 = strval(arg3);
        if (modelid < 400 || modelid > 611 || color1 < 0 || color1 > 255 || color2 < 0 || color2 > 255)
            return SendClientMessage(playerid, COLOR_RED, "Model must be 400-611; colors 0-255.");
        new Float:x, Float:y, Float:z, Float:a;
        GetPlayerPos(playerid, x, y, z);
        GetPlayerFacingAngle(playerid, a);
        new vehicleid = CreateVehicle(modelid, x + 3.0, y + 3.0, z, a, color1, color2, -1);
        if (vehicleid == INVALID_VEHICLE_ID) return SendClientMessage(playerid, COLOR_RED, "Vehicle creation failed.");
        LinkVehicleToInterior(vehicleid, GetPlayerInterior(playerid));
        SetVehicleVirtualWorld(vehicleid, GetPlayerVirtualWorld(playerid));
        PutPlayerInVehicle(playerid, vehicleid, 0);
        return SendClientMessage(playerid, COLOR_GREEN, "Vehicle created.");
    }

    if (!strcmp(command, "/heal", true) || !strcmp(command, "/sethealth", true) || !strcmp(command, "/setarmour", true) || !strcmp(command, "/kick", true) || !strcmp(command, "/freeze", true) || !strcmp(command, "/unfreeze", true) || !strcmp(command, "/goto", true) || !strcmp(command, "/gethere", true))
    {
        if (!IsPlayerAdmin(playerid)) return SendAdminOnlyMessage(playerid);
        if (!GetToken(cmdtext, arg1, sizeof(arg1), index))
            return SendClientMessage(playerid, COLOR_YELLOW, "Usage: command [playerid] [value]");
        new targetid = strval(arg1);
        if (!IsValidTarget(playerid, targetid)) return 1;

        if (!strcmp(command, "/heal", true))
        {
            SetPlayerHealth(targetid, 100.0);
            SendClientMessage(targetid, COLOR_GREEN, "An admin restored your health.");
        }
        else if (!strcmp(command, "/sethealth", true))
        {
            if (!GetToken(cmdtext, arg2, sizeof(arg2), index)) return SendClientMessage(playerid, COLOR_YELLOW, "Usage: /sethealth [id] [0-100]");
            new health = strval(arg2);
            if (health < 0 || health > 100) return SendClientMessage(playerid, COLOR_RED, "Health must be 0-100.");
            SetPlayerHealth(targetid, float(health));
        }
        else if (!strcmp(command, "/setarmour", true))
        {
            if (!GetToken(cmdtext, arg2, sizeof(arg2), index)) return SendClientMessage(playerid, COLOR_YELLOW, "Usage: /setarmour [id] [0-100]");
            new armour = strval(arg2);
            if (armour < 0 || armour > 100) return SendClientMessage(playerid, COLOR_RED, "Armour must be 0-100.");
            SetPlayerArmour(targetid, float(armour));
        }
        else if (!strcmp(command, "/kick", true))
        {
            Kick(targetid);
            return SendClientMessage(playerid, COLOR_GREEN, "Player kicked.");
        }
        else if (!strcmp(command, "/freeze", true))
        {
            TogglePlayerControllable(targetid, 0);
            gPlayerFrozen[targetid] = true;
            SendClientMessage(targetid, COLOR_RED, "You have been frozen by an admin.");
        }
        else if (!strcmp(command, "/unfreeze", true))
        {
            TogglePlayerControllable(targetid, 1);
            gPlayerFrozen[targetid] = false;
            SendClientMessage(targetid, COLOR_GREEN, "You have been unfrozen.");
        }
        else if (!strcmp(command, "/goto", true))
        {
            new Float:x, Float:y, Float:z;
            GetPlayerPos(targetid, x, y, z);
            SetPlayerInterior(playerid, GetPlayerInterior(targetid));
            SetPlayerVirtualWorld(playerid, GetPlayerVirtualWorld(targetid));
            SetPlayerPos(playerid, x + 1.0, y, z);
        }
        else if (!strcmp(command, "/gethere", true))
        {
            new Float:x, Float:y, Float:z;
            GetPlayerPos(playerid, x, y, z);
            SetPlayerInterior(targetid, GetPlayerInterior(playerid));
            SetPlayerVirtualWorld(targetid, GetPlayerVirtualWorld(playerid));
            SetPlayerPos(targetid, x + 1.0, y, z);
        }
        SendClientMessage(playerid, COLOR_GREEN, "Admin action completed.");
        return 1;
    }

    if (!strcmp(command, "/fix", true))
    {
        if (!IsPlayerAdmin(playerid)) return SendAdminOnlyMessage(playerid);
        if (!IsPlayerInAnyVehicle(playerid)) return SendClientMessage(playerid, COLOR_RED, "You must be in a vehicle.");
        RepairVehicle(GetPlayerVehicleID(playerid));
        return SendClientMessage(playerid, COLOR_GREEN, "Vehicle repaired.");
    }

    if (!strcmp(command, "/flip", true))
    {
        if (!IsPlayerAdmin(playerid)) return SendAdminOnlyMessage(playerid);
        if (!IsPlayerInAnyVehicle(playerid)) return SendClientMessage(playerid, COLOR_RED, "You must be in a vehicle.");
        new vehicleid = GetPlayerVehicleID(playerid);
        new Float:x, Float:y, Float:z, Float:a;
        GetVehiclePos(vehicleid, x, y, z);
        GetVehicleZAngle(vehicleid, a);
        SetVehiclePos(vehicleid, x, y, z + 1.0);
        SetVehicleZAngle(vehicleid, a);
        return SendClientMessage(playerid, COLOR_GREEN, "Vehicle flipped upright.");
    }

    if (!strcmp(command, "/settime", true))
    {
        if (!IsPlayerAdmin(playerid)) return SendAdminOnlyMessage(playerid);
        if (!GetToken(cmdtext, arg1, sizeof(arg1), index)) return SendClientMessage(playerid, COLOR_YELLOW, "Usage: /settime [0-23]");
        new hour = strval(arg1);
        if (hour < 0 || hour > 23) return SendClientMessage(playerid, COLOR_RED, "Hour must be 0-23.");
        SetWorldTime(hour);
        return SendClientMessage(playerid, COLOR_GREEN, "World time changed.");
    }

    if (!strcmp(command, "/setweather", true))
    {
        if (!IsPlayerAdmin(playerid)) return SendAdminOnlyMessage(playerid);
        if (!GetToken(cmdtext, arg1, sizeof(arg1), index)) return SendClientMessage(playerid, COLOR_YELLOW, "Usage: /setweather [0-255]");
        new weather = strval(arg1);
        if (weather < 0 || weather > 255) return SendClientMessage(playerid, COLOR_RED, "Weather must be 0-255.");
        SetWeather(weather);
        return SendClientMessage(playerid, COLOR_GREEN, "World weather changed.");
    }

    return 0;
}
