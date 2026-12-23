/*
 * Erstellt ein benanntes Control im gemeinsamen 1200 × 760-Raster und bindet seinen lokalen Callback.
 * Parameter: 0: UI <HASHMAP>, 1: Gruppe, 2: Schlüssel, 3: Stil <STRING>, 4: Rechteck <ARRAY>,
 *   5: Beschriftung oder Auswahlliste (optional), 6: Schriftgröße <NUMBER>, 7: Tooltip <STRING>
 * Rückgabe: CONTROL, bei fehlender Arma-Klasse controlNull
 * Ausführung: Client, lokal und unscheduled
 */
disableSerialization;
params ["_ui", "_group", "_key", "_style", "_rect", ["_content", ""], ["_size", 21], ["_tip", ""]];
private _display = _ui get "display";
private _widgets = _ui get "widgets";
private _class = switch (_style) do {
    case "button": { "RscButton" };
    case "edit": { "RscEdit" };
    case "combo": { "RscCombo" };
    case "list": { "RscListbox" };
    case "body": { "RscActivePicture" };
    default { "RscText" };
};

private _control = _display ctrlCreate [_class, 7100 + count _widgets];
if (isNull _control) exitWith {
    diag_log format ["[EUDEF_PG][ERROR][uiControl] %1 für %2 fehlt.", _class, _key];
    _ui set ["failed", true];
    controlNull
};
_widgets set [_key, _control];
_control setVariable ["EUDEF_PG_key", _key];
_control setVariable ["EUDEF_PG_group", _group];

(_ui get "grid") params ["_left", "_top", "_scaleX", "_scaleY"];
_rect params ["_xPos", "_yPos", "_width", "_height"];
_control ctrlSetPosition [
    _left + _xPos * _scaleX, _top + _yPos * _scaleY,
    _width * _scaleX, _height * _scaleY
];
_control ctrlCommit 0;
if (_style != "body") then {
    _control ctrlSetFont "RobotoCondensed";
    _control ctrlSetFontHeight (_size * _scaleY);
    _control ctrlSetTextColor [0.93, 0.96, 0.97, 1];
};
if (_tip != "") then { _control ctrlSetTooltip _tip };

if (_content isEqualType []) then {
    {
        private _row = if (_x isEqualType "") then { [_x, _x] } else { _x };
        private _index = _control lbAdd (_row select 0);
        _control lbSetData [_index, _row select 1];
        _control lbSetValue [_index, _row param [2, 0]];
    } forEach _content;
    if (_content isNotEqualTo []) then { _control lbSetCurSel 0 };
} else {
    if (_content != "") then { _control ctrlSetText _content };
};

switch (_style) do {
    case "panel": { _control ctrlSetBackgroundColor [0.083, 0.124, 0.148, 1] };
    case "accent": { _control ctrlSetBackgroundColor (_ui get "mint") };
    case "sub": { _control ctrlSetTextColor [0.68, 0.78, 0.81, 1] };
    case "heading": {
        _control ctrlSetFont "RobotoCondensedBold";
        _control ctrlSetTextColor (_ui get "mint");
    };
    case "button": {
        _control ctrlSetBackgroundColor (_ui get "button");
        _control ctrlAddEventHandler ["ButtonClick", EUDEF_PG_fnc_uiAction];
    };
    case "body": {
        _control ctrlSetActiveColor [1, 1, 1, 1];
        _control ctrlAddEventHandler ["ButtonClick", EUDEF_PG_fnc_uiAction];
    };
    case "edit": { _control ctrlSetBackgroundColor [0.04, 0.073, 0.088, 1] };
    case "list";
    case "combo": {
        _control ctrlSetBackgroundColor [0.04, 0.073, 0.088, 1];
        if (_key in ["area", "part", "injuries", "patients", "awake", "rhythm", "ptx", "airway", "complication", "status"]) then {
            _control ctrlAddEventHandler ["LBSelChanged", EUDEF_PG_fnc_uiAction];
        };
    };
};
_control
