/*
 * Ein gemeinsamer Abgleich für alle Zonen. Timer ersetzen konkurrierende Warte-Skripte.
 * Parameter: 0: Zustand veröffentlichen <BOOL>, optional
 * Rückgabe: nichts
 * Ausführung: Server, unscheduled
 */
params [["_dirty", false, [true]]];
if (!isServer || { canSuspend } || { isRemoteExecuted && { isNil "_exAuthorized" } }) exitWith {};
private _zones = localNamespace getVariable "EUDEF_EX_zones";
private _triggers = localNamespace getVariable "EUDEF_EX_triggers";
private _now = call EUDEF_EX_fnc_now;
private _exAuthorized = true;
{
    private _trigger = _triggers get _x;
    if (isNull _trigger) then {
        _zones deleteAt _x;
        _triggers deleteAt _x;
        _dirty = true;
        continue
    };
    private _zone = _zones get _x;
    private _geometry = [getPosASL _trigger] + triggerArea _trigger;
    if (_geometry isNotEqualTo (_zone get "area")) then {
        _zone set ["area", _geometry];
        _zone set ["revision", (_zone get "revision") + 1];
        _dirty = true;
    };
    if ((_zone get "state") in ["starting","resuming"] && { _now >= (_zone get "deadline") }) then {
        [_zone, "elapsed"] call EUDEF_EX_fnc_setZoneState;
        _dirty = true;
    };
} forEach keys _zones;
if (_dirty) then { call EUDEF_EX_fnc_publishState };
call EUDEF_EX_fnc_reconcileSimulation;
call EUDEF_EX_fnc_finishHeals;
if (hasInterface) then { call EUDEF_EX_fnc_reconcileProtection };
