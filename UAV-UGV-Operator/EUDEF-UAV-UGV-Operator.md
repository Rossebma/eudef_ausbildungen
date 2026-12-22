# UAV/UGV-Operator in Arma 3

## 1 Erster Durchgang mit der Darter

**Auftrag für zwei Spieler** · Die Gruppenführung will wissen, was vor den beiden Toren von Halle 2 steht. Der Operator fliegt eine AR-2 Darter. Die Führung zeigt nach der Meldung das gemeinte Tor auf der Karte.

1. **Gruppenführung** · Zeige die Halle auf der Karte, benenne Tor West und Tor Ost und lege den Rückkehrpunkt fest. „Melde Fahrzeuge an beiden Toren sofort. Wenn du einen Bereich nicht siehst, sag mir, welchen.“ Lass dir beide Tore auf der Karte zeigen.
2. **Operator** · Öffne mit `I` das Inventar. Lege das **UAV-Terminal deiner Seite** in den GPS-Platz und trage die passende **UAV-Tasche** auf dem Rücken. Wähle auf einer freien Fläche im Mausradmenü **AR-2 Darter montieren**. Die Drohne steht jetzt vor dir.
3. **Operator** · Schau auf die Drohne und wähle **Terminal mit UAV verbinden**. Wähle im Mausradmenü **UAV-Terminal öffnen**. Du kannst auch zuerst das Terminal öffnen und dort per Rechtsklick auf das Drohnensymbol verbinden. Links müssen der richtige Name und Fahrzeugdaten erscheinen.
4. **Operator** · Setze das Häkchen bei **Autonom**. Halte die **linke Strg-Taste** und klicke mit der **linken Maustaste** auf einen freien Punkt vor der Halle, von dem aus die Tore sichtbar sein sollen. Kontrolliere die Wegpunktmarkierung. Der Auftrag kann sofort anlaufen.
5. **Operator** · Klicke mit rechts auf den **Wegpunkt**. Wähle **Typ → HALTEN**, **Höhe → Unauffällig (50 m)** und **Verhalten → Nie schießen**. Öffne das Menü für jede Einstellung erneut. Die 50 m sind ein Spielbeispiel für flaches, freies Übungsgelände. Prüfe, ob die Darter steigt und am Punkt bleibt.
6. **Operator** · Wähle rechts **Schützen steuern**. Schwenke die Kamera mit der Maus zur Halle. Falls du die Außenansicht siehst, wechsle mit einem kurzen Rechtsklick in die Optik. Beginne mit geringer Vergrößerung. Zentriere Tor West, drücke `Strg links` + `T` und prüfe, ob der Blick am Tor bleibt.
7. **Operator** · Melde den ersten Befund. Löse die Stabilisierung mit derselben Tastenkombination, überprüfe Tor Ost und ergänze die Meldung. Die Führung wiederholt den beobachteten Ort und benennt die offene Frage.
8. **Operator** · Sobald die Führung die Beobachtung beendet, wähle **UAV-Steuerung freigeben**. Öffne das Terminal und lösche den Haltepunkt per Rechtsklick. Setze einen neuen Punkt auf der Rückkehrfläche und wähle **Typ → LAND**. Verfolge den Anflug. Bei ungenauer Landung übernimm **Fahrer steuern** und lande von Hand.
9. **Operator** · Schalte nach dem Aufsetzen den Motor aus. Gib die Steuerung frei und trenne die Verbindung. Warte, bis die Rotoren stehen. Wähle direkt an der Drohne **AR-2 Darter demontieren** und prüfe, wer die Tasche trägt.

> **So klingt die Meldung im Spiel**  
> „Gruppe von Adler. Halle 2, Tor West, um 1432 ein Lkw quer vor dem Tor, steht. Tor Ost unter dem Vordach nicht einsehbar. Ich halte die Halle im Bild.“  
> **Rückmeldung der Führung** · „Verstanden. West ein Lkw. Ost ungeklärt. Stomper prüft Ost.“

**Fertig**, wenn die Führung beiden Toren den richtigen Befund zuordnet und die Darter wieder verpackt ist. Wer nur den Kreisflug nachschlagen will, springt zu [Loiter](#2-kreisflug-mit-der-greyhawk).

![Schematisches UAV-Terminal mit Drohnenauswahl und Autonomie links, Karte und Wegpunkt in der Mitte sowie Fahrer und Schütze rechts.](bilder/01-terminal.png)

*Grundlage für das Bedienen sind das [Arma 3 Field Manual für UAVs][fm] und die [Hinweise der Entwickler zum Terminal][oprep]. Halle 2, Rufname, Sollwerte und Rollenverteilung sind EUDEF-Übungsvorschläge. Alle Skizzen zeigen vereinfachte Spielbeispiele.*

**Geltungsbereich** · Arma 3 auf PC, Grundspiel 2.22, deutsche Oberfläche, Tastatur und Maus. Ein **UAV** (*Unmanned Aerial Vehicle*) ist hier eine fliegende Drohne, ein **UGV** (*Unmanned Ground Vehicle*) ein unbemanntes Bodenfahrzeug. Beide bedienst du über das UAV-Terminal. Für die Beispiele brauchst du keine Mods. Die Bezeichnungen wurden mit den deutschen und englischen Spieldaten abgeglichen. Die Abläufe wurden nicht in einer laufenden Partie getestet.

| Ich will … | Abschnitt |
|---|---|
| an einem Punkt mit bestimmter Höhe und bestimmtem Radius kreisen | [2 · Kreisflug](#2-kreisflug-mit-der-greyhawk) |
| ein Gerät verbinden, eine Route setzen oder die Bedienung übergeben | [3 · Terminal](#3-terminal-und-verbindung) |
| alle Wegpunkttypen, Höhen, Verhaltensoptionen und Folgeaufträge nachschlagen | [4 · Wegpunkte](#4-wegpunkte-und-zusatzeinstellungen) |
| selbst fliegen, aufsetzen oder fahren | [5 · Handsteuerung](#5-handsteuerung) |
| die Optik stabilisieren, vergrößern oder ein Objekt beobachten | [6 · Kamera](#6-kamera-und-beobachtung) |
| den Stomper einsetzen und übergeben | [7 · UGV](#7-stomper-im-einsatz) |
| die taktische Aufgabe planen und Ergebnisse melden | [8 · Einsatzgrundsätze](#8-taktische-verwendung) und [9 · Zusammenarbeit](#9-zusammenarbeit-und-meldungen) |
| eine Ausbildung leiten oder Fehler beheben | [10 · Übungsplan](#10-ausbildung-und-prüfung) und [11 · Fehlersuche](#11-fehlersuche) |
| die Belege prüfen | [12 · Quellen](#12-quellen-und-versionsstand) |

## 2 Kreisflug mit der Greyhawk

**Übungsauftrag** · „Greyhawk über Halle 2 kreisen lassen. Höhe 1.500 m, Radius 1.000 m. Beobachte Tor West, bis ich den Auftrag beende.“ Verwende dafür eine bereits fliegende **MQ-4A Greyhawk** mit KI-Pilot und freiem Luftraum. Das Startverfahren steht bei der [Handsteuerung](#5-handsteuerung).

| Schritt | Bedienung im UAV-Terminal | Woran du erkennst, dass es passt |
|---|---|---|
| 1. Verbinden | Wähle die Greyhawk und aktiviere **Autonom**. Gib eine übernommene Fahrersteuerung frei. Löse einen alten Folgeauftrag und entferne alte Halte- oder Kreispunkte. | Name und Daten stimmen. Die KI kann fliegen. |
| 2. Mitte setzen | Zoome auf die Halle. Klicke mit `Strg links` + `linke Maustaste` **auf die Mitte der Halle**. | Der Wegpunkt liegt auf dem Mittelpunkt M. Der Rand der späteren Kreisbahn bleibt leer. |
| 3. Kreis wählen | Rechtsklick auf M → **Typ → UNTÄTIG** (`Type → LOITER`). Wähle im Untermenü **Reichweite 1.000 m** (`Range 1000 m`). | Du hast den Abstand von M zur Flugbahn vorgegeben. |
| 4. Höhe wählen | Erneut rechts auf M → **Höhe → Reiseflughöhe (1.500 m)** (`Altitude → Elevated Altitude`). | Im deutschen Menü gibt es auch „Reiseflughöhe (200 m)“. Lies die Zahl. |
| 5. Verhalten prüfen | Erneut rechts auf M → **Verhalten → Nie schießen** (`Behavior → Never fire`). Lasse M als letzten Wegpunkt stehen. | Die KI darf nicht selbst schießen. |
| 6. Flug prüfen | Beobachte Kartensymbol, Kurs und **ALT**. Warte, bis sich die Maschine der Sollhöhe nähert und in die Kurve geht. | Das Symbol wandert um M. Der Abstand zur Mitte bleibt nach dem Einflug ungefähr gleich. |
| 7. Kamera führen | **Schützen steuern** → Halle im Weitwinkel suchen → Tor West zentrieren → `Strg links` + `T`. | Die Maschine ändert den Kurs, während das Tor im Bild bleibt. |
| 8. Kreis auflösen | Steuerung freigeben. Auf M rechtsklicken → **Wegpunkt löschen**. Neuen **BEWEGEN**-Punkt setzen und prüfen, ob die Greyhawk aus dem Kreis herausfliegt. | Die Maschine steuert die neue Position an. Die Verbindung bleibt bestehen. |

![Links die Kreisbahn um M mit 1.000 Metern Radius und 2.000 Metern Durchmesser. Rechts die Menüfolge und eine Seitenansicht mit 1.500 Metern Sollhöhe.](bilder/02-loiter.png)

**Warum der Kreis mitunter falsch aussieht**

- **Die Maschine fliegt über die Halle hinweg.** Die KI braucht Platz zum Einfliegen. Prüfe anschließend den aktiven Wegpunkt. Ein direkt hinter `LOITER` gesetzter Folgepunkt kann bewirken, dass Arma den Kreispunkt wie `MOVE` behandelt. Für den ersten Versuch bleibt `LOITER` der letzte Punkt. [Bohemia erklärt die Wegpunktlogik][wp].
- **Der Kreis ist doppelt so breit wie erwartet.** 1.000 m Radius ergeben 2.000 m Durchmesser. Vergleiche auf der Karte die Strecke von M bis zum Drohnensymbol mit dem Maßstab. Will die Führung einen insgesamt 1.000 m breiten Kreis, wähle 500 m Radius.
- **Das Bild wandert aus.** Der Kreis betrifft die Flugbahn. Für die Blickrichtung musst du die Kamera gesondert stabilisieren. Eine Kamera kann am mechanischen Anschlag die Beobachtung verlieren.
- **Die Höhe schwankt.** Die KI folgt der Geländeform mit Verzögerung. Die gewählte Höhe ist ein Sollwert über Grund. Eine gleichbleibende Höhe über Meer oder ein garantierter Abstand zu jedem Baum lässt sich daraus nicht ableiten. Vergleiche das Verhalten zunächst über flachem Gelände. [Bohemia zur KI-Flughöhe][height] · [Beobachtung mit einer Greyhawk][agl]

### Welche Werte kann ich eingeben?

Das Standardterminal gibt **Auswahlwerte** vor. Der Eintrag **Reichweite** unter `LOITER` meint den **Kreisradius**. Bei **Einheit folgen** bezeichnet dasselbe Wort den **Folgeabstand**. Die Distanzanzeige an einer Drohne ist nochmals etwas anderes.

Für die Greyhawk sind etwa **500, 750, 1.000 und 1.500 m** als Beispiele für den Radius belegt. Die Auswahl hängt vom Fluggerät ab. Maßgeblich ist das Untermenü direkt nach `LOITER`. Die sieben **Höhen** stehen in [Abschnitt 4](#4-wegpunkte-und-zusatzeinstellungen). [Bohemia zum Radius][oprep] · [FK Gaming zu den Radien][fk] · [Beispiel mit 1.000 m][circle] · [Beispiel mit 1.500 m][agl]

**Wenn die Führung 650 m Höhe oder 850 m Radius fordert**, prüfe die angebotenen Stufen und bestätige den tatsächlich gewählten Wert. Freie Zahleneingabe, eine eigene Umlaufzeit und eine Drehrichtung sind im Standardmenü nicht als getrennte Bedienfelder belegt. Im Missionseditor gibt es zusätzliche Möglichkeiten. Die Skriptsprache SQF bietet zum Beispiel Befehle für [Radius][scriptR], [Kreisrichtung][scriptT] und [Flughöhe][height]. Diese Einstellungen gehören nicht zum Bedienablauf am Terminal.

**Wenn die Darter direkt über einer Stelle stehen soll**, setze dort `HALTEN` und wähle eine passende Höhe. Für einen schrägen Blick auf das Tor setze die Darter seitlich versetzt und richte nur die Optik auf das Tor. Ein Starrflügler wie die Greyhawk muss in Bewegung bleiben.

## 3 Terminal und Verbindung

### Vor dem Verbinden

| Gerät im Beispiel | Verwende es für … | Das musst du vorher klären |
|---|---|---|
| **AR-2 Darter** · Quadrocopter | einen bestimmten Hof, eine Kreuzung oder einen Haltepunkt aus wechselnden Winkeln betrachten | Wer trägt die UAV-Tasche und wer nimmt sie wieder auf? |
| **MQ-4A Greyhawk** · Starrflügler | einen größeren Bereich wiederholt überblicken oder länger um einen Ort kreisen | Wer koordiniert den Luftraum und wo kann die Maschine landen? |
| **UGV Stomper** · unbewaffnet | Fahrspur aus Bodensicht ansehen, Ausrüstung mitführen und übergeben | Wie kommt das Fahrzeug hin und zurück? Wer entnimmt die Ladung? |
| **UGV Stomper RCWS** · mit fernbedienbarer Waffenstation | die getrennte Bedienung von Fahrwerk und schwenkbarer Optik üben | Wer kontrolliert die Bewegung? Für die Beobachtungsübung bleibt die KI auf **Nie schießen**. |

Die Beispiele nutzen NATO-Geräte mit **UAV-Terminal [NATO]**. Für CSAT oder AAF nimm das zur Seite passende Terminal. Liegt es bloß in der Weste, ziehe es in den **GPS-Platz**. Der Rucksack liefert das kleine Fluggerät, das Terminal die Verbindung. Für eine bereits vorhandene Greyhawk oder einen Stomper brauchst du keine UAV-Tasche. [Bohemia zur Ausrüstung und Verbindung][fm]

### So liest du die Oberfläche

| Feld im Terminal | Bedeutung und Bedienung |
|---|---|
| **Drohne wählen** · Select AV | Wähle das Gerät in der Liste oben links. Bei gleichem Typ über Position und Bezeichnung abgleichen. Auch ein Rechtsklick auf das verfügbare Drohnensymbol öffnet die Verbindungsaktion. Pro Terminal ist jeweils ein Gerät verbunden. |
| **Autonom** · Autonomous | Mit Häkchen bearbeitet die KI Aufträge. Ohne Häkchen ist ihr autonomes Verhalten deaktiviert. Zum präzisen Fahren kannst du selbst übernehmen. Prüfe vor der Rückgabe, welche Route die KI übernehmen würde. |
| **Lichter erlauben** · Allow Lights | Erlaubt der KI, Lichter zu verwenden. Ob ein Licht tatsächlich leuchtet, prüfst du am Gerät. Seit 2.22 können fernsteuernde Piloten vorhandene Lichter und Kollisionslichter auch direkt bedienen. [Änderungen in 2.22][v222] |
| **STAT / TR.ST.** · Status / Fuel | Zustand und Kraftstoffanzeige. Prüfe beides beim Verbinden, vor einer Verlängerung und vor der Rückkehr. |
| **POS / AZT / GESCH / ALT** | Kartenposition, Kurswinkel, Geschwindigkeit und Höhe **des Geräts**. Die Position eines beobachteten Lkw ermittelst du separat. |
| **ZIEL / WAFF / Munition** | Anzeige des aktuellen Ziels und der verfügbaren Ausrüstung. Auch ein Laserzielmarkierer kann als Ausrüstung auftauchen. Für diese Übungen bleibt er aus. |
| **Fahrer steuern** · Control Driver | Du übernimmst die Bewegung. Bei einem Fluggerät ist das der Pilotenplatz. Die KI kann deine Flugbahn währenddessen nicht wie geplant abfliegen. |
| **Schützen steuern** · Control Gunner | Du übernimmst die bewegliche Optik, sofern vorhanden. Die KI kann die Route weiter abarbeiten. Die unbewaffnete Darter hat dafür ebenfalls einen Schützenplatz. |

### Auf der Karte richtig klicken

**Linksklick** und **Rechtsklick** beziehen sich hier auf die Karte im geöffneten **AV Terminal**. Das normale Kartenfenster und Zeus haben andere Funktionen.

| Gewünschte Aktion | Eingabe | Prüfen |
|---|---|---|
| Einen einzelnen Zielpunkt vorgeben | `Shift links` + Linksklick auf die Karte | Das direkte Ziel liegt an der gewünschten Stelle. Nutze dies für ein neues Einzelziel. |
| Eine Route anlegen oder erweitern | `Strg links` halten und jeden Punkt einzeln links anklicken | Die Punkte folgen in Klickreihenfolge. Prüfe auch den ersten noch aktiven Punkt. |
| Typ oder Einstellungen ändern | Rechtsklick genau auf das Wegpunktsymbol bzw. die Pfeilspitze | **Typ**, **Verhalten**, bei Luftfahrzeugen **Höhe** und **Wegpunkt löschen** erscheinen je nach Kontext. |
| Einen Punkt entfernen | Rechtsklick auf den Punkt → **Wegpunkt löschen** (`Cancel waypoint`) | Die KI kann unmittelbar zum nächsten Punkt wechseln. Kontrolliere die Reststrecke. |
| Einen Punkt versetzen | Den falschen Punkt löschen und die betroffene Folge ab dort neu setzen | Die Reihenfolge stimmt wieder. Ein neu angehängter Punkt landet am Ende der Kette. |
| Einheit statt Ort beauftragen | Rechtsklick auf ein bekanntes Einheitensymbol | Das Einheitenmenü bietet abhängig vom Objekt etwa **Einheit folgen** an. |
| Kartenmarker für Mitspieler setzen | Doppelklick links auf die Karte, Kanal und Beschriftung prüfen | Der Empfänger sieht den Marker. Ein Marker löst keinen Fahr- oder Flugauftrag aus. |

*Das [Field Manual][fm] beschreibt Strg und Rechtsklick. [77th JSOC][jsoc] und [FK Gaming][fk] unterscheiden zusätzlich Einzelziel und Wegpunktkette. Bohemia bestätigt [Kartenmarker und getrennte Bedienplätze][oprep].*

### Steuerung abgeben, Verbindung behalten oder ganz übergeben

1. **Nur zur Karte zurück** · Im Mausradmenü **UAV-Steuerung freigeben** wählen. Das Terminal bleibt mit dem Gerät verbunden. Öffne es erneut, um die Route zu prüfen.
2. **Nur den Platz wechseln** · Im Mausradmenü **UAV-Steuerung übernehmen** oder **UAV-Geschützsteuerung übernehmen** wählen. Dieselbe Auswahl findest du rechts im Terminal. Kontrolliere nach dem Wechsel anhand von Kurs und Bild, wer die Bewegung führt.
3. **An einen zweiten Operator übergeben** · Der erste Operator nennt Gerät, tatsächliche Position, Aufgabe, verbleibende Route, Kraftstoff und letzte Beobachtung. Er bringt das UGV zum Stehen oder lässt ein UAV auf einer bestätigten KI-Bahn. Dann gibt er die Steuerung frei und wählt **Terminal von UAV trennen**.
4. **Übernahme bestätigen** · Der zweite Operator verbindet sein Terminal. Er liest Position und Auftrag zurück, prüft **Autonom** und bestätigt ein aktuelles Bild. Erst jetzt meldet die Führung die Übergabe als abgeschlossen.

**Merke** · Das Schließen des Fensters beendet keinen laufenden Wegpunkt. Wer die Bewegung beenden will, muss den Auftrag ändern, das Fahrzeug anhalten oder den Flug geordnet beenden.

## 4 Wegpunkte und Zusatzeinstellungen

**Typ** bestimmt den Auftrag. **Verhalten** bestimmt, wie die KI auf erkannte Gegner reagieren darf. **Höhe** gibt dem Luftfahrzeug eine Sollhöhe. Je nach Typ kommt ein weiteres Untermenü dazu. Diese Einstellungen sind getrennt. Ein Flug auf 500 m erzeugt von sich aus weder einen Kreis noch eine Kamerastabilisierung.

### Die zehn Typen des Terminalmenüs

Die Tabelle fasst das Standardterminal über verschiedene Gerätetypen zusammen. Einzelne Einträge können fehlen oder mit einem bestimmten Fahrzeug wirkungslos bleiben. Die vollständige Liste aller Wegpunkte des Missionseditors ist größer. Die deutschen Wörter entsprechen den Aktionsbezeichnungen des Spiels.

| Deutsch · Englisch | Was die KI tut | Zusatz, Ende und typische Verwechslung |
|---|---|---|
| **BEWEGEN** · MOVE | Fährt oder fliegt zum Punkt. Bei hinreichender Annäherung geht es zum nächsten Punkt. | Die KI bestimmt den Weg zwischen Punkten. Ein Fahrzeug muss die Markierung nicht zentimetergenau berühren. Setze bei Bedarf Zwischenpunkte. |
| **ZERSTÖREN** · DESTROY | Bezieht den Auftrag auf ein einzelnes Objekt. Eine freie Kartenposition kann uneindeutig sein. | Ein fehlendes, falsch zugeordnetes oder mit dem Gerät unerreichbares Objekt kann den Ablauf blockieren. Für reine Beobachtung **BEWEGEN** oder **HALTEN** wählen. |
| **SUCHEN UND ZERSTÖREN** · SEEK AND DESTROY / SAD | Die KI sucht selbstständig im Bereich des Punkts nach Gegnern und reagiert gemäß ihren Möglichkeiten. | Der Suchbereich ist kein einstellbarer Beobachtungskreis. Verlauf und Dauer hängen von der KI und der Lage ab. Kein automatischer Kameraschwenk für den Operator. |
| **HALTEN** · HOLD | Bezieht den Punkt und bleibt dort. Eine Darter kann schweben, ein Stomper stehen. Ein Flugzeug bleibt in Bewegung. | Die Kette wartet. Zum Weiterfahren auf **BEWEGEN** ändern oder den Haltepunkt löschen. Für einen definierten Kreis **UNTÄTIG** verwenden. |
| **AUFKLÄREN** · SENTRY | Wartet am Punkt, bis die KI einen gegnerischen Kontakt ausreichend erkannt hat und die spielinterne Bedingung erfüllt ist. | Dann kann die KI weiterschalten. Ohne passenden Kontakt kann sie unbegrenzt warten. Der Name verspricht weder eine Gebietssuche noch eine Meldung an den Spieler. |
| **BEWACHEN** · GUARD | Folgt der Wachlogik des Szenarios. Vorbereitete Wachbereiche und bekannte Kontakte können die KI vom gesetzten Ort wegführen. | Die Missionslogik kann einen anderen Ort zuweisen. Zum ortsfesten Warten **HALTEN** verwenden. |
| **UNTERSTÜTZEN** · SUPPORT | Wartet auf eine passende Unterstützungsanforderung der Spiellogik. | Nur wirksam, wenn Fähigkeit und Anforderung zusammenpassen. Ein Stomper liefert dadurch nicht automatisch Inventargegenstände an einen Spieler. |
| **WIEDERHOLEN** · CYCLE | Springt zu einem räumlich nahen früheren Wegpunkt zurück. Der unmittelbar vorhergehende Punkt ist als Rücksprungziel ausgenommen. | Den CYCLE-Punkt dicht neben den gewünschten Beginn legen. Beende die Schleife durch Entfernen des Wiederholungspunkts und prüfe das neue Ziel. |
| **UNTÄTIG** · LOITER | Lässt ein Luftfahrzeug um den Punkt kreisen. Bei einem Bodenfahrzeug entsteht kein Kreisverkehr. | **Reichweite** wählt den Radius. **Höhe** separat einstellen. Lasse den Punkt am Ende der Kette und löse ihn bewusst auf. [Vollständiger Ablauf](#2-kreisflug-mit-der-greyhawk) |
| **LAND** · LAND | Die KI versucht eine Landung. Beim Drehflügler hilft eine offene Fläche. Für eine Greyhawk plant ihr eine vom Spiel erkannte Landebahn ein. | Beobachte Anflug und Aufsetzen. Ein Klick in ein Feld garantiert dort keine Landung. Bei einem Starrflügler steht zusätzlich der Lande-Autopilot im Aktionsmenü zur Verfügung. |

*Das Terminalmenü dokumentieren [UNITAF][unitaf], [FK Gaming][fk] und [77th JSOC][jsoc]. Die zugrunde liegenden KI-Bedingungen erläutert [Bohemias Wegpunktreferenz][wp].*

### Drei Wegpunktketten zum Nachbauen

![Drei Skizzen vergleichen A–B–C, einen Halt bei B und die Wiederholung der Strecke durch einen zusätzlichen CYCLE-Punkt neben A.](bilder/03-wegpunktketten.png)

1. **Durchfahren** · Setze mit `Strg links` + Linksklick nacheinander A, B und C auf einen freien Fahrweg. Lasse alle drei auf `BEWEGEN`. Beobachte, wie der Stomper nach A auf B und anschließend auf C wechselt.
2. **Bei B warten** · Setze A und B, ändere B auf `HALTEN` und füge C an. Prüfe, ob das Fahrzeug bei B bleibt. Gib B durch Löschen frei. Es muss jetzt in Richtung C anfahren.
3. **Eine Runde wiederholen** · Lege A, B und C als `BEWEGEN` in einem gut erkennbaren Dreieck an. Setze einen vierten Punkt dicht neben A und ändere **nur den vierten Punkt** auf `WIEDERHOLEN`. Kontrolliere nach C den Weg zurück zu A und danach zu B. Platziere andere Wegpunkte, auch die Startposition, deutlich weiter vom vierten Punkt entfernt. Ein einzelnes `CYCLE` ergibt keine Route.

**Wenn die KI zu früh losfährt**, setze zunächst einen Haltepunkt vor den Übungsabschnitt. Hänge die Route dahinter an. Entferne den Haltepunkt erst, wenn alle Punkte geprüft sind. Bei einem Flugzeug brauchst du dafür ausreichend freien Luftraum.

### Verhalten und Feuerfreigabe

Im Terminal heißt der Menüpunkt **Verhalten**. Er beeinflusst hier die Feuer- und Verfolgungsregeln der KI. Im Editor gibt es zusätzlich andere Verhaltensstufen wie `SAFE` oder `AWARE`. Sie sind kein weiteres Untermenü dieser fünf Optionen.

| Menüeintrag | Darf die KI selbst feuern? | Darf sie zum Verfolgen vom Auftrag abweichen? |
|---|---|---|
| **Nie schießen** · Never fire | Nein, auch bei Beschuss bleibt die KI gesperrt. | Keine eigenständige Verfolgung als Teil dieser Feuerregel. **Für die Übungen verwenden.** |
| **Feuerpause** · Hold fire | Nur als Reaktion auf unmittelbare Bedrohung. Die KI kann sich verteidigen. | Keine freie Verfolgung. |
| **Feuer einstellen, Angriff n. eig. Ermessen** · Hold fire, engage at will | Die Einschränkung der Feuerpause bleibt bestehen. | Ja, die KI darf ihre Position eigenständig verändern. |
| **Feuer eröffnen** · Open fire | Ja, bei erkannten gegnerischen Zielen im Rahmen der KI-Regeln. | Keine freie Verfolgung durch diese Einstellung. |
| **Feuer eröffnen, Eigenständiger Angriff** · Open fire, engage at will | Ja. | Ja. Die KI kann die geplante Strecke verlassen. |

Ein **HALTEN**-Wegpunkt regelt die Bewegung. **Feuerpause** regelt die Feuereröffnung. Wer einen Ort beobachten lassen will, wählt den passenden Wegpunkttyp und prüft die Feuerregel zusätzlich. Die Einstellung gilt für die KI. Für die Spieler vereinbart die Gruppe separat, dass die Übung ohne Schussabgabe läuft. [Bohemia zu den fünf KI-Regeln][combat]

### Höhe des Fluggeräts

Rechtsklick auf den **betreffenden Wegpunkt → Höhe**. Die KI kann die Höhe schon beim Anflug auf den Punkt ändern. Prüfe bei verschiedenen Höhen jedes Teilstück. Wähle zum Testen eine lange, hindernisfreie Strecke.

| Sollhöhe | Deutscher Eintrag | Englischer Eintrag |
|---:|---|---|
| 20 m | Boden erfassen | Copy ground |
| 50 m | Unauffällig | Low profile |
| 200 m | Reiseflughöhe | Travel Altitude |
| 500 m | Große Höhe | High altitude |
| 1.000 m | Einsatzflughöhe | Operational Altitude |
| 1.500 m | Reiseflughöhe | Elevated Altitude |
| 2.000 m | Sehr große Höhe | Very high altitude |

**Versionsunterschied** · Bohemia ergänzte mit [Update 2.22][v222] zwei Höhenstufen. Die zusätzlichen Einträge für **1.000 und 1.500 m** sind in den deutschen und englischen Spieltexten enthalten. Ältere Anleitungen springen von 500 direkt auf 2.000 m. [Ursprünglicher Eintrag im Feedback-Tracker][altTicket]

**Boden erfassen** ist eine besonders niedrige Sollhöhe. Sie schaltet keine automatische Hinderniserkennung ein. **AGL** heißt Höhe über Grund, **ASL** Höhe über dem Meeresspiegel. Wenn die Führung nach der Höhe fragt, nenne Sollhöhe, beobachtete Anzeige und Bezug, soweit bekannt. Eine Momentaufnahme über einem Hang reicht zur Beurteilung einer ganzen Route nicht aus.

### Auf eine Einheit rechtsklicken

**Einheit folgen** (`Follow Unit`) richtet die Bewegung auf eine veränderliche Position aus. Das ist der passende Auftrag, wenn ein Stomper mit einem Spieler mitfahren oder eine Darter dessen Ortswechsel nachvollziehen soll.

1. Wähle die verbundene Drohne, aktiviere **Autonom** und gib die Fahrersteuerung frei.
2. Zoome in der Terminalkarte auf das Symbol des eigenen Spielers oder einer bekannten Einheit. Rechtsklick **auf das Einheitensymbol** → **Einheit folgen**.
3. Wähle unter **Reichweite** einen angebotenen Abstand. Beim UGV sind es seit Version 2.20 **10-m-Schritte**. Das ist ein Folgeabstand, keine Eingabe für die Flughöhe. Prüfe den markierten Wert beim erneuten Öffnen.
4. Lass den Spieler auf einer freien Fläche ein Stück gehen, dann anhalten und die Richtung wechseln. Beobachte, ob das Gerät tatsächlich mitgeht. Die KI bestimmt ihren Weg und hält den Sollabstand im Gelände nur ungefähr.
5. Öffne am Symbol derselben Einheit **Einheit folgen → Abbrechen** (`Cancel`). Lass den Spieler erneut gehen und prüfe, ob das Gerät zurückbleibt. Gib erst danach die nächste Route vor.

**Wenn „Folgen“ fehlt** · Eine Flugzeugdrohne wie die Greyhawk kann diesen Befehl nicht ausführen. Auch eine unbekannte Einheitsposition kann die Auswahl verhindern. Prüfe das Symbol mit einem eigenen sichtbaren Spieler und einem Stomper. [Bohemia zum Folgeauftrag][oprep] · [Abbrechen, Abstand und Fehlerkorrekturen ab 2.20][v220]

**Einheit zerstören** (`Destroy Unit`) kann im Objektmenü als direkter Bezug auf eine Einheit erscheinen. Der Auftrag gehört zu `DESTROY`. Für die optische Verfolgung benutzt du stattdessen **Schützen steuern** und die Kamerastabilisierung. So bleibt der Flug- oder Fahrweg getrennt vom Bildausschnitt.

## 5 Handsteuerung

**Übernahme** · Im Terminal rechts **Fahrer steuern** wählen. Prüfe mit einer kleinen Eingabe, ob das richtige Gerät reagiert. Die Tabelle gilt für die Belegung **Arma 3**. Bei abweichendem Profil findest du die Aktion unter **Optionen → Steuerung**, etwa bei Hubschraubern, Flugzeugen, Fahrzeugen oder Waffen. [Bohemias Tastenübersicht][keys] · [Fahrzeugsteuerung][vehicles]

![Tastenvergleich für Darter, Greyhawk und Stomper mit Bewegung, Seitenruder, Schub, Schweben und Bremsen.](bilder/04-steuerung.png)

**Tastaturhinweis** · Das englische Handbuch nennt `Z` für weniger Schub. Auf einer deutschen QWERTZ-Tastatur liegt an dieser Position `Y`, unten links neben `X`. Prüfe im Zweifel die belegte Aktion in deinem Profil. `Shift` ist die Umschalttaste, `Strg` entspricht `Ctrl`.

### Darter von Hand starten und landen

1. **Abheben** · Drücke `Shift links`. Warte, bis die Rotoren laufen. Halte die Taste zum Steigen und lasse sie los, sobald du frei über der Fläche stehst.
2. **Ausrichten** · Drehe die Nase mit `Q` nach links oder `E` nach rechts. Mit `A` und `D` neigst du das Gerät seitlich. Die Maus erlaubt feinere Bewegungen.
3. **Vorwärtsfliegen** · Drücke kurz `W`. Die Nase sinkt und die Drohne nimmt Fahrt auf. Beobachte die Höhe mit. Zum Abbremsen die Nase mit `S` anheben und danach wieder waagerecht ausrichten.
4. **Schweben** · Drücke `X` für den automatischen Schwebeflug. Prüfe am Bodenbild und an der Geschwindigkeit, ob die Bewegung abklingt. `X` schaltet die Hilfe wieder aus. Ein Schwebeflug von Hand und ein KI-Haltepunkt sind getrennte Funktionen.
5. **Zurück zur KI** · Gib die Steuerung über das Mausrad frei, öffne das Terminal und kontrolliere **Autonom** und den aktiven Wegpunkt. Übernimm zur Beobachtung nur den Schützenplatz.
6. **Aufsetzen** · Übernimm den Fahrerplatz, bremse über der freien Landefläche ab und reduziere mit `Y` auf QWERTZ behutsam den Auftrieb. Prüfe Bodenkontakt und Stillstand. Wähle **Motor aus** und gib die Steuerung frei. Erst nach Rotorstillstand demontieren.

**Ein kurzer Test** · Lass die Darter vor der Halle schweben. Drehe mit `Q` die ganze Drohne. Richte sie zurück, übernimm anschließend die Optik und schwenke die Kamera. Der zweite Spieler erklärt, woran er die Drehung des Geräts vom Schwenk der Optik unterscheidet.

### Greyhawk starten, an die KI geben und landen

1. **Start vorbereiten** · Verwende für den ersten Handstart eine Greyhawk, die bereits in Startrichtung auf einer freien Bahn steht. Kontrolliere über **Fahrer steuern** die Blickrichtung. Steht die Maschine im Flug, beginne mit Schritt 3.
2. **Abheben** · Erhöhe den Schub mit `Shift links`, halte die Richtung mit `Q/E` und ziehe mit `S` vorsichtig die Nase hoch, sobald das Flugzeug genügend Fahrt hat. Nach dem Abheben das Fahrwerk mit `G` einfahren, soweit vorhanden. Klappen bedienst du je nach Modell über das Aktionsmenü oder `Strg rechts` + `K/L`.
3. **Flug stabilisieren** · `W/S` senkt und hebt die Nase. `A/D` rollt die Maschine. `Q/E` bedient das Seitenruder. `Shift links` erhöht und `Y` auf QWERTZ verringert den Schub. `X` betätigt die Bremse (`Speedbrake`). Wähle zunächst einen geraden Flug mit ausreichender Fahrt.
4. **An die KI übergeben** · Wähle **UAV-Steuerung freigeben**. Prüfe **Autonom** und setze den [Kreispunkt](#2-kreisflug-mit-der-greyhawk). Erst wenn der Kurs nachvollziehbar ist, wechsle zur Optik. Bei einer vorbereiteten KI-Route prüfst du zuerst, welcher Punkt nach der Übergabe aktiv wird.
5. **Zurückführen** · Entferne den Kreispunkt. Lass die Maschine zum Flugplatz zurückfliegen. Verwende für die Übung entweder den Wegpunkt **LAND** bei einer geeigneten Bahn oder über den Fahrerplatz das Mausradmenü **Lande-Autopilot an**. Prüfe die tatsächlich gewählte Anflugrichtung und Bahn. Gib während des Anflugs keine widersprüchlichen Aufträge.
6. **Abschließen** · Beobachte das Aufsetzen und Ausrollen bis zum Stillstand. Prüfe Motor und verbleibende Wegpunkte. Gib die Steuerung frei und trenne die Verbindung. Melde der Führung, wo die Maschine steht.

**Ein häufiger Fehler** · Wenn sich beim Schwenken die ganze Greyhawk neigt, sitzt du am Fahrerplatz. Flug abfangen, Steuerung abgeben, **Schützen steuern** wählen.

### Stomper von Hand bewegen

1. **Fahrer steuern** wählen. Prüfe die Fahrzeugfront und den freien Fahrweg. Mit `W` anfahren, mit `A/D` lenken.
2. **Langsam fahren** mit `Strg links` + `W`, **schneller fahren** mit `Shift links` + `W`. `S` bremst während der Vorwärtsfahrt und fährt aus dem Stand rückwärts. Mit `X` betätigst du die Handbremse.
3. **Durch eine Engstelle** zuerst das Fahrzeug gerade ausrichten. Langsam durchfahren. Wenn die Kamera nur die Wand zeigt, anhalten, die Lage prüfen und neu ausrichten. `Alt links` erlaubt freies Umsehen. `Num Enter` wechselt die Ansicht, sofern die Schwierigkeitseinstellungen es erlauben.
4. **Zurückgeben** erst nach Prüfung des nächsten KI-Auftrags. Bleibt ein Folge- oder Fahrbefehl aktiv, kann der Stomper nach der Freigabe wieder anfahren.

## 6 Kamera und Beobachtung

### Vom Suchbild zum Detail

| Funktion | Bedienung im Spiel | Sichtbarer Effekt |
|---|---|---|
| Schwenkbare Kamera übernehmen | **Schützen steuern** oder **UAV-Geschützsteuerung übernehmen** | Du bewegst die Optik mit der Maus. Der KI-Pilot kann seine Route weiterfliegen. |
| In die Optik wechseln | Rechte Maustaste kurz drücken oder `Num 0` gemäß Profil | Du siehst das Visier bzw. die Sensoransicht. |
| Vergrößern und verkleinern | `Num +` und `Num −` | Der Ausschnitt wird enger oder weiter. Die verfügbaren Stufen hängen von der Optik ab. |
| Bildmodus wechseln | `N` mehrfach drücken | Je nach Platz folgen Tageslicht, Nachtsicht und Wärmebild. |
| Bodenpunkt oder Objekt festhalten | Im Schützenbild `Strg links` + `T`, Aktion **Geschütz stabilisieren** | Die Optik hält einen Punkt oder verfolgt ein erfassbares Objekt. Nochmals drücken, um zu lösen. |
| Pilotenkamera aufrufen | `Strg links` + rechte Maustaste, sofern eine Zielkamera vorhanden ist | Öffnet die jeweilige Pilotenkamera. Für die Beispiele reicht der getrennte Schützenplatz. |
| Kamerabild neben der normalen Ansicht | Bei bestehender Verbindung `Tab` halten oder zweimal kurz `Tab` drücken. Die Aktionen heißen **Drohnen-Kamera** und **Drohnen-Kamera (ein/aus)**. | Ein Zusatzbild ist verfügbar, sofern die Mission und die Bild-in-Bild-Einstellung es erlauben. Die Spielfigur bleibt bedienbar. |

Die Optik der Darter und die der Greyhawk bieten in den überprüften Spielkonfigurationen Tagbild, Nachtsicht und zwei Wärmebilddarstellungen. Der Fahrer hat eine andere Auswahl als der Schütze. [Bohemia zur Kamerastabilisierung][tracking] · [Tastenbelegungen][keys] · [Zusatzbild und Sensoranzeigen][sensors]

1. **Orientieren** · Verkleinere das Bild, bis Halle, Straße und mindestens ein weiterer Bezugspunkt zusammen sichtbar sind. Ordne die Tore anhand der Karte zu. Die linke Seite im Kamerabild kann sich während des Umlaufs ändern.
2. **Prüfen** · Stelle den Bildmittelpunkt auf den Gegenstand. Vergrößere, bis Form, Zahl und Bewegung erkennbar werden. Vergleiche bei Bedarf das Tagbild mit dem Wärmebild. In einer Darstellung erscheint Wärmeres hell, in der anderen dunkel. Ein einzelner heller Fleck reicht zur Typbestimmung nicht aus.
3. **Festhalten** · Stabilisiere die Kamera auf dem Tor. Fährt der Lkw aus dem Bild, hast du den Bodenpunkt gehalten. Willst du dem Lkw mit der Optik folgen, löse die Stabilisierung, setze die Bildmitte auf den Lkw und stabilisiere erneut. Prüfe, ob das Bild tatsächlich mitwandert.
4. **Verlust melden** · Verschwindet der Lkw hinter der Halle, nenne den letzten sicheren Ort, die Uhrzeit und die Bewegungsrichtung. Verkleinere den Ausschnitt und orientiere dich erneut. Eine alte Position bleibt eine alte Position.
5. **Zurück zur Übersicht** · Prüfe Karte, Kurs, Kraftstoff und verbleibende Zeit. Gib eine Änderung sofort weiter. Bei unveränderter Lage gilt der vereinbarte Meldezeitpunkt.

| Was soll folgen? | Richtige Funktion | Was bleibt davon unabhängig? |
|---|---|---|
| Die Kamera soll einen fahrenden Lkw im Bild halten. | **Geschütz stabilisieren** auf dem Fahrzeug | Die Drohne fliegt ihre bestehende Route. |
| Der Stomper soll mit einem Spieler mitgehen. | **Einheit folgen** auf dem Spieler | Die Optik kann in eine andere Richtung zeigen. |
| Die Greyhawk soll um die Halle fliegen. | **UNTÄTIG** auf der Halle plus Radius | Wohin die Optik schaut, bestimmst du gesondert. |

## 7 Stomper im Einsatz

### Eine Zufahrt prüfen und Ausrüstung übergeben

**EUDEF-Übung** · Die Führung will wissen, was unter dem Vordach Ost steht. Anschließend soll eine Mitspielerin am vereinbarten Übergabepunkt einen Sanitätsgegenstand aus dem Stomper entnehmen. Benutzt die unbewaffnete Variante. Der normale Stomper hat eine Fahrkamera. Die RCWS-Variante bietet zusätzlich die schwenkbare Waffenstation.

1. **Empfänger und Operator** · Zeigt euch den Übergabepunkt auf der Karte. Legt einen im Spiel verfügbaren Gegenstand ins Fahrzeuginventar, z. B. einen Erste-Hilfe-Kasten. Öffnet das Inventar erneut und prüft die Stückzahl.
2. **Operator** · Verbinde den Stomper und prüfe die Position über **Fahrer steuern**. Gib die Steuerung wieder frei. Setze mit `Strg links` + Linksklick zwei **BEWEGEN**-Punkte auf den freien Zufahrtsweg. Vor dem Tor folgt ein **HALTEN**-Punkt.
3. **Operator** · Beobachte das Fahrzeugsymbol und die Vorschau. Die KI sucht selbst einen Weg. Wenn sie am Tor vorbeifährt oder an einem Hindernis hängen bleibt, übernimm den Fahrerplatz. Entferne vor der späteren Rückgabe den ungeeigneten Restauftrag.
4. **Operator** · Übernimm bei Bedarf den Fahrerplatz und fahre langsam bis zu einer Stelle mit seitlichem Einblick. Halte an. Bei der normalen Variante richtest du die Fahrzeugfront auf den Bereich aus. Bei der RCWS-Variante kannst du die Optik separat schwenken. Melde, was tatsächlich unter dem Dach zu erkennen ist.
5. **Operator** · Warte, bis die Führung die Meldung bestätigt und den Übergabepunkt freigibt. Beende den Halteauftrag, fahre dorthin und halte an. Beende auch einen eventuellen Folgeauftrag. Prüfe, ob das Gerät stehen bleibt.
6. **Empfänger** · Öffne das Fahrzeuginventar, entnimm den vereinbarten Gegenstand und bestätige Anzahl und Ort. Der Operator lässt das Fahrzeug erst nach „Übernahme abgeschlossen“ wieder anfahren.
7. **Operator** · Bringe das Fahrzeug zum Rückkehrpunkt, nenne Restbestand und Gerätestatus und trenne die Verbindung. Wiederholt die Strecke anschließend mit **Einheit folgen**. Vergleicht, an welcher Stelle die KI eine andere Route als der Spieler gewählt hat.

**Übungsfrage** · Der Stomper passt durch das Tor. Kann dort auch ein Lkw durchfahren? **Erwartete Antwort** · „Der Stomper ist durch. Die nutzbare Breite und Höhe für den Lkw sind noch ungeklärt.“

## 8 Taktische Verwendung

### Der Gruppenführer stellt eine Frage, die eine Entscheidung ermöglicht

**Reale Grundlage** · Die US Army ordnet dem Zugführer die Einplanung von UAS für Aufklärung und Sicherung zu. UAS bezeichnet das ganze unbemannte Luftfahrtsystem einschließlich Bodenstation und Verbindung. Der stellvertretende Zugführer setzt die Planung mit um. Kleine Systeme können die Beobachtung bei Tag und Nacht ergänzen. Das beschreiben [ATP 3-21.71, S. 7, 9 und Nr. 2-105][atp71] und [ATP 3-21.8, Nr. 2-104 und 4-63][atp8]. Eine bestimmte Besetzung eurer Arma-Gruppe ergibt sich daraus nicht.

**So setzt ihr das bei EUDEF um.** Vor dem Öffnen des Terminals nennt die Führung die anstehende Entscheidung. Danach erfährt der Operator, welchen Ort er prüfen soll, welchen Befund die Führung sofort braucht und wann sie spätestens entscheidet.

> „Adler, wir müssen vor 1440 entscheiden, wo die Versorgung hält. Prüfe an Halle 2 beide Tore auf Fahrzeuge und andere Hindernisse. Melde jede Blockade sofort, spätestens 1435 auch die offenen Punkte. Danach auf meinen Ruf zurück.“

Der Operator wiederholt „Beide Tore Halle 2, Hindernisse sofort, Zwischenstand 1435, Rückkehr auf Ruf“. Die Führung kann jetzt einen falschen Ort oder Zeitpunkt korrigieren.

### Welche Aufgabe passt zu welchem System?

| Taktische Aufgabe | Was reale Quellen zeigen | Umsetzung für eure Arma-Gruppe |
|---|---|---|
| **Einen einzelnen Ort aufklären** | Die Bundeswehr nutzt [MIKADO][mikado] im bebauten Raum, um zeitnah Bilder beispielsweise von Personen, Fahrzeugen und Sperren zu erhalten. | Nehmt mit der Darter zuerst die ganze Halle ins Bild. Prüft anschließend jedes Tor einzeln. Meldet eine verdeckte Fläche ausdrücklich. |
| **Veränderungen über Zeit beobachten** | Bei [ALADIN][aladin] kann der Bediener eine Route vorgeben, während des Fluges eingreifen und das Bild an die Führung weitergeben. | Lass die Greyhawk den Kreis fliegen. Halte den Bezugspunkt im Bild. Beim zweiten Umlauf meldest du, was sich seit der letzten Beobachtung geändert hat. |
| **Zur Sicherung beitragen** | Die US Army nennt kleine Luftfahrtsysteme als ergänzende Sensoren eines Beobachtungspostens. [ATP 3-21.8, Nr. 5-145][atp8] | Vor einem Halt weist die Führung Bereiche zu. Der Operator beobachtet die vereinbarte Zufahrt, ein Mitspieler behält den Nahbereich und die eigene Gruppe im Blick. Melde sofort, wenn die Zufahrt aus dem Bild gerät. |
| **Einen Fahrweg erkunden** | Die [US Army beschreibt die Ausbildung von Logistikführern][logistik] mit Drohnen zur Überprüfung von Versorgungsstrecken auf Hindernisse. | Gehe die Strecke von einem benannten Abzweig bis zur Halle durch. Ordne jeder Engstelle einen eindeutigen Kartenpunkt zu. Markiere, wo Bäume oder Dächer den Blick unterbrechen. |
| **Eine Beobachtung am Boden ergänzen** | Beim [tEODor der Bundeswehr][teodor] liefern Fahr- und Arbeitskameras unterschiedliche Perspektiven für spezialisierte Kräfte. | Nutze die Fahrkamera des Stompers für die Bodenperspektive. Die eigentliche Aufgabe des Spezialroboters und sein Greifarm gehören nicht zum Stomper. |
| **Transport und Übergabe organisieren** | Der [US-Army-Bericht zum S-MET][smet] beschreibt die Entlastung abgesessener Soldaten beim Materialtransport. Die [Bundeswehr zeigt auch ferngesteuerten Transport von Verwundeten][transport]. | Im Grundspiel übt ihr mit Fahrzeuginventar, Empfänger und bestätigter Übergabe. Plant eine medizinische Transportfunktion nur ein, wenn Variante und Spielmodus sie tatsächlich bereitstellen. |

### Drei häufige Entscheidungen der Führung

**1. Reicht eine einmalige Beobachtung?**  
Für die Frage „Was steht jetzt vor dem Tor?“ kann eine zeitlich und örtlich eindeutige Meldung genügen. Für „Bleibt die Zufahrt bis zum Eintreffen der Versorgung nutzbar?“ braucht die Führung weitere Beobachtung. Benenne den Zeitraum und lege fest, wer bei einem Gerätewechsel die Meldung fortsetzt. Eine Unterbrechung wird als Beobachtungslücke gemeldet.

**2. Lohnt sich eine zweite Perspektive?**  
Ist ein Tor auf dem Bild klein, kann Vergrößern helfen. Liegt es hinter einer Wand, vergrößerst du nur die Wand. Wechsle im Spiel den Blickwinkel oder fordere den Stomper an. Bleibt die Breite eines Durchlasses unklar, gib diese Frage an die Führung zurück. Aus einem Bild allein folgt keine Freigabe für ein bestimmtes Fahrzeug.

**3. Was hat Vorrang, wenn nur ein Operator da ist?**  
Eine laufende Greyhawk-Beobachtung und eine Handfahrt mit dem Stomper beanspruchen denselben Spieler. Ein Terminal kann nur ein Gerät gleichzeitig verbinden. Die Führung entscheidet vor dem Wechsel, ob ein zweiter Operator übernimmt oder ob die Luftbeobachtung unterbrochen werden kann. Melde Beginn und Ende der Lücke. Ein autonom weiterfliegendes UAV liefert der Gruppe nur dann fortlaufende Beobachtung, wenn jemand sein Bild tatsächlich auswertet.

### Was ihr vor einem gemeinsamen Flug vereinbart

Das US-Army-Handbuch [Small Unmanned Aircraft System Airspace Management and Control][air] behandelt die Abstimmung mehrerer Nutzer des Luftraums. Der folgende Kurzcheck ist ein **EUDEF-Vorschlag für eine Partie**. Für reale Fluggeräte gelten die Freigaben, gerätespezifischen Verfahren und Qualifikationen der zuständigen Stelle.

- [ ] **Raum und Zeit** · Führung und Operator zeigen Arbeitsbereich, Start, Rückkehr und vorgesehenes Ende auf der Karte.
- [ ] **Andere Luftfahrzeuge** · Alle beteiligten Piloten kennen den geplanten Raum, das Zeitfenster und den Höhenbezug. Die Führung legt fest, wer bei einem Konflikt den Abschnitt räumt und wann die Fortsetzung bestätigt wird.
- [ ] **Sicht** · Der Operator prüft am bekannten Bezugspunkt, ob Wetter, Licht, Gelände und Spielsichtweite die geforderte Aussage erlauben. Bei schlechter Sicht meldet er die Einschränkung.
- [ ] **Kraftstoff und Rückweg** · Operator und Führung vereinbaren rechtzeitig den Rückkehrzeitpunkt. Berücksichtigt Hinweg, verbleibende Zeit, Rückweg und einen weiteren Landeanflug. Nehmt zum Vergleich die tatsächliche Anzeige des Geräts.
- [ ] **Ausfall** · Vereinbart vorab, wer nach einem Bildausfall weiterbeobachtet und wer andere Luftfahrzeuge informiert. Verlasst euch im Spiel auf keine ungeprüfte automatische Heimkehr.
- [ ] **Empfänger** · Legt fest, wer die Meldung hört, wer den Marker pflegt und wer entscheidet. Klärt, wer die eigene Gruppe im Blick behält, während der Operator im Terminal ist.

## 9 Zusammenarbeit und Meldungen

### Rollen beim Üben

| Rolle | Vor dem Auftrag | Währenddessen | Abschluss |
|---|---|---|---|
| **Gruppenführung** | Fragt nach einer konkreten Beobachtung, nennt Zeitpunkt und Priorität. | Bestätigt wichtige Meldungen und entscheidet über Fortsetzung, Wechsel oder Rückkehr. | Nennt die getroffene Entscheidung und die verbliebenen Unsicherheiten. |
| **Operator** | Prüft Gerät, Verbindung, Steuerung und Rückweg. | Führt das Gerät, kontrolliert die Optik und meldet Beobachtungen samt Grenzen. | Meldet letzten Standort, Zustand, Restbestand und Abgabe der Steuerung. |
| **Beobachter / Kartenführer** | Gleiche Ortsbezeichnungen und Kartenkanal prüfen. | Schreibt Ort und Zeit mit, setzt Marker, meldet Änderungen der eigenen Gruppe. | Entfernt überholte Marker oder versieht sie mit dem letzten sicheren Stand. |
| **Zweiter Operator**, falls verfügbar | Verbindet sein eigenes Gerät und bestätigt den Prüfbereich. | Übernimmt eine zweite Perspektive oder löst den ersten Operator ab. | Nennt, welche offene Frage sein Bild beantworten konnte. |

Bei **zwei Spielern** führt einer und übernimmt die Karte. Der andere bedient jeweils ein Gerät. Bei **drei Spielern** ergänzt ihr je nach Auftrag einen Kartenführer oder zweiten Operator. Die Rollen dienen der Übung. Für den gemeinsamen Lernfortschritt wechselt ihr nach jedem Durchgang.

### So entsteht aus dem Bild eine Meldung

Die Bundeswehr nennt fünf Angaben in fester Reihenfolge. Kennzeichne Vermutungen und nenne bei einer fremden Beobachtung die Quelle. Die folgende Formulierung ist auf Halle 2 zugeschnitten. Grundlage ist [Gefechtsdienst aller Truppen, Nr. 2090–2102, besonders 2091 und 2095–2099][bw].

| Reihenfolge | Frage | Beispiel |
|---:|---|---|
| 1 | Wo wurde etwas festgestellt? | Halle 2, direkt vor Tor West |
| 2 | Wann wurde es beobachtet? | 1432, Spielzeit |
| 3 | Wer oder was, wie viele? | ein Lkw, Typ unbekannt |
| 4 | Was tut er? | steht quer vor der Einfahrt |
| 5 | Was tust du weiter? | ich prüfe Tor Ost |

**Ort bestimmen** · Zoome aus dem Detailbild heraus. Suche Halle und Abzweig auf der Karte. Ordne das Tor anhand seiner Lage zu diesen Punkten zu. Lies bei einer Rasterangabe zuerst den Wert nach Osten, dann den nach Norden. Setze einen Marker **am beobachteten Ort** und lasse dir den Punkt bestätigen. Für die Orientierung siehe [Bohemia zur Kartennavigation][map].

**Sichtgrenze melden** · „Tor Ost im Blick, kein Fahrzeug erkennbar“ beschreibt einen eingesehenen Bereich. „Tor Ost durch Dach verdeckt“ beschreibt eine Beobachtungslücke. „Tor Ost frei für Lkw“ wäre eine weitergehende Aussage über die Nutzbarkeit. Dafür müssten unter anderem die Abmessungen geklärt sein.

![Eine Darter erkennt den Lkw vor Tor West. Das Dach verdeckt eine Kiste im Osten. Der Stomper sieht sie von der Seite und ergänzt die Meldung.](bilder/05-sichtgrenzen.png)

### So führt ihr den Auftrag zu Ende

| Zeitpunkt | Wer spricht? | Beispiel aus der Übung |
|---|---|---|
| 1432 | Darter-Operator | „Halle 2, Tor West, 1432 ein Lkw quer vor dem Tor, steht. Unter Vordach Ost keine Sicht. Beobachte West weiter.“ |
| 1432 | Führung | „West verstanden. Stomper prüft unter Vordach Ost. Melde Gegenstände und sichtbaren Durchlass.“ |
| 1434 | Stomper-Operator | „Halle 2, Vordach Ost, 1434 eine Kiste in der Einfahrt. Breite daneben aus dieser Sicht unklar. Halte vor dem Tor.“ |
| 1435 | Führung | „Versorgung wartet am vereinbarten Haltepunkt. Beide Einfahrten noch ungeklärt für Lkw. Darter meldet Änderungen an West.“ |
| 1436 | Darter-Operator | „West, 1436, Lkw fährt aus der Einfahrt nach Süden. Torbereich jetzt einsehbar, dort kein weiteres Fahrzeug erkennbar. Beobachte weiter.“ |
| 1437 | Führung | „Verstanden. West wird vor Ort geprüft. Luftbeobachtung beendet, beide Geräte zurück.“ |

**So bleibt die Karte aktuell** · Ein Marker kann kurz `1432 Lkw steht – Tor West – Darter` heißen. Fährt der Lkw ab, aktualisiert der Kartenführer den Marker oder löscht ihn. Verliert der Operator das Bild, kennzeichnet er die letzte sichere Sichtung mit Uhrzeit. Eine fortlaufend geschätzte Position würde andere Spieler in die Irre führen.

### Wenn die Beobachtung abbricht

1. **Operator** · Melde sofort, was ausgefallen ist. „Adler ohne Kamerabild seit 1434. Letzter Stand West ein stehender Lkw. Verbindung zum Gerät besteht.“ Nenne nur, was du noch prüfen kannst.
2. **Kartenführer** · Halte den letzten sicheren Stand fest. Die Führung entscheidet, ob ein anderer Spieler die Beobachtung übernehmen kann und informiert bei ungeklärter Flugposition die betroffenen Piloten.
3. **Operator** · Prüfe Verbindung, Position, Bedienplatz und Bildanzeige getrennt. Ist noch Steuerung möglich, führe das Gerät nach Absprache zurück oder übergib es.
4. **Nach Wiederherstellung** zuerst den richtigen Ort und den neuen Zeitpunkt bestätigen. Melde „Bild wieder da, 1437. Tor West jetzt ohne sichtbaren Lkw. Abfahrt nicht beobachtet.“ Die fehlenden Minuten bleiben ungeklärt.

## 10 Ausbildung und Prüfung

**Eigener EUDEF-Ausbildungsvorschlag für 120 Minuten.** Die Zeitansätze gelten pro Kleingruppe. Bei mehreren Operatoren richtet weitere Stationen ein oder wiederholt die Praxisblöcke. Der Fachbeitrag der US Army zur [Ausbildung von Drohnenteams][training] empfiehlt einfache Aufgaben, Wiederholung und die Einbindung der Führung.

### Aufbau durch die Ausbildungsleitung

- [ ] Freie Übungsfläche mit einem Gebäude, zwei klar benennbaren Seiten, einem Vordach oder einer Sichtblende und einer befahrbaren Zufahrt auswählen. Für die Teilnehmer heißt das Gebäude **Halle 2**.
- [ ] Einen stehenden Lkw vor dem Westtor und eine Kiste so unter dem Vordach platzieren, dass die Kiste von oben verdeckt und von der Seite erkennbar ist. Sichtlinien vor Beginn prüfen. Der Ausbilder kennt beide Standorte.
- [ ] Zwei bis vier Spieler, passende Terminals, eine UAV-Tasche, einen Stomper und einen transportierbaren Gegenstand bereitstellen. Für den Kreisflug eine fliegende Greyhawk mit KI oder einen geeigneten Flugplatz vorsehen.
- [ ] A, B und C für die Fahrübung sowie einen Übergabe- und einen Rückkehrpunkt benennen. Die Positionen müssen sich eindeutig unterscheiden. Für die Kreisflugübung bleibt um die Halle ausreichend Platz.
- [ ] Vorab prüfen, ob sich die Geräte verbinden lassen und ob das Szenario Wegpunkte erlaubt. In einer eigenen leeren Trainingsumgebung benötigen platzierte Drohnen die vorgesehene KI-Besatzung.
- [ ] Einen Teilnehmer als Gruppenführung bestimmen. Ein anderer übernimmt das erste Gerät. Der Ausbilder verändert im letzten Durchgang die Lage, ohne die Lösung vorwegzunehmen.

![Karte der Stomper-Übung mit den Wegpunkten A auf der Zufahrt, B am Abzweig, Halt H vor Tor Ost und Übergabe Ü nach Freigabe.](bilder/06-stomper.png)

**Fahrauftrag zur Skizze** · Setzt A und B auf **BEWEGEN**, H auf **HALTEN**. Meldet bei H den Blick unter das Vordach. Nach Freigabe durch die Führung hängt ihr Ü als neuen Haltepunkt an und entfernt H. Für die separate Wiederholungsübung wählt ihr drei frei befahrbare Punkte A, B und C wie in [Abschnitt 4](#4-wegpunkte-und-zusatzeinstellungen).

### Unterrichtsablauf

| Minuten | Was der Ausbilder vorgibt | Was die Teilnehmer zeigen |
|---|---|---|
| 0–10 | „Zeig mir die Tore und nenne die Entscheidung, die ich treffen muss.“ | Auftrag wiederholen, System auswählen, Zuständigkeiten und Rückkehr klären. |
| 10–25 | „Baue die Darter auf. Starte, schwebe, lande und übernimm erneut.“ | Ausrüstung, Verbindung, Handsteuerung und Rückgabe ohne Verwechslung der Plätze. |
| 25–40 | „Beobachte beide Tore. Halte erst die Kamera am Tor, dann an einem Fahrzeug.“ | Bildmodus, Zoom und Stabilisierung einsetzen. Bildgrenzen melden. |
| 40–55 | „Fahre A–B–C. Warte bei B. Fahre anschließend zwei Runden.“ | Stomper mit MOVE, HOLD und CYCLE führen, Schleife beenden. |
| 55–75 | „Greyhawk um Halle 2. Höhe 1.500 m, Radius 1.000 m. Danach ändere nur den Radius auf 500 m.“ | Sollhöhe, Radius und Mittelpunkt getrennt einstellen, Kamera am Tor halten und Kreis auflösen. |
| 75–90 | „Stomper folgt dem Spieler, beendet das Folgen und bringt Material zur Übergabe.“ | Abstand wählen, Folgen beenden, Engstelle manuell fahren, Übergabe bestätigen. |
| 90–110 | „Rollen wechseln. Neue Lage an Halle 2. Entscheidet, wo die Versorgung wartet.“ | Beide Perspektiven verbinden, Änderung melden, bei Bedarf Gerät übergeben und zurückführen. |
| 110–120 | „Zeigt mir, was ihr wirklich gesehen habt und was offen geblieben ist.“ | Marker und Meldungen abgleichen, offene Punkte nennen, Gerät und Material zählen. |

### Einlagen für den letzten Durchgang

| Der Ausbilder … | Darauf achtet er |
|---|---|
| lässt den Lkw nach der Erstmeldung wegfahren. | Der Operator meldet die Änderung mit neuer Zeit. Der Kartenführer korrigiert den Marker. |
| verlangt „1.000 m Durchmesser“ statt „1.000 m Radius“. | Der Operator nennt 500 m Radius und wählt die richtige Einstellung. |
| fordert während des Kreisflugs eine Fahrt mit dem Stomper an. | Die Führung klärt die Übernahme oder akzeptiert bewusst eine Beobachtungslücke. |
| erklärt mündlich das Kamerabild für ausgefallen. | Der Operator nennt den letzten sicheren Stand. Die Gruppe trennt Ausfall der Anzeige und Ausfall der Steuerung. |
| fragt „Dann ist da also alles frei?“ | Die Gruppe nennt konkret die eingesehenen und verdeckten Flächen. |

### Abnahme je Operator

- [ ] Verbindet das richtige Gerät und zeigt Status, Kurs, Position und Kraftstoff.
- [ ] Beherrscht bei der Darter Start, Schweben, geordnete Landung und Demontage.
- [ ] Wechselt zwischen Fahrer, Optik und Terminal und erklärt, wer die Bewegung führt.
- [ ] Setzt eine Wegpunktkette, hält sie an, setzt sie fort und beendet eine Schleife.
- [ ] Zeigt am Terminal den Unterschied zwischen **Typ**, **Verhalten** und **Höhe**.
- [ ] Richtet eine Greyhawk auf das geforderte Zentrum, die richtige Höhe und den richtigen Radius ein. Prüft die Bahn und beendet den Kreis.
- [ ] Hält die Optik bei bewegter Plattform auf einem festen Punkt und erklärt den Unterschied zum Folgeauftrag.
- [ ] Lässt den Stomper einer Einheit folgen, beendet den Auftrag und bestätigt eine Materialübergabe.
- [ ] Meldet Ort, Zeit, Anzahl, Verhalten, Sichtgrenze und eigenes weiteres Vorgehen.
- [ ] Übergibt oder sichert das Gerät und meldet das Ende der Beobachtung.

**Auswertung** · Hakt eine Leistung erst ab, wenn der Teilnehmer sie ohne Vorsagen zeigt. Wiederholt eine offene Aufgabe mit geändertem Ort oder Wert. Konnte ein Gerät nicht bereitgestellt werden, bleibt die betreffende Leistung als **nicht geprüft** offen.

## 11 Fehlersuche

| Was sehe ich? | Was prüfe oder ändere ich zuerst? |
|---|---|
| Kein Menü „UAV-Terminal öffnen“ | Inventar öffnen. Passendes Terminal in den GPS-Platz ziehen. Das Mausradmenü außerhalb anderer Bedienansichten öffnen. |
| Keine Aktion zum Montieren | Die UAV-Tasche muss getragen werden. Prüfe, ob du den richtigen Rucksack hast und ob die Fläche frei ist. |
| Das Gerät ist ausgegraut oder fehlt | Seite und Gerät prüfen. Hat ein Mitspieler die Verbindung noch offen? Stimmen KI-Besatzung und Missionsfreigaben? |
| Ich klicke auf die Karte und erhalte keinen Wegpunkt. | AV Terminal statt normaler Karte öffnen. Gerät verbinden, **Autonom** prüfen, Fahrer abgeben und mit `Strg links` + Linksklick setzen. Ein Szenario kann [UAV-Wegpunkte deaktivieren][enable]. |
| Rechtsklick bietet „Einheit folgen“ oder „Verbinden“ an. | Du hast ein Einheitensymbol erwischt. Weiter hineinzoomen und den Wegpunkt selbst anklicken. |
| Die KI arbeitet die Route nicht ab. | Fahrersteuerung freigeben, Autonomie prüfen und vor dem Ziel nach HOLD, SENTRY, GUARD, SUPPORT, CYCLE, LOITER oder einem Folgeauftrag suchen. Mit einem einzelnen MOVE auf freier Fläche testen. |
| Die Greyhawk fliegt geradeaus. | Ist LOITER noch der aktive letzte Punkt? Ist der Fahrerplatz frei? Lösche nachgeschaltete Punkte und setze den Kreispunkt erneut. Plane Zeit für den Einflug ein. |
| Der gewünschte Radius fehlt. | Prüfe, ob du tatsächlich **Typ → UNTÄTIG** und kein Folgemenü geöffnet hast. Nutze eine angebotene Stufe des gewählten Fluggeräts. |
| Es gibt nur fünf Höhen oder zweimal „Reiseflughöhe“. | Bei älteren Versionen fehlen 1.000 und 1.500 m. In 2.22 unterscheidest du 200 und 1.500 m an der Zahl. Bei einem UGV entfällt die Flughöhe. |
| Der Stomper bleibt am Tor hängen. | Freien Weg und Fahrtrichtung prüfen. Fahrer übernehmen, langsam von Hand passieren und die weitere Route neu prüfen. |
| Die Schützenkamera fehlt. | Gerätevariante prüfen. Der gewöhnliche Stomper hat eine Fahrkamera. Teste den Schützenplatz an der Darter oder der RCWS-Variante. |
| Das Vorschaubild ist schwarz. | Gerätedaten und direkte Optik prüfen. Funktioniert diese, kontrolliere Bild-in-Bild in den Grafikoptionen und die Freigabe der Kameraanzeige im Szenario. |
| Die Kamera schaut am Objekt vorbei. | Zoom zurücknehmen, Bezugspunkt wiederfinden, Stabilisierung lösen und neu setzen. Sichtabschattung oder mechanische Grenzen prüfen. |
| Das UAV fliegt nach der Freigabe weiter. | Die KI führt den verbliebenen Auftrag aus. Prüfe aktiven Punkt, Folgemodus und gesamte Restkette vor dem Trennen. |
| Der nächste Operator kann nicht übernehmen. | Der bisherige Operator muss nach der Steuerungsfreigabe auch **Terminal von UAV trennen** wählen. Dann verbindet der Nachfolger und bestätigt Position und Bild. |

## 12 Quellen und Versionsstand

### Vorschriften aus dem Projekt

Die Verweise führen relativ zum Ordner `Vorschriften` im EUDEF-Projekt. Die Seitenangaben beziehen sich auf die gedruckte Seitenzählung der jeweiligen Ausgabe.

- **Bundeswehr** · [A2-226/0-0-4710, Gefechtsdienst aller Truppen (zu Lande)][bw], vorliegender Stand November 2015, S. 50–52, Nr. 2090–2102. Bedeutung, Reihenfolge und Genauigkeit der Meldung.
- **U.S. Army** · [ATP 3-21.71, Mechanized Infantry Platoon and Squad][atp71], 15. Oktober 2024, S. 7 und 9 sowie S. 47, Nr. 2-105. Führungsverantwortung und Beobachtung mit kleinen UAS.
- **U.S. Army** · [ATP 3-21.8, Infantry Rifle Platoon and Squad][atp8], 11. Januar 2024, Nr. 2-104, 4-63 und 5-145. Planung, laufende Aktualisierung der Informationen und Beobachtungsposten.

Die in [Abschnitt 8](#8-taktische-verwendung) verlinkten Veröffentlichungen der Bundeswehr und der US Army ergänzen diese Ausgaben um Gerätebeispiele, Ausbildungsberichte und Luftraumkoordination. Fachzeitschriftenbeiträge schildern die Erfahrungen der jeweiligen Autoren. Die Bezeichnungen MIKADO, ALADIN, tEODor und S-MET stehen für reale Systeme mit eigenen Fähigkeiten.

### Arma 3

| Quelle | Wofür sie verwendet wurde |
|---|---|
| Bohemia Interactive · [Field Manual – UAV][fm], [Vehicle Controls][vehicles] und [Input Actions][keys] | Terminal, Rucksack, Verbindung, Handsteuerung und Eingabebelegungen |
| Bohemia Interactive · [Drone Refinements][oprep], [SPOTREP 2.20][v220] und [SPOTREP 2.22][v222] | Autonomie, Bedienplätze, Radius, Folgeauftrag, Lichter und zusätzliche Höhen |
| Bohemia Interactive Community · [Waypoints][wp], [Combat Modes][combat] und [Targeting][tracking] | KI-Logik, Verhalten und Kamerastabilisierung. Editoroptionen sind gesondert behandelt. |
| Lokal installierte Spielversion · Arma 3 **2.22.0.154258** | Deutsche und englische Bezeichnungen aus `languagecore_f` und `language_f`. Terminalaufbau und Tastenprofil aus `ui_f`. Optiken und Bedienplätze aus `drones_f`. Die Spieltexte enthalten Platzhalter für die Radien. Daher nennt Abschnitt 2 belegte Beispiele und keine angeblich universelle Liste. |
| Community-Praxis · [UNITAF][unitaf], [77th JSOC][jsoc], [FK Gaming][fk] | Abgleich der im Spiel angebotenen Wegpunkttypen, Mausklicks und typabhängigen Zusatzmenüs. Serverregeln dieser Gruppen wurden nicht als Grundspielfunktionen übernommen. |

Zum Weitergeben der Unterlage die Markdown-Datei und den Unterordner `bilder` zusammenlassen. Die drei lokalen Vorschriftenlinks benötigen zusätzlich die Projektstruktur. Der Übungsablauf funktioniert auch ohne diese Dateien.

[bw]: ../../Vorschriften/Zentralrichtlinie-A2_226-0-0-4710-Gefechtsdienst-aller-Truppen-3.pdf
[atp8]: ../../Vorschriften/Army/ATP3_21x8.pdf
[atp71]: ../../Vorschriften/Army/ATP3_21x71.pdf
[fm]: https://community.bohemia.net/wiki/Arma_3:_Field_Manual_-_Uav
[vehicles]: https://community.bohemia.net/wiki/Arma_3:_Field_Manual_-_Vehicle_Controls
[map]: https://community.bohemia.net/wiki/Arma_3:_Field_Manual_-_Navigation
[keys]: https://community.bistudio.com/wiki/inputAction/actions
[oprep]: https://dev.arma3.com/post/oprep-drone-refinements
[v220]: https://dev.arma3.com/post/spotrep-00118
[v222]: https://dev.arma3.com/post/spotrep-00120
[altTicket]: https://feedback.bistudio.com/T181041
[wp]: https://community.bistudio.com/wiki/Waypoints
[combat]: https://community.bistudio.com/wiki/Combat_Modes
[height]: https://community.bohemia.net/wiki/flyInHeight
[scriptR]: https://community.bohemia.net/wiki/setWaypointLoiterRadius
[scriptT]: https://community.bohemia.net/wiki/setWaypointLoiterType
[tracking]: https://community.bohemia.net/wiki/Arma_3:_Targeting
[sensors]: https://dev.arma3.com/post/oprep-sensor-overhaul
[enable]: https://dev.arma3.com/post/spotrep-00039
[jsoc]: https://77th-jsoc.com/wiki1/77th_JSOC_/_Public_Servers_/_Guides_/_UAV/_UAV_Operations_Manual
[fk]: https://www.fkgaming.eu/guides/community-guides/community_arma-guides/community-flight-guides/simple-uav-guide-r32/
[unitaf]: https://unitedtaskforce.net/force-manual/documents/366/operating-the-uav-terminal?platform=arma-3
[circle]: https://steamcommunity.com/app/107410/discussions/0/6324829191802631947/
[agl]: https://feedback.bistudio.com/T81851
[mikado]: https://www.bundeswehr.de/de/ausruestung-technik-bundeswehr/luftsysteme-bundeswehr/drohne-mikado
[aladin]: https://www.bundeswehr.de/de/auftrag/verteidigung/efp-einsatz-aufklaerungsdrohne-aladin-5222250
[teodor]: https://www.bundeswehr.de/de/ausruestung-technik-bundeswehr/landsysteme-bundeswehr/manipulationsfahrzeug-teodor
[transport]: https://www.bundeswehr.de/de/organisation/heer/aktuelles/gefechtsfeld-zukunft-6106704
[air]: https://www.army.mil/article/288375/small_unmanned_aircraft_system_airspace_management_and_control
[training]: https://www.lineofdeparture.army.mil/Journals/Infantry/Infantry-Fall-2024/Integrating-drones/
[smet]: https://www.lineofdeparture.army.mil/Journals/Infantry/Infantry-Archive/Winter-2024-2025/Human-Machine-Integration/
[logistik]: https://www.lineofdeparture.army.mil/Journals/Army-Sustainment/Army-Sustainment-Archive/ASPB-Summer-2025/Integrating-Small-Unmanned-Aircraft-Systems/
