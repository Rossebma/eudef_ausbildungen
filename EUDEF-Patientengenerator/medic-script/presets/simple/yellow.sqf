// Varianten für yellow. Je Eintrag zuerst Parameterpaare, dann [Region, [Typ, Anzahl, Größe, Schaden]].
[
    // Verletzter Unterarm und verletztes Bein, wach
    [
        [["pain", 0.27], ["bloodVolume", 5.4]],
        [
            ["rightarm", ["Laceration", 1, 1, 0.2]],
            ["leftleg", ["Cut", 1, 1, 0.12]]
        ]
    ],
    // Beinfraktur und Prellung
    [
        [
            ["pain", 0.34],
            ["bloodVolume", 5.6],
            ["fractures", ["leftleg"]]
        ],
        [
            ["leftleg", ["Contusion", 1, 1, 0.25]],
            ["leftarm", ["Abrasion", 1, 0, 0.07]]
        ]
    ],
    // Schussverletzung am Arm
    [
        [["pain", 0.3], ["bloodVolume", 5.25]],
        [
            ["leftarm", ["VelocityWound", 1, 1, 0.24]],
            ["leftarm", ["Avulsion", 1, 0, 0.1]]
        ]
    ]
]
