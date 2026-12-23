/*
 * Veröffentlicht bei Änderungen einen konsistenten Stand für aktive Clients und JIP.
 * Parameter: keine
 * Rückgabe: nichts
 * Ausführung: Server, unscheduled
 */
if (!isServer) exitWith {};
private _capacity = (localNamespace getVariable "EUDEF_PG_settings") get "capacity";
private _records = localNamespace getVariable "EUDEF_PG_records";
private _areas = (localNamespace getVariable "EUDEF_PG_areas") apply {
    _x params ["_id", "_anchor"];
    private _occupied = { (_x select 1) == _id } count _records;
    [_id, _anchor, _occupied, _capacity]
};
// Nie das serverinterne Register selbst veröffentlichen.
EUDEF_PG_snapshot = [_areas, _records apply { +_x }];
publicVariable "EUDEF_PG_snapshot";
