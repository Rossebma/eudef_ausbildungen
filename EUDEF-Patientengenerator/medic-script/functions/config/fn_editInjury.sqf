/*
 * Ändert die Wundliste im lokalen Entwurf. Die vollständige Prüfung erfolgt vor dem Spawn.
 * Parameter: 0: Entwurf, 1: Körperteil, 2: add/edit/remove/clear, 3: Wundarray, 4: Index ab 0
 * Rückgabe: BOOL, false bei ungültiger Operation oder ungültigem Index
 * Ausführung: alle Maschinen, synchron
 */
params [
    ["_config", createHashMap, [createHashMap]], ["_part", "", [""]],
    ["_action", "", [""]], ["_injury", [], [[]]], ["_index", -1, [0]]
];
private _wounds = _config getOrDefault ["wounds", createHashMap];
if !(_wounds isEqualType createHashMap && { _part in _wounds }) exitWith { false };
private _list = _wounds get _part;
if (_action in ["edit", "remove"] && {
    !finite _index || { _index < 0 } || { floor _index != _index } || { _index >= count _list }
}) exitWith { false };
if (_action in ["edit", "add"] && { !(_injury isEqualTypeParams ["",0,0,0]) || { count _injury != 4 } }) exitWith { false };
switch (_action) do {
    case "add": { _list pushBack (+_injury); true };
    case "edit": { _list set [_index, +_injury]; true };
    case "remove": { _list deleteAt _index; true };
    case "clear": { _list resize 0; true };
    default { false };
}
