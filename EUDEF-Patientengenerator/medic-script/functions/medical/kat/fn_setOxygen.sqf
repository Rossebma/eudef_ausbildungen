/*
 * Setzt SpO2 und den dazu passenden PaO2 nach kat_vitals/fnc_handleOxygenFunction (EUDEF-KAT).
 * Parameter: 0: Patient <OBJECT>, 1: Sättigung in Prozent <NUMBER>
 * Rückgabe: nichts
 * Ausführung: lokaler KI-Eigentümer, synchron
 */
if (isNil "_pgAuthorized") exitWith {};
params ["_patient", "_percent"];
if (!local _patient || { !alive _patient }) exitWith {};
private _gas = +(_patient getVariable ["kat_circulation_bloodGas", [40, 90, 0.96, 24, 7.4, 37]]);
// KAT berechnet die Sättigung bei jedem Tick aus Partialdruck und pH neu.
// Umkehrung derselben Kurve, übrige Blutgaswerte bleiben erhalten.
private _saturation = (_percent / 100) max 0.01 min 0.999;
private _halfPressure = 25 - (((_gas select 4) / 7.4 - 1) * 150);
private _pressure = _halfPressure * ((_saturation / (1 - _saturation)) ^ (1 / 2.7));
_gas set [1, _pressure];
_gas set [2, _saturation];
_patient setVariable ["kat_circulation_bloodGas", _gas, true];
