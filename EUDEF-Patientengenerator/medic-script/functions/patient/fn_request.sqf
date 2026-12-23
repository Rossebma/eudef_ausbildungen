/*
 * Einziger Einstieg für bestätigte Bedienaktionen. Liefert eine lokale Anfrage-ID.
 * Parameter: 0: Terminal <OBJECT>, 1: Aktion <STRING>, 2: Ablage <NUMBER>,
 *   3: Entwurf oder Patienten-ID, bei clear bestätigte ID-Liste oder 0 für den aktuellen Stand
 * Rückgabe: NUMBER, -1 bei fehlender Initialisierung. Ergebnis über EUDEF_PG_lastResult und CBA-Ereignis.
 * Ausführung: Client am Terminal oder Server mit objNull, jeder Kontext
 */
params ["_terminal", "_operation", "_areaId", ["_payload", 0]];
if (isRemoteExecuted || { !(localNamespace getVariable ["EUDEF_PG_ready", false]) }) exitWith { -1 };
private _serial = -1;
// Auch gleichzeitige Aufrufe aus scheduled Skripten erhalten verschiedene
// Nummern. Bis zum Versand darf kein anderer Aufruf dazwischenlaufen.
isNil {
    _serial = (localNamespace getVariable "EUDEF_PG_requestId") + 1;
    localNamespace setVariable ["EUDEF_PG_requestId", _serial];
    private _actor = if (hasInterface) then { player } else { objNull };
    // Auch der kurze Konsolenaufruf auf einem Client bestätigt nur den
    // dort sichtbaren Stand. Ein Server-Skript kann weiterhin direkt leeren.
    if (!isNull _terminal && { _operation == "clear" } && { _payload isEqualTo 0 }) then {
        _payload = ([_areaId] call EUDEF_PG_fnc_getPatients) apply { _x select 0 };
    };
    private _request = [_serial, _terminal, _actor, _operation, _areaId, _payload];
    if (isServer) then {
        private _pgDirectRequest = true;
        _request call EUDEF_PG_fnc_serverRequest;
    } else {
        _request remoteExecCall ["EUDEF_PG_fnc_serverRequest", 2];
    };
    nil
};
_serial
