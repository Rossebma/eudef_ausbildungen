/*
 * Öffnet den Generator nach der ACE-Interaktion einmal auf dem lokalen Spielclient.
 * Parameter: 0: registriertes Terminal <OBJECT>
 * Rückgabe: BOOL, true bei erfolgreichem Aufbau
 * Ausführung: Client, lokal und unscheduled
 */
disableSerialization;
params [["_terminal", objNull, [objNull]]];
if (!hasInterface || { isRemoteExecuted } || { isNull _terminal } || { !alive player }) exitWith { false };
if !(_terminal in (localNamespace getVariable ["EUDEF_PG_terminals", []])) exitWith { false };
if !(localNamespace getVariable ["EUDEF_PG_ready", false]) exitWith { false };
private _parent = findDisplay 46;
if (isNull _parent) exitWith { false };
private _current = uiNamespace getVariable ["EUDEF_PG_ui", createHashMap];
if (!isNull (_current getOrDefault ["display", displayNull])) exitWith { false };

private _display = _parent createDisplay "RscDisplayEmpty";
if (isNull _display) exitWith {
    diag_log "[EUDEF_PG][ERROR][uiOpen] RscDisplayEmpty konnte nicht geöffnet werden.";
    false
};
private _ui = [_display, _terminal] call EUDEF_PG_fnc_uiCreateDisplay;
if (_ui get "failed") exitWith {
    _display closeDisplay 2;
    hint "Patientengenerator konnte nicht geladen werden. Details stehen im RPT.";
    false
};

uiNamespace setVariable ["EUDEF_PG_ui", _ui];
_display displayAddEventHandler ["Unload", EUDEF_PG_fnc_uiClose];
_display displayAddEventHandler ["KeyDown", {
    params ["_display", "_key"];
    if (_key != 1) exitWith { false };
    [_display] call EUDEF_PG_fnc_uiClose;
    true
}];

// Die Handles bleiben im Fensterzustand. Beim Schließen entfernt uiClose beide Handler.
private _resultHandle = ["EUDEF_PG_result", EUDEF_PG_fnc_uiResult] call CBA_fnc_addEventHandler;
private _pollHandle = [{
    private _ui = uiNamespace getVariable ["EUDEF_PG_ui", createHashMap];
    if (count _ui > 0) then { [_ui] call EUDEF_PG_fnc_uiSync };
}, 0.35] call CBA_fnc_addPerFrameHandler;
_ui set ["resultHandle", _resultHandle];
_ui set ["pollHandle", _pollHandle];
[_ui, "simple"] call EUDEF_PG_fnc_uiPage;
true
