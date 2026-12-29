/*
 * Prüft die für diesen Build erforderlichen Funktionen und Missionswerte.
 * Parameter: keine
 * Rückgabe: STRING, leer bei Erfolg, sonst Fehlergrund
 * Ausführung: lokal auf allen Maschinen, ohne Wartezeit
 */
private _required = [
    "CBA_fnc_addPerFrameHandler", "CBA_fnc_localEvent",
    "ace_medical_fnc_addWound", "ace_medical_fnc_adjustPainLevel", "ace_medical_fnc_getOpenWounds",
    "ace_medical_fnc_setUnconscious", "ace_medical_fnc_fullHeal",
    "ace_medical_engine_fnc_updateDamageEffects",
    "ace_medical_status_fnc_updateWoundBloodLoss",
    "ace_medical_treatment_fnc_hasTourniquetAppliedTo",
    "kat_circulation_fnc_updateInternalBleeding",
    "kat_circulation_fnc_updateBloodPressureChange",
    "kat_vitals_fnc_handleUnitVitals"
];
if (hasInterface) then {
    _required append ["ace_interact_menu_fnc_createAction", "ace_interact_menu_fnc_addActionToObject"];
    _required append [
        "CBA_fnc_addEventHandler", "CBA_fnc_removeEventHandler",
        "CBA_fnc_execNextFrame", "CBA_fnc_removePerFrameHandler"
    ];
};
private _missing = _required select { !((missionNamespace getVariable [_x, false]) isEqualType {}) };
if (_missing isNotEqualTo []) exitWith { format ["Fehlende Modfunktionen: %1", _missing] };

private _settings = localNamespace getVariable "EUDEF_PG_settings";
if !(_settings isEqualType createHashMap) exitWith { "settings.sqf liefert keine HashMap." };
private _invalid = [
    ["capacity", 1, 10, true], ["columns", 1, 10, true], ["spacing", 1.5, 20, false],
    ["terminalRange", 1, 10, false], ["bloodFloor", 3.6, 6, false],
    ["arrestReserve", 15, 300, false], ["oxygenMargin", 1, 30, false],
    ["monitorInterval", 0.1, 2, false]
] select {
    _x params ["_key", "_minimum", "_maximum", "_integer"];
    private _value = _settings getOrDefault [_key, false];
    !(_value isEqualType 0) || { !finite _value } || { _value < _minimum } ||
        { _value > _maximum } || { _integer && { floor _value != _value } }
};
if (_invalid isNotEqualTo []) exitWith { format ["Ungültige Einstellungen: %1", _invalid] };
private _flags = ["protectInstant", "protectBlood", "protectArrest", "protectOxygen", "debug"];
if (_flags findIf { !((_settings getOrDefault [_x, 0]) isEqualType true) } >= 0) exitWith {
    "Schutzoptionen und debug müssen BOOL sein."
};
private _prefix = _settings getOrDefault ["areaPrefix", ""];
if !(_prefix isEqualType "" && { _prefix != "" }) exitWith { "Ungültiges Ablagepräfix." };
private _class = _settings getOrDefault ["patientClass", ""];
if !(_class isEqualType "" && { _class isKindOf "CAManBase" } &&
    { getNumber (configFile >> "CfgVehicles" >> _class >> "scope") == 2 }) exitWith {
    "Ungültige Patientenklasse."
};
""
