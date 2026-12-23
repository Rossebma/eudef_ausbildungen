/*
 * Erstellt Vorlagenleiste, Körperansicht, Wundeditor und das Formular der medizinischen Werte.
 * Parameter: 0: UI <HASHMAP>
 * Rückgabe: nichts
 * Ausführung: Client, lokal und unscheduled
 */
disableSerialization;
params ["_ui"];
private _presets = [
    ["Schussverletzung", "gunshot"], ["Explosion", "explosion"], ["Sturz", "fall"],
    ["Verbrennung", "burns"], ["Polytrauma", "polytrauma"],
    ["Kreislaufstillstand / VF", "cardiacArrest"], ["Kreislaufstillstand / Asystolie", "cardiacArrest", 1]
];
// Dieselbe Validierung wie beim Senden bestimmt die verfügbaren Kombinationen.
// Dadurch muss das Fenster die modabhängigen Regeln nicht noch einmal abbilden.
_presets = _presets select {
    private _draft = [_x select 1, _x param [2, 0]] call EUDEF_PG_fnc_loadPreset;
    ([_draft] call EUDEF_PG_fnc_validateConfig) == ""
};
private _supports = {
    params ["_key", "_value"];
    private _sample = [] call EUDEF_PG_fnc_createPatientConfig;
    if (_key == "obstruction") then {
        [_sample, "unconscious", true] call EUDEF_PG_fnc_setMedicalParameter;
    };
    [_sample, _key, _value] call EUDEF_PG_fnc_setMedicalParameter;
    ([_sample] call EUDEF_PG_fnc_validateConfig) == ""
};
private _rhythms = [];
{
    if (["rhythm", _forEachIndex] call _supports) then {
        _rhythms pushBack [_x, _x, _forEachIndex];
    };
} forEach (_ui get "rhythms");
_ui set ["allowFractures", ["fractures", ["leftarm"]] call _supports];

[_ui, "complex", "preset", "combo", [24, 152, 300, 36], _presets, 20] call EUDEF_PG_fnc_uiControl;
[_ui, "complex", "load", "button", [335, 152, 171, 36], "Vorlage laden", 20, "Ersetzt den Entwurf"] call EUDEF_PG_fnc_uiControl;
[_ui, "complex", "nameTitle", "sub", [537, 152, 67, 36], "Name", 19] call EUDEF_PG_fnc_uiControl;
[_ui, "complex", "name", "edit", [605, 152, 246, 36], "", 20, "Optional, bis zu 48 Zeichen"] call EUDEF_PG_fnc_uiControl;
[_ui, "complex", "statusTitle", "sub", [870, 152, 112, 36], "San-Status", 19] call EUDEF_PG_fnc_uiControl;
[_ui, "complex", "status", "combo", [982, 152, 194, 36], _ui get "statusLabels", 20] call EUDEF_PG_fnc_uiControl;

[_ui, "complex", "bodyPane", "panel", [24, 206, 276, 454]] call EUDEF_PG_fnc_uiControl;
[_ui, "complex", "bodyTitle", "heading", [38, 216, 248, 28], "KÖRPERREGION", 18] call EUDEF_PG_fnc_uiControl;
[_ui, "complex", "rightMark", "sub", [46, 267, 32, 24], "R", 18] call EUDEF_PG_fnc_uiControl;
[_ui, "complex", "leftMark", "sub", [258, 267, 32, 24], "L", 18] call EUDEF_PG_fnc_uiControl;

// Frontalansicht. Die rechte Körperhälfte des Patienten liegt links im Bild.
// Die sechs Texturen teilen ein gemeinsames Koordinatensystem von 240 × 400.
private _regions = [
    [92, 0, 56, 60], [73, 60, 94, 152], [167, 60, 63, 180],
    [10, 60, 63, 180], [120, 212, 47, 184], [73, 212, 47, 184]
];
{
    (_regions select _forEachIndex) params ["_left", "_top", "_width", "_height"];
    private _rect = [59 + 0.86 * _left, 249 + 0.86 * _top, 0.86 * _width, 0.86 * _height];
    private _texture = format ["medic-script\assets\textures\%1_ca.paa", _x];
    [_ui, "complex", "region_" + _x, "body", _rect, _texture] call EUDEF_PG_fnc_uiControl;
} forEach (_ui get "parts");
[_ui, "complex", "part", "combo", [40, 606, 244, 36], _ui get "partLabels", 20] call EUDEF_PG_fnc_uiControl;

[_ui, "complex", "woundPane", "panel", [314, 206, 418, 454]] call EUDEF_PG_fnc_uiControl;
[_ui, "complex", "woundTitle", "heading", [328, 216, 386, 28], "WUNDEN", 18] call EUDEF_PG_fnc_uiControl;
[_ui, "complex", "injuries", "list", [330, 253, 386, 106], [], 19] call EUDEF_PG_fnc_uiControl;
private _types = missionNamespace getVariable ["ace_medical_damage_woundClassNames", []];
private _names = _ui get "woundLabels";
private _choices = _types apply { [_names getOrDefault [_x, _x], _x] };
[_ui, "complex", "typeTitle", "sub", [328, 367, 204, 24], "Wundart", 17] call EUDEF_PG_fnc_uiControl;
[_ui, "complex", "sizeTitle", "sub", [561, 367, 145, 24], "Größe", 17] call EUDEF_PG_fnc_uiControl;
[_ui, "complex", "type", "combo", [330, 394, 220, 34], _choices, 19] call EUDEF_PG_fnc_uiControl;
[_ui, "complex", "size", "combo", [563, 394, 153, 34], _ui get "sizes", 19] call EUDEF_PG_fnc_uiControl;
[_ui, "complex", "amountTitle", "sub", [328, 436, 182, 24], "Anzahl  (1–12)", 17] call EUDEF_PG_fnc_uiControl;
[_ui, "complex", "damageTitle", "sub", [514, 436, 200, 24], "Schaden  (> 0 bis 1)", 17] call EUDEF_PG_fnc_uiControl;
[_ui, "complex", "amount", "edit", [330, 463, 171, 34], "1", 19] call EUDEF_PG_fnc_uiControl;
[_ui, "complex", "damage", "edit", [516, 463, 200, 34], "0,2", 19] call EUDEF_PG_fnc_uiControl;
[_ui, "complex", "add", "button", [330, 513, 133, 38], "Hinzufügen", 19] call EUDEF_PG_fnc_uiControl;
[_ui, "complex", "edit", "button", [472, 513, 113, 38], "Ändern", 19] call EUDEF_PG_fnc_uiControl;
[_ui, "complex", "remove", "button", [594, 513, 122, 38], "Entfernen", 19] call EUDEF_PG_fnc_uiControl;
[_ui, "complex", "fracture", "button", [330, 565, 386, 36], "Fraktur", 19] call EUDEF_PG_fnc_uiControl;
[_ui, "complex", "clearPart", "button", [330, 611, 386, 32], "Wundliste dieser Region leeren", 18] call EUDEF_PG_fnc_uiControl;

[_ui, "complex", "vitalPane", "panel", [746, 206, 430, 454]] call EUDEF_PG_fnc_uiControl;
[_ui, "complex", "vitalTitle", "heading", [760, 216, 396, 28], "ALLGEMEINZUSTAND", 18] call EUDEF_PG_fnc_uiControl;
{
    _x params ["_key", "_title", "_options"];
    private _xPos = 762 + (_forEachIndex mod 2) * 205;
    private _yPos = 252 + floor (_forEachIndex / 2) * 79;
    private _kind = ["edit", "combo"] select (_options isEqualType []);
    [_ui, "complex", _key + "Label", "sub", [_xPos - 2, _yPos, 197, 24], _title, 17] call EUDEF_PG_fnc_uiControl;
    [_ui, "complex", _key, _kind, [_xPos, _yPos + 28, 193, 35], _options, 19] call EUDEF_PG_fnc_uiControl;
} forEach [
    ["bloodVolume", "Blutvolumen (Liter)", ""], ["bloodFloor", "Blutgrenze (Liter)", ""],
    ["pain", "Schmerz (0–1)", ""], ["spo2", "SpO2 % (0 = Auto)", ""],
    ["bloodType", "Blutgruppe", [
        ["Automatisch", ""], ["0+", "O"], ["0-", "O_N"], ["A+", "A"], ["A-", "A_N"],
        ["B+", "B"], ["B-", "B_N"], ["AB+", "AB"], ["AB-", "AB_N"]
    ]],
    ["awake", "Bewusstsein", ["Wach", "Bewusstlos"]],
    ["rhythm", "Herzrhythmus", _rhythms],
    ["airway", "Atemwege", ["Frei", "Verlegt", "Flüssigkeit", "Beides"]],
    ["ptx", "Pneumothorax", ["Keiner", "Stufe 1", "Stufe 2", "Stufe 3", "Stufe 4"]],
    ["complication", "Komplikation", ["Keine", "Hämothorax", "Spannungs-PTX"]]
];

private _widgets = _ui get "widgets";
private _breathing = ["pneumothorax", 1] call _supports;
{
    _x params ["_key", "_enabled"];
    if (!_enabled) then {
        private _widget = _widgets get _key;
        _widget ctrlEnable false;
        _widget ctrlSetTooltip "Mit den aktuellen ACE-/KAT-Einstellungen nicht verfügbar";
    };
} forEach [
    ["rhythm", count _rhythms > 1], ["airway", ["obstruction", true] call _supports],
    ["ptx", _breathing], ["complication", _breathing], ["spo2", ["spo2", 99] call _supports],
    ["bloodFloor", (localNamespace getVariable "EUDEF_PG_settings") get "protectBlood"]
];
