/*
 * Aktualisiert Belegung und Verwaltungsansicht aus der öffentlichen Serverkopie. Verändert keine medizinischen Felder.
 * Parameter: 0: UI <HASHMAP>, 1: Ansicht neu zeichnen <BOOL>, Standard false
 * Rückgabe: nichts
 * Ausführung: Client, lokal und unscheduled
 */
disableSerialization;
params ["_ui", ["_force", false]];
private _display = _ui get "display";
if (isNull _display) exitWith { [_display] call EUDEF_PG_fnc_uiClose };
if (_ui get "lock") exitWith {};
private _terminal = _ui get "terminal";
private _range = (localNamespace getVariable "EUDEF_PG_settings") get "terminalRange";
if (isNull _terminal || { !alive _terminal } || { !alive player } ||
    { player distance _terminal > _range + 0.5 } || { player getVariable ["ACE_isUnconscious", false] }) exitWith {
    [_display] call EUDEF_PG_fnc_uiClose;
};

if ((_ui get "pending") >= 0 && { diag_tickTime >= (_ui get "deadline") }) exitWith {
    _ui set ["pending", -1];
    [_ui, _ui get "previous"] call EUDEF_PG_fnc_uiPage;
    [_ui, "Keine Antwort. Vor erneutem Senden die Belegung prüfen.", true] call EUDEF_PG_fnc_uiMessage;
};
private _widgets = _ui get "widgets";
private _page = _ui get "page";
private _review = _page == "review";
private _areaCombo = _widgets get "area";
private _areas = [] call EUDEF_PG_fnc_getAreas;
private _areaIndex = _areas findIf { (_x select 0) == (_ui get "areaId") };
if (_areaIndex < 0 && { !_review } && { count _areas > 0 }) then {
    _areaIndex = 0;
    _ui set ["areaId", _areas select 0 select 0];
    _ui set ["patientId", -1];
};
private _area = if (_areaIndex < 0) then { [-1, objNull, 0, 0] } else { _areas select _areaIndex };
_area params ["_areaId", "_anchor", "_occupied", "_capacity"];
private _free = _capacity - _occupied;
private _available = _areaId > 0;
_ui set ["lock", true];
// Eine neue Belegung durch einen zweiten Bediener darf die geöffnete
// Ablageauswahl weder leeren noch auf eine andere Ablage zurücksetzen.
private _previousAreas = _ui get "areas";
if (lbSize _areaCombo == 0 || { (_areas apply { _x select 0 }) isNotEqualTo (_previousAreas apply { _x select 0 }) }) then {
    lbClear _areaCombo;
    {
        private _index = _areaCombo lbAdd format ["Patientenablage %1", _x select 0];
        _areaCombo lbSetValue [_index, _x select 0];
    } forEach _areas;
    if (_areas isEqualTo []) then { _areaCombo lbAdd "Keine Ablagen" };
    _areaCombo lbSetCurSel (_areaIndex max 0);
};
if (_force || { _areas isNotEqualTo _previousAreas }) then {
    _ui set ["areas", _areas];
    (_widgets get "occupancy") ctrlSetText (if (_available) then {
        format ["%1 / %2 belegt    ·    %3 frei", _occupied, _capacity, _free]
    } else { "Keine Ablage gefunden" });
    for "_i" from 0 to 9 do {
        private _slot = _widgets get format ["slot%1", _i];
        _slot ctrlShow (_i < _capacity);
        _slot ctrlSetBackgroundColor ([[0.20, 0.28, 0.32, 1], _ui get "mint"] select (_i < _occupied));
    };
};
_areaCombo ctrlEnable (!_review && { count _areas > 1 });

private _rows = if (_available) then { [_areaId, true] call EUDEF_PG_fnc_getPatients } else { [] };
if (_page == "manage") then {
    private _list = _widgets get "patients";
    private _index = _rows findIf { (_x select 0) == (_ui get "patientId") };
    if (_force || { _rows isNotEqualTo (_ui get "rows") }) then {
        _ui set ["rows", _rows];
        lbClear _list;
        {
            _x params ["_id", "_area", "_slot", "", "_status", "_name"];
            private _label = (_ui get "statusLabels") select ((_ui get "statuses") find _status);
            private _row = _list lbAdd format ["Platz %1    /    ID %2    /    %3    /    %4", _slot, _id, _name, _label];
            _list lbSetValue [_row, _id];
        } forEach _rows;
        _list lbSetCurSel _index;
    };
    private _selected = _index >= 0;
    if (!_selected) then { _ui set ["patientId", -1] };
    private _name = ["Keine Auswahl", "Ablage leer"] select (_rows isEqualTo []);
    private _place = "";
    private _state = "";
    if (_selected) then {
        (_rows select _index) params ["_id", "_area", "_slot", "", "_status", "_displayName"];
        _name = _displayName;
        _place = format ["ID %1    /    Platz %2", _id, _slot];
        _state = "Startstatus    " + ((_ui get "statusLabels") select ((_ui get "statuses") find _status));
    };
    (_widgets get "patientName") ctrlSetText _name;
    (_widgets get "patientName") ctrlSetTooltip _name;
    (_widgets get "patientSlot") ctrlSetText _place;
    (_widgets get "patientStatus") ctrlSetText _state;
    (_widgets get "delete") ctrlEnable _selected;
    (_widgets get "clear") ctrlEnable (_rows isNotEqualTo []);
};

private _busy = (_ui get "pending") >= 0;
private _allowed = _available && { !_busy };
if (_review && { (_ui get "operation") != "create" }) then {
    private _ids = _rows apply { _x select 0 };
    private _expected = (_ui get "targets") apply { _x select 0 };
    private _current = if ((_ui get "operation") == "clear") then {
        _expected isEqualTo _ids
    } else { (_expected select 0) in _ids };
    _allowed = _allowed && _current;
    if (!_current && { !_busy }) then {
        [_ui, "Auswahl veraltet. Bitte zurück zur Verwaltung.", true] call EUDEF_PG_fnc_uiMessage;
    };
} else {
    _allowed = _allowed && { !isNull _anchor } && { _free > 0 };
    private _blocked = !_allowed && { !_busy } && { _page != "manage" };
    if (_blocked && { _force || { !(_ui getOrDefault ["blocked", false]) } }) then {
        private _reason = ["Ablage voll.", "Keine nutzbare Ablage vorhanden."] select (isNull _anchor);
        [_ui, _reason, true] call EUDEF_PG_fnc_uiMessage;
    };
    if (!_blocked && { _ui getOrDefault ["blocked", false] } && { !_force }) then {
        [_ui, "Ein Platz ist wieder frei."] call EUDEF_PG_fnc_uiMessage;
    };
    _ui set ["blocked", _blocked];
};
(_widgets get "go") ctrlEnable (_allowed && { !_review || { diag_tickTime >= (_ui get "confirmAt") } });
(_widgets get "back") ctrlEnable (!_busy);
_ui set ["lock", false];
