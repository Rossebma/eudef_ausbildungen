/*
 * Prüft serverseitig die Verbindung und Identität, lokal die bestätigte Menüfreigabe.
 * Parameter: 0: Spieler <OBJECT> optional für Serverprüfung
 * Rückgabe: BOOL
 * Ausführung: alle Maschinen, synchron
 */
params [["_actor", objNull, [objNull]]];
if (isNull _actor) exitWith { localNamespace getVariable ["EUDEF_EX_role", false] };
if (!isServer || { !isPlayer _actor }) exitWith { false };
private _roles = localNamespace getVariable "EUDEF_EX_instructors";
(_roles getOrDefault [owner _actor, "#unbekannt"]) isEqualTo (getPlayerUID _actor)
