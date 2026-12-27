/*
 * Erlaubt nur die zum Ausgangszustand passende Aktion. Der Timer gehört der Zone.
 * Parameter: 0: Serverzone <HASHMAP>, 1: Aktion <STRING>
 * Rückgabe: STRING, leer bei Erfolg
 * Ausführung: Server innerhalb des autorisierten Auftrags oder Timers, unscheduled
 */
params ["_zone", "_action"];
if (!isServer || { isNil "_exAuthorized" } || { canSuspend }) exitWith { "Keine Freigabe." };
private _now = call EUDEF_EX_fnc_now;
private _state = _zone get "state";
private _next = switch (_action) do {
    case "start": { ["", "starting"] select (_state in ["ready","ended"]) };
    case "cancel": { ["", "ready"] select (_state == "starting") };
    case "pause": { ["", "paused"] select (_state in ["running","resuming"]) };
    case "resume": { ["", "resuming"] select (_state == "paused") };
    case "end": { ["", "ended"] select (_state in ["starting","running","paused","resuming"]) };
    case "elapsed": {
        ["", "running"] select (_state in ["starting","resuming"] && { _now >= (_zone get "deadline") })
    };
    default { "" };
};
if (_next == "") exitWith { "Aktion in diesem Zustand nicht möglich." };
private _until = if (_next in ["starting","resuming"]) then { _now + (_zone get "duration") } else { 0 };
_zone set ["state", _next];
_zone set ["changed", _now];
_zone set ["deadline", _until];
_zone set ["revision", (_zone get "revision") + 1];
""
