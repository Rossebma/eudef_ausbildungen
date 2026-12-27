/*
 * Übernimmt nur den vom Server verteilten Gesamtstand, auch bei späterem Beitritt.
 * Parameter: 0: Zonenliste <ARRAY>
 * Rückgabe: nichts
 * Ausführung: Clients via remoteExecCall, unscheduled
 */
if (isServer || { !isRemoteExecuted } || { remoteExecutedOwner != 2 }) exitWith {};
params [["_view", [], [[]]]];
localNamespace setVariable ["EUDEF_EX_view", _view];
if (hasInterface && { localNamespace getVariable ["EUDEF_EX_ready", false] }) then {
    call EUDEF_EX_fnc_reconcileProtection;
    call EUDEF_EX_fnc_updateNotification;
};
