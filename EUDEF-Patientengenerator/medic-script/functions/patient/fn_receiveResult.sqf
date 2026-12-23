/*
 * Ordnet dem Aufrufer das Ergebnis zu und informiert lokale Abonnenten über das CBA-Ereignis.
 * Parameter: 0: Anfrage-ID <NUMBER>, 1: Erfolg <BOOL>, 2: Nachricht <STRING>, 3: ID oder Anzahl <NUMBER>
 * Rückgabe: nichts
 * Ausführung: Client oder lokaler Server, unscheduled
 */
if (isRemoteExecuted && { remoteExecutedOwner != 2 }) exitWith {};
if (!isRemoteExecuted && { !isServer }) exitWith {};
if !(_this isEqualTypeParams [0, true, "", 0]) exitWith {};
// Verspätete Antworten dürfen eine aktuellere Meldung nicht überschreiben.
// Abonnenten mit eigener Anfrage-ID erhalten weiterhin die zugehörige Antwort.
private _last = missionNamespace getVariable ["EUDEF_PG_lastResult", [0]];
if ((_this select 0) > (_last select 0)) then { EUDEF_PG_lastResult = +_this };
["EUDEF_PG_result", +_this] call CBA_fnc_localEvent;
