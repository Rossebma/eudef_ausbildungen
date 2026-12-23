/*
 * Ordnet nur die passende Serverantwort dem noch geöffneten Fenster zu.
 * Parameter: 0: Anfrage-ID <NUMBER>, 1: Erfolg <BOOL>, 2: Meldung <STRING>, 3: ID oder Anzahl <NUMBER>
 * Rückgabe: nichts
 * Ausführung: Client, lokal und unscheduled
 */
disableSerialization;
params ["_serial", "_success", "_message"];
private _ui = uiNamespace getVariable ["EUDEF_PG_ui", createHashMap];
if (count _ui == 0 || { (_ui get "pending") != _serial } || { isNull (_ui get "display") }) exitWith {};
_ui set ["pending", -1];
if (_success && { (_ui get "operation") != "create" }) then { _ui set ["patientId", -1] };
[_ui, _ui get "previous"] call EUDEF_PG_fnc_uiPage;
[_ui, _message, !_success] call EUDEF_PG_fnc_uiMessage;
