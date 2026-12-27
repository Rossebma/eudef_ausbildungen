/*
 * Erstellt pro Bedienobjekt und Client zwei gegensätzliche Vanilla-Aktionen.
 * Parameter: 0: Terminal <OBJECT>
 * Rückgabe: nichts
 * Ausführung: Spielclient, unscheduled
 */
params ["_terminal"];
if (!hasInterface || { isNull _terminal } || { _terminal getVariable ["EUDEF_EX_added", false] }) exitWith {};
private _range = (localNamespace getVariable "EUDEF_EX_settings") get "range";
{
    _x params ["_label", "_operation", "_hasRole"];
    private _condition = format [
        "alive _target && {alive _this} && {!( _this getVariable ['ACE_isUnconscious',false])} && {([] call EUDEF_EX_fnc_isInstructor) isEqualTo %1}",
        _hasRole
    ];
    _terminal addAction [
        _label,
        {
            params ["_target", "", "", "_operation"];
            [_operation, 0, 0, false, _target] call EUDEF_EX_fnc_request;
        },
        _operation, 2, false, true, "", _condition, _range
    ];
} forEach [
    ["Ausbilderfunktion übernehmen", "take", false],
    ["Ausbilderfunktion abgeben", "release", true]
];
_terminal setVariable ["EUDEF_EX_added", true];
