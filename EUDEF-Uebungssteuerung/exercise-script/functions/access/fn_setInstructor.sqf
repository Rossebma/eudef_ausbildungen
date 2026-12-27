/*
 * Erteilt oder entzieht die missionsweite Rolle nur am registrierten Bedienobjekt.
 * Parameter: 0: Spieler, 1: Verbindung, 2: Terminal, 3: übernehmen <BOOL>
 * Rückgabe: STRING, leer bei Erfolg
 * Ausführung: Server, unscheduled
 */
params ["_actor", "_sender", "_terminal", "_take"];
if (!isServer || { isNil "_exAuthorized" }) exitWith { "Keine Freigabe." };
private _range = (localNamespace getVariable "EUDEF_EX_settings") get "range";
if (isNull _terminal || { !alive _terminal } ||
    { !(_terminal in (localNamespace getVariable "EUDEF_EX_terminals")) } ||
    { _actor distance _terminal > _range + 0.5 }) exitWith { "Ungültiges Bedienobjekt oder zu weit entfernt." };
private _roles = localNamespace getVariable "EUDEF_EX_instructors";
if (_take) then {
    _roles set [_sender, getPlayerUID _actor];
} else {
    _roles deleteAt _sender;
};
""
