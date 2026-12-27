/* EUDEF | Arma 3 | Eden-Einzelspielervorschau
   Am gewuenschten Turmplatz lokal: [] execVM "editor\Fahrzeugkarte.sqf";
   Ersetzt Text in der Zwischenablage. Aendert weder Fahrzeug noch Magazine. */
if (!hasInterface || isMultiplayer) exitWith { hint "Nur in der lokalen Einzelspielervorschau." };
private _veh = vehicle player;
if (_veh isEqualTo player) exitWith { hint "Zuerst auf einem Turmplatz einsteigen." };
private _crew = fullCrew [_veh, "", false];
private _i = _crew findIf { (_x select 0) isEqualTo player };
if (_i < 0) exitWith { hint "Kein zugeordneter Sitz gefunden." };
private _entry = _crew select _i;
private _path = _entry select 3;
if (_path isEqualTo [] || { _entry select 4 } || { driver _veh isEqualTo player }) exitWith {
    hint "Bitte eine Waffenstation statt Fahrerplatz oder Schiessluke waehlen.";
};
private _display = {
    params ["_branch","_class"];
    private _title = getText (configFile >> _branch >> _class >> "displayName");
    if (_title isEqualTo "") exitWith { _class };
    format ["%1 (%2)",_title,_class]
};
private _out = [
    "EUDEF | Fahrzeugkarte | Bestandsaufnahme",
    ["CfgVehicles",typeOf _veh] call _display,
    format ["Rolle %1 | Turmpfad %2 | Karte %3", _entry select 1, _path, worldName],
    "", "Waffen am Turm"
];
{ _out pushBack (["CfgWeapons",_x] call _display) } forEach (_veh weaponsTurret _path);
_out append ["","Klasse | vorhandene Magazine inkl. leere | Restschuss gesamt inkl. geladen"];
private _stock = (magazinesAllTurrets _veh) select { (_x select 1) isEqualTo _path };
private _classes = [];
{ _classes pushBackUnique (_x select 0) } forEach _stock;
{
    private _kind = _x;
    private _rounds = 0;
    private _rows = _stock select { (_x select 0) isEqualTo _kind };
    { _rounds = _rounds + (_x select 2) } forEach _rows;
    _out pushBack format ["%1 | %2 | %3", ["CfgMagazines",_kind] call _display, count _rows, _rounds];
} forEach _classes;
if (_classes isEqualTo []) then { _out pushBack "Keine Turmmagazine gemeldet." };
copyToClipboard (_out joinString (toString [13,10]));
hint format ["Turm %1 ausgelesen. %2 Magazinklassen. Text aus Zwischenablage in Editor einfuegen.",_path,count _classes];
