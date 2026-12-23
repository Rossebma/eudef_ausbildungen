/*
 * Löst beim Schließen alle fenstergebundenen Handler. Ein Entwurf wird niemals durch Schließen versendet.
 * Parameter: 0: Display <DISPLAY>, 1: Exitcode <NUMBER> nur bei Unload, sonst selbst schließen
 * Rückgabe: nichts
 * Ausführung: Client, lokal und unscheduled
 */
disableSerialization;
params ["_display"];
private _ui = uiNamespace getVariable ["EUDEF_PG_ui", createHashMap];
if (count _ui == 0 || { (_ui get "display") isNotEqualTo _display }) exitWith {};
uiNamespace setVariable ["EUDEF_PG_ui", nil];
[_ui get "pollHandle"] call CBA_fnc_removePerFrameHandler;
["EUDEF_PG_result", _ui get "resultHandle"] call CBA_fnc_removeEventHandler;

// Beim manuellen Schließen die Bindungen schon vor dem asynchronen
// Display-Abbau lösen. Der folgende Unload findet kein aktives Fenster mehr.
if (count _this == 1 && { !isNull _display }) then {
    { _y ctrlShow false } forEach (_ui get "widgets");
    _display closeDisplay 2;
};
