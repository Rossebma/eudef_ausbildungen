/*
 * Führt die öffentliche ACE-Vollheilung aus. KAT reagiert auf das lokale ACE-Ereignis.
 * Parameter: 0: Auftrags-ID, 1: Zielfigur <OBJECT>
 * Rückgabe: nichts
 * Ausführung: lokaler Spieler oder Host, unscheduled
 */
if (!hasInterface) exitWith {};
// Auf dem Spielerhost kann die Serverfunktion selbst von einem Client aufgerufen worden sein.
if (isServer && { isNil "_exAuthorized" }) exitWith {};
if (!isServer && { !isRemoteExecuted || { remoteExecutedOwner != 2 } }) exitWith {};
if !(_this isEqualTypeParams [0, objNull]) exitWith {};
params ["_jobId", "_unit"];
if (_unit != player || { !local _unit } || { !alive _unit } ||
    { _jobId <= (localNamespace getVariable ["EUDEF_EX_lastHeal", 0]) }) exitWith {};
localNamespace setVariable ["EUDEF_EX_lastHeal", _jobId];
localNamespace setVariable ["EUDEF_EX_healing", [_jobId, _unit, diag_tickTime + 10]];
[_unit] call ace_medical_fnc_fullHeal;
