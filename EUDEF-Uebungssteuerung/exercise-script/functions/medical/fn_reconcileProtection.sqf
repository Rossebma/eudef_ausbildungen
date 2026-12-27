/*
 * Gleicht den lokalen Spieler mit dem bestätigten Serverstand ab und erhält vorbestehenden Schutz.
 * Parameter: keine
 * Rückgabe: nichts
 * Ausführung: Spielclient inklusive Host, unscheduled
 */
if (!hasInterface) exitWith {};
private _saved = localNamespace getVariable ["EUDEF_EX_protected", []];
private _need = false;
if (alive player && { local player }) then {
    private _zones = [player] call EUDEF_EX_fnc_getEntityZones;
    _need = _zones findIf { (_x get "protect") && { (_x get "state") in ["paused","resuming"] } } >= 0;
};

// isDamageAllowed ist nur auf der Maschine des Eigentümers aussagekräftig.
if (_saved isNotEqualTo []) then {
    _saved params ["_previous", "_allowed"];
    if (!_need || { _previous != player }) then {
        if (!isNull _previous && { local _previous }) then { _previous allowDamage _allowed };
        localNamespace setVariable ["EUDEF_EX_protected", []];
        _saved = [];
    };
};
if (_need && { _saved isEqualTo [] }) then {
    localNamespace setVariable ["EUDEF_EX_protected", [player, isDamageAllowed player]];
    player allowDamage false;
};
