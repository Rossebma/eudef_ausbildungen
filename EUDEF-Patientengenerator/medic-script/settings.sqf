/*
 * Zentrale Missionswerte. Vor der Mission bearbeiten, auf jeder Maschine gleich laden.
 * Parameter: keine
 * Rückgabe: HashMap mit geprüften Standardwerten als Ausgangspunkt
 * Ausführung: preInit auf allen Maschinen, unscheduled
 */
createHashMapFromArray [
    ["areaPrefix", "patientenablage_"],
    ["capacity", 10],
    ["columns", 5],
    ["spacing", 2],
    ["terminalRange", 3],
    ["patientClass", "C_man_1"],
    ["protectInstant", true],
    ["protectBlood", true],
    ["protectArrest", true],
    ["protectOxygen", true],
    // Spielgrenzen in Litern, Sekunden und Prozentpunkten über der KAT-Todesschwelle.
    ["bloodFloor", 3.9],
    ["arrestReserve", 30],
    ["oxygenMargin", 8],
    ["monitorInterval", 1],
    ["debug", false]
]
