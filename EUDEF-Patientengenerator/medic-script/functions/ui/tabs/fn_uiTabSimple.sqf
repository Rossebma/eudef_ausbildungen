/*
 * Baut die Statuswahl und die gemeinsame Vorschau für einfache und komplexe Entwürfe.
 * Parameter: 0: UI <HASHMAP>
 * Rückgabe: nichts
 * Ausführung: Client, lokal und unscheduled
 */
disableSerialization;
params ["_ui"];
[_ui, "simple", "triagePane", "panel", [24, 145, 438, 515]] call EUDEF_PG_fnc_uiControl;
[_ui, "simple", "triageTitle", "heading", [42, 159, 392, 30], "SAN-STATUS", 19] call EUDEF_PG_fnc_uiControl;
{
    _x params ["_key", "_title", "_info", "_color"];
    private _yPos = 205 + 116 * _forEachIndex;
    private _bar = [_ui, "simple", _key + "Bar", "panel", [44, _yPos, 6, 51]] call EUDEF_PG_fnc_uiControl;
    _bar ctrlSetBackgroundColor _color;
    [_ui, "simple", _key, "button", [56, _yPos, 385, 51], _title, 24] call EUDEF_PG_fnc_uiControl;
    [_ui, "simple", _key + "Info", "sub", [53, _yPos + 53, 390, 35], _info, 19] call EUDEF_PG_fnc_uiControl;
} forEach [
    ["green", "Grün", "Kampffähig, kann sich selbst versorgen", [0.35, 0.84, 0.48, 1]],
    ["yellow", "Gelb", "Bedingt kampffähig, braucht Unterstützung", [1, 0.77, 0.18, 1]],
    ["red", "Rot", "Sofortige Hilfe erforderlich", [1, 0.31, 0.24, 1]]
];
[_ui, "simple", "reroll", "button", [44, 558, 397, 42], "Neue Variante"] call EUDEF_PG_fnc_uiControl;
[_ui, "simple", "rerollHint", "sub", [42, 608, 410, 32], "Statuswahl ersetzt den aktuellen Entwurf.", 18] call EUDEF_PG_fnc_uiControl;

[_ui, "summary", "summaryPane", "panel", [478, 145, 698, 515]] call EUDEF_PG_fnc_uiControl;
[_ui, "summary", "summaryTitle", "heading", [496, 158, 654, 32], "PATIENTENENTWURF", 19] call EUDEF_PG_fnc_uiControl;
[_ui, "summary", "summaryList", "list", [498, 201, 658, 438], [], 20] call EUDEF_PG_fnc_uiControl;

// Die Bestätigungsseite dient auch dem Löschen. Dann enthält die Liste die betroffenen IDs.
[_ui, "review", "reviewPane", "panel", [24, 145, 438, 515]] call EUDEF_PG_fnc_uiControl;
[_ui, "review", "reviewTitle", "heading", [42, 159, 400, 30], "BESTÄTIGUNG", 19] call EUDEF_PG_fnc_uiControl;
[_ui, "review", "reviewAction", "text", [42, 219, 399, 46], "", 29] call EUDEF_PG_fnc_uiControl;
[_ui, "review", "reviewArea", "text", [42, 281, 399, 38], "", 24] call EUDEF_PG_fnc_uiControl;
[_ui, "review", "reviewCount", "text", [42, 325, 399, 38], "", 22] call EUDEF_PG_fnc_uiControl;
[_ui, "review", "reviewInfo", "sub", [42, 432, 399, 34], "", 19] call EUDEF_PG_fnc_uiControl;
[_ui, "review", "reviewBack", "sub", [42, 470, 399, 34], "Mit „Zurück“ kannst du die Auswahl ändern.", 19] call EUDEF_PG_fnc_uiControl;
