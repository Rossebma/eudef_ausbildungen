/*
 * Zeigt eine lesbare Rückmeldung in der Fußzeile. Lange Texte bleiben als Tooltip verfügbar.
 * Parameter: 0: UI <HASHMAP>, 1: Text <STRING>, 2: Fehler <BOOL>, Standard false
 * Rückgabe: nichts
 * Ausführung: Client, lokal und unscheduled
 */
disableSerialization;
params ["_ui", "_message", ["_error", false]];
private _label = (_ui get "widgets") get "message";
_label ctrlSetText _message;
_label ctrlSetTooltip _message;
_label ctrlSetTextColor (if (_error) then { [1, 0.57, 0.46, 1] } else { _ui get "mint" });
