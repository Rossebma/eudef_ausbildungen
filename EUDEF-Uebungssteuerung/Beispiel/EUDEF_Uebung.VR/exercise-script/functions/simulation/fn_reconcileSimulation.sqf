/*
 * Vergleicht alle Sperrgründe gemeinsam. Gibt nur selbst deaktivierte Objekte frei.
 * Parameter: keine
 * Rückgabe: nichts
 * Ausführung: Server beim Zonenabgleich, unscheduled
 */
if (!isServer || { isNil "_exAuthorized" }) exitWith {};
private _blocked = (call EUDEF_EX_fnc_getZones) select { (_x get "state") != "running" };
private _frozen = localNamespace getVariable "EUDEF_EX_frozen";
if (_blocked isEqualTo [] && { _frozen isEqualTo [] }) exitWith {};
private _wanted = [];
if (_blocked isNotEqualTo []) then {
    {
        if (([_x, _blocked] call EUDEF_EX_fnc_getEntityZones) isNotEqualTo []) then {
            _wanted pushBack _x;
        };
    } forEach (call EUDEF_EX_fnc_collectEntities);
};

// Die Liste ist zugleich der Nachweis, dass die Simulation vorher an war.
// Bereits anderweitig deaktivierte KI wird niemals in diese Liste aufgenommen.
{
    if (!isNull _x) then { _x enableSimulationGlobal true };
} forEach (_frozen - _wanted);
private _retained = _frozen arrayIntersect _wanted;
{
    if (simulationEnabled _x) then {
        _x enableSimulationGlobal false;
        _retained pushBackUnique _x;
    };
} forEach _wanted;
localNamespace setVariable ["EUDEF_EX_frozen", _retained];
