/*
 * Lädt nur fest registrierte Datendateien und erzeugt einen unabhängigen, bearbeitbaren Entwurf.
 * Parameter: 0: Vorlagenname <STRING>, 1: Variante ab 0 <NUMBER>, -1 für Zufall
 * Rückgabe: HASHMAP, leer bei ungültiger Auswahl
 * Ausführung: alle Maschinen, synchron
 */
params [["_name", "", [""]], ["_variant", -1, [0]]];
private _simple = ["green", "yellow", "red"];
private _complex = ["gunshot", "explosion", "fall", "burns", "polytrauma", "cardiacArrest"];
if !(_name in (_simple + _complex)) exitWith { createHashMap };
private _folder = ["complex", "simple"] select (_name in _simple);
private _path = format ["medic-script\presets\%1\%2.sqf", _folder, _name];
private _variants = call compile preprocessFileLineNumbers _path;
if (_variant == -1) then { _variant = floor random count _variants };
if (_variant < 0 || { _variant >= count _variants } || { floor _variant != _variant }) exitWith { createHashMap };
(_variants select _variant) params ["_parameters", "_wounds"];
private _config = [] call EUDEF_PG_fnc_createPatientConfig;
if (_name in _simple) then { _config set ["status", _name] };
private _ok = true;
{
    _x params ["_key", "_value"];
    if !([_config, _key, _value] call EUDEF_PG_fnc_setMedicalParameter) exitWith { _ok = false };
} forEach _parameters;
{
    _x params ["_part", "_injury"];
    if !([_config, _part, "add", _injury] call EUDEF_PG_fnc_editInjury) exitWith { _ok = false };
} forEach _wounds;
if (!_ok) exitWith {
    diag_log format ["[EUDEF_PG][ERROR][loadPreset] Fehler in %1, Variante %2", _name, _variant];
    createHashMap
};
_config
