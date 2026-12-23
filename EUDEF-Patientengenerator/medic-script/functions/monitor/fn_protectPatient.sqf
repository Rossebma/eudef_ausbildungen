/*
 * Aktiviert individuellen Schutz vor Verletzungen. Quellen: kat_misc, kat_vitals und ACE stateMachine.hpp.
 * Parameter: 0: neue KI <OBJECT>, 1: geprüfter Entwurf <HASHMAP>
 * Rückgabe: nichts
 * Ausführung: lokaler Server, unscheduled vor den Wunden
 */
params ["_patient", "_config"];
if (!local _patient || { isNil "_pgAuthorized" }) exitWith {};
private _settings = localNamespace getVariable "EUDEF_PG_settings";
_patient setVariable ["kat_misc_PreventInstantAIDeath", _settings get "protectInstant", true];
_patient setVariable ["ace_medical_statemachine_AIUnconsciousness", true, true];
_patient setVariable ["kat_vitals_simpleMedical", false, true];

// ACE medical_ai/fnc_isSafe prüft den Zeitpunkt der letzten Unterdrückung.
// Der lokale Schutz verwehrt nur dieser KI den Übergang in die Selbstbehandlung.
_patient setVariable ["ace_medical_ai_lastSuppressed", CBA_missionTime + 60, true];

// Schwere Entwürfe dürfen durch den Schutz nicht sofort zusätzliches Blut erhalten.
private _floor = (_config get "bloodFloor") min (_config get "bloodVolume");
_patient setVariable ["EUDEF_PG_floor", _floor, true];
if (_settings get "protectOxygen") then {
    // Deckt den separaten KAT-Breathing-Handler ab. Die Vitals-Berechnung
    // prüft zusätzlich selbst die Sättigung, siehe monitorPatients.
    _patient setVariable ["ace_medical_deathBlocked", true, true];
};
