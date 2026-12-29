/*
 * Ordnet Antworten zu. Ein verspätetes Ergebnis darf keine ältere Rolle wiederherstellen.
 * Parameter: 0: Nummer (0 für Abschlussmeldung), 1: Erfolg, 2: Text, 3: Rolle
 * Rückgabe: nichts
 * Ausführung: anfragender Spieler, unscheduled
 */
if (!hasInterface || { if (isRemoteExecuted) then { remoteExecutedOwner != 2 } else { !isServer } }) exitWith {};
if !(_this isEqualTypeParams [0, true, "", true]) exitWith {};
params ["_serial", "_success", "_message", "_role"];
if (_serial == 0) exitWith { systemChat ("[Übung] " + _message) };
private _pending = localNamespace getVariable "EUDEF_EX_pending";
private _expected = _serial in _pending;
_pending deleteAt _serial;
if (_serial <= (localNamespace getVariable ["EUDEF_EX_answer", 0])) exitWith {};
localNamespace setVariable ["EUDEF_EX_answer", _serial];
localNamespace setVariable ["EUDEF_EX_role", _role];
if (_expected) then {
    systemChat ((["[Übung] Abgelehnt – ", "[Übung] "] select _success) + _message);
};
