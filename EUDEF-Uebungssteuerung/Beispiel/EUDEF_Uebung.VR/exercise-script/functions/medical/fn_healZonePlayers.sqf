/*
 * Ermittelt lebende Teilnehmer beim Bestätigen und sendet je Figur einen gezielten Heilauftrag.
 * Parameter: 0: Zone <HASHMAP>, 1: Ausbilder <OBJECT>
 * Rückgabe: NUMBER, Zielzahl oder -1 bei Überschneidung
 * Ausführung: Server, unscheduled
 */
params ["_zone", "_actor"];
if (!isServer || { isNil "_exAuthorized" }) exitWith { -1 };
private _targets = allPlayers select {
    alive _x && { _x isKindOf "CAManBase" } && { !(_x isKindOf "HeadlessClient_F") } &&
    { ([_x, [_zone]] call EUDEF_EX_fnc_getEntityZones) isNotEqualTo [] }
};
if (_targets isEqualTo []) exitWith { 0 };
private _jobs = localNamespace getVariable "EUDEF_EX_jobs";
if ((keys _jobs) findIf {
    private _job = _jobs get _x;
    (_job get "zone") == (_zone get "id") || { ((_job get "targets") arrayIntersect _targets) isNotEqualTo [] }
} >= 0) exitWith { -1 };

private _jobId = (localNamespace getVariable "EUDEF_EX_jobId") + 1;
localNamespace setVariable ["EUDEF_EX_jobId", _jobId];
// Vor dem ersten Aufruf speichern. Der Host kann bereits synchron antworten.
_jobs set [_jobId, createHashMapFromArray [
    ["zone", _zone get "id"], ["label", _zone get "label"], ["actor", _actor],
    ["targets", _targets], ["confirmed", []], ["limit", diag_tickTime + 10]
]];
{
    if (local _x) then {
        [_jobId, _x] call EUDEF_EX_fnc_applyMedicalAction;
    } else {
        [_jobId, _x] remoteExecCall ["EUDEF_EX_fnc_applyMedicalAction", _x];
    };
} forEach _targets;
count _targets
