/*
 * Erzeugt dynamische ACE-Unteraktionen mit fest gebundener Zonen-ID und Revision.
 * Parameter: 0: ACE-Ziel, 1: Ausbilder, 2: ACE-Parameter (ungenutzt)
 * Rückgabe: ARRAY von ACE-Aktionsbäumen
 * Ausführung: Spielclient im ACE-Menü, unscheduled
 */
params ["_target", "_actor"];
if !([] call EUDEF_EX_fnc_isInstructor) exitWith { [] };
private _zones = call EUDEF_EX_fnc_getZones;
private _here = [_actor, _zones] call EUDEF_EX_fnc_getEntityZones;
private _ordered = _here + (_zones select { !(_x in _here) });
private _result = [];

// ACE fasst einen Knoten mit nur einem Kind je nach Spielereinstellung
// zusammen. Beim Heilen deshalb zusätzlich eine echte Abbruchaktion anbieten.
private _node = {
    params ["_key", "_label", ["_children", []], ["_args", []]];
    private _statement = if (_args isEqualTo []) then { {} } else {
        { (_this select 2) call EUDEF_EX_fnc_request }
    };
    private _action = [
        "EUDEF_EX_" + _key, _label, "", _statement, { true }, {}, _args
    ] call ace_interact_menu_fnc_createAction;
    [_action, _children, _target]
};
if (_ordered isEqualTo []) exitWith {
    private _empty = ["EUDEF_EX_empty", "Keine Zonen gefunden", "", { systemChat "[Übung] Triggernamen prüfen." }, { true }] call ace_interact_menu_fnc_createAction;
    [[_empty, [], _target]]
};
{
    private _zone = _x;
    private _id = _zone get "id";
    private _rev = _zone get "revision";
    private _state = _zone get "state";
    private _prefix = format ["zone%1_", _id];
    private _entries = [];
    private _commands = switch (_state) do {
        case "ready";
        case "ended": { [["start", "Übung beginnen"]] };
        case "starting": { [["cancel", "Start abbrechen"], ["end", "Übung beenden"]] };
        case "running";
        case "resuming": { [["pause", "Übung unterbrechen"], ["end", "Übung beenden"]] };
        case "paused": { [["resume", "Übung fortsetzen"], ["end", "Übung beenden"]] };
        default { [] };
    };
    {
        _x params ["_key", "_label"];
        _entries pushBack ([_prefix + _key, _label, [], [_key, _id, _rev]] call _node);
    } forEach _commands;

    private _settings = [];
    private _protect = _zone get "protect";
    private _label = ["Pausenschutz einschalten", "Pausenschutz ausschalten"] select _protect;
    _settings pushBack ([_prefix + "protect", _label, [], ["protect", _id, _rev, !_protect]] call _node);
    private _options = [];
    {
        private _label = format ["%1 Sekunden%2", _x, ["", " (aktiv)"] select (_x == (_zone get "duration"))];
        _options pushBack ([_prefix + str _x, _label, [], ["duration", _id, _rev, _x]] call _node);
    } forEach (localNamespace getVariable "EUDEF_EX_durations");
    _settings pushBack ([_prefix + "timer", format ["Countdown (%1 s)", _zone get "duration"], _options] call _node);
    private _abort = [
        "EUDEF_EX_" + _prefix + "back", "Abbrechen", "", { systemChat "[Übung] Heilung abgebrochen." }, { true }
    ] call ace_interact_menu_fnc_createAction;
    private _confirm = [_prefix + "yes", format ["Zone %1 – Heilung bestätigen", _id], [], ["heal", _id, _rev]] call _node;
    _settings pushBack ([_prefix + "heal", "Alle Spieler heilen", [[_abort, [], _target], _confirm]] call _node);
    _entries pushBack ([_prefix + "settings", "Einstellungen", _settings] call _node);

    private _index = ["ready","starting","running","paused","resuming","ended"] find _state;
    private _status = ["Bereit","Start","Läuft","Unterbrochen","Fortsetzung","Beendet"] select _index;
    private _title = format ["%1%2 [%3]", ["","[HIER] "] select (_zone in _here), _zone get "label", _status];
    _result pushBack ([_prefix + "root", _title, _entries] call _node);
} forEach _ordered;
_result
