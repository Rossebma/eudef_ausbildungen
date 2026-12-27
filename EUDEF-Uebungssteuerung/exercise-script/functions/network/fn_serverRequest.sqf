/*
 * Validiert einen Auftrag und verarbeitet ihn vor dem nächsten Zustandswechsel vollständig.
 * Parameter: 0: Nummer, 1: Spieler, 2: Terminal, 3: Aktion, 4: Zone, 5: Revision, 6: Wert
 * Rückgabe: nichts, gezielte Antwort
 * Ausführung: Server, unscheduled
 */
if (!isServer || { canSuspend } || { !(localNamespace getVariable ["EUDEF_EX_ready", false]) }) exitWith {};
if !(_this isEqualTypeParams [0, objNull, objNull, "", 0, 0]) exitWith {};
if (count _this != 7 || { isNil { _this select 6 } }) exitWith {};
params ["_serial", "_actor", "_terminal", "_action", "_id", "_revision", "_value"];
private _remote = isRemoteExecuted;
// Bei lokaler Bedienung ist die Hostfigur die Referenz, auch in der Eden-Vorschau.
if (!_remote && { isNil "_exLocalRequest" || { !hasInterface } || { _actor != player } }) exitWith {};
private _sender = if (_remote) then { remoteExecutedOwner } else { owner _actor };
if (_remote && { _sender <= 2 || { isRemoteExecutedJIP } }) exitWith {};
if (!isPlayer _actor || { isNull _actor } || { owner _actor != _sender } ||
    { !(_actor isKindOf "CAManBase") } || { _actor isKindOf "HeadlessClient_F" } ||
    { isMultiplayer && { getPlayerUID _actor == "" } }) exitWith {};
if (!finite _serial || { _serial <= 0 } || { floor _serial != _serial } ||
    { !finite _id } || { !finite _revision } || { !(_value isEqualTypeAny [0, true]) }) exitWith {};

private _cache = localNamespace getVariable "EUDEF_EX_requests";
private _previous = _cache getOrDefault [_sender, [0, [], []]];
private _signature = [_action, _id, _revision, _value, _terminal];
private _execute = {
    if (_serial <= (_previous select 0)) exitWith {
        if (_serial == (_previous select 0) && { _signature isEqualTo (_previous select 1) }) exitWith {
            _previous select 2
        };
        [false, "Anfrage bereits überholt."]
    };
    if (!alive _actor || { _actor getVariable ["ACE_isUnconscious", false] }) exitWith {
        [false, "Bedienung derzeit nicht möglich."]
    };
    private _exAuthorized = true;
    if (_action in ["take","release"]) exitWith {
        private _take = _action == "take";
        private _error = [_actor, _sender, _terminal, _take] call EUDEF_EX_fnc_setInstructor;
        if (_error != "") exitWith { [false, _error] };
        [true, ["Ausbilderfunktion abgegeben.", "Ausbilderfunktion übernommen."] select _take]
    };
    if !([_actor] call EUDEF_EX_fnc_isInstructor) exitWith { [false, "Ausbilderfunktion erforderlich."] };
    private _zones = localNamespace getVariable "EUDEF_EX_zones";
    if !(_id in _zones) exitWith { [false, "Zone nicht verfügbar."] };
    private _zone = _zones get _id;
    if (isNull ((localNamespace getVariable "EUDEF_EX_triggers") get _id) ||
        { _revision != (_zone get "revision") }) exitWith {
        [false, "Zone geändert. Menü erneut öffnen."]
    };
    private _message = "Änderung übernommen.";
    private _error = switch (_action) do {
        case "duration";
        case "protect": { [_zone, _action, _value] call EUDEF_EX_fnc_setZoneSetting };
        case "heal": {
            private _count = [_zone, _actor] call EUDEF_EX_fnc_healZonePlayers;
            if (_count < 0) exitWith { "Heilauftrag läuft bereits." };
            if (_count == 0) exitWith { "Keine lebenden Spieler in der Zone." };
            _zone set ["revision", _revision + 1];
            _message = format ["Heilung für %1 Spieler angefordert.", _count];
            ""
        };
        case "start";
        case "cancel";
        case "pause";
        case "resume";
        case "end": { [_zone, _action] call EUDEF_EX_fnc_setZoneState };
        default { "Unbekannte Aktion." };
    };
    if (_error != "") exitWith { [false, _error] };
    [true] call EUDEF_EX_fnc_updateZones;
    [true, format ["%1 – %2", _zone get "label", _message]]
};
private _result = call _execute;
if (_serial > (_previous select 0)) then { _cache set [_sender, [_serial, _signature, _result]] };
if ((localNamespace getVariable "EUDEF_EX_settings") get "debug") then {
    diag_log format ["[EUDEF_EX][serverRequest] Owner=%1 ID=%2 Zone=%3 Aktion=%4 Ergebnis=%5", _sender, _serial, _id, _action, _result];
};
private _response = [_serial, _result select 0, _result select 1, [_actor] call EUDEF_EX_fnc_isInstructor];
if (_remote) then {
    _response remoteExecCall ["EUDEF_EX_fnc_receiveResult", _sender];
} else {
    _response call EUDEF_EX_fnc_receiveResult;
};
