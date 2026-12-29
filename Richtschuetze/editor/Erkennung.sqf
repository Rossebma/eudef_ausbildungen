/* EUDEF | Arma 3 | CUP-Erkennungsrunde
   Lokale Eden-Einzelspielervorschau, freie VR-Flaeche, Figur zu Fuss.
   [] execVM "editor\Erkennung.sqf";
   Ein lokales, leeres Modell. Bedienung ueber das Mausradmenue am Spieler. */
if (!hasInterface || isMultiplayer) exitWith { hint "Nur in der lokalen Einzelspielervorschau." };
if (!(vehicle player isEqualTo player)) exitWith { hint "Bitte zuerst aussteigen." };
if (missionNamespace getVariable ["EUDEF_recActive",false]) exitWith { hint "Die Runde laeuft schon. Mausradmenue benutzen." };
private _pool = [
    ["CUP_O_T55_TK","T-55","5 grosse Laufraeder, Luecke hinter dem ersten."],
    ["CUP_O_T72_RU","T-72","6 grosse Laufraeder, gerundete Turmgrundform pruefen."],
    ["CUP_O_T90_RU","T-90A","Turmbasis und Gehaeuse neben dem Rohr pruefen."],
    ["CUP_O_BMP1_TKA","BMP-1","Kurzes kraeftiges Rohr und kleiner Turm."],
    ["CUP_O_BMP2_RU","BMP-2","Langes schmales Rohr und groesserer Turm."],
    ["CUP_O_BMP3_RU","BMP-3","Zwei unterschiedlich dicke Rohre. Ansicht drehen."],
    ["CUP_O_BRDM2_RUS","BRDM-2","Zwei grosse Raeder pro Seite, kleine Hilfsraeder moeglich."],
    ["CUP_O_BTR80_GREEN_RU","BTR-80","Vier Raeder pro Seite, kompakter MG-Turm."],
    ["CUP_O_BTR80A_CAMO_RU","BTR-80A","Vier Raeder pro Seite, lange Maschinenkanone."]
];
private _available = _pool select { isClass (configFile >> "CfgVehicles" >> (_x select 0)) };
if (_available isEqualTo []) exitWith { hint "Keine passende CUP-Fahrzeugklasse gefunden. CUP Vehicles laden." };
private _dir = getDir player;
private _point = player getPos [80,_dir];
_point set [2,0];
if (surfaceIsWater _point || { (nearestObjects [_point,["AllVehicles","House"],12]) isNotEqualTo [] }) exitWith {
    hint "Aufstellort 80 m vor der Figur nicht frei. Auf leerer VR-Flaeche erneut starten.";
};
EUDEF_recActive = true;
EUDEF_recInput = "";
[player,_dir,_point,(_available call BIS_fnc_arrayShuffle)] spawn {
    params ["_user","_dir","_point","_deck"];
    private _actions = [];
    {
        _actions pushBack (_user addAction [
            _x select 0, { EUDEF_recInput = _this select 3; }, _x select 1, 5 - (0.1 * _forEachIndex),
            false, true, "", "true"
        ]);
    } forEach [["EUDEF | Ansicht drehen","turn"],["EUDEF | Aufloesung","show"],["EUDEF | Naechstes Modell","next"],["EUDEF | Uebung beenden","stop"]];
    private _stop = false;
    private _seen = 0;
    {
        if (_stop || {!alive _user} || {!(_user isEqualTo player)}) exitWith {};
        _x params ["_class","_name","_tip"];
        private _model = createVehicleLocal [_class,_point,[],0,"CAN_COLLIDE"];
        if (!isNull _model) then {
            _model allowDamage false;
            _model lock true;
            private _angle = _dir + (selectRandom [90,135,180,225,270]);
            _model setDir _angle;
            _model setPosATL _point;
            sleep 0.3;
            _model enableSimulation false;
            _seen = _seen + 1;
            hintSilent format ["Modell %1 von %2 | Welche Merkmale siehst du? Mausrad fuer Optionen.",_seen,count _deck];
            private _next = false;
            while {!_next && {!_stop}} do {
                waitUntil {sleep 0.08; EUDEF_recInput != "" || {!alive _user} || {!(_user isEqualTo player)}};
                if (!alive _user || {!(_user isEqualTo player)}) then {_stop = true};
                private _cmd = EUDEF_recInput;
                EUDEF_recInput = "";
                switch _cmd do {
                    case "turn": {
                        _angle = (_angle + 45) mod 360;
                        _model setDir _angle;
                        hintSilent "Gleicher Typ. Welche Merkmale sind jetzt zu sehen?";
                    };
                    case "show": {hintSilent format ["%1 | %2",_name,_tip]};
                    case "next": {_next = true};
                    case "stop": {_stop = true};
                };
            };
            if (!isNull _model) then {deleteVehicle _model};
            sleep 0.1;
        };
    } forEach _deck;
    if (!isNull _user) then {{_user removeAction _x} forEach _actions};
    EUDEF_recActive = false;
    EUDEF_recInput = "";
    hintSilent format ["Erkennungsrunde beendet. %1 Modelle gezeigt.",_seen];
};
