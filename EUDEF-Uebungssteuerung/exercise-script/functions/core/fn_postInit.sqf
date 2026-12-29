/*
 * Startet genau einen Abgleich je Rolle und registriert Bedienaktionen.
 * Parameter: keine
 * Rückgabe: nichts
 * Ausführung: alle Maschinen, postInit oder lokaler Wiederaufruf
 */
if (localNamespace getVariable ["EUDEF_EX_ready", false]) exitWith {};
private _error = call EUDEF_EX_fnc_checkDependencies;
if (_error != "") exitWith { diag_log format ["[EUDEF_EX][postInit] %1", _error] };
localNamespace setVariable ["EUDEF_EX_ready", true];
if (isServer) then {
    call EUDEF_EX_fnc_discoverZones;
    addMissionEventHandler ["PlayerDisconnected", {
        params ["", "", "", "", "_owner"];
        (localNamespace getVariable "EUDEF_EX_instructors") deleteAt _owner;
        (localNamespace getVariable "EUDEF_EX_requests") deleteAt _owner;
    }];
    // postInit kann scheduled laufen. Die erste Veröffentlichung muss
    // wie alle weiteren Zustandswechsel ohne Unterbrechung erfolgen.
    isNil { [true] call EUDEF_EX_fnc_updateZones; nil };
    private _period = (localNamespace getVariable "EUDEF_EX_settings") get "interval";
    [{ [] call EUDEF_EX_fnc_updateZones }, _period] call CBA_fnc_addPerFrameHandler;
};
if (!hasInterface) exitWith {};
{ [_x] call EUDEF_EX_fnc_addTerminalActions } forEach (localNamespace getVariable "EUDEF_EX_terminals");
call EUDEF_EX_fnc_addSelfActions;

// ACE meldet den Abschluss lokal nach fullHealLocal und den Mod-Erweiterungen.
["ace_medical_FullHeal", {
    params ["_patient"];
    private _open = localNamespace getVariable ["EUDEF_EX_healing", []];
    if (_open isEqualTo [] || { _patient isNotEqualTo (_open select 1) }) exitWith {};
    localNamespace setVariable ["EUDEF_EX_healing", []];
    _open params ["_jobId", "_unit", "_limit"];
    if (diag_tickTime > _limit) exitWith {};
    if (isServer) then {
        [_jobId, _unit] call EUDEF_EX_fnc_reportHeal;
    } else {
        [_jobId, _unit] remoteExecCall ["EUDEF_EX_fnc_reportHeal", 2];
    };
}] call CBA_fnc_addEventHandler;

[{
    call EUDEF_EX_fnc_reconcileProtection;
    call EUDEF_EX_fnc_updateNotification;
    private _pending = localNamespace getVariable "EUDEF_EX_pending";
    {
        if (diag_tickTime > (_pending get _x)) then {
            _pending deleteAt _x;
            systemChat "[Übung] Antwort fehlt. Zustand vor erneutem Auftrag prüfen.";
        };
    } forEach keys _pending;
}, 0.2] call CBA_fnc_addPerFrameHandler;
