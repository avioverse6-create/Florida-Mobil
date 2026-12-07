#include <a_samp>

#define COLOR_WHITE  0xFFFFFFFF
#define COLOR_GREEN  0x33CC33FF
#define COLOR_YELLOW 0xFFFF00FF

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
    SendClientMessage(playerid, COLOR_WHITE, "Type /help to see available commands.");
    return 1;
}

public OnPlayerSpawn(playerid)
{
    SetPlayerPos(playerid, SPAWN_X, SPAWN_Y, SPAWN_Z);
    SetPlayerFacingAngle(playerid, SPAWN_A);
    SetCameraBehindPlayer(playerid);
    return 1;
}

public OnPlayerCommandText(playerid, cmdtext[])
{
    if (!strcmp(cmdtext, "/help", true))
    {
        SendClientMessage(playerid, COLOR_YELLOW, "Florida Freeroam commands:");
        SendClientMessage(playerid, COLOR_WHITE, "/help - show commands");
        SendClientMessage(playerid, COLOR_WHITE, "/spawn - return to spawn");
        SendClientMessage(playerid, COLOR_WHITE, "/rules - server rules");
        return 1;
    }

    if (!strcmp(cmdtext, "/spawn", true))
    {
        SetPlayerPos(playerid, SPAWN_X, SPAWN_Y, SPAWN_Z);
        SetPlayerFacingAngle(playerid, SPAWN_A);
        SetCameraBehindPlayer(playerid);
        SendClientMessage(playerid, COLOR_GREEN, "You have been teleported to spawn.");
        return 1;
    }

    if (!strcmp(cmdtext, "/rules", true))
    {
        SendClientMessage(playerid, COLOR_YELLOW, "Florida Freeroam rules:");
        SendClientMessage(playerid, COLOR_WHITE, "1. Respect other players.");
        SendClientMessage(playerid, COLOR_WHITE, "2. Do not cheat or exploit bugs.");
        SendClientMessage(playerid, COLOR_WHITE, "3. Follow staff instructions.");
        return 1;
    }

    return 0;
}
