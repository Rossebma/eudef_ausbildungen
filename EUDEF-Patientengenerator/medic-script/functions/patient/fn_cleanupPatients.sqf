/*
 * Gibt verwaiste Plätze frei. Verstorbene eigene KI wird aus der Übung entfernt.
 * Parameter: keine
 * Rückgabe: nichts
 * Ausführung: Server, unscheduled
 */
if (!isServer) exitWith {};
private _records = localNamespace getVariable "EUDEF_PG_records";
private _before = count _records;
for "_index" from (_before - 1) to 0 step -1 do {
    (_records select _index) params ["_id", "_areaId", "_slot", "_patient"];
    if (!alive _patient || { isPlayer _patient }) then {
        if (!isNull _patient && { !isPlayer _patient } && { (_patient getVariable ["EUDEF_PG_id", -1]) == _id }) then {
            diag_log format ["[EUDEF_PG][WARN][cleanupPatients] ID=%1 Ablage=%2 Todesursache=%3",
                _id, _areaId, _patient getVariable ["ace_medical_causeOfDeath", "unbekannt"]];
            if (isNull objectParent _patient) then {
                deleteVehicle _patient;
            } else {
                (objectParent _patient) deleteVehicleCrew _patient;
            };
        };
        _records deleteAt _index;
    };
};
if (count _records != _before) then { call EUDEF_PG_fnc_syncPatients };

// deleteVehicle kann die Gruppe erst im nächsten Frame leeren. Deshalb
// auch ohne geänderte Belegung beim nächsten Monitorlauf nachsehen.
// Für fremde Eigentümer bleibt die automatische Löschung aus createGroup aktiv.
private _groups = localNamespace getVariable "EUDEF_PG_groups";
for "_index" from ((count _groups) - 1) to 0 step -1 do {
    private _group = _groups select _index;
    if (isNull _group) then {
        _groups deleteAt _index;
    } else {
        if (local _group && { units _group isEqualTo [] }) then {
            deleteGroup _group;
            _groups deleteAt _index;
        };
    };
};
