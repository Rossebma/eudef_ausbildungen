# EUDEF Übungssteuerung – Konzept und Architektur

**Stand 27.12.2026** · Erste Fassung zur Erprobung. [Einbau und Bedienung](README.md)  
**Projekt:** `exercise-script` · Ergänzung für Arma-3-Ausbildungsmissionen (z. B. `rifleman_test.VR`)  
**Arbeitsliste:** [todo.md](todo.md)

## 1. Ziel und Bedienablauf

Die Ausbilder sollen mehrere räumlich getrennte Übungen innerhalb derselben Mission unabhängig voneinander beginnen, unterbrechen, fortsetzen und beenden können. Während einer Unterbrechung wird die KI-Simulation der betreffenden Zone deaktiviert. Spieler erhalten eine deutliche, dauerhafte Bildschirmeinblendung und bleiben grundsätzlich bewegungs- und kommunikationsfähig.

1. Der Missionsbauer platziert Trigger für die Ausbildungszonen und ein zentrales Bedienobjekt.
2. Ein Spieler übernimmt am Bedienobjekt die Ausbilderfunktion über das normale Arma-Scrollmenü.
3. Der Ausbilder öffnet die ACE-Selbstinteraktion **Übungssteuerung**. Seine aktuelle Zone erscheint hervorgehoben an erster Stelle. Alle Zonen sind jederzeit auswählbar.
4. Über den gewählten Zoneneintrag beginnt, unterbricht, setzt er die Übung fort oder beendet sie.
5. Der Server ändert den Übungszustand, koordiniert die KI-Simulation und veröffentlicht den neuen Stand.
6. Die Spieler innerhalb der Zone sehen die passende Einblendung und gegebenenfalls den Countdown.
7. Bei Bedarf aktiviert der Ausbilder den optionalen Spielerschutz oder heilt alle Spieler in der ausgewählten Zone.
8. Der Ausbilder gibt die Rolle am Bedienobjekt wieder ab. Der aktuelle Zustand der Zonen bleibt dabei erhalten.

## 2. Einrichtung der Mission

| Bestandteil | Festlegung |
|---|---|
| Bedienobjekt | Mindestens ein beliebiges, netzwerkweit vorhandenes Eden-Objekt, etwa ein Laptop. Ein Objekt genügt für alle Zonen. |
| Objekt-Init | `[this] call EUDEF_EX_fnc_registerTerminal;` |
| Zonen | Normale Eden-Trigger mit eindeutigen Variablennamen `ausbildungszone_1`, `ausbildungszone_2` usw. Die automatische Suche akzeptiert Nummernlücken. |
| Geometrie | Position, Form, Ausrichtung, Abmessungen und gegebenenfalls Höhe des Triggers bestimmen die Mitgliedschaft. Die Aktivierungsbedingung des Triggers wird dafür nicht benötigt. |
| Anzeigename | Standardmäßig „Zone 1“. Optional lesbarer Zusatz je Zone über `settings.sqf`. |
| Skriptordner | `exercise-script` direkt im Missionsordner neben `mission.sqm` und `description.ext`. |
| Einbindung | Je ein Include in `CfgFunctions` und `RscTitles`. Bei Netzwerk-Freigabelisten gezielte Freigaben in `CfgRemoteExec` unter `Functions`. |

Das Modul bleibt unabhängig vom Patientengenerator. Beide können dieselbe Mission nutzen. Konfigurationsklassen, Funktionen, Variablen und Events bekommen eigene Präfixe. Keine fremden Init-Dateien oder globalen ACE-/KAT-Einstellungen überschreiben.

## 3. Berechtigungen und Benutzeroberfläche

### 3.1 Ausbilderrolle

- Das Bedienobjekt bietet die Vanilla-Aktionen **Ausbilderfunktion übernehmen** und **Ausbilderfunktion abgeben**.
- Die Rolle gilt missionsweit. Es wird keine Ausbilderrolle je Zone benötigt.
- Mehrere Ausbilder sind gleichzeitig möglich. Jeder darf alle Zonen auch aus der Entfernung steuern.
- Der Server verwaltet die Berechtigungen anhand der Spieleridentität und prüft beim Übernehmen bzw. Abgeben das registrierte Bedienobjekt und die Entfernung.
- Standardmäßig kann jeder Spieler, der das Bedienobjekt erreicht, die Rolle übernehmen. Eine zusätzliche Zugangsbeschränkung ist derzeit nicht vorgesehen.
- Die ACE-Aktionen erscheinen nur für berechtigte Ausbilder. Serverseitige Berechtigungsprüfung bleibt auch dann erforderlich, wenn die Aktion lokal ausgeblendet ist.
- Bei Respawn bleibt die Rolle während derselben Verbindung erhalten und wird an die neue Spielerfigur gebunden. Bei Verbindungsabbruch wird sie entfernt. Übungen laufen in ihrem aktuellen Zustand weiter.

### 3.2 ACE-Selbstinteraktion

Das Menü wird dynamisch aus der aktuellen Zonenliste erzeugt. Die Zone am Standort des Ausbilders erscheint zuerst und wird durch einen eindeutigen Textzusatz, beispielsweise „[HIER]“, hervorgehoben. Bei mehreren überlappenden Zonen erscheinen alle betroffenen Zonen zuerst. Weitere Zonen werden numerisch sortiert.

Die folgende Struktur beschreibt die Menüebenen. Die genaue ACE-Darstellung und die Aktualisierung dynamischer Unteraktionen sind in der Implementierungsphase zu prüfen.

```text
Übungssteuerung (ACE-Selbstinteraktion)
  [HIER] Zone 2 – Sanitätsausbildung [Unterbrochen]
    Übung fortsetzen
    Übung beenden
    Einstellungen
      Spielerschutz: Ein / Aus
      Alle Spieler heilen
      Countdown-Dauer
        3 / 5 / 10 / 15 / 30 Sekunden
  Zone 1 – Schießbahn [Bereit]
    Übung beginnen
    Einstellungen
      ...
  Zone 3 – Häuserkampf [Läuft]
    Übung unterbrechen
    Übung beenden
    Einstellungen
      ...
```

Der jeweilige Zustand ist im Zoneneintrag sichtbar. Nur gültige Folgeaktionen werden angeboten. Die Zielzone wird durch ihre ID fest an die Aktion gebunden, auch wenn der Ausbilder während der Bedienung die Zone wechselt. Einstellungen gelten für die ausgewählte Zone und sind für alle Ausbilder dieselben.

### 3.3 Benachrichtigungen der Übungsteilnehmer

| Einblendung | Darstellung und Dauer |
|---|---|
| ÜBUNGSBEGINN | Gut sichtbare Einblendung mit Countdown. Nach Beginn kurzzeitig eine Freigabemeldung. |
| ÜBUNGSUNTERBRECHUNG | Große, rote Einblendung am oberen Bildschirmrand. Dauerhaft bis zur Zustandsänderung oder zum Verlassen der Zone. Zusatz „Feuer einstellen – Anweisungen des Ausbilders abwarten“. |
| ÜBUNGSFORTSETZUNG | Auffällige Einblendung mit Countdown. Anschließend kurzzeitige Freigabemeldung. |
| ÜBUNGSENDE | Deutliche Einblendung für mehrere Sekunden, Zusatz „Feuer einstellen“. Nach einem späteren Zonenbeitritt kann eine kurze Zustandsmeldung angezeigt werden. |

Die Anzeige soll das eigene Spiel, Inventar, Sprachkommunikation oder medizinische ACE-Bedienung nicht blockieren. Sie wird clientlokal als eigene, nicht modale HUD-Ebene geführt. Bei Überlappungen gilt die Priorität Unterbrechung vor Countdown vor Ende bzw. Beginn. Die betroffene Zone wird genannt. Bei mehreren pausierten Zonen wird die Meldung erst entfernt, wenn keine davon mehr auf den Spieler zutrifft. Neue Spieler erhalten den aktuellen Zustand, keinen veralteten Countdown.

## 4. Zustandsmodell und Ablauf

| Zustand | KI-Simulation | Anzeige | Gültige Zustandsaktionen |
|---|---|---|---|
| Bereit | Deaktiviert | Keine | Beginnen |
| Start-Countdown | Deaktiviert | Übungsbeginn + Restzeit | Abbrechen, beenden |
| Laufend | Vorheriger Normalzustand | Kurzzeitige Freigabe | Unterbrechen, beenden |
| Unterbrochen | Deaktiviert | Dauerhafte Unterbrechung | Fortsetzen, beenden |
| Fortsetzungs-Countdown | Deaktiviert | Übungsfortsetzung + Restzeit | Erneut unterbrechen, beenden |
| Beendet | Deaktiviert | Kurzzeitiges Übungsende | Erneut beginnen |

```mermaid
stateDiagram-v2
    state "Bereit" as B
    state "Start-Countdown" as S
    state "Laufend" as L
    state "Unterbrochen" as U
    state "Fortsetzungs-Countdown" as F
    state "Beendet" as E
    [*] --> B
    B --> S: Beginnen
    S --> L: Countdown abgelaufen
    S --> B: Abbrechen
    L --> U: Unterbrechen
    U --> F: Fortsetzen
    F --> L: Countdown abgelaufen
    F --> U: Erneut unterbrechen
    L --> E: Beenden
    U --> E: Beenden
    S --> E: Beenden
    F --> E: Beenden
    E --> S: Erneut beginnen
```

Eine Unterbrechung behält den aktuellen Spielstand bei. Erneuter Übungsbeginn setzt keine Munition zurück, ersetzt keine zerstörten Fahrzeuge und belebt keine toten Einheiten. Das Beenden friert die KI wieder ein und beendet den optionalen Schutz. Die vorgeschlagenen Abbruchaktionen für einen Countdown verhindern, dass eine Übung gegen den Willen des Ausbilders freigegeben wird.

### 4.1 Standardwerte

| Einstellung | Standard |
|---|---|
| Initialzustand | Bereit |
| Countdown | 5 Sekunden, je Zone einstellbar |
| Spielerschutz | Aus |
| Zonenprüfung | Etwa alle 0,5 Sekunden, nach Lasttest anpassen |
| Einblendung Beginn / Ende / Freigabe | Etwa 5 Sekunden |
| Diagnoseprotokoll | Detailausgaben aus, Fehler immer protokollieren |
| Bedienobjekt-Reichweite | 3 m, konfigurierbar |

Die Werte sind in `output/settings.sqf` hinterlegt. Die Einzelheiten stehen in der [Anleitung](README.md).

## 5. Simulation und medizinische Funktionen

### 5.1 KI-Simulation

Sämtliche KI innerhalb der Zone werden unabhängig von der Fraktion betrachtet. Das schließt zivile KI, BLUFOR, OPFOR, Independent, generierte Übungspatienten und später gespawnte Verstärkungen ein.

- Die Mitgliedschaft wird räumlich bestimmt und regelmäßig aktualisiert. Der aktivierte Zustand eines Eden-Triggers ist für sie unerheblich.
- Der Server schaltet die Simulation mit `enableSimulationGlobal`. Die Tests umfassten serverlokale KI, ein KI-Fahrzeug und an einen Headless Client ausgelagerte KI.
- Ein zentraler serverseitiger Abgleich ermittelt den gewünschten Zustand aller betroffenen Objekte. Jedes Objekt wird pro Prüflauf höchstens einmal verarbeitet.
- Vor der ersten skriptbedingten Deaktivierung wird dessen ursprünglicher Simulationszustand gespeichert. Die Wiederherstellung erfolgt erst, wenn keine inaktive Zone mehr auf das Objekt zutrifft.
- Einheiten außerhalb der Zonen werden nicht neu eingefroren. Verlässt eine eingefrorene KI durch Transport oder Teleportation die betroffene Fläche, wird die Sperre aufgehoben, sofern keine weitere Zone sie verlangt.
- Neu gespawnte KI in einer inaktiven Zone wird beim nächsten Abgleich erfasst. Eine kurze Verzögerung bis zu diesem Abgleich ist möglich.
- Bei gelöschten oder verstorbenen KI und bei Wechseln zur Spielersteuerung wird der Verwaltungszustand bereinigt. Spielerfiguren werden niemals als KI eingefroren.
- Bei KI-besetzten Fahrzeugen wird auch das Fahrzeug berücksichtigt, damit die Bewegung während der Unterbrechung stoppt. Fahrzeuge mit menschlichen Insassen dürfen nicht eingefroren werden. Sobald kein Spieler mehr an Bord ist, gilt wieder die normale KI-Regel. Diese Ausnahme hält die Bewegungsfähigkeit der Teilnehmer aufrecht und muss erprobt werden.
- Bereits abgefeuerte Projektile werden nicht verändert. Ebenso wird kein pauschales Entfernen von Waffen, Munition oder Effekten vorgenommen.

**Überlappungsregel:** Ist ein Objekt Mitglied mehrerer Zonen, von denen mindestens eine inaktiv ist, bleibt es eingefroren. Eine einzelne wieder gestartete Zone darf keine Sperre einer anderen Zone aufheben.

Die Wiederherstellung setzt voraus, dass andere Missionsskripte während der Sperre nicht gleichzeitig denselben Simulationswert unabhängig verändern. Solche Konflikte sollen in Tests erkannt und dokumentiert werden.

### 5.2 Optionaler Spielerschutz

Der Schutz ist eine Einstellung pro Zone und zunächst deaktiviert. Er greift während einer aktiven Übungsunterbrechung und des anschließenden Fortsetzungs-Countdowns. Er wird bei Freigabe oder Übungsende, beim Verlassen der Zone und beim Abgeben der letzten wirksamen Schutzanforderung entfernt.

- Vor dem Aktivieren wird der ursprüngliche Schadensschutz jedes Spielers gesichert.
- Die Änderung wird auf der dafür zuständigen Maschine vorgenommen und beim Lokalitätswechsel erneut abgeglichen.
- Bei mehreren Zonen bleibt der Schutz erhalten, solange mindestens eine Zone ihn aktiv verlangt.
- Spieler, die neu in die Zone kommen oder respawnen, werden ebenfalls abgeglichen.
- Die Wiederherstellung darf vorbestehende Unverwundbarkeit nicht versehentlich entfernen.

Der Schutz soll zusätzlichen gewöhnlichen Spielschaden reduzieren bzw. verhindern. ACE-/KAT-internes Verbluten, Kreislaufprobleme oder andere bereits bestehende medizinische Zustände laufen weiter. Eine vollständige Unverwundbarkeit gegenüber sämtlichen medizinischen Effekten ist kein zugesagtes Ziel. Die tatsächliche Schutzwirkung unter dem Modpack muss erprobt werden.

### 5.3 Vollständige Heilung

- Einmalige, ausdrücklich ausgelöste Aktion unter **Einstellungen** der ausgewählten Zone.
- Eine Bestätigungsaktion im ACE-Menü verhindert versehentliches Auslösen.
- Geheilt werden alle lebenden Spieler, die sich zum Zeitpunkt der serverseitigen Ausführung in der Zielzone befinden, unabhängig von ihrer Seite und ihrer Ausbilderrolle.
- Die Eigentümer führen `ace_medical_fnc_fullHeal` für die eigene Figur aus. Das lokale Ereignis `ace_medical_FullHeal` löst die Bestätigung aus. Nach zehn Sekunden schließt der Server den Auftrag mit den bis dahin bestätigten Heilungen ab.
- Der anfragende Ausbilder erhält eine Rückmeldung über die ausgelöste Heilung. Eine Aussage über erfolgreich abgeschlossene Heilungen darf nur auf tatsächlichen Rückmeldungen beruhen.
- Tote Spieler werden nicht wiederbelebt. KI-Patienten des Patientengenerators werden durch diese Aktion nicht geheilt.

## 6. Architektur

Die Zustandsverwaltung, Netzwerkkommunikation, Simulation, medizinische Funktionen und lokalen Oberflächen sind getrennt. Das ACE-Menü und die Vanilla-Aktionen kennen nur die öffentlichen Schnittstellen. Sie ändern weder die KI-Simulation noch medizinische Werte selbst.

```mermaid
flowchart TD
    UI[Vanilla-Aktion und ACE-Menü] --> R[Anfrage und Berechtigung]
    R --> S[Server-Zonenverwaltung]
    S --> A[Mitgliedschaft und Zustandsabgleich]
    A --> E[Simulation und Spielerschutz]
    S --> M[Heilung]
    S --> P[Öffentlicher Zustandsstand]
    P --> H[Client-HUD und ACE-Menü]
```

### 6.1 Verzeichnisstruktur

Im Entwicklungsordner enthält `output` nur die Laufzeitdateien. In der Mission liegen diese direkt unter `exercise-script`. Das ZIP enthält eine eigenständige VR-Beispielmission mit einer identischen Kopie des Moduls.

```text
exercise-script/
  KONZEPT.md
  todo.md
  output/
    CfgFunctions.hpp
    CfgRemoteExec.hpp
    settings.sqf
    functions/
      core/
      zones/
      access/
      network/
      simulation/
      medical/
      ui/
    ui/
      notifications.hpp
  README.md
  Beispiel/
    description.ext
    mission.sqm
  EUDEF-Uebungssteuerung.zip
```

Alle HPP-Dateien ergänzen vorhandene Klassen. Die Einbindungsstellen sind in der [Anleitung](README.md) beschrieben.

### 6.2 Funktionsstruktur

Die 30 registrierten Funktionen tragen das Präfix `EUDEF_EX_fnc_`. Parameter, Rückgabewert und Ausführungsort stehen im Kopfkommentar der jeweiligen SQF-Datei.

| Modul / Funktion (ohne Präfix) | Ausführungsort | Aufgabe |
|---|---|---|
| **core / preInit** | Alle | Konfiguration laden, lokale Speicher und Serverregister vorbereiten. |
| core / postInit | Alle | Abhängigkeiten prüfen, Server- und Clientaufgaben einmalig starten. |
| core / checkDependencies | Alle | Verfügbarkeit der benötigten CBA-, ACE- und KAT-Schnittstellen prüfen und Fehler melden. |
| core / registerTerminal | Alle | Öffentliche Eden-Schnittstelle. Bedienobjekt registrieren und Vanilla-Aktionen initialisieren. |
| core / now | Alle | Im Multiplayer die gemeinsame Serverzeit und im Einzelspieler die Missionszeit liefern. |
| **zones / discoverZones** | Server | Trigger automatisch finden, IDs prüfen und Zone mit Standardzustand registrieren. |
| zones / getZones | Alle | Lesende, kopierte Ansicht der synchronisierten Zonen bereitstellen. |
| zones / getEntityZones | Server / Client | Räumliche Mitgliedschaft anhand Triggergeometrie bestimmen, auch für lokale Standortanzeige. |
| zones / setZoneState | Server | Erlaubte Zustandsübergänge und erwartete Revision prüfen, Countdown festlegen. |
| zones / setZoneSetting | Server | Erlaubte Einstellungswerte validieren und pro Zone ändern. |
| zones / updateZones | Server | Gemeinsamer zeitgesteuerter Abgleich. Countdowns auswerten, Mitgliedschaften und Effekte aktualisieren. |
| **access / setInstructor** | Server | Rolle nach Prüfung des Bedienobjekts und der Spieleridentität übernehmen bzw. abgeben. |
| access / isInstructor | Server / Client | Serverseitig Berechtigungsregister prüfen; lokal den bestätigten eigenen Rollenstatus abfragen. |
| **network / request** | Client / Server | Lokalen Auftrag mit ID und Zielzone erzeugen und versenden. |
| network / serverRequest | Server | Herkunft, Rolle, Nutzdaten und Revision prüfen; passende Fachfunktion ausführen. |
| network / receiveResult | Anfragender | Bestätigungen und Fehler dem richtigen Auftrag zuordnen. |
| network / publishState | Server | Konsistenten öffentlichen Zustand bei relevanten Änderungen und für JIP bereitstellen. |
| network / receiveState | Client | Zonenstand vom Server übernehmen und lokale Anzeige sowie Schutz aktualisieren. |
| **simulation / collectEntities** | Server | Infrage kommende KI, Fahrzeuge und Spieler effizient erfassen. |
| simulation / reconcileSimulation | Server | Aus Mitgliedschaften den Sollzustand berechnen, ursprüngliche Werte sichern und Simulation setzen bzw. wiederherstellen. |
| **medical / reconcileProtection** | Spielclient inkl. Host | Schutz aus dem bestätigten Zonenstand und der Position der eigenen Figur ableiten, ursprünglichen Wert sichern und wiederherstellen. |
| medical / healZonePlayers | Server | Zielspieler der ausgewählten Zone ermitteln und Heilaufträge gezielt verteilen. |
| medical / applyMedicalAction | Eigentümer | Autorisierten Heilauftrag für die eigene Figur ausführen. |
| medical / reportHeal | Server | Bestätigung dem Auftrag und der Spielerfigur zuordnen und einmalig zählen. |
| medical / finishHeals | Server | Vollständige oder abgelaufene Aufträge abschließen und Ergebnis melden. |
| **ui / addTerminalActions** | Client | Vanilla-Aktionen und sichtbare Bedingungen des Bedienobjekts einrichten. |
| ui / addSelfActions | Client | ACE-Selbstinteraktion einmalig registrieren. |
| ui / buildZoneActions | Client | Dynamische Zoneneinträge, aktuelle Standortmarkierung, Zustandsaktionen und Einstellungen erstellen. |
| ui / updateNotification | Client | Relevante Zustände aus dem aktuellen Zonenstand und der lokalen Position ableiten. |
| ui / showNotification | Client | Nicht modale Einblendung erzeugen, ändern und sauber entfernen. |

Weitere Hilfsfunktionen sind nur dann sinnvoll, wenn sie fachlich eigenständig sind oder eine komplizierte Lokalitäts- bzw. Fehlerbehandlung kapseln. Der UI-Bereich darf die internen Serverregister nicht verändern.

### 6.3 Datenmodell

| Datenbestand | Eigentümer | Inhalt |
|---|---|---|
| Zonenregister | Server | Eindeutige Zonennummer, Anzeigename, Triggerreferenz, Zustand, Revisionsnummer, Countdown-Endzeit, aktuelle Zoneinstellungen |
| Berechtigungen | Server | Identität und Verbindung der Ausbilder, registrierte Bedienobjekte |
| Simulationssperren | Server | Nur vom Modul selbst deaktivierte Einheiten und Fahrzeuge. Bei jeder Prüfung alle wirksamen Sperren gemeinsam berücksichtigen. |
| Spielerschutz | Spielclient inkl. Host | Geschützte lokale Figur und ihr ursprünglicher Schadensschutz |
| Request-Verwaltung | Server / Client | Fortlaufende Anfrage-ID je Verbindung, letzte verarbeitete Anfrage und Antwort, offene medizinische Aufträge |
| Öffentlicher Zonenstand | Server an alle Clients | ID, Name, Triggergeometrie, Zustand, Revision, Änderungszeit, Countdown-Endzeit und Einstellungen. Triggerobjekte bleiben im Serverregister. |
| Lokaler UI-Zustand | Je Client | Eigene Rolle, aktuelle Zonenmitgliedschaft, letzte Einblendung, Menü-/HUD-Handler |

Revisionsnummern werden bei Änderungen am Zonenzustand bzw. ihren Einstellungen erhöht. Die regelmäßige räumliche Mitgliedschaftsprüfung verändert die Revision nicht. Die Clients berechnen die sichtbare Restzeit aus der synchronisierten Serverzeit und der veröffentlichten Endzeit.

### 6.4 Multiplayer und Nebenläufigkeit

- Ein Server ist die maßgebliche Instanz. Ein Listen-Server muss die gleiche Logik nutzen wie ein Dedicated Server.
- Zustandsänderungen werden serverseitig ohne unterbrechbaren Zwischenstand verarbeitet. Bei gleichzeitigem Beginnen oder Fortsetzen derselben Zone wird nur eine gültige Aktion akzeptiert.
- Ein Bedienauftrag enthält seine Anfragenummer, die feste Zielzonen-ID, die Aktion und die benötigten Parameter. Änderungen am bestehenden Zonenzustand benötigen die erwartete Revision. Abgelaufene Menüs und wiederholte Requests dürfen keinen neuen Countdown oder zusätzliche Heilaufträge auslösen.
- Gleichzeitige Aufträge für verschiedene Zonen bleiben voneinander unabhängig.
- Jede Remote-Anfrage prüft die tatsächliche Absenderkennung, Spieleridentität und Berechtigung. Heil- oder Schutzbefehle müssen von der zuständigen Serverinstanz stammen. Nur fest definierte Aktionen sind zugelassen.
- Bei einem Zustandswechsel wird die Neubewertung der betroffenen Objekte angestoßen. Ein gemeinsamer Abgleich-Handler erfasst später eintretende, verlassende oder neu erzeugte Einheiten. Keine Dauerschleife pro KI.
- Später beitretende Spieler (JIP) erhalten den aktuellen Zonenstand. Sie bekommen ausschließlich noch gültige Effekte und Einblendungen, keine Wiederholung früherer Aktionen.
- Bei Respawn, Disconnect, Eigentümerwechsel, Objektlöschung und Missionsende werden Handler bzw. vorhandene Zustandsanforderungen korrekt gepflegt. Kein anderer Ausbilder verliert durch den Disconnect eines Ausbilders seine Rolle.
- Der Patientengenerator und weitere Simulationsskripte können dieselbe KI verwalten. Die Auswirkungen des Einfrierens auf medizinische Handler und mögliche Konflikte sind explizite Testfälle.

## 7. Abgrenzung

Nicht Teil des vereinbarten Umfangs sind individuelle Meldungstexte, Auswahl einzelner KI-Fraktionen, Übungszeitmessung, Pausieren des ACE-/KAT-Medizinsystems, Bearbeitung bereits abgefeuerter Projektile und automatisches Zurücksetzen des Szenarios. Es ist kein zusätzliches Konfigurationsfenster und keine individuelle Ausbildungsauswertung vorgesehen.

## 8. Qualitätsanforderungen und Abnahme

Die bestehende [SQF-/HPP-Referenz des EUDEF-Projekts](../medic-script/SQF_HPP.md) dient als allgemeine Basis für lesbaren SQF-/HPP-Code; die Architektur des Patientengenerators wird nicht übernommen.

- Deutsche Kopfkommentare mit Zweck, Parametern, Rückgabewert sowie Lokalität und Scheduling.
- Aussagekräftige englische Funktions-/Variablennamen, Modulpräfix, einheitliche Einrückung.
- Klare Schnittstellen und defensive Validierung. Besonders Netzwerkübergänge, ursprüngliche Zustände, Fahrzeugausnahme und Überlappungen mit Kommentaren erläutern.
- Jede Entwicklungsphase mit einem überprüfbaren Ergebnis abschließen und die Aufgabenliste laufend pflegen.
- Die ausführbaren Dateien im Paket und in der Beispielmission müssen mit `output` übereinstimmen.
- Statische Prüfung, Separattest in Arma, Prüfung in der tatsächlichen Mission, Multiplayer mit zwei regulären Spielclients und vollständigem Modpack klar unterscheiden.

### Verbindliche Abnahmeszenarien

| Szenario | Erwartung |
|---|---|
| Zwei getrennte Zonen | Unterbrechung von Zone A beeinflusst die laufende Zone B nicht. |
| Ausbilder außerhalb aller Zonen | Alle Zonen bleiben sichtbar und steuerbar. |
| Standortwechsel | Lokale Zone wird beim neuen Menüaufbau zuerst angezeigt. Der bereits gewählte Menüauftrag behält seine Ziel-ID. |
| Gleichzeitiger Zugriff | Zwei Ausbilder können unterschiedliche Zonen steuern. In derselben Zone werden widersprüchliche Aufträge korrekt abgewiesen. |
| Verstärkungen und externe Verschiebung | Neue KI innerhalb inaktiver Zonen wird erfasst. Beim Verlassen wird der frühere Zustand wiederhergestellt. |
| Überlappung | KI wird erst freigegeben, wenn alle zutreffenden Zonen ihre Sperre aufgehoben haben. |
| Fahrzeuge | Rein KI-besetztes Fahrzeug stoppt. Spieler in Fahrzeugen bleiben handlungsfähig. Wechsel der Besatzung und Aussteigen werden korrekt verarbeitet. |
| Ursprüngliche Werte | Bereits deaktivierte KI bleibt nach Freigabe deaktiviert. Vorbestehender Spielerschutz wird korrekt wiederhergestellt. |
| Heilung | Lebende Spieler der ausgewählten Zone werden einmalig geheilt. Spieler außerhalb und KI-Patienten bleiben unberührt. |
| JIP / Respawn | Aktueller Countdown bzw. Unterbrechung erscheint nach Beitritt oder Wiederbelebung. Keine doppelte Rollenregistrierung. |
| Ablehnung | Nichtausbilder, ungültige Terminals, abgelaufene Anfragen und ungültige Parameter können keinen Zustand verändern. |
| Zusammenspiel | Bestehende Patientengenerator-Funktionen bleiben nutzbar. Globaler ACE-/KAT-Zustand und fremde Missionseinstellungen bleiben unverändert. |
| Dauerbetrieb | Mehrere Zonen über wiederholte Übungszyklen ohne anwachsende Zahl von Handlern oder verwaiste Zustandsanforderungen. |

Die konkrete Aufgabenreihenfolge und offene Testnachweise stehen in [todo.md](todo.md).
