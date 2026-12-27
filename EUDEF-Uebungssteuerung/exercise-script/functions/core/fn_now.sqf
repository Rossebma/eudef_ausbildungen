/*
 * Liefert eine gemeinsame Zeitbasis für Termine in der Mission.
 * Parameter: keine
 * Rückgabe: NUMBER in Sekunden
 * Ausführung: alle Maschinen, synchron
 */
if (isMultiplayer) then { serverTime } else { time }
