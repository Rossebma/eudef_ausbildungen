/*
 * Prüft eine positive ACE-Blutungsrate gegen die aktuellen Wunden und Tourniquets.
 * Parameter: 0: Patient <OBJECT>, 1: Patienten-ID <NUMBER>, 2: Diagnose aktiv <BOOL>
 * Rückgabe: nichts
 * Ausführung: Monitor beim lokalen KI-Eigentümer, unscheduled
 * Quelle: ACE 3.21.4.117, medical_status/fnc_updateWoundBloodLoss und
 * medical_treatment/fnc_bandageLocal. ACE behält verbundene Wunden mit Anzahl 0.
 */
params ["_patient", "_id", "_debug"];
if (isNil "_pgAuthorized" || { !local _patient }) exitWith {};

// Bei noch fehlenden Daten nach einem Besitzerwechsel nichts ableiten.
private _wounds = _patient getVariable "ace_medical_openWounds";
if (isNil "_wounds") exitWith {};

private _source = (keys _wounds) findIf {
    private _part = _x;
    private _bleedingWound = (_wounds get _part) findIf {
        _x params ["", "_amount", "_bleeding"];
        _amount > 0 && { _bleeding > 0 }
    };
    _bleedingWound >= 0 && { !([_patient, _part] call ace_medical_treatment_fnc_hasTourniquetAppliedTo) }
};
if (_source >= 0) exitWith {};

// Nur ACE berechnet und synchronisiert den Wert. KAT und Infusionen laufen weiter.
private _before = _patient getVariable ["ace_medical_woundBleeding", 0];
[_patient] call ace_medical_status_fnc_updateWoundBloodLoss;
private _after = _patient getVariable ["ace_medical_woundBleeding", 0];
if (_debug && { _before != _after }) then {
    diag_log format [
        "[EUDEF_PG][checkWoundBleeding] ID=%1 Owner=%2 ACE-Wundblutung korrigiert: %3 -> %4",
        _id, clientOwner, _before, _after
    ];
};
