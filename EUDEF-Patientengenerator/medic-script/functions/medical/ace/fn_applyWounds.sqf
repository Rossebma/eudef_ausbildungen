/*
 * Erzeugt ACE-Wunden und Frakturen nach ace_medical/fnc_addWound und medical_damage/woundsHandlerBase.
 * Parameter: 0: Patient <OBJECT>, 1: geprüfter Entwurf <HASHMAP>
 * Rückgabe: STRING, leer bei Erfolg
 * Ausführung: lokaler KI-Eigentümer, synchron
 */
if (isNil "_pgAuthorized") exitWith { "Interner Aufruf erforderlich." };
params ["_patient", "_config"];
private _parts = ["head", "body", "leftarm", "rightarm", "leftleg", "rightleg"];
private _wounds = _config get "wounds";
private _error = "";
{
    private _part = _x;
    {
        _x params ["_type", "_amount", "_size", "_damage"];
        // Bei vorhandener gleichartiger Wunde addiert diese ACE-Version genau
        // eine Wunde. Einzelaufrufe erhalten Anzahl und Schaden auch beim Mischen.
        for "_i" from 1 to _amount do {
            [_patient, _part, [_type, 1, _size, _damage]] call ace_medical_fnc_addWound;
        };
        private _classId = 10 * (ace_medical_damage_woundClassNames find _type) + _size;
        private _open = (_patient getVariable ["ace_medical_openWounds", createHashMap]) getOrDefault [_part, []];
        if (_open findIf { (_x select 0) == _classId && { (_x select 1) >= _amount } } < 0) exitWith {
            _error = format ["ACE konnte %1 an %2 nicht anlegen.", _type, _part];
        };
    } forEach (_wounds get _part);
    if (_error != "") exitWith {};
} forEach _parts;
if (_error != "") exitWith { _error };

private _fractures = [0, 0, 0, 0, 0, 0];
{
    private _index = _parts find _x;
    _fractures set [_index, 1];
    _patient setVariable ["ace_medical_fractures", +_fractures, true];
    ["ace_medical_fracture", [_patient, _index]] call CBA_fnc_localEvent;
} forEach (_config get "fractures");
[_patient] call ace_medical_engine_fnc_updateDamageEffects;
""
