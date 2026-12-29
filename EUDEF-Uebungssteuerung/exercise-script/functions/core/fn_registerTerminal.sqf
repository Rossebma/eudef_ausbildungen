/*
 * Öffentlicher Einstieg für die Objekt-Init. Mehrfacher Aufruf ist unschädlich.
 * Parameter: 0: Bedienobjekt <OBJECT>
 * Rückgabe: BOOL
 * Ausführung: Eden-Init auf allen Maschinen, synchron
 */
params [["_terminal", objNull, [objNull]]];
if (isNull _terminal || { isRemoteExecuted }) exitWith { false };
(localNamespace getVariable "EUDEF_EX_terminals") pushBackUnique _terminal;
if (hasInterface && { localNamespace getVariable ["EUDEF_EX_ready", false] }) then {
    [_terminal] call EUDEF_EX_fnc_addTerminalActions;
};
true
