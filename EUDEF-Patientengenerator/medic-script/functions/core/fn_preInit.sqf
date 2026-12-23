/*
 * Bereitet die lokale Konfiguration vor, bevor Eden die Objekt-Inits ausführt.
 * Parameter: 0: Startphase <STRING> von CfgFunctions, ungenutzt
 * Rückgabe: nichts
 * Ausführung: alle Maschinen, unscheduled
 */
if (!isNil {localNamespace getVariable "EUDEF_PG_settings"}) exitWith {};

private _settings = call compile preprocessFileLineNumbers "medic-script\settings.sqf";
localNamespace setVariable ["EUDEF_PG_settings", _settings];
localNamespace setVariable ["EUDEF_PG_terminals", []];
localNamespace setVariable ["EUDEF_PG_ready", false];
localNamespace setVariable ["EUDEF_PG_requestId", 0];

if (isServer) then {
    localNamespace setVariable ["EUDEF_PG_records", []];
    localNamespace setVariable ["EUDEF_PG_groups", []];
    localNamespace setVariable ["EUDEF_PG_sequence", 0];
    localNamespace setVariable ["EUDEF_PG_lastRequests", createHashMap];
};
