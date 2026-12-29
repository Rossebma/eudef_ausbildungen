# EUDEF Patientengenerator für Arma 3

**Du möchtest am Laptop Patienten anlegen?** Springe direkt zur [Bedienung](#bedienung-am-laptop). Für die erste Einrichtung brauchst du Zugriff auf den Missionsordner und den Eden-Editor.

## Einbau in eine Mission

### 1. Missionsordner vorbereiten

1. Starte Arma 3 mit **CBA_A3**, **ACE3** und **KAT – Advanced Medical [EuDef]**. Für den Multiplayer brauchen der Server und alle Mitspieler dieselben Modstände. Wenn ein Headless Client die KI übernimmt, braucht er die Mods ebenfalls.
2. Öffne deine Mission im Eden-Editor. Bei einer neuen Mission setze eine Spielerfigur und speichere die Mission zuerst. Für den Test zu zweit brauchst du einen zweiten spielbaren Platz.
3. Öffne über **Szenario** den Szenarioordner. Du bist richtig, wenn du dort die Datei `mission.sqm` siehst. Lege vor dem Bearbeiten einer bestehenden Mission eine Sicherungskopie an.
4. Entpacke `EUDEF-Patientengenerator.zip`. Kopiere daraus den **ganzen Ordner** `medic-script` neben die `mission.sqm`. Die Anleitung und der Ordner `docs` können außerhalb der Mission bleiben.

**Falls du direkt aus dem EUDEF-Projekt arbeitest**, erstelle den Ordner `medic-script` in der Mission und kopiere den **Inhalt** von `output` hinein. Bei einem Update ersetze die Laufzeitdateien vollständig. Übertrage eigene Änderungen an `settings.sqf` anschließend gezielt.

| Kontrollpunkt im Missionsordner | Zweck |
|---|---|
| `mission.sqm` | Hier speichert Eden die Objekte. |
| `description.ext` | Hier bindest du das Skript in Schritt 2 ein. |
| `medic-script\CfgFunctions.hpp` und `medic-script\CfgRemoteExec.hpp` | Registrieren die Funktionen und enthalten die optionalen Netzwerkfreigaben. |
| `medic-script\settings.sqf` | Enthält unter anderem die Reichweite und die Zahl der Plätze. |
| `medic-script\functions\` und `medic-script\presets\` | Enthalten die Funktionen und Verletzungsmuster. |
| `medic-script\assets\textures\` | Enthält sechs PAA-Dateien für die Körpergrafik. |

### 2. Funktionen einbinden

**Deine Mission hat noch keine `description.ext`**

Kopiere `Beispiel\description.ext` aus dem Paket neben die `mission.sqm`. Alternativ erstelle dort eine UTF-8-Textdatei mit dem exakten Namen `description.ext` und folgendem Inhalt. Blende die Dateiendungen ein, damit Windows kein `.txt` anhängt.

```cpp
class CfgFunctions {
    #include "medic-script\CfgFunctions.hpp"
};
```

**Deine Mission hat schon eine `description.ext`**

Öffne sie mit einem Texteditor. Suche nach `class CfgFunctions`, auch in eingebundenen Dateien. Falls die Klasse existiert, füge **nur die Zeile mit `#include`** zwischen ihren geschweiften Klammern ein. Fehlt die Klasse, ergänze den gesamten Block auf der obersten Ebene. Behalte die übrigen Einträge. Du brauchst weder eine zusätzliche `init.sqf` noch eine Dialogdefinition.

**Nur bei einer bestehenden Freigabeliste für Netzwerkfunktionen**

Wenn eure Mission in `CfgRemoteExec` unter `Functions` mit `mode = 1;` arbeitet, füge die zweite Include-Zeile in genau diese vorhandene Klasse ein. Der Ausschnitt zeigt die Einfügestelle.

```cpp
class CfgRemoteExec {
    class Functions {
        // Vorhandenen Modus und alle bisherigen Freigaben beibehalten.
        #include "medic-script\CfgRemoteExec.hpp"
    };
};
```

Ohne eigene Freigabeliste kannst du diesen Block überspringen. Bei `mode = 0;` sind Netzwerkfunktionen gesperrt. Kläre dann die Freigabe mit der Missionsleitung. Die beiden benötigten Funktionen heißen `EUDEF_PG_fnc_serverRequest` für die Anfrage an den Server und `EUDEF_PG_fnc_receiveResult` für die Antwort an den Bediener.

### 3. Patientenablage in Eden setzen

1. Platziere auf einer ebenen, freien Fläche ein **unsichtbares Helipad** als Objekt. Es dient als Bezugspunkt für die Patienten.
2. Öffne die Objektattribute per Doppelklick. Trage unter **Variablenname** genau `patientenablage_1` ein. Das Init-Feld dieses Objekts bleibt leer. Ein Kartenmarker oder Text im Beschreibungsfeld genügt dafür nicht.
3. Drehe das Helipad in Richtung der freien Fläche. Bei den Standardeinstellungen entstehen zwei Reihen mit je fünf Plätzen. Sie liegen 2 und 4 Meter vor dem Objekt. Lass seitlich je 4 Meter und etwas zusätzlichen Platz für die Behandlung frei.
4. Für weitere Ablagen wiederhole diese Schritte mit eigenen Nummern, etwa `patientenablage_2` und `patientenablage_10`. Nummern von 1 bis 999999 dürfen Lücken haben. Halte die Flächen getrennt.

![Draufsicht auf das Helipad mit zwei Reihen von je fünf Plätzen. Der Laptop steht neben der freien Fläche.](docs/ablage.png)

### 4. Laptop einrichten

1. Setze einen Laptop neben die Ablage. Das Objekt muss für alle Spieler vorhanden und erreichbar sein. Der Laptop darf auch abseits der Ablage stehen.
2. Öffne die Objektattribute. Als Variablennamen kannst du `pgLaptop` verwenden. Der Name ist für das Menü optional.
3. Kopiere die folgende Zeile in das Feld **Init** des Laptops. Lass sie auf allen Maschinen ausführen, damit der Server das Objekt kennt und jeder Spieler seine ACE-Aktion bekommt.

```sqf
[this] call EUDEF_PG_fnc_registerTerminal;
```

Jeder weitere Laptop bekommt dieselbe Init-Zeile und bei Bedarf einen eigenen Variablennamen. **Alle Terminals bedienen alle Ablagen.** Jeder Spieler mit Zugang zum Terminal kann auch Patienten anderer Ausbilder löschen.

### 5. Einbau prüfen und Mission bereitstellen

1. Speichere die Mission. Lade sie nach Änderungen an der `description.ext` neu und starte die Vorschau.
2. Gehe an den Laptop. Öffne die ACE-Interaktion am Objekt und wähle **Patient Generator**. Oben müssen **Patientenablage 1** und bei leerer Ablage **0 / 10 belegt** erscheinen.
3. Wähle **Simpel → Grün → Zur Vorschau**. Noch erscheint keine KI. Klicke **Patient erstellen**. Prüfe, ob eine KI auf der Fläche steht und die Belegung auf **1 / 10** steigt.
4. Unter **Verwalten** markiere diese ID. Wähle **Auswahl löschen → Löschung bestätigen**. Die Ablage muss wieder **0 / 10** zeigen.
5. Exportiere die gespeicherte Mission in Eden für den Multiplayer. Für einen Dedicated Server übernimm die erzeugte Missions-PBO in dessen Ordner `MPMissions` und starte die neue Missionsversion mit den genannten Mods. Führe vor der Ausbildung den [Test zu zweit](#test-zu-zweit) durch.

## Bedienung am Laptop

### In wenigen Klicks zum ersten Patienten

1. Stelle dich höchstens **3 Meter** vor den Laptop. Richte den Blick auf das Objekt und halte deine Taste für die **ACE-Fremdinteraktion** gedrückt. Wähle **Patient Generator**. Falls du die Taste nicht kennst, schau in der Steuerung unter den Addon-Tastenbelegungen für das ACE-Interaktionsmenü nach.
2. Wähle oben die gewünschte **Patientenablage**. Prüfe Nummer und freie Plätze. Du kannst im offenen Fenster weiterarbeiten.
3. Unter **Simpel** wähle den San-Status. Rechts siehst du die ausgeloste Variante. **Neue Variante** würfelt innerhalb desselben Status erneut. Dabei kann dieselbe Variante wiederkommen.
4. Wähle **Zur Vorschau**. Kontrolliere die Ablage, den Allgemeinzustand und die Verletzungen in der scrollbaren Liste. Mit **Zurück** kannst du korrigieren.
5. Klicke einmal auf **Patient erstellen**. Warte unten auf die Antwort mit Patienten-ID und Platz. Erst jetzt steht die KI zur Behandlung bereit. Der Entwurf bleibt im Fenster, sodass du ihn erneut verwenden kannst.

| San-Status | EUDEF-Übungsziel bei der Erstellung |
|---|---|
| **Grün** | Unverletzt oder leicht verletzt, voll kampffähig. Selbstversorgung möglich, gegebenenfalls muss ein Arzt nähen. |
| **Gelb** | Mittel bis schwer verletzt, eingeschränkt kampffähig. Benötigt Unterstützung bei der Versorgung. |
| **Rot** | Schwerst verletzt oder bewusstlos, kampfunfähig. Benötigt sofort Hilfe. Bewusstlosigkeit setzt den Status automatisch auf Rot. |

Der Status beschreibt den Ausgangszustand der Übung. Die KI führt keinen Feuerkampf und versorgt sich nicht auf Anweisung des Generators selbst. Für den aktuellen Befund untersuchst du den Patienten mit ACE und KAT.

**Was bleibt gespeichert?** Beim Wechsel der Ablage oder des Reiters bleibt dein Entwurf erhalten. Eine neue Statusauswahl, **Neue Variante** und **Vorlage laden** ersetzen ihn. **Entwurf zurücksetzen** beginnt mit einer unverletzten KI und dem Status **Individuell**. **Abbrechen**, **Schließen** und **Esc** verwerfen den Entwurf. Das Fenster schließt auch bei Bewusstlosigkeit oder wenn du dich zu weit entfernst. Eine bereits abgeschickte Anfrage kann der Server trotzdem noch ausführen.

### Komplexe Verletzungen anlegen

Öffne **Komplex**. Du kannst den bisherigen Entwurf weiterbearbeiten, von vorn anfangen oder oben eine Vorlage auswählen und **Vorlage laden** drücken. Zur Auswahl stehen Schussverletzung, Explosion, Sturz, Verbrennung, Polytrauma und zwei Kreislaufstillstände mit Kammerflimmern (VF) oder Asystolie.

![Schematische Ansicht des Reiters Komplex. Links wählst du die Körperregion, mittig bearbeitest du die Wundliste und rechts die allgemeinen Werte.](docs/komplex.png)

*Die Abbildung zeigt schematisch ein geladenes Polytrauma. R und L gelten aus Sicht des Patienten. Türkis markiert die Auswahl, Orange eine verletzte Region und Gelb eine ausgewählte verletzte Region.*

**Beispiel für einen eigenen Übungsfall mit Schnittwunde und Beinfraktur**

1. Klicke auf **Entwurf zurücksetzen**. Gib bei **Name** zum Beispiel `Übung 01` ein und wähle **San-Status → Gelb**. Der Name dient zur Zuordnung im Generator. Arma und ACE können im Spiel einen anderen KI-Namen anzeigen.
2. Wähle an der Figur oder im Feld darunter **Rechter Arm**. Du kannst Kopf, Oberkörper, beide Arme und beide Beine einzeln bearbeiten.
3. Stelle **Wundart → Schnittwunde**, **Größe → Mittel**, **Anzahl → 1** und **Schaden → 0,2** ein. Drücke **Hinzufügen**. Erst wenn die Wunde in der Liste steht, gehört sie zum Entwurf.
4. Wähle **Linkes Bein → Fraktur hinzufügen**. Frakturen sind nur an Armen und Beinen verfügbar und hängen von den ACE-Einstellungen ab.
5. Prüfe mit **Zur Vorschau**, ob der rechte Arm die Schnittwunde und das linke Bein die Fraktur aufweist. Fehlt etwas, gehe mit **Zurück** in den Entwurf. Bestätige erst dann mit **Patient erstellen**.

Zum Korrigieren wählst du die Region und markierst die Wunde in der Liste. Passe die Felder an und drücke **Ändern**, oder lösche den Eintrag mit **Entfernen**. **Wundliste dieser Region leeren** lässt eine Fraktur bestehen. Verwende dafür **Fraktur entfernen**.

| Einstellung | Eingabe im Spiel |
|---|---|
| Wunden | 1 bis 12 Wunden je Eintrag, bis zu 12 Einträge pro Region und insgesamt höchstens 48 Einzelwunden. Schaden größer als 0 bis einschließlich 1. |
| Blutvolumen und Blutgrenze | Je 3,6 bis 6 Liter. Die wirksame Schutzgrenze liegt höchstens beim eingestellten Startvolumen. |
| Schmerz und SpO₂ | Schmerz von 0 bis 1. Für die Sauerstoffsättigung bedeutet 0 automatisch, sonst 1 bis 99 Prozent im zulässigen Bereich. |
| Blutgruppe | Automatisch durch KAT oder eine der angebotenen Gruppen. |
| Bewusstsein, Herzrhythmus und Atemwege | Ein Kreislaufstillstand setzt Bewusstlosigkeit voraus. Atemwegsblockaden sind nur bei Bewusstlosigkeit möglich. |
| Pneumothorax und Komplikation | Stufe 0 bis 4. Bei Stufe 4 ist zusätzlich ein Hämo- oder ein Spannungspneumothorax wählbar. |

Dezimalzahlen akzeptieren Komma und Punkt. Ist eine Kombination gesperrt, lies die Meldung unten im Fenster. Die verfügbaren Spielwerte hängen von den aktiven ACE- und KAT-Einstellungen ab.

### Patienten verwalten und löschen

1. Wähle oben die **Ablage**, dann **Verwalten**. Die Liste zeigt Platz, Patienten-ID, Name und Startstatus. Auch ein weggetragener oder verladener Patient behält seinen Platz an der ursprünglichen Ablage.
2. Für einen Patienten markiere die Zeile und klicke **Auswahl löschen**. Für eine ganze Ablage stimme dich zuerst mit den anderen Ausbildern ab und wähle **Alle an dieser Ablage löschen**.
3. Lies die betroffenen IDs in der Vorschau. Die Löschung erfasst auch bereits abtransportierte Patienten dieser Ablage. Mit **Zurück** brichst du den Vorgang ab. **Löschung bestätigen** entfernt die angezeigten Patienten endgültig.

### Gemeinsames Arbeiten

Jeder bearbeitet seinen eigenen Entwurf. Ihr teilt euch die Belegung und die Patientenliste. Eine offene Vorschau reserviert keinen Platz. Bei zwei Bestätigungen für den letzten Platz bekommt eine Person den Platz. Die andere kann ihren Entwurf behalten und eine andere Ablage wählen.

Verwendet bei Absprachen die **Patienten-ID**. Platznummern werden erneut vergeben. Wenn eine andere Person die Auswahl bereits gelöscht oder die Liste vor einer Sammellöschung verändert hat, gehe mit **Zurück** zur Verwaltung und prüfe die aktuellen IDs erneut.

**Keine Antwort nach 15 Sekunden?** Prüfe zuerst unter **Verwalten**, ob der Auftrag bereits ausgeführt wurde. Eine neue Bestätigung ist ein neuer Auftrag und kann einen weiteren Patienten erzeugen.

## Test zu zweit

Testet auf einer freien Ablage mit Übungspatienten, die ihr anschließend löschen dürft. A und B stehen am selben Laptop oder an zwei verschiedenen Terminals. Für die Abnahme auf dem eigenen Server nutzt ihr euer vollständiges Modpack.

| Erledigt | Aktion | Erwartetes Ergebnis |
|---|---|---|
| ☐ | A erstellt auf Ablage 1 einen Patienten mit dem Namen `Test A`. B tritt danach bei und öffnet **Verwalten**. | Beide sehen dieselbe ID und denselben Namen bei 1 / 10. |
| ☐ | B bereitet einen komplexen Entwurf vor. A erstellt einen weiteren Patienten. | Die Belegung steigt. Der Entwurf von B bleibt erhalten. |
| ☐ | Füllt die Ablage auf 9 / 10. Beide öffnen die Vorschau und bestätigen auf ein gemeinsames Kommando. | Genau ein neuer Patient erscheint. Beide sehen 10 / 10. Die zweite Bestätigung ist gesperrt oder wird abgelehnt. |
| ☐ | Beide wählen dieselbe ID zum Löschen und bestätigen. | Nur diese ID verschwindet. Es bleiben neun Patienten. |
| ☐ | A öffnet die Vorschau für **Alle an dieser Ablage löschen**. B erstellt einen neuen Patienten. | Die alte Bestätigung wird gesperrt oder abgelehnt. Alle zehn Patienten bleiben erhalten. |
| ☐ | B verbindet sich erneut. Beide vergleichen die Liste. B löscht nach Absprache die komplette Ablage. | Dieselben IDs vor dem Löschen. Anschließend sehen beide 0 / 10. |

Wiederholt den Test auf einem von einem Spieler gehosteten Server, wenn ihr diese Betriebsart verwendet. Einmal übernimmt der Host die Rolle A, einmal der beigetretene Spieler.

## Fehlersuche

| Beobachtung | Was du prüfen kannst |
|---|---|
| Fehlermeldung zu `CfgFunctions.hpp` oder unbekannter Funktion | Prüfe den Ordner neben `mission.sqm`. Häufig liegt noch `output` oder ein zweiter Ordner `medic-script` dazwischen. Prüfe den Include und lade die Mission neu. |
| Keine ACE-Aktion am Laptop | Prüfe die Objekt-Init, die Entfernung und die ACE-Fremdinteraktion. Vergleiche die geladenen Mods auf Server und Client. |
| **Keine Ablage gefunden** | Prüfe das Feld **Variablenname** am Helipad. Der Standard lautet `patientenablage_1`. Starte die Mission nach einer Änderung neu. |
| Freie Plätze angezeigt, Erstellung abgelehnt | Die Zahl zeigt unbesetzte Plätze. Fahrzeuge, Personen, Wände oder unebener Boden können diese Positionen blockieren. Räume die Fläche oder versetze die Ablage im Editor. |
| Die Körpergrafik fehlt | Prüfe, ob alle sechs PAA-Dateien in `medic-script\assets\textures` mit exportiert wurden. |
| Im Editor klappt es, beim Mitspieler fehlt die Antwort | Vergleiche die Missionsversion und prüfe die Netzwerkfreigaben aus Schritt 2. Prüfe die Belegung vor jedem erneuten Auftrag. |
| **Auswahl veraltet** oder **Belegung geändert** | Gehe mit **Zurück** zu **Verwalten**. Vergleiche die IDs und bestätige erst nach erneuter Auswahl. |
| Vorlage oder medizinische Option fehlt | Prüfe die aktiven Modfunktionen. Bei global deaktivierter KI-Bewusstlosigkeit in ACE ist ein gezielter Kreislaufstillstand gesperrt. |
| Patient stirbt während der Übung | Prüfe zusätzliche Treffer, Verletzungsmuster und die Modversionen. Der Schutz begrenzt bestimmte Todesursachen, garantiert aber keine Unsterblichkeit. |

Für eine genaue Fehlermeldung stelle in `medic-script\settings.sqf` den Eintrag `["debug", false]` vorübergehend auf `["debug", true]`. Starte die aktualisierte Mission, wiederhole den Vorgang und suche im Arma-Protokoll (RPT) von Server und betroffenem Spieler nach `[EUDEF_PG]`. Notiere Uhrzeit, Ablage, Aktion und gegebenenfalls Patienten-ID. Danach schalte die zusätzlichen Protokolle wieder ab.

### Was der Überlebensschutz im Spiel bewirkt

Der Generator aktiviert vor dem Anlegen der Wunden den KAT-Schutz gegen Soforttod. Standardmäßig prüft er jede Sekunde die von ihm erzeugten KI-Patienten. Er begrenzt Blutverlust, sichert die Restzeit bei einem ACE-Kreislaufstillstand und stützt bei aktiver KAT-Todesschwelle die Sauerstoffsättigung. Bereits versorgte Wunden werden dabei nicht neu angelegt. Die globalen ACE- und KAT-Einstellungen bleiben unverändert.

### Wenn nach der Versorgung weiter „Moderate bleeding“ erscheint

„Moderate bleeding“ beschreibt eine aktive Blutung. „Lost a large amount of blood“ beschreibt das bereits fehlende Blut. Die zweite Meldung kann nach erfolgreicher Versorgung bestehen bleiben.

Meldet ACE eine positive Wundblutung, obwohl keine blutende Wunde ohne wirksames Tourniquet vorhanden ist, lässt der Monitor ACE die Rate neu berechnen. Das funktioniert auch bei deaktiviertem Verblutungsschutz. Teilversorgte Wunden, neue Treffer und innere KAT-Blutungen bleiben wirksam.

Im Debug-Modus zeigt der RPT-Eintrag `[EUDEF_PG][checkWoundBleeding]` beim KI-Eigentümer die Patienten-ID und den korrigierten Wert. Für die Kontrolle über `getMedicalState` stehen folgende Werte zur Verfügung.

| Feld | Bedeutung |
|---|---|
| `woundBleeding` | ACE-Faktor für äußere Wundblutung. Null bedeutet keine aktive äußere Blutung. |
| `internalBleeding` | Separater KAT-Wert für innere Blutung |
| `hemorrhage` | ACE-Blutverluststufe von 0 bis 4 |
| `bloodVolume` und `katBloodVolumeMl` | ACE-Volumen in Litern und KAT-Volumen in ml. KAT liefert hier vor der Initialisierung den Ersatzwert −1. |
| `ivRemainingMl` | Gesamter Rest in angehängten Infusionsbeuteln in ml |

Vergleiche zwei Messungen beim KI-Eigentümer mit einigen Sekunden Abstand. Entfernte Clients erhalten Volumendaten zeitversetzt.

## Anhang für Missionsbauer

Für die normale Bedienung genügen die Schritte am Laptop. Die folgenden Beispiele sind optional. Sie setzen eine zusätzliche Ablage `patientenablage_2` und einen Laptop namens `pgLaptop` voraus.

### Prüfung über die Debug-Konsole

Am Laptop innerhalb von 3 m **lokal ausführen**. Die folgenden Blöcke sind getrennte Schritte. Die Variable `pgEntwurf` bleibt zwischen lokalen Aufrufen erhalten.

```sqf
pgEntwurf = ["yellow"] call EUDEF_PG_fnc_generateSimpleConfig;
hint str pgEntwurf;
```

Das Ansehen und Bearbeiten erzeugt keine KI. Zum Abbrechen den Entwurf mit `pgEntwurf = nil;` verwerfen. Erst der folgende Aufruf bestätigt die Erstellung. Er lässt sich mit demselben Entwurf wiederholen.

```sqf
private _fehler = [pgEntwurf] call EUDEF_PG_fnc_validateConfig;
if (_fehler != "") exitWith { hint _fehler };
[pgLaptop, "create", 2, pgEntwurf] call EUDEF_PG_fnc_request;
```

Anschließend die Antwort und die Patientenliste abfragen.

```sqf
hint format ["Antwort %1\nAblagen %2\nPatienten %3",
    missionNamespace getVariable ["EUDEF_PG_lastResult", []],
    [] call EUDEF_PG_fnc_getAreas,
    [2] call EUDEF_PG_fnc_getPatients
];
```

- `request` liefert die lokale Anfragenummer oder `-1` bei fehlender Bereitschaft oder unzulässigem Aufruf. Auf einem Client kommt die Antwort zeitversetzt. Das CBA-Ereignis `EUDEF_PG_result` und `EUDEF_PG_lastResult` enthalten `[Anfragenummer, Erfolg, Meldung, Patienten-ID oder Löschanzahl]`.
- `getAreas` liefert je Ablage `[Nummer, Anker, belegt, Kapazität]`. Auch bei freien Plätzen kann die Umgebung eine Erstellung verhindern.
- `getPatients` liefert je Patient `[ID, Ablagenummer, Platznummer, KI, Startstatus]`. Mit `[2, true] call EUDEF_PG_fnc_getPatients` erhältst du zusätzlich den Anzeigenamen an Index 5. Ohne Nummer werden alle Patienten angezeigt. Eine verlegte KI behält ihren Platz. IDs werden während der Mission nicht erneut vergeben.
- Ein direkter lokaler Serveraufruf darf `objNull` als Terminal verwenden. Im Multiplayer müssen Clients ein registriertes Terminal verwenden. Keine globalen Konsolenaufrufe verwenden.

### Patienten untersuchen und löschen

```sqf
private _liste = [2] call EUDEF_PG_fnc_getPatients;
if (_liste isEqualTo []) exitWith { hint "Ablage leer" };
private _patient = (_liste select 0) select 3;
hint str ([_patient] call EUDEF_PG_fnc_getMedicalState);
```

**Achtung** – die folgenden Aufrufe löschen ohne Menüvorschau. Der erste entfernt die angegebene ID. Der zweite entfernt nach Abgleich mit dem Server alle lokal gelisteten Patienten der Ablage 2. Führe nur die gewünschte Aktion aus. Für die Einzellöschung die Beispiel-ID `1` durch die gewünschte Patienten-ID aus der Liste ersetzen.

```sqf
[pgLaptop, "delete", 2, 1] call EUDEF_PG_fnc_request;
```

```sqf
[pgLaptop, "clear", 2] call EUDEF_PG_fnc_request;
```

Die bewusste Vollheilung `[1] call EUDEF_PG_fnc_resetMedicalState;` ist nur lokal auf dem Server möglich. Sie ruft ACE für die angegebene ID auf und behält die Platzzuordnung bei.

### Eigene Verletzungsmuster

Der Aufruf `["red"] call EUDEF_PG_fnc_generateSimpleConfig` wählt eine passende Zufallsvariante. Er akzeptiert auch `"green"` und `"yellow"`. Für eine bestimmte Variante dient `["red", 0] call EUDEF_PG_fnc_loadPreset`. Die erste Variante hat Index 0. Ohne Index wird zufällig gewählt. Unbekannte Vorlagen ergeben eine leere HashMap.

| Auswahl | Varianten und Ausgangslage |
|---|---|
| `green` | 0 unverletzt, 1 Schürfwunde, 2 kleiner Schnitt |
| `yellow` | 0 Arm und Bein, 1 Beinfraktur, 2 Schussverletzung am Arm |
| `red` | 0 akute Blutung und zunächst wach, 1 bewusstlos, 2 bewusstlos mit Atemwegsproblem |
| `gunshot`, `explosion`, `fall`, `burns`, `polytrauma` | Je ein bearbeitbarer komplexer Entwurf |
| `cardiacArrest` | 0 Kammerflimmern, 1 Asystolie |

Die EUDEF-Statusangaben beschreiben das Übungsziel bei der Erstellung. Grün bedeutet selbst versorgbar, Gelb braucht Unterstützung und Rot sofortige Hilfe. Bei Bewusstlosigkeit setzt der Entwurf automatisch Rot. Spätere Änderungen durch ACE und KAT sind möglich. Eine manuelle Konfiguration startet mit `custom`. Eine automatische Einstufung beliebiger Wundkombinationen ist nicht hinterlegt.

### Entwurf bearbeiten

```sqf
pgEntwurf = ["gunshot"] call EUDEF_PG_fnc_loadPreset;
[pgEntwurf, "rightleg", "edit", ["VelocityWound", 2, 1, 0.22], 0] call EUDEF_PG_fnc_editInjury;
[pgEntwurf, "leftarm", "add", ["Cut", 1, 1, 0.12]] call EUDEF_PG_fnc_editInjury;
[pgEntwurf, "pain", 0.35] call EUDEF_PG_fnc_setMedicalParameter;
[pgEntwurf, "bloodVolume", 5.1] call EUDEF_PG_fnc_setMedicalParameter;
hint str pgEntwurf;
```

Danach wie oben prüfen und bestätigen. Die folgenden Einzelaufrufe zeigen die Korrekturmöglichkeiten.

```sqf
// Eine Wunde anhand des Listenindex ab 0 entfernen
[pgEntwurf, "leftarm", "remove", [], 0] call EUDEF_PG_fnc_editInjury;
// Eine Region leeren
[pgEntwurf, "rightleg", "clear"] call EUDEF_PG_fnc_editInjury;
// Den vorhandenen Entwurf vollständig zurücksetzen
[pgEntwurf] call EUDEF_PG_fnc_createPatientConfig;
// Einen neuen, unabhängigen Entwurf beginnen
pgEntwurf = [] call EUDEF_PG_fnc_createPatientConfig;
```

Regionen sind `head`, `body`, `leftarm`, `rightarm`, `leftleg` und `rightleg`. Die Wundliste je Region enthält bis zu zwölf Einträge im Format `[Typ, Anzahl, Größe, Schaden]`. Anzahl 1 bis 12, insgesamt maximal 48 Einzelwunden. Größen 0, 1 und 2 stehen für klein, mittel und groß. Schaden ist größer als 0 und höchstens 1. Die geladenen Typen stehen in `ace_medical_damage_woundClassNames`. Groß- und Kleinschreibung beachten.

| Schlüssel für `setMedicalParameter` | Gültige Spielwerte |
|---|---|
| `name`, `status` | Optionaler Name bis 48 Zeichen. Status `custom`, `green`, `yellow` oder `red` |
| `bloodVolume`, `bloodFloor` | Je 3,6 bis 6 Liter. Die wirksame Untergrenze ist höchstens das Startvolumen. |
| `bloodType` | Leer für KAT oder `O`, `A`, `B`, `AB`, jeweils auch mit `_N` für negativ |
| `pain`, `fractures` | 0 bis 1 und eine Liste eindeutiger Extremitäten, z. B. `["rightleg"]` |
| `unconscious` | `true` oder `false`. Beim Setzen auf `true` wechselt der Status auf Rot. |
| `rhythm` | 0 regulär, 1 Asystolie, 2 PEA, 3 Kammerflimmern, 4 ventrikuläre Tachykardie. Werte ab 1 setzen Bewusstlosigkeit. |
| `obstruction`, `occluded` | Je `true` oder `false`. Blockaden setzen Bewusstlosigkeit voraus. |
| `spo2` | 0 automatisch, sonst 1 bis 99 Prozent unter Beachtung der Schutzgrenze |
| `pneumothorax`, `hemothorax`, `tension` | Stufe 0 bis 4. Bei Stufe 4 darf höchstens einer der beiden Zusatzwerte `true` sein. |
