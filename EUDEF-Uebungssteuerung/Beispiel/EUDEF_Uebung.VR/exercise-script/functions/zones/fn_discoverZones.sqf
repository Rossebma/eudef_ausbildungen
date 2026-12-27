/*
 * Findet benannte Eden-Trigger. Numerische Kollisionen werden komplett verworfen.
 * Parameter: keine
 * Rückgabe: nichts
 * Ausführung: Server beim Start, unscheduled
 */
if (!isServer || { isRemoteExecuted }) exitWith {};
private _settings = localNamespace getVariable "EUDEF_EX_settings";
private _prefix = toLower (_settings get "prefix");
private _triggers = localNamespace getVariable "EUDEF_EX_triggers";
private _zones = localNamespace getVariable "EUDEF_EX_zones";
private _seen = [];
{
    private _key = _x;
    if ((toLower _key) find _prefix != 0) then { continue };
    private _suffix = _key select [count _prefix];
    private _trigger = missionNamespace getVariable [_key, objNull];
    if (_suffix == "" || { (_suffix splitString "0123456789") isNotEqualTo [] } ||
        { !(_trigger isEqualType objNull) } || { isNull _trigger } ||
        { !(_trigger isKindOf "EmptyDetector") }) then {
        diag_log format ["[EUDEF_EX][discoverZones] Ungültiger Trigger %1", _key];
        continue
    };
    private _id = parseNumber _suffix;
    private _area = triggerArea _trigger;
    if (_id < 1 || { _id > 999999 } || { (_area select 0) <= 0 } || { (_area select 1) <= 0 }) then {
        diag_log format ["[EUDEF_EX][discoverZones] Ungültige Nummer oder Fläche %1", _key];
        continue
    };
    if (_id in _seen) then {
        _triggers deleteAt _id;
        _zones deleteAt _id;
        diag_log format ["[EUDEF_EX][discoverZones] Mehrdeutige Zone %1 ausgelassen", _id];
        continue
    };
    _seen pushBack _id;
    private _label = format ["Zone %1", _id];
    private _name = (_settings get "names") getOrDefault [_id, ""];
    if (_name isEqualType "" && { _name != "" } && { (toArray _name) findIf { _x in [60, 62] } < 0 }) then {
        _label = _label + " – " + (_name select [0, 40]);
    };
    _triggers set [_id, _trigger];
    // Nur Geometrie veröffentlichen. Eden-Trigger können auf jedem Client lokale Objekte sein.
    _zones set [_id, createHashMapFromArray [
        ["id", _id], ["label", _label], ["area", [getPosASL _trigger] + _area],
        ["state", "ready"], ["revision", 0], ["deadline", 0], ["changed", -100],
        ["duration", _settings get "countdown"], ["protect", _settings get "protection"]
    ]];
} forEach allVariables missionNamespace;
diag_log format ["[EUDEF_EX][discoverZones] Zonen %1", keys _zones];
