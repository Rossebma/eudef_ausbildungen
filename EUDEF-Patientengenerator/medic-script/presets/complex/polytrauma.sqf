// Varianten für polytrauma. Je Eintrag zuerst Parameterpaare, dann [Region, [Typ, Anzahl, Größe, Schaden]].
[
    // Mehrfachverletzung mit Blutverlust, Bewusstlosigkeit und Thoraxtrauma
    [
        [
            ["pain", 0.8],
            ["bloodVolume", 3.85],
            ["fractures", ["rightleg", "leftarm"]],
            ["unconscious", true],
            ["pneumothorax", 4],
            ["hemothorax", true],
            ["spo2", 88]
        ],
        [
            ["body", ["PunctureWound", 1, 2, 0.3]],
            ["head", ["Laceration", 1, 1, 0.18]],
            ["leftarm", ["Contusion", 1, 1, 0.22]],
            ["rightleg", ["Crush", 1, 2, 0.32]]
        ]
    ]
]
