/*
 * Wählt innerhalb der EUDEF-Kategorie eine Variante. Deaktivierte Modfunktionen werden übersprungen.
 * Parameter: 0: San-Status <STRING>, green/yellow/red
 * Rückgabe: HASHMAP, leer bei unbekanntem Status oder fehlender gültiger Variante
 * Ausführung: alle Maschinen nach ACE-Initialisierung, synchron
 */
params [["_status", "", [""]]];
if !(_status in ["green", "yellow", "red"]) exitWith { createHashMap };
private _config = [_status] call EUDEF_PG_fnc_loadPreset;
if (([_config] call EUDEF_PG_fnc_validateConfig) == "") exitWith { _config };

// Variante 0 je Status verwendet nur Grundfunktionen und keine optionalen KAT-Szenarien.
_config = [_status, 0] call EUDEF_PG_fnc_loadPreset;
private _error = [_config] call EUDEF_PG_fnc_validateConfig;
if (_error != "") exitWith {
    diag_log format ["[EUDEF_PG][ERROR][generateSimpleConfig] %1: %2", _status, _error];
    createHashMap
};
_config
