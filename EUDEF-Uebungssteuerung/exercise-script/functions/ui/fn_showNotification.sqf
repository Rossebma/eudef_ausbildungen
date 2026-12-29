/*
 * Ändert nur die eigene HUD-Ebene. Gleiche Inhalte werden nicht wiederholt aufgebaut.
 * Parameter: leeres ARRAY oder [Titel, Detail, Farbe]
 * Rückgabe: nichts
 * Ausführung: Spielclient, unscheduled
 */
disableSerialization;
private _display = uiNamespace getVariable ["EUDEF_EX_display", displayNull];
private _previous = uiNamespace getVariable ["EUDEF_EX_notice", []];
if (_this isEqualTo _previous && { (_this isEqualTo []) == (isNull _display) }) exitWith {};
private _layer = "EUDEF_EX_Notice" call BIS_fnc_rscLayer;
if (_this isEqualTo []) exitWith {
    _layer cutText ["", "PLAIN", 0];
    uiNamespace setVariable ["EUDEF_EX_notice", []];
};
if (isNull _display) then {
    _layer cutRsc ["EUDEF_EX_Notice", "PLAIN", 0, false];
    _display = uiNamespace getVariable ["EUDEF_EX_display", displayNull];
};
if (isNull _display) exitWith {};
_this params ["_title", "_detail", "_color"];
(_display displayCtrl 7410) ctrlSetText _title;
(_display displayCtrl 7410) ctrlSetBackgroundColor _color;
(_display displayCtrl 7411) ctrlSetText _detail;
uiNamespace setVariable ["EUDEF_EX_notice", +_this];
