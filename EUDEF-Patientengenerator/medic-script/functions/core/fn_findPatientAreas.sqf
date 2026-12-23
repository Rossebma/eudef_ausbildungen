/*
 * Ermittelt benannte Eden-Objekte ohne Annahme fortlaufender Nummern.
 * Parameter: keine
 * Rückgabe: ARRAY aus [Nummer, Objekt], numerisch sortiert
 * Ausführung: Server, ohne Wartezeit
 */
private _prefix = toLower ((localNamespace getVariable "EUDEF_PG_settings") get "areaPrefix");
private _areas = [];
private _seen = [];
{
    private _name = _x;
    if ((toLower _name) find _prefix == 0) then {
        private _suffix = _name select [count _prefix];
        private _anchor = missionNamespace getVariable [_name, objNull];
        if (_suffix != "" && { (_suffix splitString "0123456789") isEqualTo [] } &&
            { _anchor isEqualType objNull } && { !isNull _anchor } &&
            { toLower (vehicleVarName _anchor) == toLower _name }) then {
            private _id = parseNumber _suffix;
            if (_id > 0 && { _id <= 999999 } && { !(_id in _seen) }) then {
                _seen pushBack _id;
                _areas pushBack [_id, _anchor];
            } else {
                diag_log format ["[EUDEF_PG][WARN][findPatientAreas] Ungültige/doppelte Nummer: %1", _name];
            };
        };
    };
} forEach allVariables missionNamespace;
_areas sort true;
if (_areas isEqualTo []) then {
    diag_log format ["[EUDEF_PG][WARN][findPatientAreas] Kein Objekt mit Präfix %1 gefunden.", _prefix];
};
_areas
