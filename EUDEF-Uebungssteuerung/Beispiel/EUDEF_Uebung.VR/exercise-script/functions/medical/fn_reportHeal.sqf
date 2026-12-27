/*
 * Zählt nur Rückmeldungen der angeforderten Figur und ihres Eigentümers.
 * Parameter: 0: Auftrags-ID, 1: Zielfigur
 * Rückgabe: nichts
 * Ausführung: Server, unscheduled
 */
if (!isServer || { !(_this isEqualTypeParams [0, objNull]) }) exitWith {};
params ["_jobId", "_unit"];
if (isNull _unit || { !isPlayer _unit }) exitWith {};
private _hostEvent = hasInterface && { _unit == player } && { local _unit } && { !isRemoteExecuted || { !isNil "_exAuthorized" } };
if (!_hostEvent && { !isRemoteExecuted || { remoteExecutedOwner <= 2 } || { owner _unit != remoteExecutedOwner } }) exitWith {};
private _jobs = localNamespace getVariable "EUDEF_EX_jobs";
if !(_jobId in _jobs) exitWith {};
private _job = _jobs get _jobId;
if (_unit in (_job get "targets")) then { (_job get "confirmed") pushBackUnique _unit };
