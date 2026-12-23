/*
 * Gleicht ACE-Liter und KAT-Flüssigkeitsmodell ab (EUDEF-KAT, kat_pharma/getBloodVolumeChange).
 * Parameter: 0: Patient <OBJECT>, 1: Zielvolumen in Litern <NUMBER>
 * Rückgabe: nichts
 * Ausführung: lokaler KI-Eigentümer, synchron
 */
if (isNil "_pgAuthorized") exitWith {};
params ["_patient", "_liters"];
if (!local _patient || { !alive _patient }) exitWith {};

// KAT speichert Erythrozyten und Plasma in ml. Reserven und Gewebeflüssigkeit
// bleiben erhalten. Nur die Differenz wird wie bei KAT-Blutverlust verteilt.
private _fluid = +(_patient getVariable ["kat_circulation_bodyFluid", [2700, 3300, 500, 10000, 6000]]);
private _total = _liters * 1000;
private _difference = _total - ((_fluid select 0) + (_fluid select 1));
private _cells = (((_fluid select 0) + _difference / 2) max 100) min (_total - 100);
_fluid set [0, _cells];
_fluid set [1, _total - _cells];
_fluid set [4, _total];
_patient setVariable ["kat_circulation_bodyFluid", _fluid, true];
_patient setVariable ["ace_medical_bloodVolume", _liters, true];
