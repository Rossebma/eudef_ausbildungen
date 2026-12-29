/*
 * Validiert Zonenoptionen. Ein laufender Countdown behält seine Endzeit.
 * Parameter: 0: Serverzone, 1: Schlüssel, 2: neuer Wert
 * Rückgabe: STRING, leer bei Erfolg
 * Ausführung: Server, unscheduled
 */
params ["_zone", "_key", "_value"];
if (!isServer || { isNil "_exAuthorized" } || { canSuspend }) exitWith { "Keine Freigabe." };
private _ok = switch (_key) do {
    case "duration": { _value in (localNamespace getVariable "EUDEF_EX_durations") };
    case "protect": { _value isEqualType true };
    default { false };
};
if (!_ok) exitWith { "Ungültige Einstellung." };
_zone set [_key, _value];
_zone set ["revision", (_zone get "revision") + 1];
""
