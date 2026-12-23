/*
 * Legt die Liste der Servereinträge und die Details der ausgewählten KI an.
 * Parameter: 0: UI <HASHMAP>
 * Rückgabe: nichts
 * Ausführung: Client, lokal und unscheduled
 */
disableSerialization;
params ["_ui"];
[_ui, "manage", "listPane", "panel", [24, 145, 700, 515]] call EUDEF_PG_fnc_uiControl;
[_ui, "manage", "listTitle", "heading", [42, 159, 653, 30], "PATIENTEN DER ABLAGE", 19] call EUDEF_PG_fnc_uiControl;
[_ui, "manage", "patients", "list", [44, 202, 660, 436], [], 22] call EUDEF_PG_fnc_uiControl;
[_ui, "manage", "detailPane", "panel", [740, 145, 436, 515]] call EUDEF_PG_fnc_uiControl;
[_ui, "manage", "detailTitle", "heading", [758, 159, 397, 30], "AUSWAHL", 19] call EUDEF_PG_fnc_uiControl;
[_ui, "manage", "patientName", "text", [758, 212, 395, 45], "", 28] call EUDEF_PG_fnc_uiControl;
[_ui, "manage", "patientSlot", "text", [758, 272, 395, 34]] call EUDEF_PG_fnc_uiControl;
[_ui, "manage", "patientStatus", "text", [758, 311, 395, 34]] call EUDEF_PG_fnc_uiControl;
[_ui, "manage", "patientHint", "sub", [758, 384, 395, 34], "Auch verlegte KI bleibt dieser Ablage", 19] call EUDEF_PG_fnc_uiControl;
[_ui, "manage", "patientHint2", "sub", [758, 410, 395, 34], "zugeordnet und wird mitgelöscht.", 19] call EUDEF_PG_fnc_uiControl;
[_ui, "manage", "delete", "button", [760, 518, 396, 44], "Auswahl löschen"] call EUDEF_PG_fnc_uiControl;
private _clear = [_ui, "manage", "clear", "button", [760, 588, 396, 44], "Alle an dieser Ablage löschen"] call EUDEF_PG_fnc_uiControl;
_clear ctrlSetBackgroundColor (_ui get "danger");
