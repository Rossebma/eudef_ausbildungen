# EUDEF Übungssteuerung für Arma 3

**Zum Ausprobieren** öffne die mitgelieferte VR-Mission. **Für den Einbau in eine eigene Mission** gehe zu [Einbau in Eden](#einbau-in-eden). Wer die Übung leitet, findet alle Aktionen unter [Bedienung](#bedienung).

## VR-Mission ausprobieren

1. Starte Arma 3 mit **CBA_A3, ACE3 und KAT – Advanced Medical [EuDef]**. Verwende auf Server und Clients dieselben Versionen.
2. Entpacke die ZIP-Datei. Kopiere den vollständigen Ordner **`EUDEF_Uebung.VR`** aus dem Ordner `Beispiel` in den Ordner `missions` deines Arma-Profils. Der Ordner liegt beispielsweise neben `rifleman_test.VR`.
3. Öffne in Eden auf **Virtual Reality** die Mission **EUDEF_Uebung** und starte die Vorschau. Die Beispielmission enthält zwei spielbare Plätze, einen Laptop am Boden und zwei Helipads mit je einem Zivilisten.
4. Schaue auf den Laptop vor dir. Wähle im normalen Arma-Scrollmenü **Ausbilderfunktion übernehmen**. Die Meldung im Systemchat bestätigt die Übernahme.
5. Öffne die **ACE-Selbstinteraktion → Übungssteuerung**. Du stehst in **[HIER] Zone 1**. Wähle dort **Übung beginnen**. Nach dem Countdown läuft der erste Zivilist zwischen zwei Punkten hin und her. Der zweite bleibt stehen.
6. Wähle in Zone 1 **Übung unterbrechen**. Der erste Zivilist bleibt stehen. In der Zone muss jetzt dauerhaft **ÜBUNGSUNTERBRECHUNG** sichtbar sein. Mit **Übung fortsetzen** läuft die Übung nach dem Countdown weiter.
7. Starte von deinem Standort aus Zone 2. Der zweite Zivilist läuft los. Die Einblendung für Zone 2 siehst du erst, wenn du dich darin befindest und eine Meldung aktiv ist. Das zweite Helipad liegt 24 Meter östlich vom ersten.

Die beiden Zivilisten, ihre Wegpunkte und die Helipads gehören ausschließlich zur Beispielmission.

## Einbau in Eden

### 1. Dateien kopieren

Speichere deine Mission im Eden-Editor und öffne ihren Szenarioordner. Sichere vorhandene Konfigurationsdateien. Kopiere **nur den Ordner `exercise-script` aus der obersten Ebene der ZIP-Datei** neben deine `mission.sqm`. Der Pfad muss direkt `exercise-script\CfgFunctions.hpp` lauten. Im Entwicklungsprojekt entspricht dieser Ordner dem **Inhalt** von `exercise-script\output`.

**Übernimm niemals die Beispiel-`mission.sqm` über eine bestehende Mission.** Sie enthält eine eigenständige VR-Szene.

### 2. Funktionen und Anzeige registrieren

Öffne die `description.ext` neben der `mission.sqm`. Fehlt sie, erstelle eine Textdatei mit genau diesem Namen. Für eine neue Mission genügen die folgenden Blöcke.

```cpp
class CfgFunctions {
    #include "exercise-script\CfgFunctions.hpp"
};
class RscTitles {
    #include "exercise-script\ui\notifications.hpp"
};
```

**Falls eine der Klassen bereits existiert**, übernimm ausschließlich die zugehörige `#include`-Zeile zwischen die vorhandenen Klammern. Jede Klasse darf nur einmal definiert sein. Du brauchst keine zusätzliche `init.sqf`.

Mit dem EUDEF-Patientengenerator kann die gemeinsame Funktionsregistrierung so aussehen. Den oben gezeigten Block für `RscTitles` brauchst du zusätzlich.

```cpp
class CfgFunctions {
    #include "medic-script\CfgFunctions.hpp"
    #include "exercise-script\CfgFunctions.hpp"
};
```

### 3. Multiplayer-Freigaben prüfen

Verwendet die Mission eine bestehende Freigabeliste mit `mode = 1;`, füge **innerhalb der vorhandenen Klasse `CfgRemoteExec` → `Functions`** diese eine Zeile ein.

```cpp
#include "exercise-script\CfgRemoteExec.hpp"
```

Das Fragment erlaubt Anfragen und Heilbestätigungen zum Server sowie gezielte Antworten, Heilaufträge und die Zustandsübertragung zu den Clients. Nur der aktuelle Zonenstand wird für spätere Beitritte gespeichert.

Bei bereits erlaubter Funktionsausführung ist keine zusätzliche Freigabe erforderlich. Bei vollständig gesperrten Remote-Funktionen ist Multiplayer-Bedienung nicht möglich. Die Übungssteuerung erfordert keine pauschale Freigabe aller Befehle. Behalte bestehende Freigaben anderer Module bei. **`CfgFunctions.hpp` gehört immer in `CfgFunctions`.**

### 4. Trigger setzen

1. Lege in Eden für jeden Übungsbereich einen eigenen Trigger an. Trage unter **Variablenname** z. B. `ausbildungszone_1`, `ausbildungszone_2` oder `ausbildungszone_10` ein.
2. Wähle die Form, Abmessungen und Ausrichtung passend zum Bereich. Eine positive halbe Höhe begrenzt die Zone vertikal um ihren Mittelpunkt. Für eine unbegrenzte Höhe nutze die normale zweidimensionale Einstellung.
3. Der Server muss die Trigger beim Missionsstart kennen. Für die Zonensteuerung können die Aktivierung und die Felder für Aktivierungsbefehle leer bzw. auf ihren Standardwerten bleiben.
4. Verwende jede Nummer zwischen 1 und 999999 genau einmal. Lücken sind zulässig. `_1` und `_01` gelten als dieselbe Nummer. Bei einer solchen Kollision fallen beide Einträge weg.
5. Achte auf den Bereich um die Zone. Schon beim Missionsstart bleibt **sämtliche erfasste KI innerhalb der Zone** bis zum Start eingefroren. Platziere beispielsweise unbeteiligte Zivilisten oder dauerhaft aktive Übungspatienten außerhalb der Trigger.

### 5. Bedienobjekt anlegen

Platziere einen normalen Laptop oder ein anderes zugängliches Objekt und trage in dessen **Init** genau diese Zeile ein.

```sqf
[this] call EUDEF_EX_fnc_registerTerminal;
```

Ein zentrales Objekt reicht für die gesamte Mission. Die Init muss auf Server und Clients laufen. Der Objektname ist frei wählbar. Bei mehreren Bedienobjekten verwende jeweils dieselbe Init-Zeile. Die Übungssteuerung benötigt keine Verbindungslinien zwischen Triggern und Terminal.

Speichere die Mission, lade sie nach Änderungen an der Konfiguration neu und prüfe sie zunächst in der Vorschau. Exportiere danach die aktuelle Version für den Multiplayer.

## Bedienung

### Rolle und Zonen

Übernimm die Ausbilderfunktion am Bedienobjekt über das **Arma-Scrollmenü** innerhalb von drei Metern. Jeder Spieler, der das Objekt erreichen kann, darf die Rolle übernehmen. Mehrere Ausbilder können gleichzeitig arbeiten. Am gleichen oder einem anderen registrierten Bedienobjekt kannst du die Rolle wieder abgeben.

Öffne anschließend **ACE-Selbstinteraktion → Übungssteuerung**. Alle Zonen erscheinen mit ihrem Zustand. Die eigenen Zonen stehen mit **[HIER]** vorne. Außerhalb aller Zonen bleibt die vollständige Liste verfügbar. Bei einem Standortwechsel öffne das Menü erneut.

| Gewünschter Ablauf | Aktion und Wirkung |
|---|---|
| Übung vorbereiten | Im Zustand **Bereit** bleiben KI und KI-Fahrzeuge eingefroren. |
| Beginnen | **Übung beginnen** startet den Countdown, standardmäßig fünf Sekunden. **Start abbrechen** führt zurück zu Bereit. |
| Anhalten | **Übung unterbrechen** hält die KI an. Die Spieler sehen die rote Meldung, solange sie sich in der unterbrochenen Zone befinden. |
| Freigeben | **Übung fortsetzen** startet einen Countdown. Eine erneute Unterbrechung stoppt ihn. Warte auf **ÜBUNG LÄUFT**. |
| Abschließen | **Übung beenden** stoppt die KI und zeigt kurz das Übungsende an. Du kannst dieselbe Zone wieder starten. |

Die Spieler bleiben bewegungsfähig und können weiter kommunizieren. Bereits abgefeuerte Geschosse fliegen weiter. Spieler müssen das Feuer selbst einstellen. Die Steuerung setzt weder Ausrüstung noch Munition oder zerstörte Einheiten zurück.

### Einstellungen je Zone

| Einstellung | Wirkung |
|---|---|
| **Pausenschutz einschalten** | Aktiviert den Arma-Schadensschutz während der Unterbrechung und des Fortsetzungs-Countdowns. Standardmäßig aus. Beim Verlassen oder Freigeben wird der ursprüngliche Zustand wiederhergestellt. |
| **Alle Spieler heilen** | Öffnet die Bestätigung für die gewählte Zone. Der Server erfasst beim Auslösen alle lebenden Spieler darin, einschließlich Ausbildern. KI und Spieler außerhalb bleiben unberührt. Es folgt eine Rückmeldung über die von ACE bestätigten Heilungen. |
| **Countdown** | 3, 5, 10, 15 oder 30 Sekunden. Änderungen betreffen den nächsten Countdown. |

**Der Pausenschutz hält die medizinische Simulation nicht an.** Vorhandene Blutungen und andere ACE-/KAT-Zustände können sich verschlechtern. Teste die Wirkung mit euren Servereinstellungen. Nutze bei Bedarf die gesonderte Heilaktion. Sie belebt keine toten Spieler wieder.

### Gleichzeitige Bedienung und Sonderfälle

- Ändert ein zweiter Ausbilder dieselbe Zone, kann ein älterer Auftrag abgewiesen werden. Öffne die Selbstinteraktion neu und prüfe den aktuellen Zustand.
- Bei Überlappungen gilt für KI die strengere Regel. Sie bleibt eingefroren, bis alle betroffenen Zonen laufen. Für Spieler hat die Unterbrechungsmeldung Vorrang. Ein aktiver Schutz in einer der Zonen genügt.
- Das Skript erfasst auch neu erzeugte KI. Der regelmäßige Abgleich erfolgt standardmäßig alle 0,5 Sekunden. Bereits vor der Erfassung deaktivierte Objekte werden beim Fortsetzen nicht eigenständig aktiviert.
- Bei gemischter Besatzung bleibt das Fahrzeug mit einem menschlichen Insassen beweglich. KI-Besatzungsmitglieder können trotzdem eingefroren sein. Leere Fahrzeuge werden nicht angehalten.
- Die Ausbilderrolle ist an die Verbindung gebunden. Nach einem Verbindungsabbruch übernimmst du sie erneut. Eine Rollenabgabe beendet keine Übung.

### Optionale Anpassungen vor dem Missionsstart

In `exercise-script\settings.sqf` kannst du Reichweite (`range`), Standard-Countdown (`countdown`), Schutz (`protection`), Prüftakt (`interval`) und Anzeigedauer kurzer Meldungen (`notice`) anpassen. Für sprechende Zonennamen ersetze die vorhandene Zeile mit dem Schlüssel `names` durch den folgenden Eintrag.

```sqf
["names", createHashMapFromArray [[1, "Schießbahn"], [2, "Sanität"]]],
```

## Test zu zweit

- [ ] A und B übernehmen die Ausbilderrolle. Beide sehen alle Zonen. Ein weiterer Spieler ohne Rolle hat keinen Steuerungseintrag.
- [ ] A steht in Zone 1, B in Zone 2. Beide sehen jeweils die eigene Zone zuerst. A startet Zone 1, B startet Zone 2.
- [ ] A unterbricht ausschließlich Zone 1. B sieht in Zone 2 weiterhin laufende KI und keine Unterbrechungsmeldung.
- [ ] B betritt Zone 1 und sieht die Meldung. Beim Verlassen verschwindet sie wieder.
- [ ] Beide bestätigen gleichzeitig die Fortsetzung derselben Zone. Genau ein Countdown startet.
- [ ] Bei aktivem Pausenschutz und anschließender Freigabe prüfen beide die Schadenswirkung im Spiel. Kontrolliert die getrennte Heilaktion mit einem Spieler innerhalb und einem außerhalb der Zone.
- [ ] B tritt während einer Unterbrechung erneut bei und prüft die Anzeige sowie die erneute Rollenübernahme. Nach einem Respawn darf das Menü nur einmal vorhanden sein.
- [ ] Wiederholt den Ablauf bei Bedarf auf einem Spielerhost und mit eurem vollständigen EUDEF-Modpack.

## Fehlersuche

| Beobachtung | Prüfung |
|---|---|
| Kein Eintrag am Laptop | Arma-Scrollmenü verwenden. Objekt-Init, Reichweite, `CfgFunctions` und Ordnerpfad prüfen. |
| Übernahme bestätigt, aber kein ACE-Menü | ACE-Selbstinteraktion öffnen. Modversionen und RPT-Protokoll des Spielers prüfen. |
| Keine Zonen gefunden | Variablennamen der Trigger, Nummerndoppelungen und Serverprotokoll prüfen. |
| Zone läuft, KI bleibt stehen | Überlappende Trigger, vorbestehende Simulationssperren, KI-Befehle und andere Missionsskripte prüfen. |
| Meldung fehlt | Eigene Position, Höhe, `RscTitles` und Einbindung der `notifications.hpp` prüfen. |
| Eine Antwort fehlt | Vor einem neuen Auftrag den Zustand kontrollieren. Netzwerkfreigaben und RPT auf Server und Client prüfen. |
| Weniger Heilungen bestätigt als angefordert | Eine Figur konnte beispielsweise zwischenzeitlich wechseln oder die Rückmeldung blieb aus. Prüfe den Zustand der betreffenden Spieler vor einer Wiederholung. |

Für zusätzliche Meldungen setze in `settings.sqf` vorübergehend `debug` auf `true`. Suche nach `[EUDEF_EX]` im Arma-Protokoll. Schalte die Detailausgabe anschließend wieder ab.

**Teststand:** Funktionsprüfungen auf einem lokalen Dedicated Server mit CBA, ACE und EUDEF-KAT, dazu getrennte Tests mit Headless Clients und angepassten Testkopien. Die sichtbare Bedienung mit regulären Spielclients und die Abnahme auf dem EUDEF-Server stehen noch aus.
