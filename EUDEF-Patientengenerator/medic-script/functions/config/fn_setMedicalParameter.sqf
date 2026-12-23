/*
 * Ändert ein bekanntes Feld typgerecht. Abhängigkeiten erst im vollständigen Entwurf prüfen.
 * Parameter: 0: Entwurf <HASHMAP>, 1: Schlüssel <STRING>, 2: neuer Wert
 * Rückgabe: BOOL, false bei fehlendem oder schreibgeschütztem Feld bzw. falschem Typ
 * Ausführung: alle Maschinen, synchron
 */
params ["_config", "_key", "_value"];
if !(_config isEqualType createHashMap && { _key in _config }) exitWith { false };
if (_key in ["class", "wounds"] || { !(_value isEqualType (_config get _key)) }) exitWith { false };
if (_value isEqualType []) then { _value = +_value };
_config set [_key, _value];
if (_key == "rhythm" && { _value > 0 }) then { _config set ["unconscious", true] };
if (_config get "unconscious") then { _config set ["status", "red"] };
true
