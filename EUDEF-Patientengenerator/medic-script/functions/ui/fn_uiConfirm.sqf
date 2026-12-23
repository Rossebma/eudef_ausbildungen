/*
 * Prüft die Auswahl und zeigt die Vorschau. Ausschließlich ein zweiter bewusster Klick sendet eine Anfrage.
 * Parameter: 0: UI <HASHMAP>, 1: Aktion <STRING> create, delete oder clear
 * Rückgabe: nichts
 * Ausführung: Client, lokal und unscheduled
 */
disableSerialization;
params ["_ui", "_operation"];
private _page = _ui get "page";
private _areaId = _ui get "areaId";
if (_areaId < 1 || { (_ui get "pending") >= 0 }) exitWith {};

if (_page != "review") exitWith {
    private _error = "";
    private _targets = [];
    if (_operation == "create") then {
        if (_page == "complex") then { _error = [_ui, "read"] call EUDEF_PG_fnc_uiVitals };
        if (_error == "") then { _error = [_ui get "draft"] call EUDEF_PG_fnc_validateConfig };
    } else {
        // Genau die sichtbaren IDs vormerken. Beim Entfernen darf die
        // nachrückende Listenzeile keinen anderen Patienten auswählen.
        _targets = +(_ui get "rows");
        if (_operation == "delete") then {
            _targets = _targets select { (_x select 0) == (_ui get "patientId") };
        };
        if (_targets isEqualTo []) then { _error = "Kein Patient ausgewählt." };
    };
    if (_error != "") exitWith { [_ui, _error, true] call EUDEF_PG_fnc_uiMessage };
    _ui set ["previous", _page];
    _ui set ["operation", _operation];
    _ui set ["targets", _targets];
    [_ui, "review"] call EUDEF_PG_fnc_uiPage;
};

if (diag_tickTime < (_ui get "confirmAt")) exitWith {};
[_ui] call EUDEF_PG_fnc_uiSync;
if (isNull (_ui get "display") || { !ctrlEnabled ((_ui get "widgets") get "go") }) exitWith {};
_operation = _ui get "operation";
private _payload = switch (_operation) do {
    case "delete": { (_ui get "targets") select 0 select 0 };
    case "clear": { (_ui get "targets") apply { _x select 0 } };
    default { _ui get "draft" };
};

// Listen-Server antworten synchron innerhalb von request. In dem Fall
// holt der Abgleich unten das bereits eingetroffene Ergebnis einmalig ab.
_ui set ["lock", true];
private _serial = [_ui get "terminal", _operation, _areaId, _payload] call EUDEF_PG_fnc_request;
_ui set ["lock", false];
if (_serial < 0) exitWith { [_ui, "Generator noch nicht bereit.", true] call EUDEF_PG_fnc_uiMessage };
_ui set ["pending", _serial];
_ui set ["deadline", diag_tickTime + 15];
[_ui, "Warte auf Antwort des Servers …"] call EUDEF_PG_fnc_uiMessage;
[_ui] call EUDEF_PG_fnc_uiSync;
private _last = missionNamespace getVariable ["EUDEF_PG_lastResult", []];
if (_last isNotEqualTo [] && { (_last select 0) == _serial }) then {
    _last call EUDEF_PG_fnc_uiResult;
};
