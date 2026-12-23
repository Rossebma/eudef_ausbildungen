/*
 * Bearbeitet die Wunden der gewählten Region über die Konfigurationsfunktionen.
 * Parameter: 0: UI <HASHMAP>, 1: Aktion <STRING> select, fracture, add, edit, remove oder clearPart
 * Rückgabe: nichts
 * Ausführung: Client, lokal und unscheduled
 */
disableSerialization;
params ["_ui", "_action"];
private _widgets = _ui get "widgets";
private _draft = _ui get "draft";
private _part = _ui get "part";
private _list = (_draft get "wounds") get _part;
private _index = lbCurSel (_widgets get "injuries");
private _selected = _index >= 0 && { _index < count _list };
private _types = _widgets get "type";

if (_action == "select") exitWith {
    (_widgets get "edit") ctrlEnable _selected;
    (_widgets get "remove") ctrlEnable _selected;
    if (_selected) then {
        (_list select _index) params ["_type", "_amount", "_size", "_damage"];
        for "_i" from 0 to (lbSize _types - 1) do {
            if ((_types lbData _i) == _type) exitWith { _types lbSetCurSel _i };
        };
        (_widgets get "size") lbSetCurSel _size;
        (_widgets get "amount") ctrlSetText str _amount;
        (_widgets get "damage") ctrlSetText str _damage;
    };
};
if (_action == "fracture") exitWith {
    if ((_ui get "parts") find _part < 2) exitWith {};
    private _limbs = +(_draft get "fractures");
    if (_part in _limbs) then {
        _limbs deleteAt (_limbs find _part);
    } else {
        _limbs pushBack _part;
    };
    [_draft, "fractures", _limbs] call EUDEF_PG_fnc_setMedicalParameter;
    [_ui, _index] call EUDEF_PG_fnc_uiBody;
    [_ui, "Frakturliste aktualisiert."] call EUDEF_PG_fnc_uiMessage;
};
if (_action in ["edit", "remove"] && { !_selected }) exitWith {};
if (_action == "clearPart") then { _action = "clear" };
if (_action == "add" && { count _list >= 12 }) exitWith {
    [_ui, "Höchstens zwölf Einträge pro Körperregion.", true] call EUDEF_PG_fnc_uiMessage;
};

private _entry = [];
private _error = "";
if (_action in ["add", "edit"]) then {
    private _amount = [ctrlText (_widgets get "amount"), 1, 12, true] call EUDEF_PG_fnc_uiNumber;
    private _damage = [ctrlText (_widgets get "damage"), 0, 1] call EUDEF_PG_fnc_uiNumber;
    if (_amount < 1 || { _damage <= 0 } || { lbCurSel _types < 0 }) exitWith {
        _error = "Wundart, Anzahl (1–12) und Schaden (> 0 bis 1) prüfen.";
    };
    private _total = _amount;
    {
        { _total = _total + (_x select 1) } forEach _y;
    } forEach (_draft get "wounds");
    if (_action == "edit") then { _total = _total - ((_list select _index) select 1) };
    if (_total > 48) exitWith { _error = "Höchstens 48 Einzelwunden pro Patient." };
    _entry = [_types lbData (lbCurSel _types), _amount, lbCurSel (_widgets get "size"), _damage];
};
if (_error != "") exitWith { [_ui, _error, true] call EUDEF_PG_fnc_uiMessage };
if !([_draft, _part, _action, _entry, _index] call EUDEF_PG_fnc_editInjury) exitWith {
    [_ui, "Wunde konnte nicht geändert werden.", true] call EUDEF_PG_fnc_uiMessage;
};
private _selection = switch (_action) do {
    case "edit": { _index };
    case "add": { count _list - 1 };
    default { -1 };
};
[_ui, _selection] call EUDEF_PG_fnc_uiBody;
[_ui, "Wundliste aktualisiert."] call EUDEF_PG_fnc_uiMessage;
