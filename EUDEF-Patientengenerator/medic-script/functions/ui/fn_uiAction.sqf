/*
 * Verteilt Fensterereignisse anhand des registrierten Control-Schlüssels.
 * Parameter: 0: Control <CONTROL>, weitere Werte abhängig vom Ereignis
 * Rückgabe: nichts
 * Ausführung: Client, lokal und unscheduled
 */
disableSerialization;
params ["_control"];
private _ui = uiNamespace getVariable ["EUDEF_PG_ui", createHashMap];
if (count _ui == 0 || { _ui get "lock" } || { ctrlParent _control isNotEqualTo (_ui get "display") }) exitWith {};
private _key = _control getVariable "EUDEF_PG_key";
if (_key == "close") exitWith { [_ui get "display"] call EUDEF_PG_fnc_uiClose };
if ((_ui get "pending") >= 0) exitWith {};
private _page = _ui get "page";
private _widgets = _ui get "widgets";
if (_key == "back") exitWith {
    if (_page == "review") then {
        [_ui, _ui get "previous"] call EUDEF_PG_fnc_uiPage;
    } else {
        [_ui get "display"] call EUDEF_PG_fnc_uiClose;
    };
};
if (_key == "go") exitWith { [_ui, "create"] call EUDEF_PG_fnc_uiConfirm };
if (_page == "review") exitWith {};

if (_key == "area") exitWith {
    if (lbCurSel _control < 0) exitWith {};
    _ui set ["areaId", _control lbValue (lbCurSel _control)];
    _ui set ["patientId", -1];
    [_ui, "Ablage gewechselt."] call EUDEF_PG_fnc_uiMessage;
    [_ui, true] call EUDEF_PG_fnc_uiSync;
};
if (_key in ["simple", "complex", "manage"]) exitWith {
    if (_key == _page) exitWith {};
    // Eine ungültige Zahl darf die Verwaltung nicht blockieren. Beim Wechsel
    // zur Zusammenfassung muss sie dagegen zuerst korrigiert werden.
    private _error = "";
    if (_key == "simple" && { _ui get "formReady" }) then {
        _error = [_ui, "read"] call EUDEF_PG_fnc_uiVitals;
    };
    if (_error != "") exitWith {
        [_ui, "complex"] call EUDEF_PG_fnc_uiPage;
        [_ui, _error, true] call EUDEF_PG_fnc_uiMessage;
    };
    [_ui, _key] call EUDEF_PG_fnc_uiPage;
};
if (_key == "patients") exitWith {
    private _index = lbCurSel _control;
    _ui set ["patientId", if (_index < 0) then { -1 } else { _control lbValue _index }];
    [_ui] call EUDEF_PG_fnc_uiSync;
};
if (_key in ["delete", "clear"]) exitWith { [_ui, _key] call EUDEF_PG_fnc_uiConfirm };

if (_key in ["green", "yellow", "red", "reroll", "load", "reset"]) exitWith {
    private _draft = switch (_key) do {
        case "reset": { [] call EUDEF_PG_fnc_createPatientConfig };
        case "load": {
            private _preset = _widgets get "preset";
            private _index = lbCurSel _preset;
            private _name = _preset lbData _index;
            [_name, _preset lbValue _index] call EUDEF_PG_fnc_loadPreset
        };
        case "reroll": { [(_ui get "draft") get "status"] call EUDEF_PG_fnc_generateSimpleConfig };
        default { [_key] call EUDEF_PG_fnc_generateSimpleConfig };
    };
    if (count _draft == 0) exitWith {
        [_ui, "Vorlage nicht verfügbar. Einstellungen prüfen.", true] call EUDEF_PG_fnc_uiMessage;
    };
    private _error = [_draft] call EUDEF_PG_fnc_validateConfig;
    if (_error != "") exitWith { [_ui, _error, true] call EUDEF_PG_fnc_uiMessage };
    _ui set ["draft", _draft];
    _ui set ["formReady", false];
    // Bei einer Vorlage direkt die erste betroffene Region anbieten.
    private _injured = (_ui get "parts") select {
        ((_draft get "wounds") get _x) isNotEqualTo [] || { _x in (_draft get "fractures") }
    };
    _ui set ["part", _injured param [0, "body"]];
    [_ui, _page] call EUDEF_PG_fnc_uiPage;
    [_ui, ["Entwurf geladen.", "Entwurf zurückgesetzt."] select (_key == "reset")] call EUDEF_PG_fnc_uiMessage;
};
if (_page != "complex") exitWith {};
if (_key == "part" || { _key find "region_" == 0 }) exitWith {
    private _part = if (_key == "part") then {
        (_ui get "parts") param [lbCurSel _control, ""]
    } else { _key select [7] };
    if !(_part in (_ui get "parts")) exitWith {};
    _ui set ["part", _part];
    [_ui] call EUDEF_PG_fnc_uiBody;
};
if (_key == "injuries") exitWith { [_ui, "select"] call EUDEF_PG_fnc_uiInjury };
if (_key in ["add", "edit", "remove", "clearPart", "fracture"]) exitWith {
    [_ui, _key] call EUDEF_PG_fnc_uiInjury;
};
[_ui, _key] call EUDEF_PG_fnc_uiVitals;
