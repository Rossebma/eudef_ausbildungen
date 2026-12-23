/*
 * Löscht nur eigene KI aus der angegebenen Ablage, auch bei Verladung.
 * Parameter: 0: Ablage-ID <NUMBER>, 1: Patienten-ID <NUMBER>, 0 für alle
 * Rückgabe: ARRAY [Erfolg, Meldung, Anzahl]
 * Ausführung: Server, unscheduled innerhalb serverRequest
 */
params ["_areaId", "_id"];
if (!isServer || { canSuspend } || { isNil "_pgAuthorized" }) exitWith { [false, "Ungültiger Aufruf.", 0] };
private _records = localNamespace getVariable "EUDEF_PG_records";
private _removed = 0;
for "_index" from ((count _records) - 1) to 0 step -1 do {
    (_records select _index) params ["_patientId", "_area", "_slot", "_unit"];
    if (_area == _areaId && { _id == 0 || { _patientId == _id } }) then {
        if (!isNull _unit && { !isPlayer _unit } && { (_unit getVariable ["EUDEF_PG_id", -1]) == _patientId }) then {
            if (isNull objectParent _unit) then {
                deleteVehicle _unit;
            } else {
                (objectParent _unit) deleteVehicleCrew _unit;
            };
            _removed = _removed + 1;
        };
        _records deleteAt _index;
    };
};
call EUDEF_PG_fnc_syncPatients;
if (_id > 0 && { _removed == 0 }) exitWith { [false, "Patient nicht in dieser Ablage.", 0] };
[true, format ["%1 Patienten entfernt.", _removed], _removed]
