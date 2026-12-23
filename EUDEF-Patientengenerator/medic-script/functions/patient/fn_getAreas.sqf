/*
 * Liefert die aktuelle Belegung aus dem letzten Serverstand.
 * Parameter: keine
 * Rückgabe: ARRAY von [Nummer, Anker, belegt, Kapazität]
 * Ausführung: alle Maschinen, synchron
 */
private _snapshot = missionNamespace getVariable ["EUDEF_PG_snapshot", [[], []]];
(_snapshot select 0) apply { +_x }
