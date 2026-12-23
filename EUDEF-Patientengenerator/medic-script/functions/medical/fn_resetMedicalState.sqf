/*
 * Fordert explizit eine ACE-Vollheilung an. Der Monitor ruft diese Funktion niemals auf.
 * Parameter: 0: Patienten-ID <NUMBER>
 * Rückgabe: BOOL, true bei angenommener Anforderung
 * Ausführung: Server, direkter lokaler Aufruf, synchron
 */
params [["_id", -1, [0]]];
if (!isServer || { isRemoteExecuted }) exitWith { false };
private _records = localNamespace getVariable ["EUDEF_PG_records", []];
private _index = _records findIf { (_x select 0) == _id };
if (_index < 0) exitWith { false };
private _patient = (_records select _index) select 3;
if (!alive _patient || { isPlayer _patient }) exitWith { false };
[_patient] call ace_medical_fnc_fullHeal;
true
