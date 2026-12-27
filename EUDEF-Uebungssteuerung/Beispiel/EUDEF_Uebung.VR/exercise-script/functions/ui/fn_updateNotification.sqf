/*
 * Priorisiert gleichzeitige Meldungen im Aufenthaltsbereich. Der Server erteilt die Freigabe.
 * Parameter: keine
 * Rückgabe: nichts
 * Ausführung: Spielclient, unscheduled
 */
if (!hasInterface) exitWith {};
if (!alive player) exitWith { [] call EUDEF_EX_fnc_showNotification };
private _now = call EUDEF_EX_fnc_now;
private _duration = (localNamespace getVariable "EUDEF_EX_settings") get "notice";
private _priority = 0;
private _notice = [];
private _paused = [];
{
    private _zone = _x;
    private _state = _zone get "state";
    private _label = _zone get "label";
    if (_state == "paused") then { _paused pushBack str (_zone get "id") };
    if (_state in ["starting","resuming"] && { _priority < 2 }) then {
        private _remaining = (ceil ((_zone get "deadline") - _now)) max 0;
        private _text = ["ÜBUNGSBEGINN", "ÜBUNGSFORTSETZUNG"] select (_state == "resuming");
        private _time = if (_remaining == 0) then { "Freigabe abwarten" } else { format ["in %1 s", _remaining] };
        _notice = [_text, _label + " – " + _time, [0.56,0.28,0.015,0.97]];
        _priority = 2;
    };
    if (_priority < 2 && { _now - (_zone get "changed") < _duration }) then {
        if (_state == "ended") then {
            _notice = ["ÜBUNGSENDE", _label + " – Feuer einstellen", [0.18,0.24,0.31,0.97]];
            _priority = 1;
        };
        if (_state == "running" && { _priority == 0 }) then {
            _notice = ["ÜBUNG LÄUFT", _label, [0.045,0.36,0.19,0.97]];
            _priority = 1;
        };
    };
} forEach ([player] call EUDEF_EX_fnc_getEntityZones);
if (_paused isNotEqualTo []) then {
    private _names = if (count _paused == 1) then { "Zone " + (_paused select 0) } else {
        "Zonen " + ((_paused select [0, 4]) joinString ", ") + ([""," …"] select (count _paused > 4))
    };
    _notice = ["ÜBUNGSUNTERBRECHUNG", _names + " – Feuer einstellen · Anweisungen abwarten", [0.63,0.035,0.025,0.98]];
};
_notice call EUDEF_EX_fnc_showNotification;
