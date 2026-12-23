# EUDEF Patient Generator – Arbeitsstand

**23.12.2026 · Übergabe fertig.** [Bebilderte Einbau- und Bedienungsanleitung](output/README.md) und [ZIP-Paket](EUDEF-Patientengenerator.zip) fertiggestellt. 36 Netzwerkprüfungen mit Testadapter, 22 Prüfungen am unveränderten Paket und 60 Prüfungen im Testdisplay bestanden. Die Abnahme mit zwei regulären Spielclients und dem vollständigen EUDEF-Modpack ist offen.

Die Laufzeitdateien liegen in [output](output/). Die [Einbauanleitung](output/README.md) enthält Aufrufe für die Debug-Konsole. Die vorhandene EUDEF-Mission wurde nicht verändert.

Aktualisiere bei jedem erreichten Teilziel diese Liste. Haken stehen für erledigte Arbeit. Funktionsnachweise im Spiel separat dokumentieren.

## 1 · Core

- [x] Architekturplan und SQF/HPP-Regeln lesen, Zielordner und Bestand prüfen.
- [x] Modversionen, benötigte Funktionen und verfügbare Prüfwerkzeuge feststellen.
- [x] Einstellungen, Abhängigkeiten, Funktions- und Netzwerkregistrierung, wiederholbare Initialisierung einrichten.
- [x] Nummerierte Ablagen mit Lücken finden und sortieren. Mehrere Terminals vor und nach PostInit registrieren, ACE-Einstieg bereitstellen.

## 2 · Patientenverwaltung

- [x] Autoritative Serververwaltung, Anfragen, Berechtigungen, Rückmeldungen und synchronisierte Belegung implementieren.
- [x] Bis zu zehn Plätze je Ablage reservieren, Raster ausrichten, Gelände, Stockwerke und Hindernisse prüfen.
- [x] KI erstellen und einrichten, Patienten-ID und Platz beim Transport erhalten, Fehlschläge zurückrollen.
- [x] Liste und Anzahl abfragen, einzeln oder je Ablage löschen, verwaiste Einträge bereinigen.

## 3 · Medizin

- [x] Lokale ACE- und KAT-APIs gegen Modquellen prüfen und kapseln.
- [x] Wunden an sechs Regionen, Frakturen, Blutvolumen, Schmerzen und Bewusstsein anwenden.
- [x] Unterstützte KAT-Zustände für Atemwege, Atmung, Sauerstoff und Kreislauf abbilden. Zustandsabfrage und explizite Rücksetzung vorsehen.

## 4 · Überwachung

- [x] Soforttodschutz vor dem ersten Wundaufruf einrichten und Selbstbehandlung verhindern.
- [x] Verblutungsschutz und Kreislaufstillstand prüfen, Behandlungsfortschritt bewahren, Lokalität und Handler-Lebensdauer berücksichtigen.
- [x] Auf dem lokalen Dedicated Server Blut- und Sauerstoffgrenze, Kreislauftimer, simulierten Reanimationserfolg, ACE-Verband und Verladung erproben.
- [ ] In Arma mit EUDEF-Einstellungen Überlebenszeit, Atmung, Reanimation, Transport und reguläre Versorgung testen.

## 5 · Konfiguration

- [x] Gemeinsames Datenmodell und unabhängige Entwürfe mit Bearbeiten, Entfernen, Zurücksetzen und Parametern bereitstellen.
- [x] Eingaben, fachliche Abhängigkeiten und Statusregeln vor Bestätigung und serverseitig validieren.

## 6 · Vorlagen und Übergabe

- [x] Variable grüne, gelbe und rote Profile einschließlich wacher und bewusstloser roter Patienten hinterlegen.
- [x] Bearbeitbare Vorlagen für Schuss, Explosion, Sturz, Verbrennung, Polytrauma und Kreislaufstillstand bereitstellen.
- [x] Einbau und Debug-Konsolenaufrufe dokumentieren. Registrierung, Syntax, Daten, Schnittstellen und Fehlerfälle prüfen.
- [x] Alle 16 Varianten auf dem lokalen Dedicated Server erzeugen. Das wache rote Profil nach dem ersten Versuch neu abstimmen und erneut testen.
- [ ] In Eden Erzeugung und Löschen über die Konsole, Grenzen 0/10 und 10/10 sowie Profile mit dem Modpack erproben und kalibrieren.

## 7 · GUI

- [x] ACE-Aktion mit eigener dynamischer Oberfläche verbinden. Fenster öffnen, skalieren und sauber schließen.
- [x] Ablageauswahl, Live-Belegung und Tabs Simpel, Komplex, Verwalten einrichten.
- [x] Anklickbare Körpergrafik mit Markierungen, Wundliste, Parameter, Vorlagen und Statuswahl verbinden.
- [x] Entwurf lokal halten, Vorschau, Bearbeiten, Abbrechen, Zurücksetzen und Wiederverwenden anbieten.
- [x] Bestätigung mit Schutz vor Doppelklick, Antworten und Fehlern. Einzel- und Sammellöschung integrieren.

- [x] Syntax, Registrierung, Layout, Interaktionen und Fehlerpfade prüfen. Einbauanleitung aktualisieren.
- [ ] In Eden mit dem EUDEF-Modpack Bedienung, Lesbarkeit, Tastaturfokus und ACE-Einstieg abnehmen.

## 8 · Multiplayer-Abnahme und Übergabe

- [x] Anfragen pro Verbindung trennen, aktuelle Belegung und Löschbestätigungen bei konkurrierender Bedienung absichern.
- [x] Gleichzeitigen Zugriff mit zwei getrennten Headless Clients auf dem Testserver prüfen.
- [x] Verständliche Schritt-für-Schritt-Anleitung für Einbau, Bedienung und gemeinsamen Funktionstest erstellen.

- [x] Dedicated Server mit zwei Headless Clients, zwei Terminals, laufendem Beitritt und Wiederbeitritt prüfen.
- [x] Parallele letzte Platzvergabe, Wiederholungen, ungültige Anfragen, Abbrüche und veraltete Antworten in Netzwerk- und UI-Testmissionen prüfen.
- [x] Lokalitätswechsel und Rückgabe, Verladen, Tod, externe Löschung und Bereinigung von Gruppen und lokalen Fensterhandlern prüfen.
- [x] Beispielkonfiguration und 66 Laufzeitdateien aus dem ZIP in eine frische Testmission einbauen und prüfen.
- [ ] Mit zwei echten Spielclients auf Dedicated Server und Spielerhost den [Test zu zweit](output/README.md#test-zu-zweit) einschließlich ACE-Interaktion und Wiedereinstieg durchführen.
- [ ] Manuelles Tragen, Langzeitbetrieb, Serverprotokolle und Zusammenspiel mit dem vollständigen EUDEF-Modpack unter den konkreten Servereinstellungen prüfen.

## Phase 8 · Prüfergebnisse vom 23.12.2026

| Prüfung | Beobachtung |
|---|---|
| Netzwerk | 36/36 im Abschlusslauf auf einem lokalen Arma-3-Dedicated-Server mit CBA, ACE und EUDEF-KAT. Beide Headless Clients sahen dieselben Ablagen, IDs und Anzeigenamen. Anfragenummern wurden pro Verbindung getrennt. Nach Abmeldung wurde der alte Eintrag entfernt. |
| Gleichzeitige Bedienung | Bei 9/10 erhielt genau ein Bediener den letzten Platz. Bei 16 Anfragen auf eine leere Ablage entstanden zehn Patienten auf zehn verschiedenen Plätzen. Doppelte Anfragen, gleichzeitige Einzellöschung, geänderte Sammelauswahl und zwei parallele Sammellöschungen geprüft. |
| KI und Gruppen | Beim Wechsel des KI-Besitzers griff der Blutschutz auch auf dem Headless Client. Ein Zwischentest zeigte nach drei Sekunden noch eine leere Gruppe. Die zusätzliche Bereinigung eigener lokaler Gruppen löste das Problem. Nach dem letzten Durchlauf waren beide Ablagen, das Gruppenregister und die Liste der Patienten leer. |
| ZIP und Anleitung | 70 Dateien im Archiv überprüft. 66 Laufzeitdateien bytegleich mit dem Projekt, dazu README, zwei Abbildungen und Beispielkonfiguration. 22/22 Prüfungen mit unverändertem Modul aus dem Archiv auf dem Dedicated Server bestanden, darunter verspätete Ergebnisse, fehlender Absender und zwölf parallele lokale Erstellungsaufrufe. |
| Bedienung | 47/47 und 13/13 im gesonderten Testdisplay bestanden. Unter anderem blieben Entwurf und ID-Auswahl bei Änderungen erhalten. Der Name war in Verwaltung und Löschvorschau gleich. Es gelten die Einschränkungen des Testdisplays aus Phase 7. |
| Statische Prüfung und RPT | HEMTT kompilierte alle 58 SQF-Dateien mit der mitgelieferten Referenz. Online-Update nicht erreichbar. 48 Funktionsregistrierungen und sechs PAA-Dateien geprüft. Keine SQF-Laufzeitfehler im Abschlusslauf. Bekannte Startwarnung zu `a3_characters_f` und einmalige Meldung über ein fehlendes Netzwerkobjekt beim erzwungenen Verbindungsabbruch. |

**Testgrenze** – Der Dedicated Server erhielt von den Headless Clients keine reguläre Absenderkennung. Nur die separate Netzwerk-Testkopie nutzte daher den Eigentümer des verbundenen Headless-Client-Objekts als Absender. Das ausgelieferte Modul enthält keinen solchen Ersatz und weist Anfragen ohne gültige Zuordnung ab. Zwei Spieler mit regulärer Oberfläche, Spielerhost und vollständigem Modpack bleiben als praktische Abnahme offen.

## Phase 7 · Prüfergebnisse vom 23.12.2026

| Prüfung | Beobachtung |
|---|---|
| Statisch | 58 SQF-Dateien einschließlich 18 UI-Funktionen kompiliert. 48 Funktionsregistrierungen, HPP-Includes, Aufrufe, Dateipfade, sechs DXT5-Texturen und Trennung der UI von der Patientenverwaltung geprüft. HEMTT meldete keine Codewarnungen. Das Online-Update war nicht erreichbar, die mitgelieferte Referenz wurde verwendet. |
| Fenster und Entwurf | 47/47 Prüfungen im Arma-Testdisplay bestanden. Unter anderem Doppeltöffnung, drei Statusprofile, sieben komplexe Auswahlmöglichkeiten, alle sechs Körperregionen, Wunden und Frakturen, Dezimalkomma, ungültige Zahlen, Abbruch, Doppelklick, Wiederverwendung, Einzel- und Sammellöschung, ausbleibende und verspätete Antworten. |
| Live-Belegung und Bedienung | 10/10 weitere Prüfungen bestanden. Fehlende Ablagen, 10/10, freie Alternative, Auswahl nach fremder Löschung, Freigabe, Schließen und lokales Terminalereignis. Beim Abbau des übergeordneten Displays wurde der lokale Fensterzustand ebenfalls entfernt. |
| Geometrie | Positionen der 117 Controls aus Arma ausgelesen. In Simpel, Komplex, Verwalten und Vorschau liegen alle sichtbaren Controls im Fenster. Überlappungen der Klickflächen an Armen und Beinen beseitigt und erneut geprüft. |
| Unverändertes Auslieferungspaket | 11/11 Prüfungen auf dem lokalen Dedicated Server bestanden. Alle 67 Dateien der Testkopie waren bytegleich mit `output`. Geprüft wurden u. a. Serverstart ohne automatisch geöffnetes Fenster, separater Aufbau der Controls, Erstellung, Ablehnung einer veralteten ID-Liste, bestätigte Sammellöschung und Kompatibilität zum Konsolenaufruf. Die bereits bekannte Startwarnung zu `a3_characters_f` trat vor dem Missionsstart erneut auf. Keine SQF-Laufzeitfehler im Abschlusslauf. |

Die automatischen Bedienprüfungen liefen in einer **separaten Testkopie** mit dem kurzzeitig verfügbaren Startdisplay des Dedicated Servers auf Stratis. Diese Kopie nutzte Display 63 anstelle des Spielerdisplays 46 und übersprang die Spieler- und Distanzprüfung am Fenster. Die Steuerung erfolgte mit Arma-Button- und Listenevents. Wegen der kurzen Lebensdauer des Startdisplays wurde die Wartefrist nach dem Test des Doppelklickschutzes für weitere Bestätigungen im Testzustand vorgezogen. Der endgültige Code in `output` enthält keine dieser Testanpassungen.

**Noch in Eden prüfen** — ACE-Aktion am Laptop mit einem Spieler, Lesbarkeit und Skalierung bei verschiedenen Auflösungen und UI-Größen, Maus- und Tastaturfokus, Esc, Reichweitenabbruch und das vollständige EUDEF-Modpack. Die automatischen Prüfungen ersetzen weder diesen Sichttest noch die Multiplayer-Abnahme.

## Phasen 1–6 · Prüfergebnisse vom 23.12.2026

Separate Testmission auf Stratis mit lokalem Arma-3-Dedicated-Server, CBA 3.20.0.261124, ACE 3.21.4.117 und EUDEF-KAT aus Workshop-Paket 3840792456. Keine verbundenen Spieler. Die globalen Einstellungen wurden nicht verändert. Die konkreten Einstellungen des EUDEF-Spielservers lagen für diese Abnahme nicht vor.

| Prüfung | Beobachtung |
|---|---|
| Statische Prüfung | HEMTT hat beide HPP-Fragmente in einer Testkonfiguration verarbeitet und 40 SQF-Dateien kompiliert. Exitcode 0. Das Online-Update war nicht erreichbar, HEMTT verwendete die mitgelieferte Befehlsreferenz. Alle 30 Funktionen, Pfade, Kopfkommentare und neun Vorlagendateien wurden zusätzlich abgeglichen. |
| Separater Funktionstest | 36 von 36 Prüfungen bestanden. Unter anderem fehlende Ablagen, Reihenfolge 2 und 10, wiederholte Initialisierung, unabhängige Entwürfe, ungültige Daten, wiederholte Anfrage, falsche Ablage, Fremdlöschung, Vollheilung und Wiederbelegung. |
| Platzvergabe | Am ersten Ort sieben nutzbare Plätze. Auf freier Fläche 0/10 bis 10/10 erreicht, elfte Erstellung abgelehnt. Alle 16 Varianten gleichzeitig auf zwei Ablagen erzeugt und anschließend entfernt. |
| Status Rot | Im ersten Versuch fiel die wache Variante zu schnell aus. Nach Anpassung der Blutung war Variante 0 am Messpunkt bei Missionssekunde 40 wach. Variante 1 war bewusstlos. Keine feste Ausfallzeit garantiert. |
| Blut und Atmung | Im Test 3,9 Liter bei einem roten Patienten und 3,85 Liter beim schwereren Polytrauma beobachtet. Bei einer KAT-Todesschwelle von 65 Prozent hob der Monitor einen auf 70 Prozent abgesenkten Wert auf 73 Prozent. Ein zusätzlicher Patient mit 48 Wunden lebte nach 20 Sekunden. |
| Kreislauf | Bei Asystolie und Kammerflimmern die ACE-Restzeit testweise auf acht Sekunden verkürzt. Beide Timer kehrten auf rund 30 Sekunden zurück. Nach dem simulierten ACE-Ereignis für erfolgreiche Reanimation endete der Stillstand und der Timer blieb gelöscht. Die komplette Behandlung durch einen Spieler ist noch offen. |
| Behandlung und Transport | Nach einem über ACE angelegten Verband blieb die behandelte Wunde geschlossen. ACE-Verladung in einen bereitstehenden Sanitäts-Lkw behielt die Zuordnung bei. Die Einzellöschung entfernte den Insassen und ließ den Lkw bestehen. Der erste Versuch direkt im Erstellungsframe des Fahrzeugs war fehlgeschlagen. |
| Protokoll und Grenzen | Beim Serverstart erschien vor dem Laden der Testmission eine Warnung zu `a3_characters_f`. Die Mission lief bis zum Ende. Keine SQF-Laufzeitfehler des Generators im abschließenden Lauf. ACE-Menü, manuelles Tragen, Reanimation durch Spieler, Langzeitverhalten und Mehrclientbetrieb sind noch zu prüfen. |
