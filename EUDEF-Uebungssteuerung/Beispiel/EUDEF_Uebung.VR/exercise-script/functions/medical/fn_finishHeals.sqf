/*
 * Schließt Aufträge bei vollständigen Rückmeldungen oder Timeout ohne Wiederholung ab.
 * Parameter: keine
 * Rückgabe: nichts
 * Ausführung: Server im periodischen Abgleich, unscheduled
 */
if (!isServer || { isNil "_exAuthorized" }) exitWith {};
private _jobs = localNamespace getVariable "EUDEF_EX_jobs";
{
    private _job = _jobs get _x;
    private _total = count (_job get "targets");
    private _done = count (_job get "confirmed");
    if (_done < _total && { diag_tickTime < (_job get "limit") }) then { continue };
    _jobs deleteAt _x;
    private _actor = _job get "actor";
    if (isNull _actor || { !isPlayer _actor }) then { continue };
    private _message = format ["%1 – ACE-Heilung für %2 von %3 bestätigt.", _job get "label", _done, _total];
    if (local _actor) then {
        systemChat ("[Übung] " + _message);
    } else {
        [0, _done == _total, _message, false] remoteExecCall ["EUDEF_EX_fnc_receiveResult", _actor];
    };
} forEach keys _jobs;
