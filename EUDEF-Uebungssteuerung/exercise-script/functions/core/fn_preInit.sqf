/*
 * Bereitet den lokalen Zustand vor den Eden-Objekt-Inits vor.
 * Parameter: keine
 * Rückgabe: nichts
 * Ausführung: alle Maschinen, unscheduled
 */
if (!isNil { localNamespace getVariable "EUDEF_EX_terminals" }) exitWith {};
localNamespace setVariable ["EUDEF_EX_settings", call compile preprocessFileLineNumbers "exercise-script\settings.sqf"];
localNamespace setVariable ["EUDEF_EX_terminals", []];
localNamespace setVariable ["EUDEF_EX_ready", false];
localNamespace setVariable ["EUDEF_EX_pending", createHashMap];
localNamespace setVariable ["EUDEF_EX_serial", 0];
localNamespace setVariable ["EUDEF_EX_durations", [3, 5, 10, 15, 30]];

if (isServer) then {
    {
        localNamespace setVariable ["EUDEF_EX_" + _x, createHashMap];
    } forEach ["zones", "triggers", "instructors", "requests", "jobs"];
    localNamespace setVariable ["EUDEF_EX_frozen", []];
    localNamespace setVariable ["EUDEF_EX_jobId", 0];
};
