/*
 * Bestimmt die Zonen einer Einheit oder Position. Höhe und Mittelpunkt beziehen sich auf ASL.
 * Parameter: 0: Objekt oder ASL-Position, 1: optionale Zonenliste <ARRAY>
 * Rückgabe: ARRAY der zutreffenden Zonen
 * Ausführung: alle Maschinen, synchron
 */
params ["_entity", ["_zones", call EUDEF_EX_fnc_getZones]];
private _pos = if (_entity isEqualType []) then { _entity } else { getPosASL (vehicle _entity) };
_zones select {
    (_x get "area") params ["_center", "_axisA", "_axisB", "_angle", "_rectangle", ["_height", -1]];
    (_height <= 0 || { abs ((_pos select 2) - (_center select 2)) <= _height }) &&
        { _pos inArea [_center, _axisA, _axisB, _angle, _rectangle] }
}
