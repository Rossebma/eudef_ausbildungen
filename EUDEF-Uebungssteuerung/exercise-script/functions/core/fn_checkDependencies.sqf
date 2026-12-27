/*
 * Prüft die Einstellungen und alle für die lokale Rolle benötigten APIs.
 * Parameter: keine
 * Rückgabe: STRING, leer bei Erfolg
 * Ausführung: alle Maschinen, unscheduled
 */
private _required = ["CBA_fnc_addPerFrameHandler", "CBA_fnc_addEventHandler", "ace_medical_fnc_fullHeal"];
if (hasInterface) then {
    _required append ["ace_interact_menu_fnc_createAction", "ace_interact_menu_fnc_addActionToClass"];
};
private _missing = _required select { !((missionNamespace getVariable [_x, false]) isEqualType {}) };
if (_missing isNotEqualTo []) exitWith { format ["Fehlende Modfunktionen %1", _missing] };

private _settings = localNamespace getVariable ["EUDEF_EX_settings", false];
if !(_settings isEqualType createHashMap) exitWith { "settings.sqf liefert keine HashMap." };
private _bad = [
    ["range", 1, 10], ["interval", 0.1, 3], ["notice", 1, 30]
] select {
    _x params ["_key", "_min", "_max"];
    private _value = _settings getOrDefault [_key, -1];
    !(_value isEqualType 0) || { !finite _value } || { _value < _min } || { _value > _max }
};
if (_bad isNotEqualTo []) exitWith { format ["Einstellung außerhalb des Bereichs %1", _bad] };
private _prefix = _settings getOrDefault ["prefix", ""];
if !(_prefix isEqualType "" && { _prefix != "" } &&
    { (_settings getOrDefault ["names", false]) isEqualType createHashMap } &&
    { (_settings getOrDefault ["countdown", 0]) in (localNamespace getVariable "EUDEF_EX_durations") } &&
    { (_settings getOrDefault ["protection", 0]) isEqualType true } &&
    { (_settings getOrDefault ["debug", 0]) isEqualType true }) exitWith {
    "Präfix, Namen, Countdown oder Schalter ungültig."
};
""
