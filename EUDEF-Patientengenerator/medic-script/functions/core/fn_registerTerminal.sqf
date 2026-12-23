/*
 * Registriert ein Terminal aus der Eden-Init. ACE erhält pro Client eine Aktion.
 * Parameter: 0: Terminal <OBJECT>
 * Rückgabe: BOOL, false bei ungültigem Objekt
 * Ausführung: Eden-Init auf allen Maschinen, ohne Wartezeit
 */
params [["_terminal", objNull, [objNull]]];
if (isNull _terminal || { isRemoteExecuted }) exitWith { false };
private _terminals = localNamespace getVariable "EUDEF_PG_terminals";
_terminals pushBackUnique _terminal;

// Objekt-Inits können vor der Verfügbarkeit des Interaktionsmenüs laufen.
if (!hasInterface || { !(localNamespace getVariable "EUDEF_PG_ready") }) exitWith { true };
if (_terminal getVariable ["EUDEF_PG_actionAdded", false]) exitWith { true };
private _range = (localNamespace getVariable "EUDEF_PG_settings") get "terminalRange";
private _action = [
    "EUDEF_PG_open", "Patient Generator", "",
    {
        ["EUDEF_PG_terminalOpened", [_target]] call CBA_fnc_localEvent;
    },
    { alive _player }, {}, [], [0, 0, 0], _range
] call ace_interact_menu_fnc_createAction;
[_terminal, 0, ["ACE_MainActions"], _action] call ace_interact_menu_fnc_addActionToObject;
_terminal setVariable ["EUDEF_PG_actionAdded", true];
true
