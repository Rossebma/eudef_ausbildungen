/*
 * Erzeugt einen unabhängigen, unverletzten Entwurf oder setzt einen vorhandenen zurück.
 * Parameter: 0: optional bisheriger Entwurf <HASHMAP> für Reset am selben Objekt
 * Rückgabe: HASHMAP, noch keine KI
 * Ausführung: lokal auf jeder Maschine, synchron
 */
params [["_config", createHashMap, [createHashMap]]];
private _settings = localNamespace getVariable "EUDEF_PG_settings";
private _parts = ["head", "body", "leftarm", "rightarm", "leftleg", "rightleg"];
private _wounds = createHashMap;
{ _wounds set [_x, []] } forEach _parts;

{ _config deleteAt _x } forEach keys _config;
{
    _config set _x;
} forEach [
    ["class", _settings get "patientClass"], ["name", ""], ["status", "custom"],
    ["wounds", _wounds], ["fractures", []], ["pain", 0],
    ["bloodVolume", 6], ["bloodType", ""], ["bloodFloor", _settings get "bloodFloor"],
    ["unconscious", false], ["rhythm", 0], ["spo2", 0],
    ["obstruction", false], ["occluded", false],
    ["pneumothorax", 0], ["hemothorax", false], ["tension", false]
];
_config
