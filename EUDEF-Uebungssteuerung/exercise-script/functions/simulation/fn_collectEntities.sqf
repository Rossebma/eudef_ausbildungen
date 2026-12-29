/*
 * Sammelt alle lebenden KI-Soldaten und ihre Fahrzeuge ungeachtet der Fraktion.
 * Parameter: keine
 * Rückgabe: ARRAY von Objekten, jedes Objekt höchstens einmal
 * Ausführung: Server, synchron
 */
private _entities = [];
private _vehicles = [];
{
    if (!alive _x || { isPlayer _x } || { _x isKindOf "HeadlessClient_F" }) then { continue };
    _entities pushBack _x;
    private _vehicle = vehicle _x;
    if (_vehicle != _x) then { _vehicles pushBackUnique _vehicle };
} forEach (entities "CAManBase");

// Die KI-Besatzung bleibt erfasst. Fahrzeuge mit Spielern oder einer
// menschlichen Fernsteuerung dürfen dabei nicht selbst blockiert werden.
{
    if (!alive _x || { (crew _x) findIf { isPlayer _x } >= 0 }) then { continue };
    if (unitIsUAV _x && { !isNull ((UAVControl _x) select 0) }) then { continue };
    _entities pushBack _x;
} forEach _vehicles;
_entities
