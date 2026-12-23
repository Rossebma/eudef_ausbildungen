/*
 * Liest einen nicht negativen Dezimalwert mit deutschem Komma oder Punkt ohne stilles Abschneiden.
 * Parameter: 0: Text <STRING>, 1: Minimum, 2: Maximum <NUMBER>, 3: Ganzzahl <BOOL>, Standard false
 * Rückgabe: NUMBER, -1 bei fehlerhafter Eingabe
 * Ausführung: Client, lokal und unscheduled
 */
disableSerialization;
params ["_text", "_minimum", "_maximum", ["_integer", false]];
if (_text == "" || { count _text > 10 }) exitWith { -1 };
private _chars = toArray _text;
private _separator = -1;
private _invalid = false;
{
    if (_x in [44, 46]) then {
        if (_integer || { _separator >= 0 }) exitWith { _invalid = true };
        _separator = _forEachIndex;
    } else {
        if (_x < 48 || { _x > 57 }) then { _invalid = true };
    };
} forEach _chars;
if (_invalid || { _separator == 0 } || { _separator == count _chars - 1 }) exitWith { -1 };
if (_separator >= 0) then { _chars set [_separator, 46] };
private _value = parseNumber (toString _chars);
if (!finite _value || { _value < _minimum } || { _value > _maximum }) exitWith { -1 };
_value
