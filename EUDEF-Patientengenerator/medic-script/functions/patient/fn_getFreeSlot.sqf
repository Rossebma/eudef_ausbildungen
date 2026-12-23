/*
 * Sucht innerhalb des gerichteten Rasters nach freiem Boden und Kopffreiheit.
 * Parameter: 0: Ablage-ID <NUMBER>, 1: Anker <OBJECT>
 * Rückgabe: ARRAY [Platznummer ab 1, PositionASL] oder []
 * Ausführung: Server, unscheduled innerhalb der Reservierung
 */
params ["_areaId", "_anchor"];
private _settings = localNamespace getVariable "EUDEF_PG_settings";
private _spacing = _settings get "spacing";
private _columns = _settings get "columns";
private _capacity = _settings get "capacity";
private _records = localNamespace getVariable "EUDEF_PG_records";
private _taken = (_records select { (_x select 1) == _areaId }) apply { _x select 2 };
private _origin = getPosASL _anchor;
private _direction = getDir _anchor;

private _checkGround = {
    params ["_center"];
    // Nur einen Boden nahe der Ankerhöhe akzeptieren, nie ein fremdes Stockwerk.
    private _hits = lineIntersectsSurfaces [
        _center vectorAdd [0, 0, 1], _center vectorAdd [0, 0, -1.5],
        objNull, objNull, true, 1, "GEOM", "NONE"
    ];
    if (_hits isEqualTo []) exitWith { [] };
    (_hits select 0) params ["_ground", "_normal", "_surface"];
    if ((_normal select 2) < 0.85 || { (_ground select 2) < 0 && { surfaceIsWater _ground } }) exitWith { [] };
    if (!isNull _surface && { _surface isKindOf "AllVehicles" }) exitWith { [] };
    if (((ASLToATL _ground) nearEntities [["CAManBase", "LandVehicle", "Air", "Ship"], 1.25]) isNotEqualTo []) exitWith { [] };

    // Prüfe die Mitte und vier Punkte am Rand des Körpervolumens.
    private _blocked = [[0,0,0], [0.35,0,0], [-0.35,0,0], [0,0.35,0], [0,-0.35,0]] findIf {
        private _base = _ground vectorAdd _x;
        lineIntersects [_base vectorAdd [0,0,0.18], _base vectorAdd [0,0,1.95]]
    };
    if (_blocked >= 0) exitWith { [] };
    _ground vectorAdd [0,0,0.05]
};

private _result = [];
for "_index" from 0 to (_capacity - 1) do {
    if !((_index + 1) in _taken) then {
        private _right = ((_index mod _columns) - ((_columns - 1) / 2)) * _spacing;
        private _forward = (1 + floor (_index / _columns)) * _spacing;
        private _center = _origin vectorAdd [
            _right * cos _direction + _forward * sin _direction,
            _forward * cos _direction - _right * sin _direction,
            0
        ];
        private _position = [_center] call _checkGround;
        if (_position isNotEqualTo []) then { _result = [_index + 1, _position] };
    };
    if (_result isNotEqualTo []) exitWith {};
};
_result
