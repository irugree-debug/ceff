new cefstudio[MAX_PLAYERS];

stock ShowPlayerSpeedometer(playerid) {
	cef_emit_event(playerid, "modern:speed:visible");
	cefstudio[playerid] = SetTimerEx("UpdateSpeedInfo", 100, true, "d", playerid);
	return 1;
}
stock HidePlayerSpeedometer(playerid) {
	cef_emit_event(playerid, "modern:speed:hidden");
    KillTimer(cefstudio[playerid]);
    return 1;
}
forward UpdateSpeedInfo(playerid);
public UpdateSpeedInfo(playerid)
{
	new vehicleid = GetPlayerVehicleID(playerid);

    cef_emit_event(playerid, "modern:speed:icon", CEFINT(1), CEFINT(0));

	if(GetVehicleData(vehicleid, veh_remen) == 0) cef_emit_event(playerid, "modern:speed:icon", CEFINT(1), CEFINT(0));//ĞÅÌÅÍÜ
	if(GetVehicleData(vehicleid, veh_remen) == 1) cef_emit_event(playerid, "modern:speed:icon", CEFINT(1), CEFINT(1));//ĞÅÌÅÍÜ

	if(GetVehicleData(vehicleid, veh_locked) == 0) cef_emit_event(playerid, "modern:speed:icon", CEFINT(2), CEFINT(0));//ÄÂÅĞÈ
	if(GetVehicleData(vehicleid, veh_locked) == 1) cef_emit_event(playerid, "modern:speed:icon", CEFINT(2), CEFINT(1));//ÄÂÅĞÈ

	if(GetVehicleData(vehicleid, veh_lights) == 0) cef_emit_event(playerid, "modern:speed:icon", CEFINT(3), CEFINT(0));//ÔÀĞÛ
	if(GetVehicleData(vehicleid, veh_lights) == 1) cef_emit_event(playerid, "modern:speed:icon", CEFINT(3), CEFINT(1));//ÔÀĞÛ

	if(GetVehicleData(vehicleid, veh_engine) == 0) cef_emit_event(playerid, "modern:speed:icon", CEFINT(4), CEFINT(0));//ÄÂÈÃÀÒÅËÜ
	if(GetVehicleData(vehicleid, veh_engine) == 1) cef_emit_event(playerid, "modern:speed:icon", CEFINT(4), CEFINT(1));//ÄÂÈÃÀÒÅËÜ

	cef_emit_event(playerid, "modern:speed:update", CEFINT("123456"), CEFINT(g_vehicle[vehicleid][veh_fuel]));
}

â OnPlayerEnterVehicle:
ShowPlayerSpeedometer(playerid);

â OnPlayerExitVehicle:
HidePlayerSpeedometer(playerid);

Âêëş÷èòü ïîâîğîòíèêè:
cef_emit_event(playerid, "modern:speed:arrow", CEFINT(1));
Âûêëş÷èòü:
cef_emit_event(playerid, "modern:speed:arrow", CEFINT(0));