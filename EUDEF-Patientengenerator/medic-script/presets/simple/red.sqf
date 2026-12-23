// Varianten für red. Je Eintrag zuerst Parameterpaare, dann [Region, [Typ, Anzahl, Größe, Schaden]].
[
    // Akute Blutung, bei Erstellung wach
    [
        [["pain", 0.38], ["bloodVolume", 4.65]],
        [
            ["leftleg", ["VelocityWound", 1, 1, 0.36]],
            ["rightarm", ["Laceration", 1, 1, 0.2]]
        ]
    ],
    // Bewusstlos mit Rumpfverletzung
    [
        [
            ["pain", 0.7],
            ["bloodVolume", 4.2],
            ["unconscious", true]
        ],
        [
            ["body", ["VelocityWound", 1, 2, 0.38]],
            ["leftarm", ["Laceration", 2, 1, 0.24]]
        ]
    ],
    // Bewusstlos mit Atemwegsproblem
    [
        [
            ["pain", 0.62],
            ["bloodVolume", 4.35],
            ["unconscious", true],
            ["occluded", true]
        ],
        [
            ["head", ["Contusion", 1, 1, 0.2]],
            ["rightleg", ["Crush", 1, 2, 0.3]]
        ]
    ]
]
