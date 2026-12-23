/*
 * Füllt die scrollbare Vorschau vollständig und ohne ausführbares Markup aus Nutzereingaben.
 * Parameter: 0: UI <HASHMAP>
 * Rückgabe: nichts
 * Ausführung: Client, lokal und unscheduled
 */
disableSerialization;
params ["_ui"];
private _widgets = _ui get "widgets";
private _list = _widgets get "summaryList";
private _title = _widgets get "summaryTitle";
lbClear _list;
private _line = {
    params ["_text", ["_heading", false]];
    private _index = _list lbAdd _text;
    _list lbSetTooltip [_index, _text];
    if (_heading) then { _list lbSetColor [_index, _ui get "mint"] };
};

if ((_ui get "page") == "review" && { (_ui get "operation") != "create" }) exitWith {
    _title ctrlSetText "BETROFFENE PATIENTEN";
    {
        _x params ["_id", "", "_slot", "", "", "_name"];
        [format ["ID %1    /    Platz %2    /    %3", _id, _slot, _name]] call _line;
    } forEach (_ui get "targets");
};

private _draft = _ui get "draft";
private _status = (_ui get "statusLabels") select ((_ui get "statuses") find (_draft get "status"));
_title ctrlSetText format ["PATIENTENENTWURF    /    %1", toUpper _status];
private _name = _draft get "name";
if (_name == "") then { _name = "Automatisch" };
[format ["Name    %1", _name]] call _line;
[format ["Klasse    %1", _draft get "class"]] call _line;
["ALLGEMEINZUSTAND", true] call _line;
private _awake = ["Wach", "Bewusstlos"] select (_draft get "unconscious");
[format ["%1    /    Rhythmus    %2", _awake, (_ui get "rhythms") select (_draft get "rhythm")]] call _line;
private _bloodType = _draft get "bloodType";
private _bloodLabel = "Automatisch";
if (_bloodType != "") then {
    private _group = (_bloodType splitString "_") select 0;
    if (_group == "O") then { _group = "0" };
    _bloodLabel = _group + (["+", "-"] select ("_N" in _bloodType));
};
[format ["Blutvolumen    %1 l    /    Blutgruppe    %2", _draft get "bloodVolume", _bloodLabel]] call _line;
private _floor = (_draft get "bloodFloor") min (_draft get "bloodVolume");
private _floorLabel = if ((localNamespace getVariable "EUDEF_PG_settings") get "protectBlood") then {
    format ["%1 l", _floor]
} else { "Inaktiv" };
[format ["Blutgrenze    %1    /    Schmerz    %2", _floorLabel, _draft get "pain"]] call _line;
private _spo2 = _draft get "spo2";
private _oxygen = if (_spo2 == 0) then { "Automatisch" } else { (str _spo2) + " %" };
private _air = [];
if (_draft get "obstruction") then { _air pushBack "verlegt" };
if (_draft get "occluded") then { _air pushBack "Flüssigkeit" };
if (_air isEqualTo []) then { _air pushBack "frei" };
[format ["SpO2    %1    /    Atemwege    %2", _oxygen, _air joinString " + "]] call _line;
private _detail = "";
if (_draft get "hemothorax") then { _detail = "    /    Hämothorax" };
if (_draft get "tension") then { _detail = "    /    Spannungspneumothorax" };
[format ["Pneumothorax    Stufe %1%2", _draft get "pneumothorax", _detail]] call _line;
["VERLETZUNGEN", true] call _line;
{
    private _label = (_ui get "partLabels") select _forEachIndex;
    private _entries = (_draft get "wounds") get _x;
    private _fracture = _x in (_draft get "fractures");
    if (_fracture) then { [_label + "    /    Fraktur"] call _line };
    if (_entries isEqualTo [] && { !_fracture }) then { [_label + "    /    unverletzt"] call _line };
    {
        _x params ["_type", "_amount", "_size", "_damage"];
        [format ["%1    /    %2 × %3, %4    /    Schaden %5", _label, _amount,
            (_ui get "woundLabels") getOrDefault [_type, _type], (_ui get "sizes") select _size, _damage]] call _line;
    } forEach _entries;
} forEach (_ui get "parts");
