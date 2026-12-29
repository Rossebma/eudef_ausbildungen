/*
 * Einziger Einstieg für Bedienaktionen. Die Nummer wird vor einer möglichen Host-Antwort vorgemerkt.
 * Parameter: 0: Aktion, 1: Zonen-ID, 2: Revision, 3: Wert, 4: Terminal (ab 1 optional)
 * Rückgabe: NUMBER, lokale Anfragenummer oder -1
 * Ausführung: Spielclient oder Host, jeder Kontext
 */
params ["_action", ["_id", 0], ["_revision", 0], ["_value", false], ["_terminal", objNull]];
if (isRemoteExecuted || { !hasInterface } || { !alive player } ||
    { !(localNamespace getVariable ["EUDEF_EX_ready", false]) }) exitWith { -1 };
private _serial = -1;
isNil {
    _serial = (localNamespace getVariable "EUDEF_EX_serial") + 1;
    localNamespace setVariable ["EUDEF_EX_serial", _serial];
    (localNamespace getVariable "EUDEF_EX_pending") set [_serial, diag_tickTime + 15];
    private _packet = [_serial, player, _terminal, _action, _id, _revision, _value];
    if (isServer) then {
        private _exLocalRequest = true;
        _packet call EUDEF_EX_fnc_serverRequest;
    } else {
        _packet remoteExecCall ["EUDEF_EX_fnc_serverRequest", 2];
    };
    nil
};
_serial
