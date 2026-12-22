# Pionierausbildung für Arma 3

## 1 Erster Durchgang am Betriebshof

**Auftrag für die Gruppe** · „Vor der Zufahrt liegt ein verdächtiges Objekt. Die Werkstatt ist verschlossen. Unser Lkw steht mit einem Schaden auf dem Hof. Klärt die Zufahrt, stellt den Zugang zur Werkstatt her und meldet, ob der Lkw aus eigener Kraft zurückkommt.“

1. **Gruppenführung** · Zeige den Wartepunkt der Kolonne und drei Arbeitsstellen auf der Karte. Nenne die Zufahrt **S1**, die Werkstatttür **T1** und den Lkw **F1**. Lege fest, wer die Kolonne wieder in Bewegung setzt. Lass den Pionier den Auftrag wiederholen.
2. **Sicherung** · Halte die nachfolgenden Spieler am Wartepunkt. Markiere S1 mit Spielzeit und Status im vereinbarten Kartenkanal. Bestätige „Kolonne steht. S1 gesperrt.“ Erst jetzt beginnt der Pionier mit dem ersten Übungsobjekt.
3. **Pionier** · Ordne die Anzeige einem System zu. Hast du ein IEDD-Übungsobjekt mit `Disarm`, eine ACE-Aktion mit Fortschrittsbalken oder ein TLB-Spielfenster? Bearbeite genau die vorbereitete Aufgabe nach [Abschnitt 3](#3-detektor-und-iedd-notebook) oder [Abschnitt 4](#4-ace-und-tlb). Melde das Ergebnis für dieses Objekt. Bleibt es ungeklärt, bleibt S1 gesperrt.
4. **Gruppenführung** · Bestätige die Meldung. Gib dem Trupp bei geklärter Zufahrt den Weg zu T1 frei. Die Kolonne wartet weiter. Solange S1 ungeklärt ist, benutzt der Trupp ausschließlich den Ersatzweg.
5. **Pionier** · Lass dir an T1 bestätigen, ob die Tür funktionsfähig bleiben soll. Prüfe `Door` und die verfügbaren Werkzeuge. Öffne die Tür nach [Abschnitt 5](#5-werkstatttür). Der Helfer passiert die Öffnung und bestätigt, ob sich die Tür wieder schließen lässt.
6. **Fahrer** · Identifiziere F1, nenne die beobachtete Störung, schalte den Motor ab und bestätige den Stillstand. Melde, ob der Schlüssel vorhanden ist. Bei Brand, Folgeexplosionen oder einem ungeklärten Fund am Fahrzeug stoppt die technische Arbeit.
7. **Pionier und Helfer** · Öffnet über die ACE-Interaktion am Fahrzeug `Diagnose Vehicle`. Lest **Teil, Zustand und Bedarf** ab. Der Helfer nennt das angeforderte Teil vor dem Ausladen noch einmal. Repariert zunächst den Fehler, der den Fahrversuch verhindert.
8. **Fahrer und Führung** · Der Pionier meldet „Arbeit beendet, alle vom Fahrzeug weg“. Der Fahrer prüft auf der vorgesehenen Fläche Anfahren, Lenken und Bremsen. Der Pionier nennt Restschäden und Materialverbrauch. Die Führung entscheidet getrennt über Fahrweg und Fahrzeug.

![Übungshof mit Wartepunkt der Kolonne, Fundstelle S1, Werkstatttür T1 und dem beschädigten Lkw F1.](bilder/01-betriebshof.png)

> **So klingt die Abschlussmeldung**  
> „Führung von Pionier. 1438. S1 bleibt gesperrt, Objekt nicht eindeutig zugeordnet. T1 über den Ersatzweg erreicht, Tür passierbar und wieder zu schließen. F1 fährt und lenkt, Licht links bleibt ausgefallen. Ein Rad verbaut. Erbitte Rückfahrt über den Ersatzweg.“

Diese Ausbildung bezieht sich auf **Arma 3 mit dem lokalen EUDEF-Preset**. Die Klickwege beruhen auf den installierten Addons und den verlinkten Modbeschreibungen. Der Betriebshof, die Aufgabenteilung, Zeitansätze und Bewertung sind eigene EUDEF-Übungsvorschläge. Die sechs Abbildungen sind Lernskizzen. Für reale Kampfmittel oder Arbeiten an echten Fahrzeugen ist die Unterlage ungeeignet.

| Ich brauche gerade … | Direkt zum Ablauf |
|---|---|
| Ausrüstung, Rollen, Tasten oder Voraussetzungen | [2 · Vorbereitung](#2-vorbereitung) |
| Minendetektor, Notizbuch, Übungsobjekt und Neustart | [3 · IEDD Notebook](#3-detektor-und-iedd-notebook) |
| ACE-Entschärfen, TLB-Fenster und Abbruch | [4 · ACE und TLB](#4-ace-und-tlb) |
| Door, Lock Pick Kit, Paperclip und Lock Popper | [5 · Werkstatttür](#5-werkstatttür) |
| Fahrzeugzugang, Zündsperre und Tasteneingaben | [6 · Fahrzeugzugang und QTE](#6-fahrzeugzugang-und-qte) |
| Fahrzeugschaden, Brand oder Wrack | [7 · Schadensbild](#7-schadensbild) |
| Kisteninhalt, Baugruppen, Laden und Entladen | [8 · Material und Fracht](#8-material-und-fracht) |
| Diagnose und Reparatur mit Verbrauchsmaterial | [9 · Minor Parts](#9-diagnose-und-kleinteile) |
| Ausbau, Tausch, Rad und Kette | [10 · Major Parts](#10-baugruppen-rad-und-kette) |
| Bergen, Abschleppen, Funktionsprüfung und Übergabe | [11 · Bergung und Abnahme](#11-bergung-und-abnahme) |
| Fehlersuche oder einen vollständigen Ausbildungsabend | [12 · Fehlersuche](#12-fehlersuche) · [13 · Übungsplan](#13-ausbildungsplan) · [14 · Quellen](#14-quellen-und-prüfstand) |

## 2 Vorbereitung

### Zuständigkeiten vor dem ersten Klick

| Rolle | Was du übernimmst | Wann die nächste Person übernimmt |
|---|---|---|
| **Gruppenführung** | Ort, Priorität, erlaubte Wirkung und Abbruchbedingung benennen. Andere Spieler über Sperrungen und Umleitungen informieren. | Der Pionier hat Ort und Auftrag richtig wiederholt. |
| **Pionier** | System erkennen, Interaktion bedienen, Zustand vor und nach der Aktion vergleichen. Bei unklarer Anzeige unterbrechen. | Der Helfer kennt die genaue Anforderung oder der Fahrer erhält die Prüffreigabe. |
| **Helfer / Materialwart** | Ausrüstung prüfen, Ersatzteil beschaffen, Altteil und Neuteil trennen, Verbrauch mitschreiben. | Der Pionier bestätigt den passenden Gegenstand am Arbeitsort. |
| **Fahrer / Besatzung** | Letzte funktionierende und ausgefallene Fahrzeugfunktionen nennen. Motor aus lassen. Nach der Übergabe die Funktionen prüfen. | Der Fahrer hat das Ergebnis und die Einschränkungen gemeldet. |
| **Sicherung / Melder** | Wartepunkt betreuen, Mitspieler aus der laufenden Interaktion heraushalten, Karte und Funk aktuell halten. | Die Führung hebt die Sperrung auf oder übergibt den Punkt ausdrücklich. |

**Kleine Gruppe** · Mit drei Spielern führt einer und betreut den Wartepunkt. Einer bedient das System. Der dritte ist Helfer und später Fahrer. Während er Material trägt, bleibt das Fahrzeug stehen. Nach jeder Station wechselt der Bediener.

### Tasten, die jeder einmal zeigt

| Eingabe im Standardprofil | Verwendung |
|---|---|
| `Windows links` halten | **ACE-Fremdinteraktion**. Auf Tür, Fahrzeug, Bauteil, Kiste oder Übungsobjekt schauen. Den gewünschten Eintrag anwählen und die Taste entsprechend dem eingestellten ACE-Menü loslassen. |
| `Strg links` + `Windows links` | **ACE-Selbstinteraktion**. Eigene Ausrüstung, Detektor, Notebook und je nach Sitzplatz Fahrzeugaktionen. |
| `I` | Inventar des Spielers oder eines zugänglichen Behälters öffnen. Einzelne Kits entnehmen und nachzählen. |
| `M` | Karte öffnen. Mit Doppelklick einen Marker im gewählten Kanal setzen. Karte vor dem Öffnen des Notizbuchs schließen. |
| `Shift` + `Pfeil runter` | IEDD Notebook öffnen. Die Belegung ist änderbar. |
| Mausrad | Arma-Aktionsmenü. In den installierten Fassungen unter anderem für Aufrichten und Abschleppseile. |
| `Esc` oder `Back Away` | Je nach Fenster abbrechen oder schließen. Danach prüfen, welche Veränderungen am Objekt bereits gespeichert sind. |

Bei geänderter Belegung unter **Optionen → Steuerung → Addons konfigurieren** die Aktionen von ACE, IEDD Notebook und TLB nachsehen. Die **Addon-Einstellungen** regeln dagegen Voraussetzungen und Spielverhalten. Der Server kann Werte vorgeben. Prüft diese vor Beginn gemeinsam. [ACE-Interaktionen][acei] · [ACE-Tastenübersicht][keys]

### Ausrüstungsprüfung nach Station

| Station | Was der Pionier im Spiel braucht | Was der Helfer bereitstellt |
|---|---|---|
| S1 · Erkennen und Melden | Karte, Funk, ACE-Detektor `VMH3` oder `VMM3` | Bekannte Testanzeige und ein unauffälliges Vergleichsobjekt |
| S1 · IEDD | `IEDD Notebook`, `ACE Defusal Kit` und eine passende Rollenfreigabe. Für die optionale Aktion `Dig up` je nach Einstellung ein `Entrenching Tool`. | `IEDD Equipment Box` sowie ausdrücklich als `Training IED` bezeichnete Objekte |
| T1 · Tür | `Lock Pick Kit` und `Paperclip`. Die Variante `Lock Popper` bleibt für die gesondert beauftragte Spielvorführung. | Eine verschlossene, eine normal bedienbare Tür und eine Ersatztür für Wiederholungen |
| F1 · Fahrzeug | Werkzeugkasten `ToolKit`, mehrere `Spare Parts Kit` im eigenen Inventar, passende Ingenieurstufe | Ersatzrad, Kette, Ersatzteilbox, eine zum Testfahrzeug passende Baugruppe und ein Reparaturplatz |
| Bergung | Eingeteilter Fahrer, gegebenenfalls Werkzeugkasten | Für die Übung geeignetes Zugfahrzeug, freie Testfläche, gegebenenfalls ein als Reparaturfahrzeug eingestuftes Fahrzeug |

### Drei Berechtigungen prüfen

1. **EOD** steht für Kampfmittelbeseitigung. IEDD kann das EOD-Merkmal oder die Spielrolle `Explosive Specialist` und zusätzlich ein `Defusal Kit` verlangen. Ein Notizbuch allein genügt dann nicht.
2. **Engineer** ist die ACE-Ingenieurstufe. Das Spiel unterscheidet unter anderem `None`, `Engineer` und `Adv. Engineer`. Die Berechtigungen für Rad, Kette und große Baugruppen können auseinanderfallen. Prüfe jede Aufgabe am tatsächlichen Spielerplatz.
3. **Reparaturort** · Die Einstellungen können größere Arbeiten überall, nur bei einem Reparaturfahrzeug, nur in einer Werkstatt oder an einem von beiden erlauben. Ein Hallenmodell oder ein Lkw mit Ersatzteilen erhält dadurch noch keine ACE-Reparaturfunktion. Prüft den Ort mit einer bekannten Baugruppe.

**Kurzer Funktionstest** · Ein Spieler öffnet das Notizbuch, ein zweiter zeigt `Door` an der Testtür, der dritte öffnet `Diagnose Vehicle` am unverschlossenen Lkw mit abgestelltem Motor. Wiederholt die Prüfung nach dem Rollenwechsel. So erkennt ihr früh, ob eine Aktion an der Rolle, am Gerät oder an der Umgebung hängt.

## 3 Detektor und IEDD Notebook

**Stationsziel** · Der Pionier erkennt das verwendete Spielsystem, ordnet ein Trainingsobjekt mithilfe des Notizbuchs zu und meldet das Ergebnis einschließlich aller offenen Punkte. Der zweite Spieler hält den Verkehr an und führt die Karte.

### 3.1 Den ACE-Detektor betriebsbereit machen

1. **Ausbilder** · Stelle einen bekannten, vom verwendeten Detektor erkannten Testgegenstand und einen zweiten Vergleichsgegenstand bereit. Prüfe mit demselben Preset, ob die vorgesehene Rückmeldung ausgelöst wird.
2. **Pionier** · Nimm einen `VMH3` oder `VMM3` auf. Wähle den Detektor wie eine Waffe und nimm ihn in die Hand. Liegt er im Rucksack oder ist eine andere Waffe aktiv, kann der Menüpunkt fehlen.
3. Öffne `Strg links` + `Windows links` → **Ausrüstung → Metalldetektor → Aktivieren**. Kontrolliere, ob das Menü danach `Deaktivieren` anbietet.
4. Wähle bei Bedarf **Kopfhörer verbinden**. Prüfe am Testgegenstand, ob du das Signal hörst. Melde deinem Helfer eine erkannte Anzeige. Vereinbart vor der eigentlichen Aufgabe, wer das Ergebnis weitergibt.
5. Vergleiche die Rückmeldung am zweiten Gegenstand. Melde „Signal am Testobjekt bestätigt“ oder „Keine Anzeige bei diesem Objekt“. Gib eine Strecke allein aufgrund eines stummen Detektors nicht frei.

**Warum ein Testgegenstand wichtig ist** · IEDD kann die Erkennbarkeit für ACE-Detektoren und den Arma-Minendetektor getrennt beeinflussen. Die spielinterne Detektoranzeige verrät dir auch nicht, welche Mod das Objekt steuert. [ACE Mine Detector][detector] · [IEDD Notebook][iedd]

### 3.2 S1 sperren und den Fund weitergeben

1. **Erster Spieler** · Unterbrich die Fahrt im Spiel. Melde „Halt, S1, unbekanntes Objekt an der Zufahrt“. Vermeide gleichzeitige Aktionen mehrerer Spieler am Objekt.
2. **Helfer** · Setze im abgestimmten Kanal einen Marker, zum Beispiel `S1 | 1412 | Zufahrt | ungeklärt`. Melde dem nachfolgenden Fahrer den benannten Wartepunkt. Lass dir bestätigen, dass der Marker sichtbar ist.
3. **Führung** · Benenne den Bearbeiter. Kläre, ob nur der Fund gemeldet, eine bestimmte Simulation abgeschlossen oder der Verkehr umgeleitet werden soll. Lege fest, wann du einen Zwischenstand brauchst.
4. **Pionier** · Melde den beobachteten Objekttyp, die angebotene Spielaktion und deine nächste Absicht. Trenne Anzeige und Vermutung. Eine Kiste kann zur Kulisse des Szenarios gehören.

![Drei unterschiedliche Bedienwege im Vergleich. IEDD nutzt sein Notizbuch, ACE kann einen Fortschrittsbalken zeigen und TLB öffnet ein eigenes Spielfenster.](bilder/02-systeme.png)

| Das erkennst du auf dem Bildschirm | Deshalb gehst du so weiter |
|---|---|
| Der Ausbilder hat ein `Training IED` aus IEDD platziert. Das Objekt bietet `Disarm` und gegebenenfalls `Rearm`. | Öffne das passende Notizbuchregister. Bleibe bei den Aktionen dieses Objekts. |
| Nach `Entschärfen` läuft ein ACE-Fortschrittsbalken. | Beobachte den Balken und kontrolliere das Spielergebnis nach Abschluss. |
| Ein eigenes Fenster trägt `IED – RENDER SAFE`, `MINE – RENDER SAFE` oder `TRIPWIRE – RENDER SAFE`. | TLB hat die ACE-Interaktion übernommen. Lies den Aufgabentitel und die im Fenster angezeigte Stufe. |
| Nur ein Tastentext oder eine Pfeilfolge erscheint zusätzlich zum Balken. | Prüfe [Quick Time Events](#6-fahrzeugzugang-und-qte). Diese Eingabe kann eine vorhandene ACE-Aktion begleiten. |
| Es gibt kein passendes Menü. | Melde „Objekt nicht zugeordnet“. Der Ausbilder prüft Objektklasse, Berechtigung und Ausrüstung. Bis zur Klärung bleibt der Marker bestehen. |

### 3.3 Das richtige Notizbuch öffnen

Im EUDEF-Paket steckt zusätzlich **KAT – Notebook**. Für diese Station suchst du **IEDD Notebook**. Der Gegenstand heißt intern `iedd_item_notebook`. Der Ausbilder findet die zugehörige Ausrüstung über `IEDD Equipment Box`.

1. **Pionier** · Prüfe das eigene Inventar. Schließe Karte und andere Dialoge. Verwende die normale Sicht deiner Spielfigur und lege eine Nacht- oder Wärmebildansicht ab.
2. Drücke **Shift + Pfeil runter**. Alternativ über die ACE-Selbstinteraktion **Ausrüstung → IEDD Notebook Menu → Open IEDD Notebook**. `Drop IEDD Notebook` legt das Buch ab.
3. Wähle **Contents** für die Übersicht. **Introduction** und **About IEDs** erklären die Spielregeln. Über die seitlichen Register wechselst du die Objektgruppe. Mit **Previous** und **Next** blätterst du innerhalb des Registers.
4. Suche für die Grundübung `Training IED Cardboard Box` das Register **Cardboard box variations**. Vergleiche die sichtbare Spielgrafik mit der Seite. Nenne dem Helfer **Register und Variante**. Der Helfer gleicht sie mit der Übungsvorgabe ab.
5. Passt keine Abbildung eindeutig, melde genau das. Ein ähnlich aussehender Gegenstand kann zu einer anderen Variante oder einer ganz anderen Mod gehören. Beende den Vergleich mit `Esc`.
6. Bei bestätigter Variante öffnest du **am Trainingsobjekt** das ACE-Menü **Disarm**. Nutze die im Spiel für diese Variante angezeigten Auswahlmöglichkeiten und die dazugehörige Notebook-Seite. Warte nach jeder Auswahl die Rückmeldung ab. Prüfe vor dem Fortsetzen, ob die Spielanzeige gewechselt hat.
7. Lass den Ausbilder das Ergebnis kontrollieren. Gib Typ, Spielstatus und verbleibende Sperrung durch. Ein verschwundenes Menü allein kann auch auf eine unterbrochene Interaktion zurückgehen.

**Wenn das Buch nicht öffnet** · Bleib als Fahrer stehen oder steige aus. Schließe die Karte, verlasse Fremdkameras und kehre zur normalen Sicht zurück. Öffnen beim Schwimmen ist gesperrt. Die lokale Mod enthält zusätzlich eine einschaltbare Sperre im Umkreis von **20 Spielmetern** um bestimmte IEDD-Objekte. Besprecht die Variante dann am eingerichteten Besprechungspunkt. Dieser Wert beschreibt ausschließlich die Menüsperre.

### 3.4 Übungsobjekte wiederverwenden

**Ausbilder** · Wähle im Editor unter **IEDD Notebook → Training IEDs** ein ausdrücklich gekennzeichnetes Übungsobjekt. Der Klassenname `iedd_ied_Training_Cardboard` eignet sich zum Suchen. Lege ein zweites, unabhängiges Trainingsobjekt bereit, falls das erste nach einem Fehlversuch ersetzt werden muss.

| Durchgang | Bedienung durch den Ausbilder | Leistung des Pioniers |
|---|---|---|
| Vormachen | Stelle das Übungsobjekt und das richtige Register gemeinsam vor. Zeige, wie sich das Aktionsmenü nach der Eingabe verändert. | Der Pionier zeigt die richtige Seite und erklärt den Status. |
| Wiederholen | Am Trainingsobjekt **Rearm → Keep variation** wählen. Prüfen, ob die Aufgabe wieder aktiv ist. | Derselbe Teilnehmer wiederholt die Aufgabe ohne Vorsagen. |
| Rollenwechsel | **Rearm → Random variation** wählen. Zufall kann erneut dieselbe Ausführung ergeben. | Der nächste Pionier ordnet die Anzeige selbst zu und erkennt auch eine Wiederholung. |
| Abschluss | Melde das Stationsende und sichere den Marker gegen Verwechslung mit einem noch offenen Auftrag. | Der Teilnehmer benennt Erfolg, Fehlversuch oder Abbruch zutreffend. |

### 3.5 Sonderfälle im Spiel

- **`Dig up` erscheint.** Das Objekt bietet eine vorgeschaltete Spielaktion. Prüfe die für den Slot geltende Rollenfreigabe und das geforderte `Entrenching Tool`. Lass den Balken abschließen und ordne das anschließend sichtbare Menü neu zu.
- **Fahrzeugbezug.** IEDD verwendet **VBIED** für ein fahrzeuggebundenes Spielobjekt. Melde Fahrzeugkennung, Ort und Status. Die Besatzung wartet mit Einsteigen, Motorstart, Abschleppen und Diagnose. Die IEDD-Station endet erst mit einer bestätigten Übergabe. Das Register **VBIED variations** ist vom Reparaturfenster getrennt.
- **Personenbezug.** Behandle eine gesonderte Szenarioanzeige an einer Figur als eigenen Auftrag. Informiere Führung und Sanität im Spiel. Die Freigabe des Fahrwegs sagt nichts über den Status der Figur aus.
- **Mehrere Gegenstände.** Das [IEDD Composition Pack][icp] liefert vorbereitete Objektgruppen für Eden und Zeus. Beschrifte bei mehreren Befunden `S1a` und `S1b`. Solange S1b ungeklärt ist, bleibt die Zufahrt auch nach Abschluss von S1a gesperrt. Für den ersten Durchgang verwendet ihr einzelne Trainingsobjekte.

## 4 ACE und TLB

### 4.1 Standardaktion mit ACE3

1. **Ausbilder** · Benenne ein dafür vorbereitetes ACE-Übungsobjekt. Der Teilnehmer soll später dieselbe Ausgangsaktion mit der TLB-Anzeige vergleichen können.
2. **Pionier** · Prüfe das Entschärfungskit im eigenen Inventar. Öffne am Spielobjekt mit `Windows links` die Aktion **Entschärfen** (`Defuse`). Die Bezeichnung kann je nach Objekt und Sprachversion abweichen.
3. Läuft ein Fortschrittsbalken, lasse die Aktion auslaufen. Ein Dialogwechsel, eine Bewegung oder ein abgebrochener Balken kann die Arbeit unterbrechen. Prüfe den Zustand danach noch einmal.
4. Öffnet sich ein ganzes Spielfenster, lies den Titel vor. **Helfer** · Bestätige, welches Fenster der Pionier gerade bedient. Benutze dasselbe Objekt nicht gleichzeitig.
5. **Pionier** · Melde das Ergebnis. Der Ausbilder gleicht es mit dem vorgesehenen Spielzustand ab. Aktualisiere den Marker erst nach der Bestätigung. [ACE Explosives][explosives]

### 4.2 TLB – Interactive Defusal bedienen

TLB kann die normale ACE-Aktion ersetzen. Der Menütext sieht davor gleich aus. Die Option **TLB Interactions → Interactive Defusal → Replace ACE defusal** beeinflusst, ob ihr überhaupt ein Spielfenster bekommt. Die eigenen IEDD-Aktionen laufen über einen anderen Menüweg.

| Fenster | Was du auf dem Bildschirm bedienst | Was du dem Helfer meldest |
|---|---|---|
| **IED – RENDER SAFE** | Lies die Stufenanzeige. Der Dialog kann die Phasen `EXCAVATE`, `STRIP TAPE` und `TEST AND CUT` anzeigen. Klicke nur die für die aktuelle Spielphase freigegebenen Schaltflächen an. Kontrolliere die Statuszeile, bevor du den nächsten Klick ausführst. | Aktuelle Phase, sichtbare Meldung, Fortschritt oder offene Entscheidung. Die Zuordnung gilt nur für die angezeigte Spielvariante. |
| **MINE – RENDER SAFE** | Das Spielfeld zeigt ein Raster und die jeweils verfügbare Werkzeugauswahl. Beobachte die Felder, die Spielanzeige `SLIPS` und den Haltebalken. Wenn `HOLD` erscheint, verwende die eingeblendete Taste oder halte die Schaltfläche gedrückt. | Phase, verbliebene Fehlversuche laut Anzeige und ob die Eingabe angenommen wurde. |
| **TRIPWIRE – RENDER SAFE** | Folge den auf dem Bildschirm markierten Abschnitten und den wechselnden Aufgaben. Prüfe auch nach einem abgeschlossenen Abschnitt, ob der Dialog eine weitere Spielaufgabe anzeigt. | Aktiver Abschnitt, mögliche Folgeaufgabe und Abschlussstatus. |

**Bedienprobe vor der Wertung** · Der Ausbilder zeigt einmal eine Mausauswahl, einen gehaltenen Befehl und die Statuszeile. Die Standardtaste für die TLB-Haltefunktion ist die **Leertaste**. In der Teilnehmeransicht hat die eingeblendete Belegung Vorrang. Ein grauer Knopf kann bedeuten, dass gerade eine andere Aktion läuft. Warte deren Ende ab.

**Abbruch im Dialog** · Mit `BACK AWAY` kannst du aussteigen. Melde „Bearbeitung unterbrochen, S1 bleibt gesperrt“. Bei aktiviertem TLB-Zeitlimit kann bereits verbrauchte Spielzeit erhalten bleiben. Das Schließen liefert keinen Neustart. Auch die Funktion `Rearm → Keep variation` aus IEDD gehört nicht zu diesem Fenster.

**Ausbilderprüfung** · Für einen ersten Durchgang im eigenen Übungsraum einen einzelnen Dialogtyp wählen. In einer zweiten Runde den Typ wechseln. TLB bietet hierfür unter anderem `Always IED`, `Always mine` und `Always tripwire` an. Bei `Auto-clear dirt and grass` können frühe Bildschirmaktionen entfallen. Haltet fest, welche Einstellungen ihr tatsächlich benutzt habt. Die jeweilige Spielaufgabe wird anhand der Hinweise im aktuellen Fenster beurteilt. Eine auswendig gelernte Farbfolge ist kein brauchbares Prüfkriterium. [TLB – Interactions][tlb]

## 5 Werkstatttür

### 5.1 Zuerst klären, was mit der Tür passieren darf

**Führung** · „T1 öffnen. Tür soll danach wieder schließen. Wenn das nicht gelingt, melden und warten.“ Dieser Auftrag erlaubt beim ersten Durchgang nur eine reguläre Öffnung oder das Schloss-Minispiel. Die gesonderte Vorführung mit dem Lock Popper erfolgt an einer Ersatztür.

1. **Pionier** · Prüfe die richtige Tür. Bei mehreren Flügeln benenne den gemeinten Flügel. Richte das Fadenkreuz auf die Tür und öffne die ACE-Fremdinteraktion **Door**.
2. Steht **Open** zur Verfügung, öffne die Tür damit. Mit **Close** schließt du sie. **Knock** erzeugt lediglich das Klopfen. **Lock** bzw. **Unlock** verändern den Schlosszustand, sofern Spielseite, Tür und aktuelle Stellung es erlauben.
3. Ist die Tür verriegelt und geschlossen, nimm das **Lock Pick Kit** ins persönliche Inventar und wähle **Use Lockpick**. Mit einer **Paperclip** erscheint bei unterstützten Türen **Use Paperclip**. Eine Büroklammer kann im Spiel verloren gehen.
4. Beobachte das Ergebnis. Bei **Breach – Rewrite** kann ein Fortschrittsbalken mit einer vom Spiel ausgewerteten Erfolgschance erscheinen. Ist TLB für diese Aktion aktiviert, öffnet sich eines der drei Minispiele.
5. Nach einer Erfolgsmeldung prüfst du **Open** erneut. Der Helfer geht hindurch und bestätigt den Durchgang. Ist Erhalt gefordert, einmal schließen und erneut öffnen. Melde anschließend „T1 passierbar, Tür lässt sich schließen“. Wenn der Auftrag auch das Verriegeln verlangt, prüfe zusätzlich `Lock` und lass den Helfer den Schlosszustand bestätigen. Stelle danach den befohlenen Zustand wieder her.

**Wenn die Auswahl fehlt** · Kontrolliere zuerst, ob du vor dem richtigen Flügel stehst und die Tür geschlossen und tatsächlich verriegelt ist. `TSP Breach → Enable ACE Interaction` steuert das Türmenü. Die Mission kann ein Schloss vom Minispiel ausnehmen. Fehlt bei erkennbarer Tür nur das Werkzeug, prüfe die folgenden Einträge. [Breach – Rewrite][breach] · [TLB – Interactions][tlb]

| Anzeigename | Gegenstand im Spiel | Typische Verwechslung |
|---|---|---|
| Lock Pick Kit | `tsp_lockpick` | Dieses Set stellt bei euch das TSP-Türwerkzeug bereit. |
| Paperclip | `tsp_paperclip` | Alternative mit eigener Schwierigkeit und möglichem Verbrauch. |
| ACE Lockpick | `ACE_key_lockpick` | Fahrzeugwerkzeug von ACE. Nur bei entsprechender TLB-Einstellung als Set anerkannt. Das TSP-Menü prüft seine eigenen Gegenstände. |
| Lock Popper | `tsp_breach_popper_mag` | Eigener Gegenstand im ACE-Sprengstoffmenü. Er startet kein Schloss-Minispiel. |
| Lock Popper (Auto-Fuse) | `tsp_breach_popper_auto_mag` | Separate Spielvariante mit automatischem Ablauf. Beim Ausrüsten den ganzen Namen lesen. |

### 5.2 Die drei Schloss-Minispiele von TLB

Die Einstellungen **Interactive lockpicking** und **Take over tsp_breach picking** entscheiden mit, ob nach `Use Lockpick` das TLB-Fenster erscheint. Die Spielschwierigkeit kann für Set und Büroklammer unterschiedlich sein. Die Bedienfelder lassen sich auch mit der Maus anklicken.

![Die drei TLB-Minispiele PIN TUMBLER, RAKE und SWEET SPOT mit Tastenkürzeln und den jeweils wichtigen Bildschirmanzeigen.](bilder/03-schloss.png)

| Minispiel | Eingabe im Dialog | Woran du Fortschritt erkennst |
|---|---|---|
| **PIN TUMBLER** | Wähle mit `A` und `D` eine Spalte. Halte die Leertaste für `LIFT` und beobachte den Ausschlag. Lasse beim Treffer im angezeigten Bereich los. | Die Anzeige `SET` zählt weiter. Eine falsche Eingabe kann den bisherigen Stand zurücksetzen. |
| **RAKE** | Halte oder löse die Leertaste, bis der Zeiger im grünen Bereich steht. Tippe dort `R` für die gleichnamige Schaltfläche an. | Der grüne Bereich wandert. Prüfe nach jedem Versuch den Zähler. |
| **SWEET SPOT** | Verändere mit `A` oder `D` den Winkel der Spielanzeige. Halte die Leertaste kurz für `TURN`. Steigt `STRAIN`, lasse los und verändere die Auswahl. | Der Drehbalken kommt weiter. Bei zu hoher Belastung springt die Anzeige zurück. |

Mit **Back Away** verlässt du das Schlossfenster. Der bisherige Spielfortschritt am Schloss kann verloren gehen. Scheitert der Versuch, nenne dem Helfer **Werkzeug, verbleibenden Bestand und Türstatus**. Bei einer falschen Tür oder einer vom Szenario ausgeschlossenen Aktion wird abgebrochen.

### 5.3 Lock Popper und weitere Breach-Gegenstände

**Gesonderte Spielvorführung** · Benutzt einen dafür vorgesehenen, zurücksetzbaren Trainingsraum. Der Ausbilder benennt eine freigegebene Tür und die erlaubte Variante. Die Gruppe prüft vorab, ob sie den Durchgang nach der Vorführung noch verschließen können muss.

1. **Pionier** · Lies den Gegenstandsnamen im Inventar vollständig vor. `Lock Popper` und `Lock Popper (Auto-Fuse)` sind getrennte Magazine. Für den ersten Durchgang gibt der Ausbilder nur die reguläre Variante aus.
2. **Helfer** · Bestätige, dass sich keine andere Spielfigur am Übungsobjekt befindet. Sperre den Durchgang im Spiel für die Dauer der Vorführung. Der Pionier wartet auf die ausdrückliche Freigabe.
3. **Pionier** · Öffne die ACE-Selbstinteraktion → **Sprengstoffe** (`Explosives`) → **Lock Popper**. Prüfe den Gegenstand in der Spielvorschau und die eingeblendeten Tasten für **Bestätigen** und **Abbrechen**. Führe zunächst einen Abbruch vor. Prüfe danach, ob der Bestand unverändert ist.
4. **Ausbilder und Pionier** · Führt am freigegebenen Übungsobjekt den vom Spiel angebotenen Ablauf vor. Die reguläre Variante bietet nach dem Platzierungsdialog eine eigene ACE-Objektinteraktion. Bei `Auto-Fuse` kann die Bestätigung bereits den automatischen Ablauf starten. Verlasst euch bei dieser Variante auf keine nachträgliche Auswahlpause.
5. **Helfer** · Warte auf die bestätigte Beendigung des Spieleffekts. Prüfe danach getrennt, ob die Tür geöffnet werden kann, ob eine Figur passieren kann und ob sich die Tür wieder schließen lässt. Bleibt ein aktives Spielobjekt zurück, bleibt T1 gesperrt und der Ausbilder übernimmt den Neustart.
6. **Pionier** · Melde Verbrauch und Ergebnis. „T1 offen, Durchgang geprüft, Tür lässt sich nicht mehr schließen. Ein Lock Popper verbraucht.“ Die Führung entscheidet, wer den offen gebliebenen Zugang überwacht.

Die Installation enthält zusätzlich Breach-Varianten für weitere Türen und Hindernisse. Der Auftrag für T1 endet mit der bestätigten Passage oder einem gemeldeten Fehlschlag. Für eine andere Objektklasse legt der Ausbilder einen eigenen Auftrag fest. [Breach – Rewrite][breach] · [ACE-Sprengstoffmenü][explosives]

## 6 Fahrzeugzugang und QTE

### 6.1 F1 ist zu, der Fahrer hat keinen Schlüssel

**Zuerst die Zuständigkeit klären** · Bei einem eigenen Fahrzeug fragt ihr die Besatzung nach dem Schlüssel. Bei einem Übungsfahrzeug prüft der Ausbilder, welche Art von Sperre er gesetzt hat. Eine durch die Mission gesetzte Spielersperre kann die Interaktion bewusst ausschließen.

1. **Fahrer** · Versuche den regulären Einstieg. Prüfe gegebenenfalls die ACE-Aktion zum Entriegeln mit dem zugewiesenen Schlüssel. Melde „Einstieg gesperrt“ oder „Einstieg möglich, Motor startet nicht“.
2. **Pionier** · Am freigegebenen Testfahrzeug außerhalb des Fahrzeugs die ACE-Interaktion öffnen. Wähle **Pick lock → Pick with …** und das mitgeführte Werkzeug, wenn TLB diese Aktion anbietet. Bearbeite das angezeigte Schloss-Minispiel wie in Abschnitt 5.
3. **Fahrer** · Prüfe den Einstieg. Lies die Meldung auch dann bis zum Ende, wenn dort `unlocked` steht. Eine eigene Zündsperre kann aktiv bleiben. Ein Motor, der sich deshalb nicht starten lässt, benötigt zunächst keine neue Motorbaugruppe.
4. **Nur bei beauftragter TLB-Fahrzeugübung** · Wechsle auf den Fahrersitz und öffne die ACE-Selbstinteraktion → **Hotwire**. Das Fenster `UNDER THE COLUMN` ist ein separates Spielrätsel. Prüfe die aktive Registerkarte, die eingeblendete Statuszeile und die freigegebenen Schaltflächen. Der Helfer liest den Status zurück. Bei `TURNING OVER` gilt die eingeblendete Haltefunktion. Bei `IT CATCHES – LET GO` lasse die Taste los. Beende die Übung erst, wenn die Anzeige und die Fahrzeugreaktion zusammenpassen.
5. **Fahrer** · Melde „Einstieg möglich, Motor läuft“ oder die verbleibende Sperre. Vor der Diagnose Motor wieder abstellen. Wenn ein Schlüsselinhaber das Fahrzeug erneut verriegelt, kann die TLB-Startfreigabe verloren gehen.

**Hotwire fehlt** · Prüfe den Fahrersitz, die Aktivierung von `Vehicle locks and hotwiring`, `Ignition lock` und `Hotwiring` sowie das unter `Hotwiring needs` geforderte Spielinventar. Ein berechtigter Schlüsselinhaber braucht das Fenster nicht. Manche Fahrzeugklassen oder Missionsobjekte sind ausgenommen. [ACE Vehicle Lock][vehiclelock] · [TLB – Interactions][tlb]

### 6.2 Quick Time Events für ACE3

Ein **Quick Time Event**, kurz **QTE**, ist eine zusätzliche Tasteneingabe bei einer laufenden Spielaktion. EUDEF hat unter anderem die Module für ACE-Reparatur, Sprengstoffe, Fracht, Betankung und Aufmunitionieren im Erweiterungspaket. Ob sie bei einer konkreten Interaktion erscheinen, hängt von den Einstellungen und dem Ablauf der jeweiligen Mod ab.

1. **Pionier** · Starte eine normale, zeitgebundene Aktion, etwa einen Radwechsel. Achte darauf, ob der Balken zusätzlich eine Pfeilfolge oder ein Wort einblendet.
2. Bei Pfeilen die **Pfeiltasten** in Leserichtung tippen. Bei einem Wort die angezeigten Buchstaben eingeben. Beispiel für die Übung · `↑ → ↓ ←` bedeutet oben, rechts, unten, links.
3. Nutze die Rückmeldung der Anzeige. Im üblichen optionalen Modus verkürzt eine erfolgreiche Eingabe die Wartezeit. Du kannst den normalen Balken auch durchlaufen lassen. Mit `mustBeCompleted` kann die Eingabe verpflichtend sein. `noTimer` beeinflusst die Zeitvorgabe.
4. Prüfe nach dem Balken **das eigentliche Arbeitsergebnis**. Ist das neue Rad am Fahrzeug? Hat sich der Wert in der Diagnose verändert? Ein beendetes Tastenspiel allein bestätigt keinen vollständigen Reparaturauftrag.

**Wichtig für die Ausbildung** · Die TLB-Bedienfelder, die Seiten von IEDD und Fleffs eigene Reparaturknöpfe sind selbstständige Oberflächen. Fehlt bei ihnen ein zusätzliches QTE, ist das für sich kein Fehler. [Quick time events for ACE3][qte]

## 7 Schadensbild

### 7.1 Übernimm das Fahrzeug von der Besatzung

1. **Fahrer** · Melde Standort, Fahrzeug, Besatzungsstatus und die letzte beobachtete Störung. Beispiel für F1 · „Lkw am Werkstatttor. Alle ausgestiegen, niemand verletzt. Motor lief, beim Anfahren zog der Lkw nach links. Motor jetzt aus.“
2. **Gruppenführung** · Stelle fest, ob jemand Hilfe braucht. Weise bei verletzten Spielfiguren einen Helfer für die Versorgung nach eurem Sanitätsablauf zu. Halte den Fahrweg für andere Spieler gesperrt, solange Personal am Lkw arbeitet.
3. **Pionier** · Prüfe zuerst, ob am Fahrzeug noch Spieleffekte wie Brand oder Folgeexplosionen auftreten und ob ein ungeklärtes Objekt gemeldet wurde. In diesen Fällen meldest du „Technische Arbeit gestoppt“ und wartest mit dem Trupp am vereinbarten Punkt. Bei einem zerstörten Fahrzeug meldest du den Ausfall und forderst Ersatz an.
4. **Fahrer** · Bei einem weiterhin benutzbaren Fahrzeug bestätigst du Stillstand, abgestellten Motor und entriegelte Türen. Zeige dem Pionier die auffällige Seite. Bei einer Seitenangabe gilt für diese Übung immer der Blick **in Fahrtrichtung**.
5. **Pionier** · Lies den Zustand in [der Diagnose](#9-diagnose-und-kleinteile) ab. Nenne der Führung die drei nächsten Möglichkeiten. Was könnt ihr vor Ort beheben? Was fehlt? Kann F1 nach einem Fahrversuch zurückfahren oder braucht ihr ein Zugfahrzeug?

### 7.2 So ordnest du eine Meldung des Fahrers ein

**Advanced Vehicle Damage** gehört zu ACE3. In der deutschen Fassung findet ihr die Option unter `Erweiterter Fahrzeugsschaden`. Bei unterstützten gepanzerten Fahrzeugen berechnet ACE die Schäden einzelner Komponenten und der Besatzung. Für Autos gibt es eine eigene experimentelle Einstellung. Das Schadensbild kann je nach Fahrzeugmod und Server abweichen. **Fleff** stellt die zusätzliche Diagnose, die Ersatzteile und die Reparaturaktionen bereit. [ACE Vehicle Damage][damage] · [Fleff’s Advanced ACE Repair][fleff]

| Beobachtung im Spiel | Was du prüfst | Was du nach der Arbeit vorführen lässt |
|---|---|---|
| Einstieg funktioniert, Start scheitert | TLB-Zündsperre, Kraftstoffanzeige und Motorzustand getrennt prüfen. | Fahrer startet, stellt ab und startet erneut. |
| Motor läuft, Fahrzeug zieht zur Seite oder fährt kaum | Räder einzeln oder linke und rechte Kette in der Diagnose vergleichen. Bei unauffälligen Werten auch die Lage im Gelände prüfen. | Fahrer fährt geradeaus, lenkt in beide Richtungen und hält an. |
| Tankanzeige sinkt trotz kurzem Fahrversuch | Zustand von Tank und Fahrzeug prüfen. Vorhandene Kraftstoffmenge separat ablesen. | Fahrer kontrolliert den Vorrat nach dem Probelauf. Bei Bedarf Versorgung anfordern. |
| Fahrer kann fahren, Besatzung meldet Turmausfall | Turmantrieb, Feuerleitsystem, Rohr und weitere angezeigte Einträge unterscheiden. | Besatzung prüft die freigegebenen Bedienfunktionen ohne Schussabgabe. |
| Fahrzeug hat weitere Schäden | Wanne, Scheiben, Licht und angezeigte Schutzmodule erfassen. Beschädigte Zusatzpanzerung kann auch bei fahrfähigem Fahrzeug fehlen. | Besatzung meldet Sicht, Licht und verbliebene Einschränkungen. |
| Fahrzeug liegt auf der Seite, Motor und Räder wirken intakt | Aufrichtaktion und verfügbares Personal prüfen. | Nach dem Aufrichten erneut diagnostizieren und erst dann eine Probefahrt anfordern. |

**Entscheidung für den Auftrag** · Ein Transporter mit defektem Licht kann den kurzen Fahrversuch bei Tag bestehen. Für die angesetzte Nachtfahrt bleibt der Lichtausfall meldepflichtig. Der Pionier meldet den technischen Zustand. Die Führung entscheidet, ob das Fahrzeug für die nächste Aufgabe eingesetzt wird.

### 7.3 Brand, Folgeexplosionen und Wracks

Bei aktivem **ACE Cook-off** kann Munition in einem brennenden Fahrzeug im Spiel nachträglich reagieren. Ein abgeschalteter Motor beendet diesen Effekt nicht. Meldet Standort, betroffene Spieler und den gesperrten Bereich. Der Ausbilder gibt die Übungsstelle nach Ende der Effekte wieder zur Prüfung frei oder setzt das Fahrzeug zurück. [ACE Cook-off][cookoff]

**[SHG] Survivable Wrecks** kann der Besatzung bei einer Zerstörung eine Chance zum Verlassen des Fahrzeugs geben. Die installierte Fassung führt Hubschrauber, Flugzeuge, Drohnen und Bodenfahrzeuge getrennt. Die Option `Enabled for Ground Vehicles` ist experimentell und in der Grundkonfiguration aus. Prüft den Serverwert unter `SHGT Survivable Wrecks`. Dass eine Spielfigur überlebt, sagt nichts darüber aus, ob Fleff das Wrack noch reparieren kann. [Survivable Wrecks][wreck]

> **Prüffrage am Hof**  
> F1 lässt sich nach dem Ereignis noch betreten. Eine Spielfigur fehlt und es gibt weitere Explosionen. Was meldest du zuerst?  
> **Erwartet** · „F1 am Werkstatttor, eine Person ungeklärt, Folgeexplosionen. Zufahrt bleibt gesperrt. Brauche Unterstützung für die Besatzung. Diagnose steht aus.“

## 8 Material und Fracht

### 8.1 Entscheide, was der Helfer bringen soll

1. **Pionier** · Lies auf `Minor Parts` den Zuwachs pro Kit ab. Auf `Major Parts` lies stattdessen den vollständigen Namen in `Linked Part Object` vor. Ergänze Fahrzeugkennung und benötigte Anzahl.
2. **Helfer** · Wiederhole die Anforderung wörtlich. Beispiel · „F1, ein `Piston Engine Small` und drei einzelne `Spare Parts Kit`. Verstanden.“
3. **Pionier** · Bestätige die Wiederholung. Solange Größe, Typ oder Zustand des Ersatzteils ungeklärt sind, lässt du eine noch brauchbare Baugruppe eingebaut.
4. **Helfer** · Beschaffe die Kits aus dem Inventar der Box. Entlade den Motor als eigenes Objekt aus der ACE-Fracht. Melde nach der Übergabe den Restbestand.

![Die kleine Spare Parts Box enthält regulär 20 Kits und braucht einen ACE-Frachtplatz. Die große Crate enthält 100 Kits und braucht sechs Plätze. Ein kleiner Kolbenmotor ist ein separates Objekt.](bilder/04-ersatzteile.png)

| Gegenstand | Wo du ihn findest | Wozu er dient |
|---|---|---|
| Werkzeugkasten · `ToolKit` | Persönliches Inventar | Erfüllt je nach ACE-Einstellung die Werkzeugvoraussetzung. Prüfe bei `Lightweight Toolkit` gesondert, ob die Aktion damit verfügbar ist. |
| `Spare Parts Kit` · `advrepair_SpareParts` | Einzelner Inventargegenstand | Fleff verbraucht für jeden erfolgreichen Reparaturschritt an einem Kleinteil oder einer abgelegten Baugruppe ein Kit. |
| `Spare Parts Box` · `FL_parts_SpareParts` | Kleine tragbare Box | In der installierten Grundkonfiguration 20 Kits, ein ACE-Frachtplatz. Für den Trupp am Fahrzeug geeignet. |
| `Spare Parts Crate` · `FL_parts_SparePartsLarge` | Große Versorgungskiste | In der Grundkonfiguration 100 Kits, sechs ACE-Frachtplätze. Regulär weder tragbar noch ziehbar. Plane den Ablageort vor dem Entladen. |
| Ersatzrad, Kette, Motor, Tank und weitere Baugruppen | Einzelnes Objekt in der Welt oder in der ACE-Fracht | Für den Tausch einer bestimmten Baugruppe. Auch ein ausgebautes, beschädigtes Teil kann wie ein brauchbares Ersatzteil aussehen. |

**Einmal zeigen lassen** · Der Helfer öffnet mit `I` die kleine Box und nennt die tatsächliche Stückzahl. Dann öffnet er am Transporter die ACE-Fracht und liest die dort verladene Baugruppe vor. Der Pionier zeigt im **eigenen** Inventar die übernommenen Kits. Eine volle Box im Lkw lässt sich im Reparaturfenster nicht direkt verbrauchen.

### 8.2 Ersatzteilliste für Fahrer, Helfer und Ausbilder

Lies in der **linken Spalte** den genauen Namen für die Anforderung ab. Die **rechte Spalte** hilft dem Ausbilder beim Bereitstellen in Eden oder Zeus. Bei Fleff stehen die Teile je nach Sprache unter `FL Logistics Parts` und `Vehicle Parts [advrepair]`. Benutzt die Objektklasse zum Abgleich, falls die auf dem Boden sichtbaren Namen anders sortiert sind.

| Anzeige in der Diagnose | Bedeutung | Objektklasse im Spiel |
|---|---|---|
| `Piston Engine Small` | Kolbenmotor klein | `FL_parts_enginepistonsmall` |
| `Piston Engine Medium` | Kolbenmotor mittel | `FL_parts_enginepistonmedium` |
| `Piston Engine Large` | Kolbenmotor groß | `FL_parts_enginepistonlarge` |
| `Turbine Engine Small` | Turbinenmotor klein | `FL_parts_engineturbinesmall` |
| `Turbine Engine Large` | Turbinenmotor groß | `FL_parts_engineturbinelarge` |
| `Fuel Tank Small` | Tank klein | `FL_parts_fueltanksmall` |
| `Fuel Tank Large` | Tank groß | `FL_parts_fueltanklarge` |
| `Gun FCS` | Feuerleitsystem | `FL_parts_gunfcs` |
| `Turret Drive` | Turmantrieb | `FL_parts_turretdrive` |
| `Rotor Assembly` | Rotorbaugruppe | `FL_parts_rotorassembly` |
| `Avionics` | Flugzeugelektronik | `FL_parts_avionics` |
| `Control Surfaces` | Steuerflächen | `FL_parts_controlsurfaces` |
| `Spare Wheel` | Ersatzrad | `ACE_Wheel` |
| `Spare Track` | Ersatzkette | `ACE_Track` |

Die Bezeichnung `Small Piston Engine` auf der Hauptseite und `Piston Engine Small` in der Teileliste kann denselben Motortyp meinen. Bei der Materialausgabe entscheidet der Eintrag **Linked Part Object** der betroffenen Zeile. `Small Turbine Engine` wäre trotz gleicher Größe ein anderer Typ.

### 8.3 Über ACE verladen, entladen und ablegen

1. **Verladen** · Gehe zum einzelnen Gegenstand. Halte `Windows links` → **Beladen** (`Load`) → wähle das richtige Fahrzeug. Warte den Balken ab. Kontrolliere danach am Fahrzeug unter **Fracht** (`Cargo`), ob der Name in der Liste steht.
2. **Zur Arbeitsstelle bringen** · Bestätige dem Fahrer, dass niemand mehr trägt oder verlädt. Am Ziel meldet der Fahrer Stillstand. Öffne am Fahrzeug erneut **Fracht** und wähle den Listeneintrag.
3. **Entladen** · Mit **Entladen** (`Unload`) lässt du das Objekt ausladen. Bietet das Menü **Aufstellen** (`Deploy`) an, wähle den Ablageort mit der Maus und bestätige mit der linken Maustaste. Mit `Esc` brichst du den laufenden Vorgang ab.
4. **Bereitlegen** · Öffne am entladenen Teil die ACE-Interaktion und wähle, falls angeboten, **Tragen** oder **Ziehen**. Lege das neue Teil beim richtigen Fahrzeug ab. Gib anschließend die Hände frei. Der Pionier prüft, ob seine Wechselaktion verfügbar wird.
5. **Verwechslung verhindern** · Vereinbare zwei Ablageorte. Am Fahrzeug liegt nur das gerade benötigte, geprüfte Teil. Ausgebaute oder ungeprüfte Teile gehen zum Helfer. Er hält beschädigte Teile getrennt, bis ihr sie repariert oder zurückgebt.

**Wenn Laden fehlt** · Vergleiche freie Frachtplätze und Objektgröße. Prüfe, ob das Fahrzeug ACE-Fracht unterstützt, ob du das Teil noch trägst und ob ein zweiter Spieler bereits damit arbeitet. Bei der großen Kiste zuerst prüfen, ob überhaupt sechs Plätze frei sind. [ACE Cargo][cargo] · [ACE Dragging][drag] · [Fleff’s Advanced ACE Repair][fleff]

## 9 Diagnose und Kleinteile

### 9.1 Diagnose Vehicle öffnen

1. **Fahrer** · Bestätige „F1 entriegelt, Motor aus, Fahrzeug steht“. Lass den Motor bis zur ausdrücklichen Übergabe aus.
2. **Pionier** · Lege getragene Gegenstände ab, beende das Ziehen und steige gegebenenfalls von einer Leiter. Richte den Blick von außen auf das Fahrzeug. Halte `Windows links` und wähle am Hauptinteraktionspunkt **Diagnose Vehicle**. Warte den Balken ab. Die Grunddauer beträgt etwa fünf Sekunden.
3. **Fehlt der Eintrag**, kontrolliere zuerst Fahrzeugseite, Verriegelung und Motor. Die installierte Fassung prüft, ob das Fahrzeug als freundlich gilt. Für den Einstieg in die Diagnose nutzt sie außerdem die **ACE-Berechtigung für Radarbeiten**. Ein Spieler mit Zugang zur Diagnose darf deshalb noch lange nicht jede Baugruppe wechseln.
4. **Prüfe den Fahrzeugnamen** im Kopf des Fensters. Lies auf der Hauptseite Motortyp, Tankgröße und Panzerungsklasse ab. `Unknown Engine` ist ein Hinweis auf eine unvollständige Fahrzeugzuordnung. Fordere in diesem Fall keinen Motor nach Augenmaß an.
5. Öffne nacheinander **Major Parts** und **Minor Parts**. Wähle die relevante Zeile mit der Maus. Lies dem Helfer **Name, verbleibende Prozent und letzte Spalte** vor. Der Helfer schreibt die Werte zusammen mit der Fahrzeugkennung auf.
6. Gehe mit `Main Page` zurück. Im Kleinteilfenster kann der Rückweg `Main Parts` heißen. In `Vehicle Notes` kannst du z. B. „F1, Motor 35 %, Ersatz angefordert, Licht links offen“ eintragen. Klicke **Save Note** und prüfe `Text saved`. Gib die Information zusätzlich über Funk weiter. Die geprüfte Fassung garantiert keine gemeinsame Anzeige der Notiz auf allen Rechnern.

**Für die Besatzung** · Die Beschriftungen `Fuel Stats` und `Ammo Stats` können im Fenster vorhanden sein, ohne eine nutzbare Unterseite zu öffnen. Prüfe Kraftstoff und Munitionsstand über die Anzeigen der Besatzung. Eine abgeschlossene Reparatur füllt diese Vorräte nicht automatisch auf.

### 9.2 Die drei Spalten lesen

![Zwei Beispielzeilen aus der Diagnose. HitGlass1 hat 45 Prozent Zustand und gewinnt 20 Punkte je Kit. HitEngine hat 35 Prozent Zustand und verlangt die Baugruppe Piston Engine Small.](bilder/05-diagnose.png)

| Spalte | Was du daraus für F1 ableitest |
|---|---|
| `Part Health` | **Verbleibender Zustand** in Prozent. 100 % HP ist intakt. 35 % HP bedeutet 65 Prozentpunkte Schaden. 0 % HP kann auch einen leeren Einbauplatz kennzeichnen. |
| `Hitpoint Name` | Technische Bezeichnung des Eintrags am Fahrzeug, etwa `HitGlass1` oder `HitEngine`. Bei mehreren Rädern oder Scheiben die **ganze Zeile** wiederholen. |
| `%HP per Repair` unter `Minor Parts` | Um so viele Prozentpunkte steigt der Zustand mit **einem** Kit. Der letzte Schritt endet bei 100 %. |
| `Linked Part Object` unter `Major Parts` | Genau dieses Ersatzobjekt benötigt der Einbau. Über die Wahl zwischen Ausbau, Instandsetzung und Austausch entscheidet ihr nach [Abschnitt 10](#10-baugruppen-rad-und-kette). |

### 9.3 Ein Kleinteil gezielt reparieren

1. **Pionier** · Öffne `Minor Parts` und wähle die einzelne beschädigte Zeile. Nenne den aktuellen Wert und den Zuwachs. Der Helfer bestätigt, wie viele Kits für die Arbeit freigegeben sind.
2. Prüfe mit `I` vor dem Öffnen oder nach Schließen des Fensters, ob die Kits in deinem eigenen Inventar liegen. Wenn du das Fenster neu öffnest, wähle die Zeile erneut aus.
3. Klicke **Repair Selected Part** genau einmal. Vergleiche die neue Anzeige mit dem Ausgangswert. Die Erfolgsmeldung lautet `Repair Successful`. Erst wenn die richtige Zeile gestiegen ist, führst du den nächsten benötigten Schritt aus.
4. Beende die Arbeit beim vereinbarten Zustand oder wenn keine Kits mehr dafür vorgesehen sind. Prüfe den Restbestand. Melde Ausgangswert, Endwert und Verbrauch.

**Rechenübung mit der Skizze** · `HitGlass1` steht bei **45 %**. Ein Kit ergibt **65 %**, zwei Kits **85 %**, drei Kits **100 %**. Für die fehlenden 55 Punkte brauchst du bei 20 Punkten pro Kit drei Stück. Auch der letzte Schritt mit nur 15 Punkten kostet ein ganzes Kit. Mit zwei verfügbaren Kits meldest du „Scheibe 85 Prozent, zwei Kits verbraucht, für vollständig ein weiteres Kit erforderlich“. Die Werte sind ein Übungsbeispiel. Nimm im Spiel den Wert aus deiner Zeile.

### 9.4 Mehrere Kleinteile bearbeiten

**Repair All Parts After Selection** beginnt in dieser Fassung **mit der markierten Zeile**. Der Ablauf verwendet weitere Kits für dieselbe Zeile, bis sie 100 % erreicht. Dann folgt die nächste Zeile. An einem bereits intakten Eintrag oder bei fehlenden Kits kann der Ablauf enden. Weiter unten können Schäden übrig bleiben.

1. **Helfer** · Nenne vor Beginn den Vorrat und eure Reserve. Gib für die Übung nur die vereinbarte Menge an den Pionier aus.
2. **Pionier** · Wähle die erste freigegebene Zeile. Benutze die Sammelfunktion nur, wenn auch die folgenden Einträge bearbeitet werden sollen. Bei knappem Vorrat nimm die Einzelaktion.
3. Lies die Schlussmeldung. `No more parts in need of repair.` ist Anlass, die **restliche Liste** zu prüfen. Wechsle anschließend gesondert auf `Major Parts` und kontrolliere den ursprünglichen Fahrfehler.
4. **Helfer** · Vergleiche Bestand und reparierte Zeilen. Bringe ungenutzte Kits zurück zur Box oder vereinbare, wer sie weiter mitführt.

> **Stationsprüfung**  
> Der Ausbilder gibt nur zwei Kits für die Zeile aus der Skizze frei. Bestanden ist die Aufgabe, wenn der Spieler vor dem ersten Klick das erreichbare Ergebnis nennt, beide Veränderungen prüft und die **offenen 15 Punkte** meldet. Bei abweichendem Serverwert rechnet er mit der tatsächlichen Anzeige. [Fleff’s Advanced ACE Repair][fleff]

## 10 Baugruppen, Rad und Kette

### 10.1 Die richtige Aktion an einer Baugruppe wählen

Öffne **Diagnose Vehicle → Major Parts**. Wähle die betroffene Zeile. Frage zuerst, ob der Schaden den Auftrag überhaupt verhindert. Ein funktionsfähiges Teil auszubauen macht den Einbauplatz vorübergehend unbrauchbar.

| Anzeige am Fahrzeug | Was du jetzt tust |
|---|---|
| 100 % HP | Lasse das Teil eingebaut und suche die Ursache der Störung in einer anderen Zeile oder bei der Bedienung. |
| Über 0 % und unter 100 % HP | Entscheide, ob die verbleibende Funktion ausreicht. Ist ein Wechsel beauftragt, sichere vor dem Ausbau Ersatz oder die Möglichkeit zur Instandsetzung des Altteils. Wähle dann `Remove Selected Part`. |
| 0 % HP oder bereits ausgebaut | Prüfe, ob ein passendes intaktes Ersatzobjekt bereitliegt. Wähle `Replace Selected Part`. Ein weiterer Ausbau liefert hier kein brauchbares Altteil. |
| Keine eindeutige Teilezuordnung | Lass das Fahrzeug stehen und melde Fahrzeugtyp, Zeile und angezeigten Text. Der Ausbilder prüft die Unterstützung dieser Fahrzeugklasse. |

![Ablauf für große Baugruppen. Bei Restzustand erst ausbauen, Altteil reparieren oder passenden Ersatz bereitstellen. Bei leerem Platz direkt den Ersatz prüfen. Danach einbauen, Diagnose neu öffnen und Funktion testen.](bilder/06-baugruppe.png)

### 10.2 Motor mit 35 % Restzustand ausbauen und tauschen

**Übungswert für F1** · `HitEngine`, **35 % HP**, `Piston Engine Small`. Verwendet die Angaben eures Testfahrzeugs, falls sie abweichen. Die Führung hat den Tausch freigegeben.

1. **Pionier** · Fordere „F1, ein Kolbenmotor klein, `Piston Engine Small`“ an. Der Helfer liest den Text zurück und kontrolliert den Zustand des Ersatzteils. Motor aus, Fahrzeug entriegelt, passende Rolle und erlaubter Reparaturort bestätigt.
2. **Pionier** · Markiere `HitEngine` unter `Major Parts`. Wähle **Remove Selected Part**. Warte die Aktion vollständig ab. Je nach Ansicht schließt sich das Fenster. Am Fahrzeug kann alternativ ein entsprechender `Remove …`-Eintrag am Bauteil angeboten werden.
3. **Helfer** · Kontrolliere mit dem Pionier, ob das ausgebaute Objekt erschienen ist. Die Mod kann es dem Pionier direkt zum Tragen geben. Lasst es auf dem vereinbarten Altteilplatz ablegen. Es behält seinen bisherigen Schaden.
4. **Pionier** · Öffne die Diagnose erneut. Die betroffene Motorzeile muss jetzt **0 % HP** anzeigen. Bei unveränderten 35 % prüfst du zuerst, ob der Ausbau abgebrochen wurde. Melde dem Fahrer ausdrücklich „Motor ausgebaut, Fahrzeug bleibt stehen“.
5. **Helfer** · Lege das richtige Ersatzobjekt am Fahrzeug ab. Löse die Trageaktion und tritt zurück. Bestätige „Kleiner Kolbenmotor bereit, Altteil getrennt“.
6. **Pionier** · Wähle dieselbe Zeile und **Replace Selected Part**. Am Fahrzeug kann die entsprechende Aktion `Change …` heißen. Warte auf das Ende. Das verwendete Ersatzobjekt verschwindet beim erfolgreichen Einbau.
7. **Pionier und Fahrer** · Öffnet die Diagnose neu. Vergleicht den Zustand der Motorzeile mit dem bereitgestellten Teil. Erst nach Freigabe durch den Pionier prüft der Fahrer den Start. Meldet bei einem weiteren Fehler die verbliebene Einschränkung.

**Wichtig** · Fleff übernimmt beim Einbau den Zustand des verwendeten Objekts. Wird derselbe ausgebaute Motor sofort wieder eingesetzt, kann die Anzeige wieder bei 35 % stehen. Ein vollständiger Tausch setzt ein ausreichend intaktes Ersatzteil voraus.

### 10.3 Das ausgebaute Teil mit Kits instand setzen

Diese Variante ersetzt die Bereitstellung eines neuen Motors in Schritt 5. Nutzt sie, wenn der ausgebaute Motor als eigenes, noch reparierbares Objekt vorhanden ist.

1. **Pionier** · Lege das Bauteil auf dem Boden ab. Prüfe deinen Bestand an `Spare Parts Kit`. Stelle sicher, dass du am erlaubten Reparaturort stehst.
2. Richte das Fadenkreuz auf **das abgelegte Teil**. Öffne `Windows links` → **Repair Part**. Die Zahl bei `Repair Part 20%` steht für den **Zuwachs pro Kit**. Sie bleibt auch nach einer erfolgreichen Aktion gleich. Warte den Balken ab.
3. **Helfer** · Prüfe, ob ein Kit verbraucht wurde. Notiere für jeden erfolgreichen Schritt den angezeigten Zuwachs. Bei 35 % Ausgangszustand und 20 Punkten pro Kit erwartet ihr nach drei Schritten 95 %, nach vier Schritten 100 %. Der Zuwachs ist je Baugruppe einstellbar. Ist er null, fordert Ersatz an.
4. Wiederholt die Aktion bis zum vereinbarten Zustand. Ist das Objekt vollständig zerstört, fehlt es ganz oder reicht der Vorrat nicht aus, meldet den erreichten Stand und fordert Ersatz an.
5. Bringt das bearbeitete Objekt wieder zum Fahrzeug, legt es ab und führt die Schritte 6 und 7 aus Abschnitt 10.2 durch. Nennt in der Übergabe die Zahl der verbrauchten Kits und ob das Altteil wiederverwendet wurde.

**Wenn die Diagnose geht und der Wechsel scheitert** · Prüft in den Addon-Einstellungen unter `Fleff's Advanced Repair → Repair Permissions` die Werte für **Allow Major Repair** und **Major Repair Locations**. In der installierten Grundkonfiguration sind für die entsprechenden Fleff-Arbeiten ein Pionier und ein Reparaturfahrzeug vorgesehen. Der Server kann andere Werte setzen. Prüft zusätzlich die ACE-Werkzeugvorgabe für die konkrete Aktion. [Fleff’s Advanced ACE Repair][fleff] · [ACE Repair][repair]

### 10.4 Ein Rad flicken oder ersetzen

1. **Fahrer** · Nenne Rad und Seite in Fahrtrichtung. Bei einem Mehrachser nenne auch die Achse. **Pionier** · Vergleiche die Aussage mit der direkt am Rad angezeigten Bezeichnung und der Diagnose.
2. **Flicken** · Wird am beschädigten Rad **Rad flicken** (`Patch Wheel`) angeboten, prüfe, ob das für den Auftrag ausreicht. ACE kann diese Funktion am Fahrzeug oder an einem abgelegten Rad zulassen. Führe die Aktion einmal aus und prüfe den neuen Zustand. Melde dem Fahrer, ob das Rad nur teilweise instand gesetzt wurde.
3. **Wechseln** · Lass den Helfer ein `Spare Wheel` aus der ACE-Fracht entladen und beim betroffenen Rad ablegen. Ist das beschädigte Rad noch vorhanden und bietet das Menü **Reifen entfernen** (`Remove Wheel`) an, baue es aus. Lege es getrennt ab.
4. Am leeren Platz **Reifen wechseln** (`Change Wheel`) oder in der passenden Zeile `Replace Selected Part` wählen. Arbeitet immer nur an der genannten Radposition. Prüft, ob das neue Rad sichtbar und der Eintrag in der Diagnose gestiegen ist.
5. **Fahrer** · Nach Arbeitsende langsam anfahren, geradeaus fahren, in beide Richtungen lenken und anhalten. **Helfer** · Prüfe, ob noch ein Ersatzrad mitgeführt wird. Melde bei leerem Vorrat Nachschubbedarf.

### 10.5 Eine Kette wechseln

1. **Fahrer** · Bestätige links oder rechts. **Helfer** · Entlade ein `Spare Track` und lege es an der vereinbarten Fahrzeugseite ab. Der Pionier prüft das Werkzeug und die für Ketten gültige ACE-Berechtigung.
2. **Pionier** · Prüfe die passende Kettenzeile. Die allgemeine ACE-Anleitung sieht für Ketten einen direkten Wechsel vor. Die installierte Fleff-Erweiterung bietet zusätzlich **Entferne Kette** (`Remove Track`) an. Bei Restzustand und erforderlichem Ausbau benutzt du diese Aktion oder `Remove Selected Part`. Lege das Altteil getrennt ab.
3. Bei bereits leerem Platz oder **0 % HP** wählst du direkt **Kette wechseln** (`Change Track`) oder `Replace Selected Part`. Warte den Abschluss ab. Prüfe, ob das Ersatzobjekt übernommen wurde und die richtige Seite wieder Zustand anzeigt.
4. **Fahrer** · Führe nach Freigabe auf der Übungsfläche eine kurze Geradeausfahrt mit anschließender Kurve in beide Richtungen vor. **Pionier** · Bestätige die Funktion oder melde, welcher Fehler noch auftritt.

> **Abnahme der Station**  
> Jeder Teilnehmer zeigt einmal den **Ausbau bei Restzustand** und einmal den **Einbau bei leerem Platz**. Er muss außerdem den Fall lösen, in dem das Ersatzteil noch in der ACE-Fracht liegt und die Aktion deshalb ausbleibt.

## 11 Bergung und Abnahme

### 11.1 Aufrichten mit VET_Unflipping

1. **Gruppenführung** · Benenne das auf der Seite liegende Testfahrzeug und sperre die Bewegungsfläche für den übrigen Spielverkehr. Kläre, ob alle Spielfiguren das Fahrzeug verlassen haben und ob noch ein Spieleffekt läuft.
2. **Pionier** · Gehe zu Fuß an das Fahrzeug. Richte den Blick darauf und wähle im **Mausradmenü → Aufrichten**. Lies die angezeigte Zahl der erforderlichen Spieler vor.
3. **Helfer** · Wähle am selben Fahrzeug ebenfalls **Aufrichten**. Alle eingeteilten Spieler beginnen innerhalb des angezeigten Zeitfensters. Danebenstehen allein zählt nicht als Teilnahme.
4. **Pionier** · Scheitert der Versuch, unterscheide zwischen „zu wenig Spieler“ und „Fahrzeug zu schwer“. Bei zu wenig Teilnehmern sammelt ihr die geforderte Zahl und startet gemeinsam neu. Bei überschrittener Massengrenze plant die Führung eine andere Bergung ein.
5. **Fahrer** · Warte, bis das Fahrzeug im Spiel wieder ruhig steht. Melde die neue Lage. Der Pionier prüft Räder, Ketten und weitere Schäden vor der Übergabe.

**Wenn die Aktion fehlt** · Das Addon prüft unter anderem, ob das Fahrzeug noch existiert, vom Spiel als bewegungsunfähig gewertet wird und der Spieler zu Fuß unterwegs ist. Werkzeugkasten und ein Reparaturfahrzeug in der Nähe können vorgeschrieben sein. Die benötigte Spielerzahl hängt von Masse und Einstellungen ab. [VET_Unflipping][vet]

### 11.2 Abschleppen mit Advanced Towing

**Übungsauftrag** · F1 fehlt die passende Baugruppe. Bringt den Lkw mit einem unterstützten Zugfahrzeug zum ACE-Reparaturplatz auf dem Hof. Verwendet für den ersten Durchgang zwei Fahrzeuge, mit denen der Ausbilder das An- und Abkoppeln bereits geprüft hat.

1. **Führung** · Benenne Fahrer, Einweiser, Ziel und Haltewort. Für die Übung gilt „Stopp“ von jedem Beteiligten. Der Fahrer wartet auf „Verbindung geprüft, Weg frei“.
2. **Pionier** · Steige aus. Schaue zuerst auf das **Zugfahrzeug**. Öffne das Mausradmenü und wähle **Deploy Tow Ropes**. Prüfe, ob deine Figur das Seilende übernommen hat.
3. Gehe mit dem Seilende zum **Fahrzeug F1**. Richte den Blick auf F1 und wähle **Attach To Tow Ropes**. Prüfe gemeinsam mit dem Einweiser, ob im Spiel beide Fahrzeuge verbunden sind.
4. **Bei einer Unterbrechung** · `Drop Tow Ropes` legt das gehaltene Ende ab. Gehe wieder zum freien Ende und wähle `Pickup Tow Ropes`. Setze danach beim Ankuppeln fort. Falls die Aktion fehlt, kontrolliere, ob ein anderer Spieler das Ende hält.
5. **Einweiser** · Lass alle Spieler den Fahrbereich verlassen. Gib die kurze Probebewegung frei. **Fahrer** · Fahre langsam an und halte wieder an. Der Einweiser bestätigt, dass F1 folgt und der Weg frei ist. Bei springender Spielphysik, abgerissener Verbindung oder fehlender Sicht auf F1 sofort stoppen.
6. **Fahrer** · Fahre auf das Zeichen des Einweisers bis zum festgelegten Abstellpunkt. Melde den Stillstand. **Pionier** · Benutze am **Zugfahrzeug** die Aktion **Put Away Tow Ropes**. Prüfe, ob die Seile verschwunden sind. Bestätige „F1 abgestellt, Verbindung gelöst“.
7. **Pionier** · Prüfe am neuen Ort, ob die bisher fehlende Reparaturaktion jetzt angeboten wird. Falls weiterhin eine Baugruppe fehlt, übergib F1 mit genauer Materialanforderung an die Werkstatt.

**Fehlt ein Seilmenü**, prüft die Fahrzeugzuordnung, den Blick auf das richtige Objekt, den Zustand der Seile und die Verriegelung. Fahrzeugklassen und geschützte Bereiche können Aktionen ausschließen. [Advanced Towing][tow]

### 11.3 Nach dem Tankwechsel die Versorgung prüfen

Nach einem Tankwechsel oder bei fehlendem Kraftstoff führt der Helfer die folgende **ACE-Refuel-Übung** am dafür ausgestatteten Versorgungsfahrzeug durch.

1. Öffne mit `Windows links` am Tankfahrzeug **Verbleibenden Kraftstoff überprüfen** (`Check remaining fuel`) und melde den verfügbaren Vorrat.
2. Wähle **Zapfpistole nehmen** (`Take fuel nozzle`). Gehe zu F1 und folge der Einblendung zum Verbinden. Bei gültiger Verbindung beginnt das Tanken automatisch.
3. Lass den Fahrer den Kraftstoffstand kontrollieren. Wähle am Anschluss bei laufendem Vorgang **Betankung stoppen** (`Stop fueling`), dann **Zapfpistole nehmen** (`Take fuel nozzle`). Bringe den Anschluss gemäß Einblendung zur Quelle zurück.
4. Melde „Tankvorgang beendet, Verbindung gelöst“. Der Fahrer prüft den Stand nach dem Probelauf. Fehlt bei einem anderen Fahrzeug zusätzlich Munition, übergibt die Besatzung einen eigenen Versorgungsbedarf. [ACE Refuel][refuel] · [ACE Rearm][rearm]

### 11.4 Fahrzeug übergeben

| Verantwortlich | Abnahme vor der Rückmeldung |
|---|---|
| Pionier | Öffne die Diagnose neu. Nenne erledigte und offene Zeilen einschließlich der Werte. |
| Helfer | Zähle übrige Kits und Ersatzobjekte. Nimm Altteile mit oder übergib sie ausdrücklich. Kontrolliere Seile, Anschluss, Fracht und zurückgelassene Gegenstände. |
| Sicherung | Bestätige, dass alle Spieler den Fahrbereich verlassen haben. Benenne die freigegebene Prüfstrecke. |
| Fahrer | Starte, fahre kurz an, lenke in beide Richtungen und halte an. Prüfe zusätzlich die ursprünglich beanstandete Funktion. |
| Führung | Entscheide über Weiterfahrt, eingeschränkte Rückfahrt, Bergung oder Ersatz. Gib getrennt bekannt, welche Zufahrt offen bleibt. |

**Meldehilfe für die Gruppe** · Orientiert euch an „Wo? Wann? Wer oder was? Wie? Was weiter?“. Standort und Zeit machen die Meldung zuordenbar. Nennt den beobachteten Zustand, die eigene Maßnahme, die Einschränkung und den nächsten Bedarf. Dieses Schema ist für die Übung aus den Grundsätzen zum Melden in der [Zentralrichtlinie, Abschnitt 2.5][bw] abgeleitet.

> **Nach einem Teilerfolg**  
> „Führung von Pionier. Werkstattplatz, 1446. F1, Motor wieder eingebaut und geprüft. Geradeausfahrt und Bremsen in Ordnung. Links vorn weiter Lichtausfall. Drei Kits verbraucht, noch zwei am Mann. Brauche ein Ersatzrad für die Fahrzeugreserve. Beantrage Rückfahrt bei Tag über den Ersatzweg. S1 bleibt gesperrt.“

> **Wenn die Arbeit vor Ort endet**  
> „Führung von Pionier. F1 am Werkstatttor, 1450. Motor bei null Prozent. Benötige einen kleinen Kolbenmotor, vorhanden ist nur die mittlere Größe. Keine Fahrfreigabe. Fordere Zugfahrzeug zum Werkstattplatz an.“

## 12 Fehlersuche

**Erst die Beobachtung festhalten** · Nenne Objekt, Sitzplatz oder Position, Rolle, Werkzeug und den **Wortlaut der Anzeige**. Ändere jeweils eine Voraussetzung und prüfe dasselbe Objekt erneut. So erkennst du, welche Änderung geholfen hat.

| Beobachtung | Prüfe als Erstes | Wenn das nicht hilft |
|---|---|---|
| ACE-Menü öffnet sich gar nicht | Teste Fremdinteraktion an einem bekannten Objekt und Selbstinteraktion getrennt. Prüfe die Tastenbelegung. | Gleiche Preset und geladene Addons mit einem funktionierenden Spieler ab. |
| Detektor gibt am Testobjekt kein Signal | Gerät in der Hand, aktiviert, Ton über Gerät oder Kopfhörer. | Der Ausbilder prüft mit demselben Detektortyp ein bekanntes Testobjekt. |
| Notebook lässt sich nicht öffnen | IEDD-Buch im Inventar, Karte und andere Fenster zu, normale Sicht. | Am Besprechungspunkt außerhalb einer möglichen Menüsperre zu Fuß erneut prüfen. |
| `Disarm` oder `Rearm` fehlt | Objektklasse und aktuellen Trainingszustand prüfen. Hat der Slot die passende Rolle und ein Kit? | Einzeln bereitgestelltes IEDD-Trainingsobjekt verwenden. ACE und TLB haben andere Aktionen. |
| ACE zeigt einen Balken anstelle des TLB-Fensters | `Replace ACE defusal` und tatsächlichen Objekttyp prüfen. | Der Ausbilder bestätigt den aktiven Modus. Den gesehenen Ablauf prüfen und die andere Variante als offen vermerken. |
| Bei T1 gibt es `Door`, aber kein `Use Lockpick` | Geschlossen, tatsächlich verriegelt, richtiger Flügel, `tsp_lockpick` im eigenen Inventar. | An der Ersatztür testen. Bei reinem Balken die TLB-Übernahme von TSP prüfen. |
| Einstieg geht, Motorstart scheitert | Schlüssel, Zündsperre und Kraftstoff prüfen. | Bei abgestelltem Motor `HitEngine` ablesen. |
| QTE erscheint nicht | Prüfen, ob gerade eine unterstützte zeitgebundene ACE-Aktion läuft. | Modul und Servereinstellung prüfen. Eigene Fleff- oder TLB-Fenster können ohne QTE arbeiten. |
| `Diagnose Vehicle` fehlt | Freundliches Fahrzeug, Motor aus, entriegelt, Hände frei. | Berechtigung für Radarbeiten, Werkzeug und denselben Slot an einem bekannten Testfahrzeug prüfen. |
| `No spare parts found in inventory.` | Pionier zählt `Spare Parts Kit` im eigenen Inventar. | Einzelne Kits aus der entladenen Box nehmen. Werkzeugkasten und Box ersetzen das Kit nicht. |
| `Selected part is not in need of any repair.` | Zustand und markierte Zeile kontrollieren. | Diagnose neu öffnen, Namen und Werte erneut vergleichen. |
| Sammelreparatur endet vor dem letzten Schaden | Nächste intakte Zeile und Restbestand prüfen. | Verbliebene Zeile gezielt markieren. `Major Parts` separat behandeln. |
| `Remove Selected Part` bleibt ohne Wirkung | Prüfen, ob diese Zeile bereits bei 0 % steht. | Bei Restzustand Rolle, Werkzeug und erlaubten Reparaturort prüfen. |
| `Replace Selected Part` bleibt ohne Wirkung | Einbauplatz bei 0 %, passender Typ und Größe, Objekt ausgeladen und abgelegt. | Verwechslungsfähige Altteile getrennt ablegen. Niemand darf das Ersatzobjekt tragen oder gleichzeitig beanspruchen. Rolle und Ort prüfen. |
| Motor zeigt nach Tausch wieder den alten Wert | Diagnose neu öffnen. Liegt das neue Teil noch am Boden? | Prüfen, ob das beschädigte Altteil eingebaut wurde. Zustand des Ersatzobjekts vor dem nächsten Versuch kontrollieren. |
| `Repair Part` fehlt am ausgebauten Motor | Richtest du den Blick auf das abgelegte Objekt? Ist es beschädigt, noch reparierbar und ein Kit vorhanden? | Berechtigung und Reparaturort kontrollieren. Fehlendes oder zerstörtes Objekt ersetzen. |
| Kiste lässt sich nicht tragen | Namen und Größe lesen. Die große `Crate` verwendet sechs Frachtplätze. | ACE-Fracht prüfen oder einzelne Kits ausgeben. |
| Aufrichten scheitert wiederholt | Erforderliche Spielerzahl ablesen. Alle müssen die Aktion am selben Fahrzeug starten. | Massenlimit, Werkzeug und Vorgabe für Reparaturfahrzeug prüfen. |
| Seil lässt sich nicht verbinden | Zu Fuß, Seilende in der Hand, Blick auf das zweite Fahrzeug. | Unterstütztes Fahrzeugpaar ohne Sperre testen. Ein vorhandenes Seil aufnehmen oder am Zugfahrzeug einholen. |

**Meldung bei ungelöstem Fehler** · „F1, Lkw, Motor aus, entriegelt. Rolle Pionier. Diagnose funktioniert. HitEngine null Prozent, kleiner Kolbenmotor korrekt abgelegt. Wechsel am Hof ohne Reaktion. Bitte Reparaturort prüfen.“ Der Ausbilder kann damit gezielt den nächsten Vergleich vorbereiten.

## 13 Ausbildungsplan

### 13.1 Den Übungsplatz vorbereiten

**Vorschlag für EUDEF** · Zwei Abende mit je **120 Minuten** für einen Trupp aus drei bis fünf Spielern und einen Ausbilder. Die Uhrzeiten sind Minuten ab Beginn und enthalten kurze Wechsel. Für größere Gruppen baut ihr Stationen doppelt auf. Wenn ein Bediener noch nicht selbst an der Reihe war, wiederholt ihr den betreffenden Durchgang.

1. **Eden oder Zeus** · Richte einen eigenständigen Übungsplatz wie in der [Skizze am Anfang](#1-erster-durchgang-am-betriebshof) ein. Setze Wartepunkt, S1, T1, F1, Materialplatz und eine freie Prüfstrecke. Befahre den Ersatzweg vorab. Der Ausbilder muss andere Stationen auch dann erreichen können, wenn S1 ungeklärt und die Zufahrt gesperrt bleibt.
2. **Spielerplätze** · Richte mindestens einen Platz mit passender EOD-Freigabe und einen mit der benötigten ACE-Ingenieurstufe ein. Halte einen Vergleichsplatz ohne Sonderrechte bereit. Prüfe, wie du die Merkmale nach dem Rollenwechsel an den neuen Bediener übergibst. Bei ACE heißen die deutschen Stufen **Keine**, **Pionier** und **Instandsetzer**.
3. **S1** · Lege zwei Detektoren, das richtige Notizbuch, ein Entschärfungskit je Bediener, eine `IEDD Equipment Box` und zwei gekennzeichnete `Training IED Cardboard Box` bereit. Prüfe, ob `Rearm` an der Trainingsvariante funktioniert. Richte zusätzlich ein getrenntes ACE-Übungsobjekt für den Vergleich mit TLB her. Vermerke die tatsächlich aktive Anzeige.
4. **T1** · Prüfe an mindestens zwei Türen desselben Gebäudetyps `Door`, Schließen, Verriegeln und erneutes Öffnen. Gib Set und Büroklammern getrennt aus. Reserviere für die gesondert freigegebene Lock-Popper-Vorführung eine ersetzbare Tür. Benutze für Fahrzeugzugang und Zündsperre ein zweites, anfangs technisch intaktes Fahrzeug.
5. **F1** · Stelle einen Rad-Lkw, ein Kettenfahrzeug, ein Zugfahrzeug und ein als ACE-Reparaturfahrzeug freigegebenes Fahrzeug bereit. Prüfe die Diagnose einmal mit jedem Teilnehmerplatz. Lies den exakten Motor- und Tanktyp ab, bevor du den [Teilevorrat](#8-material-und-fracht) festlegst.
6. **Materialplatz** · Stelle eine kleine Box, eine große Kiste, zwei Räder, eine Kette, zwei passende Motoren und absichtlich **einen Motor falscher Größe** bereit. Lade ein Rad und einen passenden Motor als ACE-Fracht ein. Die Teilnehmer müssen mindestens einmal die Frachtliste öffnen. Halte ein Werkzeugset pro Pionier bereit.
7. **Schäden vorbereiten** · Verwende die im Übungsraum verfügbare Schadensfunktion für einzelne Fahrzeugteile. Prüfe vor dem Start in Fleffs Diagnose einen Kleinteilschaden, eine Baugruppe mit Restzustand und einen leeren Einbauplatz. Einen leeren Platz kannst du durch den regulären Ausbau an einem zweiten Fahrzeug herstellen. Eine pauschale Beschädigung des Fahrzeugs liefert keine verlässliche Zeile.
8. **Zurücksetzen** · Halte ein unbeschädigtes Vergleichsfahrzeug und eine Kopie der Ausgangslage bereit. Nach jedem Durchgang prüfst du Objektstatus, Schlüssel, Verriegelung, Materialbestand und Marker. Beschädigte Altteile gehören vor dem nächsten Versuch aus der Nähe des Einbauplatzes.

### 13.2 Einstellungen vor dem ersten Durchgang festhalten

Tragt nur die Werte ein, die ihr auf dem Ausbildungsserver tatsächlich beobachtet habt. Prüft Änderungen an einem eigenen Übungsplatz. Manche Optionen lassen sich nur durch die Serverleitung ändern.

| Bereich | Was der Ausbilder prüfen lässt | Beobachteter Wert |
|---|---|---|
| IEDD Notebook | Notizbuchsperre, EOD-Rolle, Kit, Trainingsobjekt und Neustart | __________ |
| ACE und TLB | ACE-Balken oder TLB-Fenster, gewählter Dialogtyp und Zeitlimit | __________ |
| TSP Breach und TLB | Türmenü, Übernahme von `Use Lockpick`, verfügbarer Spielmodus | __________ |
| Fahrzeugzugang | Eigener Schlüssel, Fahrzeugschloss, Zündsperre, benötigter Gegenstand | __________ |
| ACE Repair | Berechtigung und Werkzeug getrennt für Rad und Kette | __________ |
| Fleff | `Allow Major Repair`, `Major Repair Locations` und Zuwachs je Kit | __________ |
| ACE-Schaden und Wracks | `Advanced Vehicle Damage`, Fahrzeugklasse, Cook-off, SHG-Bodenfahrzeuge | __________ |
| QTE | Für welche Aktion nachgewiesen, optional oder verpflichtend | __________ |
| Bergung | Benötigte Spieler bei VET und erprobtes Fahrzeugpaar für Advanced Towing | __________ |

### 13.3 Abend 1 · Fund, Tür und Fahrzeugzugang

| Minuten | Auftrag | Woran der Ausbilder den Abschluss erkennt |
|---|---|---|
| 00–10 | Rollen verteilen, ACE-Menüs zeigen, Ausrüstung tauschen. | Jeder öffnet beide ACE-Menüs und findet seine Gegenstände. |
| 10–25 | Detektor an zwei Objekten vergleichen. S1 markieren, Halt melden und bestätigen lassen. | Der zweite Spieler sieht den Marker und wiederholt den Status. |
| 25–50 | IEDD-Buch öffnen, Register finden, Trainingsvariante bearbeiten. Einmal wiederholen und dann die Variante wechseln. | Der Bediener erkennt die gezeigte Variante oder meldet eine unklare Zuordnung. |
| 50–70 | ACE-Aktion mit dem aktiven TLB-Dialog vergleichen. Einmal einen Abbruch und die Übergabe demonstrieren. | Der Teilnehmer benennt Fenster, aktuelle Aufgabe und Ergebnis der Unterbrechung. |
| 70–95 | T1 mit Erhalt der Tür bearbeiten. Rollen tauschen. An der Ersatztür die gesonderte Spielvorführung durchführen. | Der Helfer bestätigt Durchgang und Schließfunktion getrennt. |
| 95–110 | Schlüssel, Fahrzeugschloss und gegebenenfalls TLB-Zündsperre am intakten Übungsfahrzeug unterscheiden. | Der Fahrer prüft Einstieg und Motorstart und stellt den Motor wieder ab. |
| 110–120 | Kurzer Durchgang ohne Hilfestellung. S1 bleibt ungeklärt, T1 ist über den Ersatzweg erreichbar. | Niemand hebt die Sperrung ohne Rückmeldung auf. Der Trupp setzt den erlaubten Auftrag fort. |

### 13.4 Abend 2 · Störung, Instandsetzung und Bergung

| Minuten | Auftrag | Woran der Ausbilder den Abschluss erkennt |
|---|---|---|
| 00–10 | Besatzungsmeldung übernehmen, bei Brandanzeige den Abbruch durchspielen, Rollen wechseln. | Der Pionier klärt zuerst Besatzung und Fahrzeugzustand. |
| 10–25 | Box, Kiste und Baugruppe unterscheiden. Ein Teil entladen und Kits übergeben. | Im persönlichen Inventar stimmt die Kit-Zahl. Das passende Teil liegt am Fahrzeug. |
| 25–40 | Diagnose öffnen. Mit begrenztem Bestand eine Kleinteilzeile bearbeiten. | Der Teilnehmer nennt vorher den erwarteten Endwert und bestätigt danach den Verbrauch. |
| 40–65 | Motor mit Restzustand ausbauen. Einmal mit Kits aufarbeiten und einmal durch bereitgestellten Ersatz wechseln. | Vor dem Einbau wird der leere Platz geprüft. Das Altteil bleibt eindeutig zugeordnet. |
| 65–85 | Rad und Kette an getrennten Fahrzeugen üben. Bei vorhandener Einblendung QTE bedienen. | Der Fahrer bestätigt die Funktion auf der Prüfstrecke. |
| 85–100 | Aufrichten, Seilaktion, kurze Probebewegung und Abstellen am Reparaturplatz. | Beide Fahrzeuge stehen, Verbindung gelöst, Weiterarbeit übergeben. |
| 100–115 | Zusammenhängender Auftrag vom Betriebshof mit einem unerwarteten Fehler. | Der Trupp erkennt die Störung selbstständig und meldet das Ergebnis für S1, T1 und F1. |
| 115–120 | Bestände vergleichen und offene Fähigkeiten einzeln eintragen. | Jeder kennt seine nächste Wiederholungsaufgabe. |

### 13.5 Zusätzliche Übung für eine längere Einheit

**Arbeitsstelle kennzeichnen und zurückbauen** · Diese freiwillige ACE-Station dauert etwa 15 Minuten zusätzlich. Sie kann der Helfer am Wartepunkt übernehmen. Für das erste Verfahren muss im Übungsraum **ACE Fortify** mit passenden Objekten und ausreichendem Budget eingerichtet sein.

1. **Helfer** · Nimm das **Bauwerkzeug** (`ACE_Fortify`). Öffne `Strg links` + `Windows links` → **Ausrüstung → Verstärken** (`Fortify`). Wähle eine für den Wartepunkt freigegebene Absperrung aus der angezeigten Liste.
2. Richte die Vorschau aus. Mit `Alt`, `Strg` oder `Shift` in Kombination mit dem Mausrad drehst du das Objekt um verschiedene Achsen. Bestätige gemäß Bildschirmanzeige. **Fahrer** · Prüfe, ob du den Wartepunkt erkennst und ob der Ersatzweg weiter befahrbar ist.
3. **Helfer** · Entferne das Übungsobjekt nach Freigabe über die Fremdinteraktion am Objekt. Prüfe anschließend Karte, Fahrweg und Material. Fehlt `Verstärken`, prüfe Werkzeug, freigegebene Spielseite und Konfiguration. [ACE Fortify][fortify]
4. **Klappspaten als zweite Bedienprobe** · Nimm `ACE_EntrenchingTool`, wähle über Selbstinteraktion → **Ausrüstung** den freigegebenen Grabentyp und setze die Vorschau auf die gesonderte Übungsfläche. Starte mit der linken Maustaste und unterbrich einmal mit `Esc`. Zeige am begonnenen Objekt **Graben fortsetzen** und nach Abschluss **Schützengraben entfernen**. Der Helfer bestätigt den Rückbau. [ACE Trenches][trenches]

### 13.6 Störungen für die Abschlussübung

Der Ausbilder wählt pro Runde **eine** Änderung. Er gibt der Gruppe nur den Auftrag aus [Abschnitt 1](#1-erster-durchgang-am-betriebshof) und liest die Lösung nicht vor.

| Was der Ausbilder ändert | Was der Teilnehmer selbst erkennen und veranlassen soll |
|---|---|
| Der Pionier hat nur das KAT-Notizbuch. | Richtiges IEDD Notebook identifizieren, nachfordern, bis dahin S1 gesperrt halten. |
| T1 kann geöffnet werden, lässt sich anschließend aber nicht mehr schließen. | Durchgang bestätigen, fehlende Schließfunktion melden und von der Führung eine neue Zuständigkeit einholen. |
| F1 ist entriegelt und technisch intakt. Die TLB-Zündsperre ist aktiv. | Den Startfehler der Zugangsfreigabe zuordnen und den Schlüssel anfordern. Keinen Motor ausbauen. |
| Neben F1 liegt ein Motor falscher Größe. Der passende Motor liegt noch in der ACE-Fracht. | Die letzte Spalte vorlesen, falschen Motor aussortieren und korrekten Motor entladen. |
| Die Besatzung fordert sofortige Weiterfahrt. Der eingebaute Motor funktioniert, die Kette fehlt noch. | Zweiten Fehler benennen und die Freigabe zurückhalten. Erst nach Herstellung und Funktionsprüfung übergeben. |
| Die Reparatur ist nur am Reparaturfahrzeug erlaubt. | Einschränkung feststellen, fehlende Unterstützung anfordern oder F1 zum vorgesehenen Platz bringen lassen. |

### 13.7 Prüfbogen pro Teilnehmer

**Name** ____________________ · **Datum** __________ · **Ausbilder** ____________________

- [ ] Ich öffne beide ACE-Menüs und prüfe meine Rolle und das benötigte Spielinventar.
- [ ] Ich setze einen verständlichen Marker und bekomme vom zweiten Spieler eine Bestätigung.
- [ ] Ich bediene den Detektor und unterscheide eine Anzeige von einer bestätigten Zuordnung.
- [ ] Ich finde das richtige IEDD-Register und beende oder unterbreche eine Trainingsaufgabe mit zutreffender Meldung.
- [ ] Ich erkenne den Unterschied zwischen ACE-Balken, TLB-Fenster und QTE.
- [ ] Ich benutze das vereinbarte Türwerkzeug, prüfe den Durchgang und melde die Schließfunktion.
- [ ] Ich unterscheide die Lock-Popper-Varianten und zeige den Abbruch in der Spielvorschau.
- [ ] Ich prüfe Fahrzeugschlüssel, Einstieg, Zündsperre und Motorzustand getrennt.
- [ ] Ich entscheide bei Besatzungsausfall, Brand, ungeklärtem Objekt oder Wrack richtig über die Unterbrechung.
- [ ] Ich lese beide Teilelisten und sage für einen Kleinteilschaden den erreichbaren Zustand voraus.
- [ ] Ich gebe Kits aus, entlade eine Baugruppe und fordere den passenden Typ mit Größe an.
- [ ] Ich baue eine Baugruppe aus, bearbeite das abgelegte Objekt und kontrolliere den Wiedereinbau.
- [ ] Ich ersetze ein Rad und eine Kette und lasse beide Funktionen prüfen.
- [ ] Ich beteilige mich am Aufrichten, verbinde zwei Übungsfahrzeuge und löse die Verbindung am Ziel.
- [ ] Ich nenne Restschäden, Verbrauch und nächsten Bedarf. Die Führung erhält eine getrennte Aussage über Fahrzeug und Weg.

**Bewertung für diese Übung** · Hake nur selbstständig gezeigte Leistungen ab. Eine falsche Freigabe, Arbeiten trotz aktiver Sperre oder Losfahren vor der Übergabe beenden den Durchgang. Wiederholt die betroffene Station nach der Auswertung. Für eine auf dem Server abgeschaltete Funktion tragt ihr „nicht verfügbar“ mit Begründung ein. Eine bloße Vorführung erhält den Vermerk „gezeigt“. Beide Punkte bleiben für einen späteren praktischen Nachweis offen.

**Gezeigt oder nicht verfügbar** ______________________________________________________

**Nächste Wiederholung und zuständiger Ausbilder** ______________________________________

## 14 Quellen und Prüfstand

**Stand der Ausarbeitung · 22. Dezember 2026**  
Grundlage sind das lokale Launcherprofil `EUDEF.preset2`, die darin enthaltenen Workshop-Pakete und die installierten Moddateien. Die Angaben zu den Menüs, Voraussetzungen und Objektklassen stammen aus den installierten Addons. Die Links führen zu den Modbeschreibungen und ACE-Anleitungen. Der praktische Test mit den aktiven EUDEF-Servereinstellungen steht aus. Die Übung in [Abschnitt 13](#13-ausbildungsplan) beginnt deshalb mit einer Funktionsprüfung.

| Paket im EUDEF-Profil | Geprüfte Bestandteile | Nachschlagen |
|---|---|---|
| `ace` · `463939057` | Interaktion, Detektoren, Fahrzeugschaden, Reparatur, Fracht, Bauwerkzeug und Klappspaten | [ACE3][ace] · [Bedienung][acei] · [Fahrzeugschaden][damage] · [Reparatur][repair] |
| `Kern Mods I [EuDef]` · `3840792628` | IEDD-Buch und Trainingsobjekte, TSP-Türinteraktion und Popper, Verhalten von Wracks | [IEDD Notebook][iedd] · [Breach – Rewrite][breach] · [SHG Survivable Wrecks][wreck] |
| `Kern Mods II [EuDef]` · `3840792775` | Vorbereitete Objektgruppen für Eden und Zeus | [IEDD Composition Pack][icp] |
| `ACE 3 Erweiterungen [EuDef]` · `3840791383` | TLB-Dialoge, Fleff-Diagnose und Teile, QTE, Aufrichten und Abschleppen | [TLB][tlb] · [Fleff][fleff] · [QTE][qte] · [VET][vet] · [Advanced Towing][tow] |

**Für Ausbilder bei Versionswechseln** · Prüft zuerst die tatsächlich geladenen Fassungen im Gruppenpaket. Für die TLB-Fenster sind `tlbi_defusal`, `tlbi_lockpick` und `tlbi_vehicle` maßgeblich. Bei Fleff stehen die Kisten und Berechtigungen in `ace_advrepair`. Die aufeinanderfolgenden Schritte der Sammelreparatur und die Übernahme des Bauteilzustands sind in der lokal installierten Fassung nachvollzogen. Ein Update der Originalmod kann zeitlich von der Version im Gruppenpaket abweichen.

**Meldewesen** · [Bundeswehr, Zentralrichtlinie A2-226/0-0-4710, Gefechtsdienst aller Truppen, Abschnitt 2.5, besonders Nr. 2095–2099][bw]. Der lokale Verweis führt aus dem Ausbildungsordner zurück in das EUDEF-Verzeichnis `Vorschriften`. Für die Durchführung genügt die Meldehilfe in Abschnitt 11. Die Rollen, Entscheidungen am Betriebshof, Beispielwerte, sechs Skizzen, Zeitpläne und Prüfkriterien sind Vorschläge für die Arma-3-Ausbildung der Gruppe.

[ace]: https://steamcommunity.com/sharedfiles/filedetails/?id=463939057
[acei]: https://ace3.acemod.org/wiki/feature/interaction
[keys]: https://ace3.acemod.org/wiki/user/shortcuts
[detector]: https://ace3.acemod.org/wiki/feature/minedetector
[iedd]: https://steamcommunity.com/sharedfiles/filedetails/?id=3048818056
[icp]: https://steamcommunity.com/sharedfiles/filedetails/?id=3671735262
[explosives]: https://ace3.acemod.org/wiki/feature/explosives
[tlb]: https://steamcommunity.com/sharedfiles/filedetails/?id=3801718055
[breach]: https://steamcommunity.com/sharedfiles/filedetails/?id=3283645995
[vehiclelock]: https://ace3.acemod.org/wiki/feature/vehiclelock
[qte]: https://steamcommunity.com/sharedfiles/filedetails/?id=3447935220
[damage]: https://ace3.acemod.org/wiki/feature/vehicledamage
[cookoff]: https://ace3.acemod.org/wiki/feature/cookoff
[wreck]: https://steamcommunity.com/sharedfiles/filedetails/?id=3386499307
[cargo]: https://ace3.acemod.org/wiki/feature/cargo
[drag]: https://ace3.acemod.org/wiki/feature/dragging
[fleff]: https://steamcommunity.com/sharedfiles/filedetails/?id=3441837719
[repair]: https://ace3.acemod.org/wiki/feature/repair
[vet]: https://steamcommunity.com/sharedfiles/filedetails/?id=1703187116
[tow]: https://steamcommunity.com/sharedfiles/filedetails/?id=639837898
[refuel]: https://ace3.acemod.org/wiki/feature/refuel
[rearm]: https://ace3.acemod.org/wiki/feature/rearm
[fortify]: https://ace3.acemod.org/wiki/feature/fortify
[trenches]: https://ace3.acemod.org/wiki/feature/trenches
[bw]: ../../Vorschriften/Zentralrichtlinie-A2_226-0-0-4710-Gefechtsdienst-aller-Truppen-3.pdf
