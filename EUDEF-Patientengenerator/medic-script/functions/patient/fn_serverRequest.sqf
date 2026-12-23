/*
 * Prüft Absender und Ziel, führt eine Aktion ohne Unterbrechung aus und antwortet gezielt.
 * Parameter: 0: laufende Nummer, 1: Terminal, 2: Spieler, 3: Aktion, 4: Ablagenummer, 5: Nutzdaten
 * Rückgabe: nichts. Antwort [Anfrage-ID, Erfolg, Meldung, ID/Anzahl]
 * Ausführung: Server, unscheduled via request oder remoteExecCall
 */
if (!isServer || { canSuspend } || { !(_this isEqualTypeParams [0, objNull, objNull, "", 0]) }) exitWith {};
if (count _this != 6 || { isNil { _this select 5 } }) exitWith {};
_this params ["_serial", "_terminal", "_actor", "_operation", "_areaId", "_payload"];
private _remote = isRemoteExecuted;
// Nur request darf den lokalen Serverpfad benutzen. Bei fehlender
// Netzwerkidentität niemals automatisch die Rechte des Hosts annehmen.
if (!_remote && { isNil "_pgDirectRequest" }) exitWith {};
private _sender = if (_remote) then { remoteExecutedOwner } else { 2 };
if (_remote && { _sender <= 2 || { isRemoteExecutedJIP } }) exitWith {};
if !(finite _serial && { _serial > 0 } && { _serial == floor _serial }) exitWith {};

private _execute = {
    if !(localNamespace getVariable ["EUDEF_PG_ready", false]) exitWith {
        [false, "Generator noch nicht bereit.", 0]
    };
    // Nur der direkte Serveraufruf darf ohne Terminal arbeiten.
    if (_remote && { isNull _terminal }) exitWith { [false, "Terminal fehlt.", 0] };
    private _range = (localNamespace getVariable "EUDEF_PG_settings") get "terminalRange";
    if (!isNull _terminal && {
        !(_terminal in (localNamespace getVariable "EUDEF_PG_terminals")) ||
        { !alive _terminal } || { !isPlayer _actor } || { !alive _actor } ||
        { owner _actor != _sender } || { _actor getVariable ["ACE_isUnconscious", false] } ||
        { _actor distance _terminal > _range + 0.5 }
    }) exitWith { [false, "Terminal oder Bediener ungültig bzw. zu weit entfernt.", 0] };

    private _last = localNamespace getVariable "EUDEF_PG_lastRequests";
    private _previous = _last getOrDefault [_sender, [0, []]];
    if (_serial == (_previous select 0)) exitWith {
        if ((_previous select 2) isEqualTo []) exitWith { _previous select 1 };
        if ((_previous select 2) isEqualTo [_operation, _areaId, _payload]) exitWith { _previous select 1 };
        [false, "Anfragenummer bereits für eine andere Aktion verwendet.", 0]
    };
    if (_serial < (_previous select 0)) exitWith { [false, "Veraltete Anfrage.", 0] };

    private _areas = localNamespace getVariable "EUDEF_PG_areas";
    private _index = _areas findIf { (_x select 0) == _areaId };
    if (_index < 0) exitWith { [false, "Unbekannte Patientenablage.", 0] };
    private _anchor = (_areas select _index) select 1;
    // Nur dieser validierte Aufrufpfad stellt den internen Funktionen die Freigabe bereit.
    private _pgAuthorized = true;
    private _result = switch (_operation) do {
        case "create": {
            if (isNull _anchor) exitWith { [false, "Ablage wurde entfernt.", 0] };
            [_areaId, _anchor, _payload] call EUDEF_PG_fnc_createPatient
        };
        case "delete": {
            if !(_payload isEqualType 0 && { _payload > 0 }) exitWith {
                [false, "Ungültige Patienten-ID.", 0]
            };
            [_areaId, _payload] call EUDEF_PG_fnc_removePatients
        };
        case "clear": {
            // Zwischen Vorschau und Bestätigung kann ein anderer Bediener Patienten
            // hinzufügen. Die GUI bestätigt deshalb genau die angezeigte Liste.
            // Nur ein lokales Serverskript ohne Terminal darf direkt leeren.
            private _records = localNamespace getVariable "EUDEF_PG_records";
            private _ids = (_records select { (_x select 1) == _areaId }) apply { _x select 0 };
            private _directClear = !_remote && { isNull _terminal } && { _payload isEqualTo 0 };
            if !(_directClear || { _payload isEqualTo _ids }) exitWith {
                [false, "Belegung geändert. Löschung erneut prüfen.", 0]
            };
            [_areaId, 0] call EUDEF_PG_fnc_removePatients
        };
        default { [false, "Unbekannte Aktion.", 0] };
    };
    // Höchstens eine Antwort und eine geprüfte Anfrage pro Verbindung aufbewahren.
    private _signature = if (_result select 0) then { [_operation, _areaId, _payload] } else { [] };
    _last set [_sender, [_serial, _result, _signature]];
    _result
};

private _result = call _execute;
if (!(_result select 0) || { (localNamespace getVariable "EUDEF_PG_settings") get "debug" }) then {
    diag_log format [
        "[EUDEF_PG][serverRequest] Owner=%1 Anfrage=%2 Aktion=%3 Ablage=%4 Ergebnis=%5",
        _sender, _serial, _operation, _areaId, _result
    ];
};
private _response = [_serial] + _result;
if (_remote) then {
    _response remoteExecCall ["EUDEF_PG_fnc_receiveResult", _sender];
} else {
    _response call EUDEF_PG_fnc_receiveResult;
};
