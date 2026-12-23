/*
 * Übernimmt validierte KAT-Werte nach den Zeus-Modulen der EUDEF-Version 3840792456.
 * Parameter: 0: Patient <OBJECT>, 1: Entwurf <HASHMAP>
 * Rückgabe: nichts
 * Ausführung: lokaler KI-Eigentümer, synchron
 */
if (isNil "_pgAuthorized") exitWith {};
params ["_patient", "_config"];
private _bloodType = _config get "bloodType";
if (_bloodType != "") then {
    _patient setVariable ["kat_circulation_bloodtype", _bloodType, true];
    private _tags = +(_patient getVariable ["ace_dogtags_dogtagData", []]);
    if (count _tags >= 2) then {
        private _label = ((_bloodType splitString "_") select 0) + (["+", "-"] select ("_N" in _bloodType));
        _tags set [1, _label];
        _patient setVariable ["ace_dogtags_dogtagData", _tags, true];
    };
};

[_patient, _config get "bloodVolume"] call EUDEF_PG_fnc_setBloodVolume;
private _saturation = _config get "spo2";
if (_saturation > 0) then {
    [_patient, _saturation] call EUDEF_PG_fnc_setOxygen;
};

private _grade = _config get "pneumothorax";
_patient setVariable ["kat_breathing_pneumothorax", _grade, true];
_patient setVariable ["kat_breathing_hemopneumothorax", _config get "hemothorax", true];
_patient setVariable ["kat_breathing_tensionpneumothorax", _config get "tension", true];
if (_grade > 0) then {
    // KAT Zeus wendet pro Stufe -12 auf beide Druckwerte an.
    private _change = -12 * _grade;
    [_patient, _change, _change, "ptx_tension", true] call kat_circulation_fnc_updateBloodPressureChange;
    [_patient] call kat_circulation_fnc_updateInternalBleeding;
};

// Der erste Bewusstlosigkeits-Handler kann Atemwegszustände würfeln.
// Die explizite Vorgabe aus dem Entwurf hat beim Start Vorrang.
_patient setVariable ["kat_airway_obstruction", _config get "obstruction", true];
_patient setVariable ["kat_airway_occluded", _config get "occluded", true];
