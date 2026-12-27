/*
 * Missionseinstellungen für alle Maschinen. Zeiten in Sekunden, Reichweite in Metern.
 * Parameter: keine
 * Rückgabe: HASHMAP
 * Ausführung: preInit auf allen Maschinen
 */
createHashMapFromArray [
    ["prefix", "ausbildungszone_"],
    // Beispiel für Anzeigenamen: createHashMapFromArray [[1, "Schießbahn"], [2, "Sanität"]]
    ["names", createHashMap],
    ["range", 3],
    ["interval", 0.5],
    ["countdown", 5],
    ["protection", false],
    ["notice", 5],
    ["debug", false]
]
