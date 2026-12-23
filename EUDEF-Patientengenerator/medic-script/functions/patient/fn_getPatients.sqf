/*
 * Sucht nach stabiler Ablagezuordnung, unabhängig vom aktuellen Aufenthaltsort.
 * Parameter: 0: Ablagenummer <NUMBER>, 0 für alle, 1: Anzeigenamen mitliefern <BOOL>
 * Rückgabe: ARRAY aus [ID, Ablage, Platz, KI, Startstatus] mit optionalem Anzeigenamen an Index 5
 * Ausführung: alle Maschinen, synchron
 */
params [["_areaId", 0, [0]], ["_withName", false, [true]]];
private _snapshot = missionNamespace getVariable ["EUDEF_PG_snapshot", [[], []]];
private _patients = _snapshot select 1;
// Bestehende Missionsskripte erhalten weiterhin genau fünf Felder.
(_patients select { _areaId == 0 || { (_x select 1) == _areaId } }) apply {
    if (_withName) then { +_x } else { _x select [0, 5] }
}
