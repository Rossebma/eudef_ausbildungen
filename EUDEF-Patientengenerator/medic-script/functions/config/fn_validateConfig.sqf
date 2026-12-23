/*
 * Prüft vollständige Entwürfe ohne Seiteneffekte, einschließlich Modoptionen und Lastgrenzen.
 * Parameter: 0: zu prüfender Entwurf <ANY>
 * Rückgabe: STRING, leer wenn gültig, sonst erster Fehlergrund
 * Ausführung: Client und erneut auf dem Server, synchron
 */
if !(_this isEqualTypeParams [createHashMap]) exitWith { "Patientenentwurf fehlt." };
params ["_config"];
private _defaults = [] call EUDEF_PG_fnc_createPatientConfig;
if (count _config != count _defaults) exitWith { "Falsche Anzahl an Feldern." };
private _badKeys = (keys _defaults) select {
    isNil { _config get _x } || { !((_config get _x) isEqualType (_defaults get _x)) }
};
if (_badKeys isNotEqualTo []) exitWith { format ["Feld oder Typ ungültig: %1", _badKeys] };
if ((_config get "class") != (_defaults get "class")) exitWith { "Patientenklasse nicht freigegeben." };
private _name = _config get "name";
if (count _name > 48 || { (toArray _name) findIf { _x < 32 || { _x in [60,62] } } >= 0 }) exitWith {
    "Ungültiger Name."
};
private _status = _config get "status";
if !(_status in ["green","yellow","red","custom"]) exitWith { "Unbekannter San-Status." };
if !((_config get "bloodType") in ["", "O", "O_N", "A", "A_N", "B", "B_N", "AB", "AB_N"]) exitWith {
    "Ungültige KAT-Blutgruppe."
};

private _invalid = [
    ["bloodVolume", 3.6, 6, false], ["bloodFloor", 3.6, 6, false],
    ["pain", 0, 1, false], ["spo2", 0, 99, false],
    ["pneumothorax", 0, 4, true], ["rhythm", 0, 4, true]
] select {
    _x params ["_key", "_min", "_max", "_integer"];
    private _value = _config get _key;
    !finite _value || { _value < _min } || { _value > _max } || { _integer && { floor _value != _value } }
};
if (_invalid isNotEqualTo []) exitWith { format ["Wert außerhalb des Bereichs: %1", (_invalid select 0) select 0] };

private _unconscious = _config get "unconscious";
private _arrest = (_config get "rhythm") > 0;
if (_unconscious && { _status != "red" }) exitWith { "Bewusstlosigkeit erfordert Rot." };
if (_arrest && { !_unconscious }) exitWith { "Kreislaufstillstand erfordert Bewusstlosigkeit." };
// ACE prüft beim Eintritt in CardiacArrest die globale KI-Option direkt.
if (_arrest && { !(missionNamespace getVariable ["ace_medical_statemachine_AIUnconsciousness", false]) }) exitWith {
    "Kreislaufstillstand gesperrt: ACE deaktiviert KI-Bewusstlosigkeit global."
};
if (_arrest && { !(missionNamespace getVariable ["kat_circulation_AdvRhythm", false]) }) exitWith {
    "KAT-Rhythmusauswahl ist deaktiviert."
};
if ((_config get "rhythm") == 2 && { !(missionNamespace getVariable ["kat_circulation_AdvRhythm_PEAEnabled", false]) }) exitWith {
    "PEA ist in KAT deaktiviert."
};
if ((_config get "obstruction" || { _config get "occluded" }) &&
    { !_unconscious || { !(missionNamespace getVariable ["kat_airway_enable", false]) } }) exitWith {
    "Atemwegsblockaden erfordern Bewusstlosigkeit und aktive KAT-Atemwege."
};
if ((_config get "hemothorax" || { _config get "tension" }) && {
    (_config get "pneumothorax") != 4 || { _config get "hemothorax" && { _config get "tension" } }
}) exitWith { "Hämo- oder Spannungspneumothorax einzeln mit Stufe 4 wählen." };
private _spo2 = _config get "spo2";
if ((_spo2 > 0 || { (_config get "pneumothorax") > 0 }) && {
    !(missionNamespace getVariable ["kat_breathing_enable", false])
}) exitWith { "KAT-Atmung ist deaktiviert." };
private _settings = localNamespace getVariable "EUDEF_PG_settings";
if (_spo2 > 0 && { _spo2 < 1 || {
    (_settings get "protectOxygen") && { missionNamespace getVariable ["kat_breathing_SpO2_dieActive", false] } &&
    { _spo2 < ((kat_breathing_SpO2_dieValue + (_settings get "oxygenMargin")) min 99) }
} }) exitWith { "SpO2 liegt unter der Schutzgrenze." };

private _limbs = ["leftarm","rightarm","leftleg","rightleg"];
private _fractures = _config get "fractures";
if (count _fractures > 4 || { _fractures findIf { !(_x in _limbs) } >= 0 } ||
    { count (_fractures arrayIntersect _fractures) != count _fractures }) exitWith { "Ungültige Frakturliste." };
if (_fractures isNotEqualTo [] && { (missionNamespace getVariable ["ace_medical_fractures", 0]) == 0 }) exitWith {
    "ACE-Frakturen sind deaktiviert."
};

private _wounds = _config get "wounds";
private _parts = ["head","body"] + _limbs;
if (count _wounds != count _parts) exitWith { "Sechs Körperregionen erforderlich." };
private _types = missionNamespace getVariable ["ace_medical_damage_woundClassNames", []];
private _total = 0;
private _error = "";
{
    private _part = _x;
    private _list = _wounds getOrDefault [_part, false];
    if !(_list isEqualType [] && { count _list <= 12 }) exitWith { _error = "Ungültige Wundliste für " + _part };
    {
        if !(_x isEqualType [] && { count _x == 4 } && { _x isEqualTypeParams ["",0,0,0] }) exitWith {
            _error = "Wunde erwartet [Typ, Anzahl, Größe, Schaden].";
        };
        _x params ["_type", "_amount", "_size", "_damage"];
        if !(_type in _types && { finite _amount } && { _amount >= 1 } && { _amount <= 12 } &&
            { floor _amount == _amount } && { _size in [0,1,2] } &&
            { finite _damage } && { _damage > 0 } && { _damage <= 1 }) exitWith {
            _error = format ["Ungültige Wunde an %1: %2", _part, _type];
        };
        _total = _total + _amount;
    } forEach _list;
    if (_error != "") exitWith {};
} forEach _parts;
if (_total > 48) exitWith { "Höchstens 48 Einzelwunden pro Patient." };
_error
