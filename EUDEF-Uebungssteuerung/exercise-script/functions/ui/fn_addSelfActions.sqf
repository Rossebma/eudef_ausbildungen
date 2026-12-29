/*
 * Registriert die Selbstinteraktion auf Klassenebene einmalig, auch für spätere Spielfiguren.
 * Parameter: keine
 * Rückgabe: nichts
 * Ausführung: Spielclient bei postInit, unscheduled
 */
if (!hasInterface || { localNamespace getVariable ["EUDEF_EX_menu", false] }) exitWith {};
private _root = [
    "EUDEF_EX_control", "Übungssteuerung", "", {},
    { [] call EUDEF_EX_fnc_isInstructor },
    EUDEF_EX_fnc_buildZoneActions
] call ace_interact_menu_fnc_createAction;
["CAManBase", 1, ["ACE_SelfActions"], _root, true] call ace_interact_menu_fnc_addActionToClass;
localNamespace setVariable ["EUDEF_EX_menu", true];
