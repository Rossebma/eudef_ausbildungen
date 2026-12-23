/*
 * Aktiviert Erkennung, ACE-Interaktionen und genau einen Monitor pro Maschine.
 * Parameter: 0: Phase <STRING>, 1: JIP <BOOL>, beide ungenutzt
 * Rückgabe: nichts
 * Ausführung: alle Maschinen, postInit oder lokaler Wiederaufruf
 */
if (localNamespace getVariable ["EUDEF_PG_ready", false]) exitWith {};
private _error = call EUDEF_PG_fnc_checkDependencies;
if (_error != "") exitWith {
    diag_log format ["[EUDEF_PG][ERROR][postInit] %1", _error];
};

if (isServer) then {
    localNamespace setVariable ["EUDEF_PG_areas", call EUDEF_PG_fnc_findPatientAreas];
    // Jede Verbindung zählt ihre Anfragen ab 1. Nach einem Disconnect darf
    // eine später wiedervergebene Owner-ID keine alten Ergebnisse erben.
    addMissionEventHandler ["PlayerDisconnected", {
        params ["", "", "", "", "_owner"];
        if (_owner > 2) then {
            (localNamespace getVariable "EUDEF_PG_lastRequests") deleteAt _owner;
        };
    }];
    call EUDEF_PG_fnc_syncPatients;
};

localNamespace setVariable ["EUDEF_PG_ready", true];
if (hasInterface) then {
    // ACE schließt zuerst sein eigenes Menü. Erst danach erhält unser Fenster den Fokus.
    ["EUDEF_PG_terminalOpened", {
        [EUDEF_PG_fnc_uiOpen, _this] call CBA_fnc_execNextFrame;
    }] call CBA_fnc_addEventHandler;
    {
        [_x] call EUDEF_PG_fnc_registerTerminal;
    } forEach +(localNamespace getVariable "EUDEF_PG_terminals");
};

// Auch ein späterer KI-Eigentümer muss den Schutz lokal fortsetzen können.
private _settings = localNamespace getVariable "EUDEF_PG_settings";
private _handle = [EUDEF_PG_fnc_monitorPatients, _settings get "monitorInterval"] call CBA_fnc_addPerFrameHandler;
localNamespace setVariable ["EUDEF_PG_monitor", _handle];
