/*
 * Erzeugt einen einzelnen Patienten. Reservierung und Rollback bleiben serverlokal.
 * Parameter: 0: Ablage-ID <NUMBER>, 1: Anker <OBJECT>, 2: Patientenentwurf <HASHMAP>
 * Rückgabe: ARRAY [Erfolg, Meldung, Patienten-ID oder 0]
 * Ausführung: Server, unscheduled innerhalb serverRequest
 */
params ["_areaId", "_anchor", "_config"];
if (!isServer || { canSuspend } || { isNil "_pgAuthorized" }) exitWith { [false, "Ungültiger Aufruf.", 0] };
private _error = [_config] call EUDEF_PG_fnc_validateConfig;
if (_error != "") exitWith { [false, _error, 0] };
if !(missionNamespace getVariable ["ace_common_settingsInitFinished", false]) exitWith {
    [false, "ACE initialisiert noch.", 0]
};

call EUDEF_PG_fnc_cleanupPatients;
private _slot = [_areaId, _anchor] call EUDEF_PG_fnc_getFreeSlot;
if (_slot isEqualTo []) exitWith { [false, "Ablage voll oder alle freien Positionen blockiert.", 0] };
_slot params ["_number", "_position"];
private _records = localNamespace getVariable "EUDEF_PG_records";
private _id = (localNamespace getVariable "EUDEF_PG_sequence") + 1;
localNamespace setVariable ["EUDEF_PG_sequence", _id];
private _record = [_id, _areaId, _number, objNull, _config get "status", _config get "name"];
_records pushBack _record;

// Die eigene Gruppe verhindert, dass fremde Sanitäter derselben Gruppe eingreifen.
private _group = createGroup [civilian, true];
private _patient = objNull;
private _failure = call {
    if (isNull _group) exitWith { "Keine freie KI-Gruppe." };
    // Separat merken, damit auch nach externer Löschung der KI nur die
    // ursprünglich hier erzeugte Gruppe zur Bereinigung infrage kommt.
    (localNamespace getVariable "EUDEF_PG_groups") pushBack _group;
    _patient = _group createUnit [_config get "class", ASLToATL _position, [], 0, "CAN_COLLIDE"];
    if (isNull _patient || { !local _patient }) exitWith { "KI konnte nicht lokal erstellt werden." };
    _record set [3, _patient];
    _patient setVariable ["EUDEF_PG_id", _id, true];
    _patient setPosASL _position;
    _patient setDir (getDir _anchor);
    _patient disableAI "PATH";
    _patient disableAI "AUTOCOMBAT";
    _patient allowFleeing 0;
    removeAllWeapons _patient;
    // setName liefert im Multiplayer keinen gemeinsamen Anzeigenamen.
    // In der Verwaltung sehen deshalb auch Nachzügler den Namen aus dem Register.
    if ((_record select 5) == "") then {
        _record set [5, name _patient];
    } else {
        if (!isMultiplayer) then { _patient setName (_record select 5) };
    };

    [_patient, _config] call EUDEF_PG_fnc_protectPatient;
    [_patient, _config] call EUDEF_PG_fnc_applyMedicalConfig
};
if (isNil "_failure") then { _failure = "Medizinische Initialisierung abgebrochen." };
if (_failure != "" || { !alive _patient }) exitWith {
    if (_failure == "") then { _failure = "KI bei Initialisierung gestorben." };
    if (!isNull _patient) then { deleteVehicle _patient };
    if (!isNull _group && { units _group isEqualTo [] }) then { deleteGroup _group };
    private _index = _records findIf { (_x select 0) == _id };
    if (_index >= 0) then { _records deleteAt _index };
    diag_log format ["[EUDEF_PG][ERROR][createPatient] Ablage=%1 ID=%2 Grund=%3", _areaId, _id, _failure];
    [false, _failure, 0]
};

call EUDEF_PG_fnc_syncPatients;
[true, format ["Patient %1 auf Platz %2 erstellt.", _id, _number], _id]
