/*
 * Überträgt Werte zwischen Entwurf und Formular oder passt voneinander abhängige Auswahlen an.
 * Parameter: 0: UI <HASHMAP>, 1: Aktion <STRING> fill, read oder Feldschlüssel
 * Rückgabe: STRING, leer bei Erfolg, sonst Eingabefehler
 * Ausführung: Client, lokal und unscheduled
 */
disableSerialization;
params ["_ui", "_action"];
private _draft = _ui get "draft";
private _widgets = _ui get "widgets";
private _status = _widgets get "status";
private _rhythm = _widgets get "rhythm";
private _awake = _widgets get "awake";
private _airway = _widgets get "airway";
private _grade = _widgets get "ptx";
private _complication = _widgets get "complication";
private _bloodType = _widgets get "bloodType";

if (_action == "read") exitWith {
    // Zuerst alle Freitextfelder lesen. Ein ungültiges Feld darf den Rest
    // des Entwurfs nicht teilweise verändern.
    private _fields = [];
    private _error = "";
    {
        _x params ["_key", "_minimum", "_maximum", "_label"];
        private _value = [ctrlText (_widgets get _key), _minimum, _maximum] call EUDEF_PG_fnc_uiNumber;
        if (_value < 0) exitWith {
            _error = format ["%1 muss zwischen %2 und %3 liegen.", _label, _minimum, _maximum];
        };
        _fields pushBack [_key, _value];
    } forEach [
        ["bloodVolume", 3.6, 6, "Blutvolumen"], ["bloodFloor", 3.6, 6, "Blutgrenze"],
        ["pain", 0, 1, "Schmerz"], ["spo2", 0, 99, "SpO2"]
    ];
    if (_error != "") exitWith { _error };

    _fields append [
        ["name", ctrlText (_widgets get "name")],
        ["bloodType", _bloodType lbData (lbCurSel _bloodType)],
        ["rhythm", _rhythm lbValue (lbCurSel _rhythm)], ["unconscious", lbCurSel _awake == 1],
        ["obstruction", lbCurSel _airway in [1, 3]], ["occluded", lbCurSel _airway in [2, 3]],
        ["pneumothorax", lbCurSel _grade],
        ["hemothorax", lbCurSel _complication == 1], ["tension", lbCurSel _complication == 2],
        ["status", (_ui get "statuses") select (lbCurSel _status)]
    ];
    {
        if !([_draft, _x select 0, _x select 1] call EUDEF_PG_fnc_setMedicalParameter) exitWith {
            _error = format ["Feld %1 konnte nicht übernommen werden.", _x select 0];
        };
    } forEach _fields;
    _error
};

// lbSetCurSel löst selbst LBSelChanged aus. Während des Abgleichs
// dürfen die ausgelösten Ereignisse keine weiteren Änderungen veranlassen.
private _locked = _ui get "lock";
_ui set ["lock", true];
switch (_action) do {
    case "fill": {
        (_widgets get "name") ctrlSetText (_draft get "name");
        {
            (_widgets get _x) ctrlSetText str (_draft get _x);
        } forEach ["pain", "bloodFloor", "bloodVolume", "spo2"];
        _status lbSetCurSel ((_ui get "statuses") find (_draft get "status"));
        for "_i" from 0 to (lbSize _bloodType - 1) do {
            if ((_bloodType lbData _i) == (_draft get "bloodType")) exitWith {
                _bloodType lbSetCurSel _i;
            };
        };
        // Bei deaktivierter PEA stimmen der KAT-Code und der Listenindex nicht überein.
        for "_i" from 0 to (lbSize _rhythm - 1) do {
            if ((_rhythm lbValue _i) == (_draft get "rhythm")) exitWith {
                _rhythm lbSetCurSel _i;
            };
        };
        _awake lbSetCurSel ([0, 1] select (_draft get "unconscious"));
        private _air = [0, 1] select (_draft get "obstruction");
        _airway lbSetCurSel (_air + ([0, 2] select (_draft get "occluded")));
        _grade lbSetCurSel (_draft get "pneumothorax");
        private _extra = [0, 1] select (_draft get "hemothorax");
        _complication lbSetCurSel ([_extra, 2] select (_draft get "tension"));
        _ui set ["formReady", true];
    };
    case "awake": {
        if (lbCurSel _awake == 0) then {
            _airway lbSetCurSel 0;
            _rhythm lbSetCurSel 0;
        };
    };
    case "airway";
    case "rhythm": {
        if (lbCurSel _airway > 0 || { lbCurSel _rhythm > 0 }) then { _awake lbSetCurSel 1 };
    };
    case "ptx": {
        if (lbCurSel _grade != 4) then { _complication lbSetCurSel 0 };
    };
    case "complication": {
        if (lbCurSel _complication > 0) then { _grade lbSetCurSel 4 };
    };
};
if (lbCurSel _awake == 1) then { _status lbSetCurSel 3 };
_status ctrlEnable (lbCurSel _awake == 0);
_ui set ["lock", _locked];
""
