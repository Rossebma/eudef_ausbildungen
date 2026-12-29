/*
 * Überwacht ausschließlich registrierte, lebende KI auf der jeweils lokalen Maschine.
 * Parameter: 0: PFH-Daten und 1: CBA-Handle, beide ungenutzt
 * Rückgabe: nichts
 * Ausführung: CBA-PFH, unscheduled, einmal je Maschine
 */
if (isRemoteExecuted) exitWith {};
if (isServer) then { call EUDEF_PG_fnc_cleanupPatients };
private _settings = localNamespace getVariable "EUDEF_PG_settings";
private _records = if (isServer) then {
    localNamespace getVariable "EUDEF_PG_records"
} else {
    (missionNamespace getVariable ["EUDEF_PG_snapshot", [[], []]]) select 1
};

{
    _x params ["_id", "_area", "_slot", "_unit"];
    if (alive _unit && { local _unit } && { !isPlayer _unit } &&
        { (_unit getVariable ["EUDEF_PG_id", -1]) == _id }) then {
        // Medizinische Hilfsfunktionen nur für den registrierten Patienten freigeben.
        private _pgAuthorized = true;
        // Auch nach einem Wechsel der Lokalität und einem KAT-FullHeal.
        _unit setVariable ["ace_medical_ai_lastSuppressed", CBA_missionTime + 60];
        if (_unit getVariable ["kat_vitals_simpleMedical", false]) then {
            _unit setVariable ["kat_vitals_simpleMedical", false, true];
        };

        // Die Blutungsrate muss auch bei ausgeschalteter Volumenuntergrenze stimmen.
        if ((_unit getVariable ["ace_medical_woundBleeding", 0]) > 0) then {
            [_unit, _id, _settings get "debug"] call EUDEF_PG_fnc_checkWoundBleeding;
        };

        if (_settings get "protectBlood") then {
            private _floor = _unit getVariable ["EUDEF_PG_floor", _settings get "bloodFloor"];
            private _fluid = _unit getVariable ["kat_circulation_bodyFluid", [2700,3300,500,10000,6000]];
            if ((_fluid select 4) < _floor * 1000) then {
                [_unit, _floor] call EUDEF_PG_fnc_setBloodVolume;
            };
        };

        // ACE verwaltet den Timer nur beim lokalen Eigentümer und löscht
        // ihn nach Reanimation. Hier weder Puls noch Rhythmus zurücksetzen.
        if (_settings get "protectArrest" && { _unit getVariable ["ace_medical_inCardiacArrest", false] }) then {
            private _timer = "ace_medical_statemachine_cardiacArrestTimeLeft";
            private _reserve = _settings get "arrestReserve";
            if ((_unit getVariable [_timer, _reserve]) < _reserve) then {
                _unit setVariable [_timer, _reserve];
            };
        };

        if (_settings get "protectOxygen" && { missionNamespace getVariable ["kat_breathing_SpO2_dieActive", false] }) then {
            private _limit = (kat_breathing_SpO2_dieValue + (_settings get "oxygenMargin")) min 99;
            private _gas = _unit getVariable ["kat_circulation_bloodGas", [40,90,0.96,24,7.4,37]];
            if ((_gas select 2) * 100 < _limit) then {
                [_unit, _limit] call EUDEF_PG_fnc_setOxygen;
            };
        };
    };
} forEach _records;
