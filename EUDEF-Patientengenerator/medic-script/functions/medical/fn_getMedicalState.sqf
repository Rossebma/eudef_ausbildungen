/*
 * Liest ACE-/KAT-Istwerte aus. Volumen und Infusionen können auf Clients verzögert sein.
 * Parameter: 0: Patient <OBJECT>
 * Rückgabe: HASHMAP, leer bei fehlender Einheit
 * Ausführung: alle Maschinen, synchron
 */
params [["_patient", objNull, [objNull]]];
private _state = createHashMap;
if (isNull _patient) exitWith { _state };
private _wounds = createHashMap;
{
    _wounds set [_x, [_patient, _x] call ace_medical_fnc_getOpenWounds];
} forEach ["head", "body", "leftarm", "rightarm", "leftleg", "rightleg"];
private _gas = _patient getVariable ["kat_circulation_bloodGas", [40, 90, 0.96, 24, 7.4, 37]];
// KAT 3.3.0, kat_pharma/fnc_getBloodVolumeChange: Beutelreste und Körperflüssigkeit in ml.
private _fluid = _patient getVariable ["kat_circulation_bodyFluid", []];
private _remainingMl = 0;
{
    _remainingMl = _remainingMl + (_x select 0);
} forEach (_patient getVariable ["ace_medical_ivBags", []]);
createHashMapFromArray [
    ["alive", alive _patient],
    ["local", local _patient],
    ["wounds", _wounds],
    ["fractures", +(_patient getVariable ["ace_medical_fractures", [0,0,0,0,0,0]])],
    ["bloodVolume", _patient getVariable ["ace_medical_bloodVolume", 6]],
    ["katBloodVolumeMl", _fluid param [4, -1]],
    ["ivRemainingMl", _remainingMl],
    ["hemorrhage", _patient getVariable ["ace_medical_hemorrhage", 0]],
    ["woundBleeding", _patient getVariable ["ace_medical_woundBleeding", 0]],
    ["bloodType", _patient getVariable ["kat_circulation_bloodtype", ""]],
    ["unconscious", _patient getVariable ["ACE_isUnconscious", false]],
    ["arrest", _patient getVariable ["ace_medical_inCardiacArrest", false]],
    ["arrestSeconds", _patient getVariable ["ace_medical_statemachine_cardiacArrestTimeLeft", -1]],
    ["rhythm", _patient getVariable ["kat_circulation_cardiacArrestType", 0]],
    ["pain", _patient getVariable ["ace_medical_pain", 0]],
    ["spo2", (_gas select 2) * 100],
    ["obstruction", _patient getVariable ["kat_airway_obstruction", false]],
    ["occluded", _patient getVariable ["kat_airway_occluded", false]],
    ["pneumothorax", _patient getVariable ["kat_breathing_pneumothorax", 0]],
    ["hemothorax", _patient getVariable ["kat_breathing_hemopneumothorax", false]],
    ["tension", _patient getVariable ["kat_breathing_tensionpneumothorax", false]],
    ["internalBleeding", _patient getVariable ["kat_circulation_internalBleeding", 0]]
]
