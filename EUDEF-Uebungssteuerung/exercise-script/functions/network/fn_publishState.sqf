/*
 * Veröffentlicht bei Änderungen eine sortierte Kopie. Ein JIP-Schlüssel ersetzt alte Zustände.
 * Parameter: keine
 * Rückgabe: nichts
 * Ausführung: Server, unscheduled
 */
if (!isServer || { isNil "_exAuthorized" }) exitWith {};
private _zones = localNamespace getVariable "EUDEF_EX_zones";
private _ids = keys _zones;
_ids sort true;
private _view = _ids apply { +(_zones get _x) };
localNamespace setVariable ["EUDEF_EX_view", _view];
if (isMultiplayer) then {
    [_view] remoteExecCall ["EUDEF_EX_fnc_receiveState", -2, "EUDEF_EX_snapshot"];
};
