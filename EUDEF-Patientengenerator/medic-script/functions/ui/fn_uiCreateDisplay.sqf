/*
 * Erzeugt den gemeinsamen Fensterrahmen und alle Tab-Inhalte genau einmal.
 * Parameter: 0: neues Display <DISPLAY>, 1: Terminal <OBJECT>
 * Rückgabe: HASHMAP, lokaler Fensterzustand mit Steuerelementen
 * Ausführung: Client, lokal und unscheduled
 */
disableSerialization;
params ["_display", "_terminal"];

// Seitenverhältnis in echten Pixeln bestimmen. Ein Bildpunkt in X und Y
// hat in Armas UI-Koordinaten normalerweise unterschiedliche Abmessungen.
private _scale = 0.94 * ((safeZoneW / pixelW / 1200) min (safeZoneH / pixelH / 760));
private _scaleX = pixelW * _scale;
private _scaleY = pixelH * _scale;
private _grid = [
    safeZoneX + (safeZoneW - 1200 * _scaleX) / 2,
    safeZoneY + (safeZoneH - 760 * _scaleY) / 2, _scaleX, _scaleY
];
private _ui = createHashMapFromArray [
    ["display", _display], ["terminal", _terminal], ["widgets", createHashMap], ["grid", _grid],
    ["page", ""], ["previous", "simple"], ["lock", true], ["failed", false],
    ["areaId", -1], ["areas", []], ["rows", []], ["patientId", -1], ["part", "body"],
    ["draft", ["green", 0] call EUDEF_PG_fnc_loadPreset], ["pending", -1], ["deadline", 0],
    ["operation", ""], ["targets", []], ["confirmAt", 0], ["formReady", false],
    ["mint", [0.34, 0.88, 0.77, 1]], ["button", [0.15, 0.225, 0.26, 1]],
    ["selected", [0.035, 0.43, 0.375, 1]], ["danger", [0.63, 0.18, 0.15, 1]],
    ["parts", ["head", "body", "leftarm", "rightarm", "leftleg", "rightleg"]],
    ["partLabels", ["Kopf", "Oberkörper", "Linker Arm", "Rechter Arm", "Linkes Bein", "Rechtes Bein"]],
    ["statuses", ["custom", "green", "yellow", "red"]],
    ["statusLabels", ["Individuell", "Grün", "Gelb", "Rot"]],
    ["rhythms", ["Regulär", "Asystolie", "PEA", "Kammerflimmern", "Ventrik. Tachykardie"]],
    ["sizes", ["Klein", "Mittel", "Groß"]],
    ["woundLabels", createHashMapFromArray [
        ["Abrasion", "Schürfwunde"], ["Avulsion", "Abrisswunde"], ["Contusion", "Prellung"],
        ["Crush", "Quetschung"], ["Cut", "Schnittwunde"], ["Laceration", "Risswunde"],
        ["VelocityWound", "Schusswunde"], ["PunctureWound", "Stichwunde"], ["ThermalBurn", "Verbrennung"]
    ]]
];

private _frame = [_ui, "frame", "background", "panel", [0, 0, 1200, 760]] call EUDEF_PG_fnc_uiControl;
_frame ctrlSetBackgroundColor [0.035, 0.061, 0.078, 0.99];
[_ui, "frame", "topline", "accent", [0, 0, 1200, 3]] call EUDEF_PG_fnc_uiControl;
[_ui, "frame", "crossX", "accent", [24, 35, 38, 12]] call EUDEF_PG_fnc_uiControl;
[_ui, "frame", "crossY", "accent", [37, 22, 12, 38]] call EUDEF_PG_fnc_uiControl;
[_ui, "frame", "unit", "heading", [76, 11, 408, 23], "EUDEF    /    SANITÄTSAUSBILDUNG", 17] call EUDEF_PG_fnc_uiControl;
[_ui, "frame", "title", "text", [75, 30, 430, 38], "Patientengenerator", 33] call EUDEF_PG_fnc_uiControl;
[_ui, "frame", "area", "combo", [510, 22, 258, 38], []] call EUDEF_PG_fnc_uiControl;
[_ui, "frame", "occupancy", "text", [790, 12, 242, 30], "", 20] call EUDEF_PG_fnc_uiControl;
for "_i" from 0 to 9 do {
    [_ui, "frame", format ["slot%1", _i], "panel", [794 + 22 * _i, 49, 18, 6]] call EUDEF_PG_fnc_uiControl;
};
[_ui, "frame", "close", "button", [1040, 22, 136, 38], "Schließen", 20, "Esc"] call EUDEF_PG_fnc_uiControl;
{
    _x params ["_key", "_title"];
    [_ui, "frame", _key, "button", [24 + 237 * _forEachIndex, 85, 229, 42], _title] call EUDEF_PG_fnc_uiControl;
} forEach [["simple", "Simpel"], ["complex", "Komplex"], ["manage", "Verwalten"]];
[_ui, "edit", "reset", "button", [928, 85, 248, 42], "Entwurf zurücksetzen", 20] call EUDEF_PG_fnc_uiControl;

[_ui] call EUDEF_PG_fnc_uiTabSimple;
[_ui] call EUDEF_PG_fnc_uiTabComplex;
[_ui] call EUDEF_PG_fnc_uiTabManagement;

[_ui, "frame", "footer", "panel", [0, 678, 1200, 82]] call EUDEF_PG_fnc_uiControl;
[_ui, "frame", "message", "text", [20, 696, 674, 44], "", 19] call EUDEF_PG_fnc_uiControl;
[_ui, "frame", "back", "button", [700, 696, 190, 44], "Abbrechen"] call EUDEF_PG_fnc_uiControl;
[_ui, "frame", "go", "button", [904, 696, 272, 44], "Zur Vorschau"] call EUDEF_PG_fnc_uiControl;
_ui
