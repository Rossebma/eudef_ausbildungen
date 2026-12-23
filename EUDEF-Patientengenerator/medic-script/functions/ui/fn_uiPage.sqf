/*
 * Wechselt die sichtbaren Gruppen. Alle Entwurfsdaten bleiben im selben Fenster.
 * Parameter: 0: UI <HASHMAP>, 1: Seite <STRING> simple, complex, manage oder review
 * Rückgabe: nichts
 * Ausführung: Client, lokal und unscheduled
 */
disableSerialization;
params ["_ui", "_page"];
private _widgets = _ui get "widgets";
private _review = _page == "review";
private _editing = _page in ["simple", "complex"];
private _draft = _ui get "draft";
_ui set ["lock", true];
_ui set ["page", _page];
private _groups = ["frame", _page];
if (_editing) then { _groups pushBack "edit" };
if (_review || { _page == "simple" }) then { _groups pushBack "summary" };
{
    private _group = _y getVariable "EUDEF_PG_group";
    _y ctrlShow (_group in _groups);
} forEach _widgets;
{
    private _tab = _widgets get _x;
    _tab ctrlEnable (!_review);
    _tab ctrlSetBackgroundColor ([_ui get "button", _ui get "selected"] select (_page == _x));
} forEach ["simple", "complex", "manage"];

private _go = _widgets get "go";
private _back = _widgets get "back";
_go ctrlShow (_page != "manage");
_back ctrlShow (_page != "manage");
_back ctrlEnable true;
_back ctrlSetText (["Abbrechen", "Zurück"] select _review);
_go ctrlSetText "Zur Vorschau";
_go ctrlSetBackgroundColor (_ui get "selected");
if (!_review) then {
    _ui set ["targets", []];
    _ui set ["operation", ""];
};
switch (_page) do {
    case "simple": {
        private _status = _draft get "status";
        {
            (_widgets get _x) ctrlSetBackgroundColor ([_ui get "button", _ui get "selected"] select (_x == _status));
        } forEach ["green", "yellow", "red"];
        (_widgets get "reroll") ctrlEnable (_status != "custom");
        [_ui] call EUDEF_PG_fnc_uiSummary;
        [_ui, "San-Status wählen oder einen eigenen Entwurf unter Komplex erstellen."] call EUDEF_PG_fnc_uiMessage;
    };
    case "complex": {
        if !(_ui get "formReady") then {
            [_ui, "fill"] call EUDEF_PG_fnc_uiVitals;
            (_widgets get "size") lbSetCurSel 1;
            (_widgets get "type") lbSetCurSel 0;
            (_widgets get "amount") ctrlSetText "1";
            (_widgets get "damage") ctrlSetText "0,2";
        };
        [_ui] call EUDEF_PG_fnc_uiBody;
        [_ui, "Region wählen. Wunden mit „Hinzufügen“ oder „Ändern“ übernehmen."] call EUDEF_PG_fnc_uiMessage;
    };
    case "manage": {
        [_ui, "Eine Löschung wird erst nach der Vorschau ausgeführt."] call EUDEF_PG_fnc_uiMessage;
    };
    case "review": {
        private _create = (_ui get "operation") == "create";
        private _action = ["Löschung bestätigen", "Patient erstellen"] select _create;
        _go ctrlSetText _action;
        _go ctrlSetBackgroundColor ([_ui get "danger", _ui get "selected"] select _create);
        (_widgets get "reviewAction") ctrlSetText (["Patienten löschen", "Patient erstellen"] select _create);
        (_widgets get "reviewArea") ctrlSetText format ["Patientenablage %1", _ui get "areaId"];
        (_widgets get "reviewCount") ctrlSetText (if (_create) then {
            "Ein neuer Patient"
        } else {
            format ["Betroffene Patienten    %1", count (_ui get "targets")]
        });
        (_widgets get "reviewInfo") ctrlSetText ([
            "Die Löschung ist endgültig.", "Der Entwurf bleibt danach verfügbar."
        ] select _create);
        [_ui] call EUDEF_PG_fnc_uiSummary;
        [_ui, "Bitte Ziel und Auswahl vor der Bestätigung prüfen."] call EUDEF_PG_fnc_uiMessage;
        // Ein Doppelklick auf „Zur Vorschau“ darf nie die gleich platzierte Bestätigung treffen.
        _ui set ["confirmAt", diag_tickTime + 0.45];
    };
};
_ui set ["lock", false];
[_ui, true] call EUDEF_PG_fnc_uiSync;
