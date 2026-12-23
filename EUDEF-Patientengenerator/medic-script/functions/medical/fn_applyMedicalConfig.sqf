/*
 * Wendet den Ausgangszustand genau einmal an. Schutz muss bereits aktiv sein.
 * Parameter: 0: neue KI <OBJECT>, 1: geprüfter Entwurf <HASHMAP>
 * Rückgabe: STRING, leer bei Erfolg
 * Ausführung: Server am lokalen Patienten, unscheduled
 */
params ["_patient", "_config"];
if (!local _patient || { !alive _patient } || { isNil "_pgAuthorized" }) exitWith { "Patient nicht lokal verfügbar." };

// ACE startet die Vitalberechnung sonst bei einem reinen KAT-Fall ggf. verspätet.
["ace_medical_activateMedical", [_patient]] call CBA_fnc_localEvent;
private _error = [_patient, _config] call EUDEF_PG_fnc_applyWounds;
if (_error != "") exitWith { _error };

private _rhythm = _config get "rhythm";
if (_rhythm > 0) then {
    // Entspricht kat_zeus/fnc_ui_changeCardiacState. Den Rhythmus zuerst setzen,
    // damit der KAT-Handler beim Eintritt keinen anderen Wert auswürfelt.
    _patient setVariable ["kat_circulation_cardiacArrestType", _rhythm, true];
    ["ace_medical_FatalVitals", [_patient]] call CBA_fnc_localEvent;
} else {
    if (_config get "unconscious" && { !(_patient getVariable ["ACE_isUnconscious", false]) }) then {
        [_patient, true, 30, false] call ace_medical_fnc_setUnconscious;
    };
};

[_patient, _config] call EUDEF_PG_fnc_applyKatState;
// Die API addiert Schmerz. Der Entwurf enthält dagegen einen absoluten Zielwert.
private _delta = (_config get "pain") - (_patient getVariable ["ace_medical_pain", 0]);
[_patient, _delta] call ace_medical_fnc_adjustPainLevel;
_patient setVariable ["ace_medical_pain", _patient getVariable ["ace_medical_pain", 0], true];
if (_rhythm > 0 && { !(_patient getVariable ["ace_medical_inCardiacArrest", false]) }) exitWith {
    "ACE hat den Kreislaufstillstand nicht übernommen."
};
if (_config get "unconscious" && { !(_patient getVariable ["ACE_isUnconscious", false]) }) exitWith {
    "ACE hat die Bewusstlosigkeit nicht übernommen."
};
""
