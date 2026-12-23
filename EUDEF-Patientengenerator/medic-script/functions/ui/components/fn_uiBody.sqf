/*
 * Färbt die Körpergrafik und zeigt die Einträge der gewählten Region aus dem Entwurf an.
 * Parameter: 0: UI <HASHMAP>, 1: zu markierende Listenzeile <NUMBER>, Standard -1
 * Rückgabe: nichts
 * Ausführung: Client, lokal und unscheduled
 */
disableSerialization;
params ["_ui", ["_selection", -1]];
private _widgets = _ui get "widgets";
private _draft = _ui get "draft";
private _part = _ui get "part";
private _parts = _ui get "parts";
private _labels = _ui get "partLabels";
private _wounds = _draft get "wounds";
private _fractures = _draft get "fractures";
private _locked = _ui get "lock";
_ui set ["lock", true];
{
    private _key = _x;
    private _amount = 0;
    { _amount = _amount + (_x select 1) } forEach (_wounds get _key);
    private _broken = _key in _fractures;
    private _injured = _amount > 0 || { _broken };
    private _color = if (_injured) then {
        [[1, 0.39, 0.24, 1], [1, 0.73, 0.23, 1]] select (_key == _part)
    } else {
        [[0.59, 0.72, 0.77, 1], _ui get "mint"] select (_key == _part)
    };
    private _region = _widgets get ("region_" + _key);
    _region ctrlSetTextColor _color;
    _region ctrlSetTooltip format ["%1   /   %2 Wunden%3", _labels select _forEachIndex, _amount,
        ["", "   /   Fraktur"] select _broken];
} forEach _parts;

private _index = _parts find _part;
(_widgets get "part") lbSetCurSel _index;
private _list = _widgets get "injuries";
lbClear _list;
private _entries = _wounds get _part;
{
    _x params ["_type", "_amount", "_size", "_damage"];
    private _text = format ["%1 × %2   /   %3   /   %4", _amount,
        (_ui get "woundLabels") getOrDefault [_type, _type], (_ui get "sizes") select _size, _damage];
    private _row = _list lbAdd _text;
    _list lbSetTooltip [_row, _text];
} forEach _entries;
(_widgets get "woundTitle") ctrlSetText format ["%1   /   WUNDLISTE (%2)", toUpper (_labels select _index), count _entries];
(_widgets get "clearPart") ctrlEnable (_entries isNotEqualTo []);
private _fracture = _widgets get "fracture";
_fracture ctrlEnable (_index >= 2 && { _ui get "allowFractures" });
_fracture ctrlSetText (["Fraktur hinzufügen", "Fraktur entfernen"] select (_part in _fractures));
_fracture ctrlSetBackgroundColor ([_ui get "button", _ui get "danger"] select (_part in _fractures));
_list lbSetCurSel _selection;
_ui set ["lock", _locked];
[_ui, "select"] call EUDEF_PG_fnc_uiInjury;
