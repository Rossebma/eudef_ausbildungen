# Arma 3 – Mehr FPS und weniger Ruckler

**EUDEF · Leitfaden für Spieler und Missionsbauer · 1. Januar 2027**  
Windows 11 · Steam · Arma 3, 64 Bit · Hauptversion 2.22 · EUDEF-Modset einschließlich der Repacks

## 1 Schnelltest

1. **Sichere deine Einstellungen.** Speichere die drei Video-Reiter, deine Sichtweiten im Modmenü und die Launcher-Parameter als Screenshots. Kopiere bei geschlossenem Spiel deine [Profilordner](https://wiki.arma3.io/topics/Profile.html) unter `Dokumente\Arma 3` und gegebenenfalls `Dokumente\Arma 3 - Other Profiles`. So kannst du jederzeit zurück.
2. **Miss die Stelle, an der es ruckelt.** Aktiviere in Steam unter **Einstellungen → Im Spiel** die Leistungsanzeige mit FPS und GPU-Auslastung. Stell dich in einer lokalen Mission an einen festen Punkt. Schau 60 Sekunden auf dieselbe bebaute Straße. Wiederhole die Messung nach jeder Änderung. Nutze fürs Erste keine FPS-Grenze, kein VSync und keine Zwischenbildberechnung.
3. **Prüfe die Grafikkarte.** Lass die Monitorauflösung unverändert. Senke unter **Optionen → Video → Allgemein** das 3D-Sampling von 100 % auf etwa 75 %, ersatzweise eine vergleichbare verfügbare Stufe. Steigen die FPS klar über die normale Schwankung, beginne mit **FSAA, Umgebungsverdeckung und Bild-in-Bild**. Stelle das Sampling danach zurück.
4. **Prüfe die Sichtweite.** Reduziere nur die **Objektsichtweite**, zum Beispiel von 2.400 auf 1.200 m bei gleichbleibenden 3.000 m Gesamtsicht. Überprüfe, ob die Änderung in der Mission ankommt. Steigen die FPS deutlich, erhöhe die Entfernung anschließend so weit, wie du sie für deine Rolle brauchst.
5. **Prüfe die Ausnahmesituation.** Läuft die Straße flüssig, wiederhole den Vergleich im Fahrersitz, beim Blick durch die Optik, bei Nacht oder während einer staubigen Landung. Stell immer den Moment nach, der tatsächlich Probleme bereitet.
6. **Vergleiche die lokale Testmission mit dem EUDEF-Server.** Lass dabei das vollständige EUDEF-Modset geladen. Prüfe bei ausbleibender Verbesserung die Bildratenlimits und die wirksame Sichtweite. Wie ihr anschließend die Last der Mission eingrenzt, steht in [Abschnitt 10](#10-multiplayer-und-mods).

> **Für EUDEF besonders wichtig**  
> Im EUDEF-Modset steckt **Dom's View Distance Mod** in einem Repack. Prüfe vor dem ersten Test, welche Sichtweite für deine Rolle gilt und ob sie sich beim Zoomen ändert. Auch ACE3 und die Mission können Werte vorgeben. Die Anleitung steht in [Abschnitt 3](#3-startwerte-und-sichtweiten).

**Direkt zum passenden Abschnitt**

| Wenn du … | Lies … |
|---|---|
| herausfinden willst, was deinen PC bremst | [2 Messverfahren](#2-messverfahren) |
| Einstellungen direkt übernehmen willst | [3 Startwerte und Sichtweiten](#3-startwerte-und-sichtweiten) |
| einen einzelnen Grafikregler verstehen willst | [4 Grafikoptionen](#4-grafikoptionen) |
| alte Startoptionen übernommen hast | [5 Launcher und Startparameter](#5-launcher-und-startparameter) |
| den experimentellen Steam-Zweig testen willst | [6 Profiling Branch](#6-profiling-branch) |
| Windows oder den Grafiktreiber einrichten willst | [7 Windows und Grafiktreiber](#7-windows-und-grafiktreiber) |
| nebenbei streamst oder viele Apps offen hast | [8 Hintergrundprogramme](#8-hintergrundprogramme) |
| ein Upgrade planst | [9 Hardware](#9-hardware) |
| nur im Einsatz Probleme hast | [10 Multiplayer und Mods](#10-multiplayer-und-mods) |
| deine Ergebnisse vergleichen oder melden willst | [11 Messprotokoll](#11-messprotokoll) |
| Messwerte und Quellen einordnen willst | [12 Einordnung der Forschung](#12-einordnung-der-forschung) |

## 2 Messverfahren

### Was die Zahlen bedeuten

**FPS** sind die pro Sekunde berechneten Bilder. **Framezeit** nennt man die Zeit für ein Bild. Wenn alle Bilder gleich lange dauern, gilt `1.000 ÷ FPS = Millisekunden pro Bild`. Eine kurze Spitze auf 100 ms kann deutlich auffallen, auch wenn der Durchschnitt gut aussieht.

| Ziel | 30 FPS | 40 FPS | 50 FPS | 60 FPS | 90 FPS | 120 FPS | 144 FPS |
|---|---:|---:|---:|---:|---:|---:|---:|
| Zeit pro Bild | 33,33 ms | 25,00 ms | 20,00 ms | 16,67 ms | 11,11 ms | 8,33 ms | 6,94 ms |

Beim Vergleich helfen drei Werte.

- **Durchschnitts-FPS** zeigen, wie schnell die Szene insgesamt läuft.
- **P99 der Framezeit** gibt die Zeit an, die rund 99 % der gemessenen Bilder höchstens brauchen. Kleiner ist besser. 33 ms statt 50 ms sind eine deutliche Verbesserung bei den langsamen Bildern.
- **1%-Low in FPS** beschreibt den langsamsten Bereich einer Aufnahme. Größer ist besser. Programme verwenden teils unterschiedliche Berechnungen. Vergleiche immer dieselbe Kennzahl im selben Werkzeug. Ein FPS-Perzentil und ein Mittelwert der langsamsten Bilder können voneinander abweichen.

Öffne für einzelne Aussetzer zusätzlich den **Zeitverlauf**. Ein Hänger pro Minute kann selbst im P99 verschwinden. Notiere, wann du dabei etwas anvisierst, mit dem Hubschrauber abhebst oder in eine Rauchwolke fährst.

**Messwerkzeuge.** Die [Steam-Leistungsanzeige](https://store.steampowered.com/news/posts/?enddate=1752684106) reicht für den ersten Vergleich. Für aufgezeichnete Messreihen eignet sich [CapFrameX](https://github.com/CXWorld/CapFrameX) auf Basis von [PresentMon](https://github.com/GameTechDev/PresentMon). Wähle im Aufnahmereiter `arma3_x64.exe`, lege eine freie Taste und 60 Sekunden Aufnahmedauer fest. Starte die Aufnahme erst, wenn die Mission geladen ist und das Spiel den Fokus hat. Sieh dir anschließend unter Analyse die Framezeiten und langsamen Bilder an. Nutze nur ein Overlay. [CapFrameX erklärt die Kennzahlen im Detail.](https://www.capframex.com/blog/post/Explanation%20of%20different%20performance%20metrics)

### So vergleichst du zwei Einstellungen

1. Starte Arma mit dem vollständigen EUDEF-Preset. Setze im Eden-Editor auf Drakovac eine spielbare Einheit an einen Straßenrand mit Blick auf mehrere Häuser. Speichere Position, Blickrichtung, Wetter und Tageszeit in der Mission. Lade die Szene einmal und schwenke die Kamera, bis die Umgebung geladen ist.
2. Lege für Besonderheiten eigene Szenen an. Verwende dieselbe Fahrzeugklasse und denselben Sitz für Spiegel, dieselbe beleuchtete Straße für Nacht und dieselbe Kamera für Rauch. Laufe bei einem Streaming-Test dieselbe Route ab.
3. Vergleiche **A → B → A → B → A → B**. Ändere einen Regler pro Vergleich. Wiederhole den Aufwärmdurchlauf bei einem Neustart, Treiber- oder Zweigwechsel. Bei langen Umbauten kannst du drei Aufnahmen je Zustand zusammenfassen und zum Schluss A noch einmal prüfen.
4. Sortiere je Einstellung die drei Ergebnisse und nimm den mittleren Wert, den **Median**. Mach das getrennt für Durchschnitts-FPS und P99. Liegt der Unterschied innerhalb der Schwankungen, wiederhole den Test oder behalte die bessere Bildqualität.
5. Prüfe das Ergebnis in einer echten Mission. Bodensicht, lesbare Instrumente, Funk und die Sicht durch Optiken gehören zum Test. Ändere einen Wert zurück, wenn er kaum messbar hilft und dir dafür wichtige Bildinformationen fehlen.

**Beispiel mit erfundenen Messwerten.** Bei 48, 50 und 49 FPS liegt der Median bei 49. Mit weniger Objektsichtweite ergeben 60, 59 und 62 FPS einen Median von 60. Das sind rund 22 % mehr FPS. Sinkt das P99 zugleich von 42 auf 29 ms, laufen auch die langsameren Bilder besser. Ein Wechsel von 49 auf 50 bei gleicher Streuung wäre kein überzeugender Befund.

### Welcher Test beantwortet welche Frage?

| Versuch | Beobachtung | Schluss und nächster Schritt |
|---|---|---|
| Weniger Sampling | GPU zuvor fast durchgehend bei 95–100 %, FPS steigen | Wahrscheinlich GPU-Limit. FSAA und AO senken, PiP in einer betroffenen Ansicht testen. |
| Weniger Objektsicht bei gleichem Sampling | Viele zusätzliche FPS, obwohl die GPU noch Reserven hatte | Die CPU braucht wahrscheinlich zu lange für die sichtbare Szene. Objektqualität und Gesamtsicht getrennt testen. |
| Beide Tests helfen | Je nach Blickrichtung oder Sitzposition wechselt der Engpass | Pro Rolle ein Profil anlegen. Erneut messen, sobald ein Engpass beseitigt ist. |
| Beide Tests ändern wenig | FPS stehen auffällig exakt auf 30, 60, 75 oder 120 | Synchronisierung, Treiber, Akkubetrieb und `-limitFPS` kontrollieren. Danach die wirksamen Werte prüfen. |
| Freies Gelände gut, Gefecht schlecht | Spitzen bei neuen Einheiten, Effekten oder KI-Kontakt | Identische Ausgangslage mit und ohne die betreffende Last vergleichen. Abschnitt 10 hilft bei der Trennung. |
| Erst nach 20 Minuten schlecht | Takte fallen oder Speicher und Datenträgerlast steigen | Kalten und warmen Zustand vergleichen. Danach dieselbe Szene in einer frischen Mission prüfen. |
| Bild bleibt flüssig, andere Spieler springen | Framezeit stabil, Bewegungen oder Aktionen kommen verspätet | Serverzustand, Paketverlust und Verbindung prüfen. |

Eine GPU-Auslastung von 95 % ist ein **Hinweis**. Messintervall, mehrere GPUs, Videos und FPS-Limits können täuschen. Auch 25 % CPU-Gesamtauslastung schließen ein CPU-Limit nicht aus. Ein wichtiger Thread kann den Bildaufbau aufhalten, während andere Kerne frei sind. Windows darf ihn zwischen Kernen verschieben. Ein einzelner dauerhaft voll ausgelasteter Kern ist deshalb keine Voraussetzung für die Diagnose.

### Vergleich mit KI im EUDEF-Modset

Speichere eine Kopie der leeren Testszene auf Drakovac. Ergänze darin zwei gegnerische KI-Gruppen mit festen Startpositionen. Lass die Gruppen bei jedem Durchlauf nach derselben Zeit aufeinandertreffen. Behalte das vollständige EUDEF-Preset, die Kamera und die Grafikeinstellungen bei. Vergleiche zunächst die leere und die belebte Szene. Verwende dann für den Vergleich zweier Einstellungen ausschließlich die belebte Variante.

Die KI verhält sich von Durchlauf zu Durchlauf unterschiedlich. Wiederhole jede Variante mindestens dreimal. Lokal berechnet dein Rechner auch die KI. Für die Beurteilung einer EUDEF-Mission wiederholt ihr den Versuch auf dem Dedicated Server und messt Spieler- und Serverleistung getrennt. Für diesen Test braucht ihr keine zusätzlichen Workshop-Inhalte.

## 3 Startwerte und Sichtweiten

Die folgenden Werte sind **eigene Testvorschläge für Arma 3**. Sie sind weder offizielle Mindestwerte noch eine Vorgabe der EUDEF. Die Spielleitung kann Werte vorgeben. Starte mit dem mittleren Profil, falls du den Engpass noch nicht kennst. Wenn dir nur ein paar FPS fehlen, ändere gezielt einzelne Regler.

### Drei Grafikprofile

| Option | Schwächere GPU | Ausgewogen | GPU mit Reserven |
|---|---|---|---|
| Auflösung und Sampling | Nativ, zunächst 100 %, bei Bedarf eine Stufe tiefer | Nativ, 100 % | Nativ, 100 % |
| Texturen | Standard bis hoch, nach VRAM | Hoch | Sehr hoch bis Ultra, nach VRAM |
| Objekte | Standard | Hoch | Hoch, bei CPU-Reserve sehr hoch |
| Gelände | Standard | Standard | Hoch, falls im Einsatz wirksam |
| Schatten und Entfernung | Aus oder niedrig, 50 m | Standard, 75 m | Hoch, 100–150 m |
| Partikel | Niedrig, Rauch prüfen | Standard | Hoch, Landung und Beschuss prüfen |
| Wolken | Niedrig | Standard | Hoch |
| PiP bei benötigten Anzeigen | Niedrig | Standard | Hoch |
| PiP ohne benötigte Anzeigen | Aus | Aus | Nach Bedarf |
| HDR, dynamische Lichter | Niedrig, Standard | Standard, Standard | Standard, hoch |
| Wasserreflexionen und Kaustik | Aus, aus | Aus, aus | Bei Bedarf einschalten |
| Umgebungsverdeckung | Aus | Aus, bei Reserve niedrige Stufe | HBAO+ oder verfügbare höhere Stufe testen |
| FSAA, AToC | Aus, aus | 2×, zunächst aus | 4×, Vegetation nach Sichttest |
| PPAA | CMAA oder FXAA | CMAA oder aus | Aus oder SMAA nach Sichttest |
| Anisotrope Filterung | Hoch | Sehr hoch | Ultra |
| Bloom, beide Bewegungsunschärfen, Tiefenschärfe | 0 | 0 | Nach Geschmack |
| Schärfefilter | 25–50 % als Versuch | 25–50 % als Versuch | Nach Sichttest |
| Dunst und Farbkorrektur | Standard | Standard | Standard |

**Wenn die CPU limitiert**, behalte die native Auflösung und gut lesbare Texturen. Beginne mit der Tabelle unten. Senke anschließend die Objektqualität um eine Stufe. Lässt sich die GPU dadurch besser auslasten, kannst du bei gleichbleibenden FPS unter Umständen wieder mehr Kantenglättung nutzen.

### Sichtweiten nach Rolle

Alle Entfernungen in Metern. Die angegebenen Werte sind Startpunkte bei brauchbarer Sicht. Senke die Objektsicht in dichten Stadtgebieten in Schritten von 200–300 m. Bei Flügen sind größere Schritte sinnvoll. Vergleiche mit einem tatsächlich benötigten Fahrzeug, Gebäude oder Geländepunkt in bekannter Entfernung.

| Situation | Gesamt | Objekte | Schatten | PiP, falls verwendet | Was muss erhalten bleiben? |
|---|---:|---:|---:|---:|---|
| Zu Fuß in dichter Bebauung | 1.800 | 1.000 | 50 | Aus oder 300 | Fenster, Fahrzeuge und Straßenende |
| Infanterie im offenen Gelände | 2.500 | 1.500 | 75 | Aus oder 500 | Gebäude und Bewegungen am Gegenhang |
| Beobachter oder DMR zu Fuß | 3.000 | 2.000 | 75 | Nach Anzeige | Relevante Objekte bleiben beim Zoomen sichtbar |
| Bodenfahrzeug | 3.500 | 2.200 | 75 | 500 für Spiegel, 1.500 für Kamera testen | Rückwärtsfahrt und benötigte Kameras |
| Boot oder Schiff | 4.000 | 2.500 | 75 | 1.000 bei Bordkamera | Stege, Uferbebauung und andere Boote |
| Hubschrauber | 5.000 | 3.000 | 75 | 1.500 | Hindernisse, Landeplatz und Bordmonitore |
| Schnelles Flugzeug | 8.000 | 4.500 | 75 | 2.500 | Flugplatz, Anflug und relevante Fahrzeuge |
| Zeus mit vielen Einheiten | 3.000 | 1.800 | 50 | Aus oder nach Bedarf | Gleiche Kamerahöhe und gleicher Kartenausschnitt beim Vergleich |

Die Gesamtsicht zeigt, wie weit du die Landschaft siehst. Erst die Objektsicht entscheidet mit, wie weit Häuser und Fahrzeuge gezeichnet werden. Modellgröße, Detailstufe, Wetter und Gelände können die sichtbare Entfernung zusätzlich verringern. **Ein sichtbarer Berg garantiert kein sichtbares Fahrzeug auf dem Berg.** Eine größere Objektsicht als Gesamtsicht bringt keinen sinnvollen Reichweitengewinn.

### Sichtweiten mit Dom's View Distance Mod und ACE3

1. Öffne **Optionen → Steuerung → Addons konfigurieren**. Suche nach [Dom's View Distance Mod](https://steamcommunity.com/sharedfiles/filedetails/?id=2512672547) und prüfe die CBA-Tastenbelegung zum Öffnen des Menüs. Die Standardtaste ist der umgekehrte Schrägstrich (`\`). Im EUDEF-Profil kann die Belegung abweichen.
2. Wähle im Modmenü die passende Kategorie. Du kannst Sichtweite und Geländeraster für **zu Fuß, Wasserfahrzeuge, Bodenfahrzeuge, Hubschrauber und sonstige Luftfahrzeuge** getrennt einstellen. Unbemannte Fahrzeuge ordnet die Mod der jeweiligen Fahrzeugart zu. Die drei Vorschläge für Spieler zu Fuß in der Tabelle sind Alternativen für dieselbe Kategorie.
3. Prüfe in den CBA-Addon-Optionen die Kopplung der Objektsicht an die Gesamtsicht und die Sichtweitenerhöhung beim Zoomen. Setze die Zoom-Erhöhung für den Vergleich auf null und löse die Kopplung, soweit die Servervorgaben das erlauben. Verändere anschließend nur die Objektsicht. Die Spielleitung kann die maximalen Werte begrenzen.
4. Prüfe zusätzlich [ACE View Distance](https://ace3.acemod.org/wiki/feature/viewdistance). Ist die Funktion aktiviert, kann ACE pro Fahrzeugart Entfernungen und einen Faktor für die Objektsicht setzen. Das gilt auch beim Übernehmen der allgemeinen Videosichtweite, wie die [ACE-Funktion zur Sichtweitenänderung](https://github.com/acemod/ACE3/blob/master/addons/viewdistance/functions/fnc_changeViewDistance.sqf) zeigt. Die Repack-Einträge **ACEView** und **ACEView Extended** sind eigenständige Erweiterungen.
5. Prüfe die Werte nach Missionsstart, Einsteigen, Zoomen und Respawn. Wenn sie unerwartet wechseln, halte die aktive Kategorie und die angezeigten Werte fest. Stimmt mit der Spielleitung ab, welche Funktion die Sichtweite steuern soll.

**Optionaler Kontrollblick für Missionsbauer.** In der lokalen Eden-Vorschau kannst du über Esc die [Debug-Konsole](https://wiki.arma3.io/topics/Debug_Console.html) öffnen. Führe diesen Ausdruck lokal aus oder nutze ihn im Beobachtungsfeld. Er liest nur die aktuellen Werte. In normalen Mehrspielermissionen ist die Konsole meist gesperrt.

```sqf
[viewDistance, getObjectViewDistance, getPiPViewDistance, getTerrainGrid]
```

Ein mögliches Ergebnis ist `[2500,[1500,75],500,12.5]`. Von links nach rechts siehst du die Gesamtsicht, das Paar aus Objekt- und Schattensicht, die PiP-Sicht und die Rasterweite des Geländes. Ein gespeicherter PiP-Wert allein beweist keine aktive Anzeige. Die Grafikoptionen kannst du zusätzlich mit `getVideoOptions` abfragen.

[Objekte und Schatten](https://wiki.arma3.io/commands/getObjectViewDistance.html) · [PiP-Distanz](https://wiki.arma3.io/commands/getPiPViewDistance.html) · [Geländeraster](https://wiki.arma3.io/commands/getTerrainGrid.html) · [Videooptionen](https://wiki.arma3.io/commands/getVideoOptions.html)

## 4 Grafikoptionen

**Allgemein** · [Qualität](#41-qualität) · [Sichtweite](#42-sichtweite) · [Licht](#43-beleuchtung)  
**Anzeige** · [Bildschirm und Benutzeroberfläche](#44-anzeige)  
**AA & PP** · [Nachbearbeitung](#45-nachbearbeitung) · [Farben](#46-farbkorrektur) · [Kantenglättung](#47-kantenglättung-und-filterung)

**So liest du die Tabellen.** Die Spalten **CPU** und **GPU** zeigen, wie stark eine höhere Einstellung die jeweilige Komponente in einer passenden Szene zusätzlich belasten kann. Die Stufen sind eine qualitative Einschätzung aus Dokumentation, technischen Änderungen und Vergleichstests. Sie sind keine gemessenen FPS-Verluste. Ein aktuell ungenutzter Effekt kann praktisch kostenlos sein.

| Einstufung | Bedeutung |
|---|---|
| – | Bei sonst gleichen Bedingungen keine relevante zusätzliche Rechenarbeit zu erwarten |
| Gering | Meist nachrangig. Zuerst Bildqualität und Lesbarkeit entscheiden lassen. |
| Mittel | In der passenden Szene einen Vergleich wert |
| Hoch | Einer der ersten Testkandidaten bei einem Engpass dieser Komponente |
| Variabel | Hängt stark von Szene, Speicher, Treiber oder Synchronisierung ab |

**VRAM** ist der eigene Speicher der Grafikkarte. **LOD** steht für *Level of Detail*. Arma verwendet je nach Entfernung und Bildgröße unterschiedlich aufwendige Varianten eines Modells. Die deutschen Bezeichnungen sind sinngemäß, die englischen Namen helfen beim Auffinden. Der verfügbare Stufenumfang kann je nach Regler, Hardware und Mod abweichen.

Grundlage sind die [Übersicht im Bohemia Community Wiki](https://wiki.arma3.io/topics/Performance_Optimisation.html) und die [auslesbaren Videooptionen](https://wiki.arma3.io/commands/getVideoOptions.html). Getrennte PiP-Regler, Dunst und Änderungen an den Schatten sind zusätzlich mit den jeweiligen Versionshinweisen abgeglichen. Die Testvorschläge sind eigene Empfehlungen.

### 4.1 Qualität

| Einstellung | CPU | GPU | Wirkung und sinnvoller Vergleich |
|---|---|---|---|
| **Voreinstellung** / Overall Preset | Variabel | Variabel | Verändert mehrere Werte gemeinsam. Niedrig bis Ultra dienen als Ausgangspunkt. Danach auf benutzerdefiniert weiterarbeiten und Sichtweiten prüfen. |
| **Automatisch erkennen** / Autodetect | – | – | Wählt einmalig einen Ausgangssatz anhand des Rechners. Überschreibt Einstellungen. Vorher sichern und danach Sampling und Sichtweite prüfen. |
| **3D-Auflösung** / Sampling | Gering | **Hoch** | Skaliert Breite und Höhe der 3D-Szene. Unter 100 % wird die Welt weicher, darüber werden Kanten ruhiger. Beginne bei 100 %. Siehe Rechenbeispiel unten. |
| **Texturen** / Texture | Gering | Gering bis hoch | Höhere Stufen zeigen feinere Oberflächen auf Uniformen, Fahrzeugen und Böden. Bei genügend VRAM oft günstig. Bei Nachladen, matschigen Texturen und Rucklern nach Kameraschwenks eine Stufe senken. |
| **Objekte** / Objects | **Hoch** | Mittel bis hoch | Ändert Modelldetails und LOD-Wechsel. Hoch → Standard an derselben Häuserfront testen. Zu niedrig führt zu sichtbaren Formsprüngen an Fenstern, Bäumen und Fahrzeugen. |
| **Gelände** / Terrain | Mittel | Mittel | Beeinflusst die Feinheit des Geländerasters sowie je nach Einstellung Bodenbewuchs. Senken kann Hügelkanten und Deckungen optisch verändern. Standard → Hoch am Gegenhang vergleichen. In Multiplayer-Missionen kann der wirksame Wert vorgegeben sein. |
| **Schattenqualität** / Shadow | Mittel | Mittel bis hoch | Beeinflusst Präzision und Kanten der Schatten. Erst Standard → Niedrig und dann separat Aus testen. Das Abschalten kann die räumliche Orientierung verschlechtern. |
| **Partikel** / Particles | Mittel bis hoch | Mittel bis hoch | Menge und Detail von Rauch, Staub, Feuer und Einschlägen. Viele übereinanderliegende, halbtransparente Flächen kosten GPU-Zeit. Hoch → Standard → Niedrig bei reproduzierbarer Staubwolke prüfen. Rauchdarstellung mit einem Mitspieler abgleichen. |
| **Wolken** / Cloud | Gering bis mittel | Mittel | Regelt die Qualität der simulierten Wolken. Bei bedecktem Himmel und im Flug testen. Ein klarer Himmel taugt kaum zum Vergleich. |
| **Bild-in-Bild** / PiP | **Hoch, wenn aktiv** | **Hoch, wenn aktiv** | Zusätzliche Ansichten für Spiegel und Monitore. Aus schaltet unterstützte Bilder ab. Niedrig bis Ultra beeinflusst die Auflösung. Der Sprung von Aus auf Ein kann mehr kosten als mehrere Qualitätsstufen. |

**Warum 75 % Sampling mehr ändert, als der Regler vermuten lässt**

Die Pixelzahl der 3D-Szene wächst ungefähr mit dem Quadrat des Prozentwerts. Die Tabelle zeigt Rechenbeispiele, keine vollständige Liste der auswählbaren Stufen. Die Engine kann intern runden.

| Sampling | 3D-Bild bei 2.560 × 1.440 | Pixel relativ zu 100 % | Konsequenz |
|---:|---:|---:|---|
| 50 % | 1.280 × 720 | 25 % | Deutlicher Diagnosetest, feine Strukturen verschwinden |
| 75 % | 1.920 × 1.080 | 56,25 % | Kräftige GPU-Entlastung möglich |
| 100 % | 2.560 × 1.440 | 100 % | Nativer Ausgangspunkt |
| 125 % | 3.200 × 1.800 | 156,25 % | Zusätzliche Glättung bei GPU-Reserve |
| 150 % | 3.840 × 2.160 | 225 % | Entspricht der Pixelzahl von UHD |
| 200 % | 5.120 × 2.880 | 400 % | Sehr teuer, besonders zusammen mit FSAA |

Auf einem 4K-Monitor ergeben 50 % Sampling eine 3D-Szene in 1.920 × 1.080, während die Oberfläche hoch aufgelöst bleiben kann. Die FPS steigen dabei nicht proportional. Skripte, KI, Teile der Szenenvorbereitung und einige Renderkosten bleiben bestehen.

### 4.2 Sichtweite

| Einstellung | CPU | GPU | Wirkung und sinnvoller Vergleich |
|---|---|---|---|
| **Gesamt** / Overall | **Hoch** | Mittel bis hoch | Reichweite der Landschaft. In der Stadt oft verzichtbar, im Flug wichtig. Erst bei konstanter kleinerer Objektsicht 4.000 → 2.500 m testen. |
| **Objekte** / Object | **Hoch** | Mittel bis hoch | Begrenzt, wie weit die Engine Objekte zeichnet. Besonders teuer über Städten und Wäldern. Bei 3.000 m Gesamtsicht 2.400 → 1.500 → 1.200 m vergleichen. |
| **Schatten** / Shadow | Mittel bis hoch | Mittel bis hoch | Regelt die Entfernung, bis zu der Schatten berücksichtigt werden. 150 → 75 → 50 m im Wald testen, bei gleichem Sonnenstand. |
| **Bild-in-Bild** / PiP | Mittel bis hoch | Mittel bis hoch | Regelt die Sichtweite der Zusatzansicht. Bei ausgeschaltetem PiP wirkungslos. Im Spiegel 500 → 200 m probieren. Bei einer Kamera die erforderliche Reichweite kontrollieren. |

**Zwei getrennte PiP-Tests.** Ist die Kamera unscharf, erhöhe nur die Qualität. Fehlen entfernte Objekte, erhöhe die PiP-Sichtweite innerhalb der Gesamtsicht. Zeigt die Anzeige gar kein Bild, prüfe zuerst, ob sie PiP benötigt und ob es aktiv ist. Eine bildschirmfüllende Optik kann technisch anders arbeiten.

**Zwei ältere Ratschläge sind überholt.** Bohemia hat die frühere niedrigste Schattenstufe mit Stencil-Technik bereits in 1.56 ersetzt. Die Behauptung, Hoch verschiebe die ganze Schattenarbeit auf die GPU und sei dadurch immer schneller, ist keine brauchbare Regel. Zudem regelt Arma die PiP-Reichweite seit 2.06 separat.

[Bohemia zu Schatten](https://dev.arma3.com/post/spotrep-00052) · [Änderung der PiP-Regler](https://dev.arma3.com/post/spotrep-00100) · [PiP-Grenzen](https://wiki.arma3.io/commands/setPiPViewDistance.html) · [Gesamtsicht](https://wiki.arma3.io/commands/setViewDistance.html) · [Geländeraster](https://wiki.arma3.io/commands/setTerrainGrid.html)

### 4.3 Beleuchtung

| Einstellung | CPU | GPU | Wirkung und sinnvoller Vergleich |
|---|---|---|---|
| **HDR** / High Dynamic Range | Gering | Gering bis mittel | Bestimmt die interne Präzision der Helligkeitsverarbeitung. Niedrig und Standard bei Wechseln zwischen hell und dunkel vergleichen. Das ist eine Engine-Einstellung, unabhängig vom Windows-HDR-Schalter. |
| **Dynamische Lichter** / Dynamic Lights | Mittel | Mittel bis hoch | Begrenzt die Zahl gleichzeitig berücksichtigter Lichtquellen, etwa Lampen und Scheinwerfer. Nachts an der Basis Hoch → Standard prüfen. Bei zu niedriger Stufe können wichtige Lichtquellen wegfallen oder wechseln. |
| **Wasserreflexionen** / Water Reflections | Gering bis mittel | Mittel bis hoch | Qualität der Spiegelungen auf Wasserflächen. Aus und eine mittlere verfügbare Stufe am Hafen oder im Tiefflug vergleichen. In einer trockenen Stadt ist kaum ein Gewinn zu erwarten. |

**Nachttest mit dem EUDEF-Modset.** Nutze denselben Standort und dieselbe Uhrzeit. Schalte erst die Fahrzeugscheinwerfer, danach die Nachtsicht und dann das verwendete Lichtmodul zu. Verwende bei jeder Wiederholung dieselbe Ausrüstung für ITN und BettIR. Teste Leuchtmittel mit Brighter Flares getrennt. Prüfe beim Senken der dynamischen Lichter, ob alle für dich wichtigen Lichtquellen sichtbar bleiben.

### 4.4 Anzeige

| Einstellung | CPU | GPU | Wirkung und sinnvoller Vergleich |
|---|---|---|---|
| **Anzeigemodus** / Display Mode | Variabel | Variabel | Vollbild, randloses Vollbildfenster und Fenster ändern die Bildausgabe. Randlos erleichtert den Wechsel zu Karte oder TeamSpeak. Bei unruhiger Ausgabe exklusives Vollbild mit gleicher Auflösung testen. |
| **Auflösung** / Resolution | Gering | **Hoch** | Bestimmt das Ausgabebild und zusammen mit dem Sampling die 3D-Auflösung. Beginne mit der nativen Auflösung. 4K enthält viermal so viele Pixel wie 1080p. Prüfe vor dem Vergleich die Auflösung im randlosen Modus. |
| **Seitenverhältnis** / Aspect Ratio | – | – | Ordnet das Bild dem Monitorformat zu. Automatik oder korrektes Verhältnis verwenden. Eine zusätzlich veränderte Auflösung oder ein anderes Sichtfeld wäre ein eigener Test. |
| **Bildwiederholrate** / Refresh Rate | – | – | Steuert, wie oft der Monitor aktualisiert. Je nach Modus über Windows oder die verfügbare Anzeigeoption festgelegt. Bei VSync bestimmt sie das mögliche Bildratenlimit mit. |
| **Vertikale Synchronisation** / VSync | Variabel | Variabel | Synchronisiert die Ausgabe gegen Bildrisse. Kann FPS begrenzen und die Eingabeverzögerung erhöhen. Zum Messen aus, danach mit aktivierter Synchronisierung auf Bildrisse und Reaktionsgefühl testen. |
| **Oberflächengröße** / Interface Size | – | – | Skaliert Menüs und Einblendungen. Nach Lesbarkeit wählen und ACE-Menü, Karte sowie Inventar überprüfen. |
| **Helligkeit** / Brightness | – | – | Ändert die Helligkeit des Bildes. Helle Flächen sollten noch Zeichnung haben. |
| **Gamma** / Gamma | – | – | Verändert vor allem die Darstellung mittlerer Tonwerte. Auf dem eigenen Monitor einstellen. Dunkle Flächen sollten unterscheidbar bleiben. |

**60 Hz und 60 FPS sind verschiedene Angaben.** Ein 60-Hz-Display kann den gesamten Bildinhalt 60-mal pro Sekunde erneuern. Der Rechner kann dennoch mehr Bilder berechnen. Ein 144-Hz-Monitor beschleunigt keine aufwendige Simulation. Bei variabler Bildwiederholrate, etwa FreeSync oder G-SYNC, folgt der Monitor innerhalb seines Arbeitsbereichs der Ausgabe. Teste das Zusammenspiel aus Synchronisierung und einem einzelnen Limit am eigenen Gerät.

[Microsoft zu Bildwiederholraten](https://support.microsoft.com/de-de/windows/hardware/display-graphics/change-the-refresh-rate-on-your-monitor-in-windows) · [Microsoft zu Fensterspielen](https://support.microsoft.com/de-de/windows/hardware/display-graphics/optimizations-for-windowed-games-in-windows-11) · [NVIDIA zu VSync und Limits](https://www.nvidia.com/content/Control-Panel-Help/vLatest/de-de/mergedProjects/nv3dDEU/Manage_3D_Settings_%28reference%29.htm)

### 4.5 Nachbearbeitung

**AA** bedeutet Kantenglättung, **PP** Nachbearbeitung des Bildes. Für die ersten fünf Regler gilt in der Praxis oft, dass eine Änderung der Effektstärke besonders die Bildwirkung verändert. Halbe Effektstärke bedeutet nicht automatisch halbe Rechenzeit.

| Einstellung | CPU | GPU | Wirkung und sinnvoller Vergleich |
|---|---|---|---|
| **Überstrahlen** / Bloom | Gering | Gering | Helle Flächen und Lampen erhalten einen Lichtschein. Bei störender Überstrahlung 0 gegen die Ausgangsstärke testen. |
| **Radiale Unschärfe** / Radial Blur | Gering | Gering | Bewegungsunschärfe vom Bildzentrum zu den Rändern, etwa bei Geschwindigkeitseffekten. Für klare Ränder 0. |
| **Drehunschärfe** / Rotation Blur | Gering | Gering | Verwischen beim schnellen Drehen der Kamera. Auf 0 wirkt ein Schwenk oft klarer, auch bei gleicher FPS-Zahl. |
| **Tiefenschärfe** / Depth of Field | Gering | Gering bis mittel | Macht Bereiche außerhalb der Fokusebene unscharf. Mit angelegter Waffe und nahen Objekten testen. Für ein gleichmäßig scharfes Bild 0. |
| **Schärfefilter** / Sharpen Filter | Gering | Gering | Verstärkt Kantenkontraste. Zu hohe Werte erzeugen helle Säume, Flimmern und körnige Nachtsicht. Bei 25–50 % beginnen, am Gitterzaun beurteilen. |
| **Umgebungsverdeckung** / AO | Gering | **Mittel bis hoch** | Fügt kleine Kontaktschatten in Ecken, unter Fahrzeugen und zwischen Objekten hinzu. Bei GPU-Limit zuerst Aus gegen die bisherige Stufe testen. Aufwendige Verfahren können die Framezeit stark erhöhen. |
| **Kaustik** / Caustics | Gering | Gering bis mittel | Simuliert bewegte Lichtmuster unter Wasser. Am Meeresgrund vergleichen. Im Inland kaum relevant. |
| **Dunst** / Haze | Gering | Gering | Verändert den optischen Schleier in der Ferne. Standard nutzt die Weltvorgabe. Reduzierter Dunst kann Konturen klarer zeigen. Objekte außerhalb der Sichtweite bleiben unsichtbar. Mission und Server können den Wert vorgeben. |

**AO im Detail.** Bei *Aus* fehlen die zusätzlichen Kontaktschatten. Teste zuerst die niedrigste verfügbare AO-Stufe. Die Verfahren SSAO, HDAO und HBAO+ arbeiten unterschiedlich. Vergleiche die im Menü angebotenen Varianten an derselben Hausecke mit einem geparkten Fahrzeug. Entscheide nach Bildwirkung und Framezeit. Der Hersteller deiner Grafikkarte entscheidet die Wahl nicht allein.

**Dunst auf EUDEF-Karten.** Vergleiche die Dunstoption auf Drakovac oder Rosche bei gleicher Uhrzeit, Bewölkung, Nebeldichte und Sichtweite. Die EUDEF-Repacks enthalten unter anderem Real Lighting and Weather und Splendid Lighting Plus. Lass die Beleuchtungs- und Wetterbedingungen für beide Durchläufe unverändert. Seit 2.16 können Mission und Server die Dunstoption vorgeben.

[Bohemia zu Dunst und Servervorgaben](https://dev.arma3.com/post/spotrep-00114) · [HDAO](https://dev.arma3.com/post/spotrep-00017) · [HBAO+](https://dev.arma3.com/post/sitrep-00138)

### 4.6 Farbkorrektur

| Einstellung | CPU | GPU | Wirkung und Empfehlung |
|---|---|---|---|
| **Farbvorgabe** / Color Preset | – | Gering | Stellt mehrere Farbwerte gemeinsam ein. Standard für Vergleiche, benutzerdefiniert für eigene Anpassungen. |
| **PP-Helligkeit** / Brightness | – | Gering | Helligkeitskorrektur der Nachbearbeitung. Erst die Anzeige einstellen, anschließend die Farbkorrektur. |
| **Kontrast** / Contrast | – | Gering | Trennt helle und dunkle Bildbereiche stärker. Zu hohe Werte verschlucken Details in Schatten und Wolken. |
| **Sättigung** / Saturation | – | Gering | Regelt die Farbintensität bis hin zu einer weitgehend farblosen Darstellung. Kartenfarben, Rauch und Markierungen nach dem Ändern prüfen. |

Wähle die Farbwerte nach Lesbarkeit. Überprüfe sie bei Tag, unter Nachtsicht und auf der Karte. Diese Regler stehen beim FPS-Tuning ganz hinten.

### 4.7 Kantenglättung und Filterung

| Einstellung | CPU | GPU | Wirkung und sinnvoller Vergleich |
|---|---|---|---|
| **FSAA** / Full Screen Anti-Aliasing | Gering | **Hoch** | Multisampling glättet vor allem Geometriekanten. Mehr Samples kosten Speicherbandbreite und VRAM. 8× → 4× → 2× → Aus testen. |
| **AToC** / Alpha to Coverage | Gering | Gering bis mittel | Nutzt FSAA-Samples an ausgeschnittenen Vegetationstexturen. Im Wald können Kosten und Bildwirkung deutlich steigen. Bei deaktiviertem FSAA gibt es hier nichts zu gewinnen. |
| **PPAA** / Post-Process Anti-Aliasing | Gering | Gering bis mittel | Sucht und glättet Kanten im fertigen Bild. Meist günstiger als hohe FSAA-Stufen. Feine Konturen können weicher werden. |
| **Anisotrope Filterung** / Aniso. Filtering | Gering | Gering bis mittel | Hält schräg betrachtete Texturen wie Asphalt, Pisten und Boden scharf. Hoch bis Ultra testen. Auf schwachen integrierten GPUs bei Bandbreitenmangel reduzieren. |

**Welche Glättung lohnt sich?**

Schalte AToC vor dem FSAA-Vergleich aus. Sonst kann der Wechsel von 2× auf Aus zwei Effekte gleichzeitig verändern.

| Auswahl | Was du siehst | Typische Kosten und Einsatz |
|---|---|---|
| FSAA aus | Harte, beim Schwenken oft unruhige Kanten | Niedrigste Last. Ausgangspunkt für PPAA. |
| FSAA 2× | Erste Beruhigung von Dachkanten und Masten | Moderater Einstieg. Gute Vergleichsstufe bei 1080p und 1440p. |
| FSAA 4× | Gleichmäßigere Kanten, besonders an dünner Geometrie | Häufig deutlich teurer. Für freie GPU-Reserve. |
| FSAA 8× | Weitere Glättung mit oft geringerem sichtbaren Zusatznutzen | Hohe Last, besonders bei hohem Sampling. Früh reduzieren. |
| AToC aus | Unveränderte Vegetationskanten | Ausgangspunkt, auch zur Diagnose von flimmernden oder hellen Blattkanten. |
| AToC Gras | Verändert vor allem Halme im Nahbereich | Abhängig von Grasmenge und FSAA-Stufe. |
| AToC Bäume, optional mit Gras | Glättet unterstützte Blatttexturen. Je nach Auswahl gelten unterschiedliche Baumgruppen, etwa Arma 2 oder Arrowhead. | In offenem Gelände oft günstig, im Wald prüfen. |
| AToC alle Bäume oder alle Bäume plus Gras | Größte Zahl betroffener Vegetationstexturen | Größtes zusätzliches Lastpotenzial bei dichter Vegetation. |
| PPAA aus | Kein zusätzlicher Glättungsfilter | Sinnvoller Vergleich bei aktivem FSAA. |
| PPAA FXAA | Glättet viele Kontrastkanten, feine Strukturen können weich wirken | Günstig. Mit Standard beginnen und nur bei sichtbarem Vorteil erhöhen. |
| PPAA SMAA | Erkennt unter anderem Kantenmuster und erhält häufig mehr Details | Gering bis mittel. Standard und höhere Stufe am selben Motiv vergleichen. |
| PPAA CMAA | Konservative Kantenglättung mit oft klaren Details | Günstige Alternative. Bei Unschärfe mit SMAA und Aus vergleichen. |
| Aniso. niedrig bis Standard | Früher unscharfe Texturen in flachem Blickwinkel | Test für sehr knappe GPU-Bandbreite. |
| Aniso. hoch bis Ultra | Straßen und Startbahnen bleiben weiter hinten lesbar | Häufig guter optischer Gewinn für wenig Rechenzeit. |

**Praxisvergleich.** Schau entlang einer Straße auf einen Zaun mit Bäumen dahinter. Beginne bei 100 % Sampling, FSAA aus, AToC aus und CMAA. Vergleiche danach FSAA 2× bei PPAA aus. Nimm die bessere Variante und teste bei aktivem FSAA zuletzt AToC. Beurteile sowohl einen langsamen Schwenk als auch ein stilles Bild. Ein Standbild zeigt kaum, wie sehr feine Details in Bewegung flimmern.

[Bohemia zu CMAA](https://dev.arma3.com/post/sitrep-00084) · [Bekannte Probleme mit Vegetation und AToC](https://dev.arma3.com/known-issues) · [Historischer Vergleich der Filterstufen](https://steamcommunity.com/app/107410/discussions/14/618460111798179332/)

## 5 Launcher und Startparameter

### Sauberer Ausgangspunkt

1. Sichere die vorhandenen Einträge in **Steam → Bibliothek → Arma 3 → Eigenschaften → Allgemein → Startoptionen** und **Arma-3-Launcher → Parameter → Alle Parameter**. Prüfe auch das Feld für zusätzliche Befehlszeilenparameter und gegebenenfalls die verwendete Verknüpfung.
2. Entferne für einen Vergleich die manuellen Leistungsparameter und Häkchen. Lass benötigte Profil-, Verbindungs- und Modangaben bestehen. Starte die reguläre 64-Bit-Version. In 2.22 wurde die Auswahl für den 32-Bit-Start aus dem Launcher entfernt.
3. Beende das Spiel nach dem ersten Durchlauf. Öffne mit `Win + R` den Ordner `%LOCALAPPDATA%\Arma 3` und darin die neueste `Arma3_x64_*.rpt`. Der Anfang des Protokolls zeigt auf vielen Builds die Startzeile, Version und verwendete Speicherverwaltung. Ein eigenes `-profiles` kann den Speicherort ändern. Teile die Startzeile nur bereinigt, da darin Passwörter oder private Pfade stehen können.
4. Miss zuerst **ohne Leistungsparameter**. Füge bei Bedarf genau einen Kandidaten hinzu. Entferne ihn wieder, wenn der Vorteil beim Gegenversuch verschwindet oder Fehler auftreten.

**Empfehlung für die meisten Spieler**  
Lass das Feld für zusätzliche Leistungsparameter leer. Wer nur schneller ins Menü will, kann `-noSplash -world=empty` verwenden. Wer ein Limit von 60 FPS möchte, kann separat `-limitFPS=60` testen. Ein Limit erhöht keine Bildrate, die schon unter 60 liegt.

### Was die einzelnen Schalter tun

| Parameter | Funktion | Empfehlung für den Spielclient |
|---|---|---|
| `-noSplash` | Überspringt Startlogos. Teile des Ladens laufen ohnehin parallel. | Optional. Kein FPS-Gewinn in der Mission. |
| `-skipIntro` | Unterdrückt die Welt-Intros im Hauptmenü. | Optional. Kaum relevant für die Ladezeit. |
| `-world=empty` | Lädt zum Start keine Kartenwelt für den Hintergrund. | Kann den Start verkürzen. Menü-FPS sind dann automatisch begrenzt. |
| `-limitFPS=60` | Setzt eine Obergrenze, seit 2.20 auch auf dem Spielclient. | Nach dem Messen ausprobieren, etwa für gleichmäßigere Ausgabe oder GPU-Reserve für OBS. Kein zweites Limit parallel setzen. |
| `-cpuCount=…` | Überschreibt die automatisch erkannte Kernzahl. | Weglassen. Sinnvoll bei bewusst begrenzter Kernzahl. Die logischen Threads des Prozessors sind kein passender Standardwert. |
| `-enableHT` | Erlaubt logische Kerne für parallele Aufgaben auf CPUs mit SMT oder Hyper-Threading. | Standard zuerst. Optional allein vergleichen. Bei Bohemias Tests eher langsamer. `-cpuCount` oder `-cpuAffinity` überschreiben diese Option. |
| `-exThreads=…` | Steuert asynchrone Datei-, Textur- und Geometriearbeit. | Weglassen. Ab vier Kernen sind laut Bohemia bereits alle drei Bereiche aktiv. `7` bedeutet keine sieben zusätzlichen CPU-Kerne. |
| `-cpuAffinity=…` | Schränkt über eine Bitmaske ein, auf welchen logischen Prozessoren der Prozess laufen darf. | Nur bei nachgewiesenem Problem mit der Kernzuordnung untersuchen. Fremde Masken passen selten zur eigenen CPU. |
| `-cpuMainThreadAffinity=…` | Legt seit 2.22 die zulässigen Kerne für den Hauptthread fest. | Spezialtest etwa bei Hybrid-CPUs. Zunächst Windows entscheiden lassen. Eine falsche Maske kann den Hauptthread ausbremsen. |
| `-maxMem=…` | Beeinflusst das Speicherlimit der Engine in MB. | Automatisch lassen. Ein höherer Wert reserviert keinen RAM und erzeugt keine zusätzliche Rechenleistung. |
| `-maxVRAM=…` | Manuelles Videospeicherlimit. Bei korrekt erkanntem VRAM unter DX11 meist ignoriert. | Weglassen. Bei Verdacht zuerst verwendete GPU und Treiber überprüfen. |
| `-maxFileCacheSize=…` | Ändert die Größe des Engine-Dateicaches im RAM. | Nur bei reproduzierbaren Streaming-Problemen mit Speicherreserve testen. Hohe Werte können andere Anwendungen verdrängen. |
| `-malloc=…` | Wählt die Speicherverwaltung der Engine. `-malloc=system` fordert die Windows-Variante an. | Standard als Referenz. Vergleiche auch lange Sitzungen, Speicherverbrauch und Abstürze. Keine unbekannten DLL-Pakete installieren. |
| `-hugePages` | Fordert große Speicherseiten bei unterstützter Speicherverwaltung an. | Spezialversuch. Windows benötigt passende Rechte und zusammenhängenden RAM. Kein Grund, das Spiel dauerhaft mit erhöhten Rechten zu starten. |
| `-setThreadCharacteristics` | Meldet die Anwendung bei Windows als Spielaufgabe an. | Kein allgemeiner Messvorteil belegt. Weglassen. Die Dokumentation warnt bei Windows Server ausdrücklich vor Systemstillstand. |
| `-noCB` | Schaltet einen Mehrkern-Renderpfad ab. | Nur zur Fehlersuche bei Grafikproblemen. Kann das Rendering verlangsamen. |
| `-noLogs` | Unterdrückt reguläre Fehlereinträge im RPT-Protokoll. | Für Modsets weglassen. Bei ständig wiederkehrenden Meldungen den Auslöser untersuchen. |
| `-noPause` | Lässt das Spiel auch ohne Fensterfokus weiterlaufen. | Komfortfunktion. Kann im Hintergrund Ressourcen beanspruchen. |
| `-noPauseAudio` | Lässt mit `-noPause` den Ton im Hintergrund aktiv. | Nach Bedarf. Kein FPS-Tuning. |
| `-showScriptErrors` und `-debug` | Zeigen Skriptfehler beziehungsweise erweitern die Diagnose. | Für die Fehlersuche. Bei normalen Messungen denselben Zustand verwenden. |
| `-window` und `-noWindowBorder` | Fensterbetrieb, auf Wunsch seit 2.22 ohne Fensterrahmen. | Für gezielte Fensterkonfiguration. Wähle den Anzeigemodus sonst direkt im Spiel. |

**Was bedeuten die Werte von `-exThreads`?** Die Zahlen kombinieren drei Schalter. `0` deaktiviert sie, `1` steht für Dateioperationen, `3` für Dateioperationen und Texturen, `5` für Dateioperationen und Geometrie, `7` für alle drei. Diese Erklärung hilft beim Bereinigen alter Anleitungen.

**Sonderfall Prozessregeln.** Erzwingt ein Tool wie Process Lasso eine kleinere Kernmenge, entferne die Regel für den Referenzlauf. Soll eine externe Einschränkung bewusst bestehen bleiben, empfiehlt Bohemia, die tatsächlich verfügbare Kernzahl über `-cpuCount` mitzuteilen. Die allgemeine Empfehlung zur automatischen Erkennung setzt eine unveränderte Kernzuweisung voraus.

**Keine Startzeile aus anderen Spielen kopieren.** Für `-high`, `-USEALLAVAILABLECORES` oder `-threads` gibt es in der ausgewerteten Arma-3-Parameterliste keine Grundlage als FPS-Schalter. Einträge wie `GPU_MaxFramesAhead` aus alten Konfigurationsanleitungen gehören ebenfalls nicht in die Launcher-Zeile. Die Datei `basic.cfg` eines Dedicated Servers steuert andere Aufgaben als die Grafikeinstellungen eines Spielers.

[Bohemias Empfehlung zu den CPU-Parametern](https://dev.arma3.com/post/oprep-performance-optimizations-in-220) · [Parameterreferenz](https://wiki.arma3.io/topics/Startup_Parameters.html) · [Client-Limit seit 2.20](https://dev.arma3.com/post/spotrep-00118) · [Änderungen in 2.22](https://dev.arma3.com/post/spotrep-00120) · [Speicherverwaltung](https://wiki.arma3.io/topics/Custom_Memory_Allocator.html) · [Große Speicherseiten unter Windows](https://learn.microsoft.com/en-us/windows/win32/memory/large-page-support) · [RPT und Crashdateien](https://wiki.arma3.io/topics/Crash_Files.html)

## 6 Profiling Branch

**Wann lohnt sich der Versuch?** Bei klar reproduzierbaren Hängern, einem im Änderungsprotokoll beschriebenen Fehler oder zum Vergleich der Framezeiten auf deinem eigenen Rechner. Bleib für den Missionsabend beim Standardzweig, wenn du den Profiling Branch vorher nicht mit eurem Preset testen konntest.

Bohemia verteilt über **profiling** experimentelle Änderungen an der Engine. Der Zweig ist grundsätzlich mit dem regulären Multiplayer kompatibel. Ein Spieler kann ihn daher normalerweise unabhängig vom Dedicated Server testen. Die Änderungen werden weniger umfassend geprüft. Vorübergehende Modprobleme und Abstürze sind möglich.

### Aktivieren und vergleichen

1. Notiere die aktuelle Versions- und Buildnummer aus dem Hauptmenü oder dem RPT. Miss den Standardzweig mit der gespeicherten Testszene.
2. Schließe Arma und den Launcher. Öffne in der **Steam-Bibliothek → Rechtsklick auf Arma 3 → Eigenschaften → Spielversionen und Betas**. Je nach Steam-Oberfläche heißt der Reiter nur **Betas**.
3. Wähle **profiling – Performance Profiling Build**. Du brauchst keinen Zugangscode. Warte, bis Steam den Download abgeschlossen hat.
4. Starte Arma **ganz normal über den Launcher**. Die zusätzlichen EXE-Dateien mit `profiling` im Dateinamen enthalten erweiterte Diagnosefunktionen. Bohemia empfiehlt den meisten Spielern die automatisch gewählte Standarddatei des Zweigs.
5. Kontrolliere die Buildnummer. Lass alle anderen Startoptionen unverändert. Wiederhole die Messungen und teste anschließend das vollständige EUDEF-Preset einschließlich TeamSpeak, ACRE2, Beitritt, Fahrzeug, Optik und Respawn.
6. Bei Fehlern oder fehlendem Vorteil wählst du im selben Steam-Reiter wieder **Standardversion** beziehungsweise **Keine**. Warte den Download ab und prüfe die Buildnummer. Falls danach Dateien fehlen, verwende **Eigenschaften → Installierte Dateien → Dateien auf Fehler überprüfen**.

### Was frühere Berichte über große Gewinne bedeuten

Mit **2.20** hat Bohemia die Verteilung von Rechenaufgaben auf mehrere Kerne im Hauptzweig überarbeitet. Teile der KI, des Renderings und weiterer Aufgaben laufen stärker parallel. Bohemia zielte vor allem auf kleinere Aussetzer und bessere Mindestwerte. Die durchschnittliche Bildrate stieg in den eigenen Tests weniger stark. Ein Vergleich eines alten Hauptzweigs mit einer damaligen Vorabversion sagt daher wenig über den heutigen Unterschied aus.

**Konkreter Fall für 2.22.** Wenn das Bild fast exakt alle 60 Sekunden stockt, zeichne mindestens vier Minuten auf. Für die Steam-Statistiksynchronisierung dokumentiert Bohemia eine Korrektur im Profiling-Build **2.22.154245, v17 vom 11. Dezember 2026**. Der Melder bestätigte die Behebung. Am 17. Dezember verzeichnet v18 außerdem eine Optimierung der Speicherzuteilung. Das ist ein Anlass für einen gezielten Test. Ein beliebiger Ruckler beim Nachladen von Gebäuden hat damit noch keine erklärte Ursache.

**Entscheidung.** Behalte den getesteten Zweig, wenn sich die für dich problematische Szene wiederholt verbessert und der längere Modtest stabil bleibt. Halte den Build fest, denn Steam kann den experimentellen Zweig kurzfristig aktualisieren.

[Offizielle Anleitung zum Profiling Branch](https://dev.arma3.com/profiling-branch) · [Technischer Bericht zu 2.20](https://dev.arma3.com/post/oprep-performance-optimizations-in-220) · [Profiling-Änderungen für 2.22](https://wiki.arma3.io/topics/Prof-Branch_Change_Log_v2.22.html) · [Fehlermeldung A3G-133](https://report.bistudio.com/issues/A3G-133) · [Steam-Oberfläche](https://steamcommunity.com/discussions/forum/10/797842431111481633/)

## 7 Windows und Grafiktreiber

### In dieser Reihenfolge prüfen

| Schritt | Wo du nachsiehst | Was du änderst und woran du den Nutzen erkennst |
|---|---|---|
| 1. Richtige Grafikkarte | **Einstellungen → System → Anzeige → Grafik** | Füge die Desktop-App `arma3_x64.exe` aus dem Spielordner hinzu. Wähle bei mehreren GPUs testweise **Hohe Leistung** und kontrolliere den angezeigten GPU-Namen. Ein Eintrag für den Launcher allein reicht nicht. Spiel neu starten. |
| 2. Monitor und Bildrate | **System → Anzeige → Erweiterte Anzeige** | Richtigen Bildschirm wählen, native Auflösung und gewünschte Hz-Zahl prüfen. Am Desktop sollte das Monitorkabel bei einer separaten Grafikkarte an deren Ausgang stecken. |
| 3. Energie | **System → Strom und Akku** beziehungsweise **Stromversorgung → Energiemodus** | Notebook ans passende Netzteil, Stromsparmodus aus. Vergleiche **Ausbalanciert** mit **Beste Leistung** bei warmem System. Behalte das leisere Profil, falls Takt und Framezeiten gleich bleiben. |
| 4. Spielmodus | **Einstellungen → Spielen → Spielmodus** | Als Ausgangspunkt aktivieren. Vor allem bei konkurrierender Hintergrundlast vergleichen. Der Nutzen hängt vom System ab. |
| 5. Aufzeichnungen | **Spielen → Aufzeichnungen** sowie Steam und GPU-App | Hintergrundaufzeichnung beziehungsweise **Aufzeichnen, was passiert ist** testweise aus. Prüfen, ob mehrere Programme gleichzeitig einen Videopuffer schreiben. |
| 6. Randloses Spielen | **System → Anzeige → Grafik → Standardgrafikeinstellungen** | Optimierungen für Fensterspiele unter Windows 11 zuerst einschalten. Bei Flackern oder auffälligen Framezeiten für Arma einzeln deaktivieren, Spiel neu starten und vergleichen. |
| 7. Treiber | Windows Update, GPU- und Chipsatzhersteller beziehungsweise Notebook-Hersteller | Passende stabile Treiber verwenden. Bei Problemen direkt nach einem Update die zuvor funktionierende Version als Gegenprobe heranziehen. Nach einem Treiberwechsel erst aufwärmen. |
| 8. Laufwerke | **Steam → Einstellungen → Speicher** und Launcher-Modordner | Arma, verwendete Workshop-Inhalte und externe lokale Mods auf SSD prüfen. Ein Spiel auf NVMe hilft wenig, wenn die großen Gelände- und Texturpakete noch von einer HDD kommen. |
| 9. RAM und Auslagerung | **Task-Manager → Leistung → Arbeitsspeicher** | Während der Mission **Verfügbar** und **Zugesichert** prüfen. Bei knappem Speicher Browser und Aufnahmeprogramme schließen. Auslagerungsdatei im Normalfall von Windows verwalten lassen. Genug freien SSD-Platz erhalten. |
| 10. Wärme und Leistungsgrenzen | GPU-Treiberanzeige oder Hardwareüberwachung | CPU- und GPU-Takt, Auslastung und Temperaturen zu Beginn und nach 20 Minuten bei derselben Szene vergleichen. Gleichzeitig fallende Taktraten und ein Temperatur- oder Leistungslimit sind aussagekräftiger als ein einzelner Temperaturwert. |

**Wichtig bei Notebooks.** Ein leises Herstellerprofil, ein ungeeignetes Netzteil oder ein Akkulimit kann trotz korrekter Windows-GPU-Auswahl die Leistungsaufnahme begrenzen. Prüfe erst das Geräteprofil. Bei einer einzigen Grafikkarte bringt eine erneute Auswahl derselben GPU meist wenig.

**Auslagerungsdatei prüfen.** Falls eine alte Anleitung sie deaktiviert hat, öffne `Win + R → sysdm.cpl`. Gehe zu **Erweitert → Leistung → Einstellungen → Erweitert → Virtueller Arbeitsspeicher → Ändern**. Für den Normalfall die automatische Verwaltung verwenden. Windows kann einen Neustart verlangen. Der Wert **Zugesichert** zeigt den zugesagten virtuellen Speicher im Verhältnis zum Limit. Die erste Zahl ist keine Messung der gerade auf SSD ausgelagerten Daten.

**Hardwarebeschleunigte GPU-Planung (HAGS).** Diese optionale Windows-Funktion ändert die Aufgabenverteilung zwischen Treiber, CPU und GPU. Lass sie zunächst auf dem vorhandenen Wert. Bei Rucklern mit Aufnahme oder Overlay beide Zustände mitsamt Neustart vergleichen. Es gibt keinen hinreichenden Beleg für eine generell schnellere Einstellung in Arma 3.

[Microsoft zu Windows-Leistung](https://support.microsoft.com/de-de/windows/experience/performance-optimization/tips-to-improve-pc-performance-in-windows) · [GPU-Auswahl und Fensterspiele](https://support.microsoft.com/de-de/windows/hardware/display-graphics/optimizations-for-windowed-games-in-windows-11) · [Spielmodus](https://news.xbox.com/en-us/2018/10/02/october-windows-gaming-features-2018/) · [Speicherlimit](https://learn.microsoft.com/de-de/troubleshoot/windows-client/performance/introduction-to-the-page-file) · [HAGS](https://devblogs.microsoft.com/directx/hardware-accelerated-gpu-scheduling/) · [Steam zum Verschieben von Spielen](https://help.steampowered.com/en/faqs/view/4BD4-4528-6B2E-8327) · [Beispiel für Hardwaremesswerte](https://www.amd.com/en/resources/support-articles/faqs/DH3-038.html)

### Grafiktreiber je Spiel einstellen

Öffne in der NVIDIA-Systemsteuerung **3D-Einstellungen verwalten → Programmeinstellungen** oder in AMD Software das Profil unter **Gaming → Spiele**. Bei Intel gilt dieselbe Prüfreihenfolge für die angebotenen Optionen. Sichere vorhandene benutzerdefinierte Werte und ändere nur das Arma-Profil.

| Option | Zum Messen | Für die Mission |
|---|---|---|
| Maximale Bildfrequenz, Radeon Chill oder vergleichbarer Begrenzer | Aus | Wenn nötig genau ein Limit auswählen. Chill kann die Bildrate mit der Bewegung verändern. |
| Energiemodus der GPU | Treiberstandard | Bei auffälligen Takteinbrüchen unter Last höhere Leistung pro Spiel vergleichen. Dauerhaft hoher Takt kann Wärme und Lüftergeräusch steigern. |
| Kantenglättung und anisotrope Filterung | Anwendungsgesteuert | Zuerst über Arma regeln. Erzwungenes Treiber-AA kann Vergleiche verfälschen. |
| Auflösungsskalierung, DSR, DLDSR oder VSR | Native Monitorauflösung prüfen | Vermeide versehentliches doppeltes Hochskalieren der Renderauflösung zusammen mit mehr als 100 % Sampling. |
| Treiber-Schärfung und Bildfilter | Aus | Nur eine Schärfung verwenden. Prüfe Doppelkanten an Stromleitungen und Gittern. |
| Niedrige Latenz oder Anti-Lag | Ausgangswert festhalten | Separat auf Eingabegefühl und Framezeiten testen. Eine kürzere Renderwarteschlange kann sich auch bei identischen FPS anders anfühlen. |
| VSync und variable Bildwiederholrate | VSync für den Vergleich aus, VRR-Zustand konstant halten | Bei Bildrissen Synchronisierung prüfen. Bei VRR ein Limit innerhalb des unterstützten Bereichs testen. |
| Zwischenbildberechnung, etwa AMD Fluid Motion Frames | Aus | Nur nach dem Basistest ausprobieren. Vergleiche Bildfehler, Mausgefühl und Lesbarkeit von HUD und Fadenkreuz. |

**Welches FPS-Limit?** Liegt eine typische Szene zwischen 65 und 95 FPS, teste zunächst 60 gegen unbegrenzt. Vergleiche dabei P99, Geräusch und Eingabeverzögerung. Ein Einbruch auf 35 FPS bleibt auch mit einem 60er-Limit sichtbar. Bei einem schnellen VRR-Monitor und dauerhaft hoher Bildrate kannst du knapp unter dessen oberer Grenze testen.

**Erzeugte Zwischenbilder** erhöhen die Zahl angezeigter Bilder. Sie berechnen keine weiteren KI-Entscheidungen oder Eingabeabfragen in Arma. Unterscheide beim Vergleichen die vom Spiel gelieferten Bilder von der Ausgabe nach dem Grafiktreiber.

[NVIDIA-Referenz](https://www.nvidia.com/content/Control-Panel-Help/vLatest/de-de/mergedProjects/nv3dDEU/Manage_3D_Settings_%28reference%29.htm) · [Radeon Chill und Anti-Lag](https://www.amd.com/en/resources/support-articles/faqs/DH3-033.html) · [AMD zu extern erzeugten Bildern](https://www.amd.com/en/resources/support-articles/release-notes/RN-RAD-WIN-24-9-1.html)

### Änderungen, die du dir zuerst sparen kannst

- Lass Windows-Sicherheit, Firewall und Speicherintegrität aktiviert. Pauschale Ausnahmen für Steam oder Workshop würden große Verzeichnisse von der Prüfung ausnehmen. Plane aufwendige manuelle Scans vor oder nach der Mission.
- Verwende die normale Prozesspriorität. **Echtzeit** kann wichtige Betriebssystemarbeit einschließlich Eingabe und Datenträgerzugriff verdrängen.
- Lass HPET, Systemtimer, Kernparken, Dienstkonfiguration und manuelle Registry-Profile zunächst unverändert. Ohne konkretes Fehlerbild erschwert jede zusätzliche Änderung die Diagnose.
- Vermeide automatische RAM-Reiniger und regelmäßiges Leeren von Datei- und Shader-Caches. Ein leerer Cache kann beim nächsten Durchlauf erneutes Laden erforderlich machen.
- Kopiere keine beliebigen DLLs oder vorgefertigten Konfigurationspakete ins Spielverzeichnis. Für den Vergleich mit dem Hauptzweig reichen die offiziell angebotenen Builds.

[Microsoft zu Virenscanner-Ausnahmen](https://support.microsoft.com/de-de/windows/security/threat-malware-protection/virus-and-threat-protection-in-the-windows-security-app) · [Microsoft zu Prozessprioritäten](https://learn.microsoft.com/de-de/windows/win32/cimwin32prov/setpriority-method-in-class-win32-process)

## 8 Hintergrundprogramme

**Behalte den für die Mission benötigten Funk.** Im EUDEF-Modset gehören für ACRE2 TeamSpeak und das passende Plugin zum Einsatz. Beginne mit Videoübertragung, parallelen Aufzeichnungen und Downloads. Die bloße Installation eines Programms ist kein Hinweis auf einen Leistungsverlust.

| Programm oder Tätigkeit | Möglicher Engpass | Gegenprobe |
|---|---|---|
| OBS, Streamlabs, Bildschirmfreigabe | CPU bei Software-Encoding, GPU bei Szenenaufbau und Skalierung | Livestream und Vorschau getrennt stoppen. Danach nur eine schlanke Szene und, falls verfügbar, Hardware-Encoding verwenden. |
| Steam-Spielaufzeichnung, Game Bar, NVIDIA Instant Replay, AMD Instant Replay, Medal, Outplayed | Gleichzeitige Videoencoder, VRAM und Datenträger | Alle Hintergrundpuffer für den Test aus. Anschließend den tatsächlich benötigten Recorder wieder aktivieren. |
| Discord | Overlay, empfangene Streams, eigener Stream, animierte Inhalte | Sprachchat behalten, Streamansicht schließen und Overlay nur für Arma deaktivieren. Hardwarebeschleunigung erst danach einzeln vergleichen. |
| Browser mit Twitch, YouTube, animierten Karten oder vielen Tabs | Videodecoder, GPU, RAM und aktive Skripte | Wiedergabe vollständig stoppen, unnötige Fenster schließen. Das Briefing als ruhende lokale Datei offen lassen. |
| Steam-Downloads und andere Spiele-Launcher | CPU beim Entpacken, SSD und Netzwerk | Updates vor dem Einsatz fertigstellen. Während des Tests keine Workshop-Downloads laufen lassen. |
| OneDrive, Dropbox, Google Drive, Backupsoftware | Dateizugriffe und Upload | Laufende große Synchronisation kurz pausieren und danach fortsetzen. Besonders beim Aufnehmen in synchronisierte Ordner prüfen. |
| Wallpaper Engine, animierte Hintergründe, RGB- und Hardwaretools | GPU oder wiederkehrende CPU-Spitzen | Animation pausieren und doppelte Sensorabfragen beenden. Benötigte Lüfter- oder Gerätesteuerung weiter betreiben. |
| Mehrere Overlays wie Steam, Discord, Treiber und RTSS | Zusätzliche Einblendungen, mögliche Konflikte | Ein einziges Messwerkzeug verwenden. Bei einem problematischen Overlay extern ohne Einblendung aufzeichnen. |
| Virtuelle Maschinen, Docker, WSL-Last, Kompilierung, Videoexport, lokaler Spielserver | CPU-Zeit, RAM, Datenträger | Aktive Jobs geordnet anhalten. Prüfen, ob ein lokaler Server tatsächlich noch gebraucht wird. |
| Zusätzliche Bildfilter im Grafiktreiber | GPU-Zeit pro Bild, besonders bei zusätzlichen AO- und Schärfefiltern | Mit unverändertem Spielbild vergleichen. Servervorgaben beachten. |
| TeamSpeak mit ACRE2, Eingabegeräte und Headtracking | Einsatzfunktionen, selten einzelne Zusatzplugins | Kernfunktionen aktiv lassen. Nur entbehrliche Zusatzplugins einzeln in einer Testmission prüfen. |

**So findest du den Verursacher.** Öffne mit `Strg + Umschalt + Esc` den Task-Manager. Sortiere nacheinander nach CPU, Arbeitsspeicher, Datenträger und GPU. Prüfe bei Videoaufzeichnung auch **Video Encode** und bei laufenden Streams **Video Decode**. Vergleiche die Szene anschließend wieder im Vordergrund. Arma kann bei einem Fensterwechsel selbst die Bildrate reduzieren.

**Wenn du aufzeichnen möchtest.** Teste zuerst die gleiche Szene ohne Aufnahme. Aktiviere dann nur OBS mit einem Hardware-Encoder deiner GPU. Verwende beispielsweise 1080p mit 30 statt 60 Bildern pro Sekunde als Gegenprobe. Bleibt die GPU voll ausgelastet, begrenze Arma so, dass für OBS Reserve bleibt. Prüfe in OBS unter **Ansicht → Statistiken**, ob beim Rendern oder Kodieren Bilder fehlen. Ein überlasteter Upload äußert sich anders als ein überlasteter Encoder.

[OBS zur Fehlersuche](https://obsproject.com/kb/encoding-performance-troubleshooting) · [Discord zum Overlay](https://support.discord.com/hc/de/articles/217659737-Game-Overlay-101) · [Steam-Spielaufzeichnung](https://store.steampowered.com/gamerecording) · [ACRE2 und TeamSpeak](https://acre2.idi-systems.com/wiki/user/installation)

## 9 Hardware

### Welches Bauteil lohnt sich zuerst?

| Befund aus den Tests | Erste Maßnahme | Wenn ein Upgrade nötig wird |
|---|---|---|
| CPU-Last der Szene begrenzt, GPU hat Luft, weniger Objektsicht hilft | Entfernungen und Objektdetails anpassen. Modlast gegenprüfen. | Prozessor mit hoher Leistung pro Kern und guter Cache- und Speicherleistung bevorzugen. |
| GPU am Anschlag, weniger Sampling hilft sofort | FSAA, AO, PiP und Renderauflösung optimieren. | Grafikkarte passend zu Zielauflösung und tatsächlich gewünschten Effekten. |
| Sichtbare Nachladeruckler beim Drehen, VRAM knapp | Texturen eine Stufe senken. Zweite Aufnahme und Zusatzfilter schließen. | Bei nachgewiesenem VRAM-Problem mehr Grafikspeicher und ausreichende GPU-Rechenleistung. |
| Wenig verfügbarer RAM, viele Festplattenzugriffe und deutlicher Gewinn nach Schließen von Apps | Laufende Anwendungen reduzieren. Auslagerung kontrollieren. | Arbeitsspeicher erweitern. Erst danach über höhere Taktraten nachdenken. |
| Lange Ladezeiten und Hänger bei der ersten Fahrt durch die Stadt, Spiel oder Mods auf HDD | Alle betroffenen Spieldaten auf eine SSD verschieben. | Ausreichend große SSD. Kapazität für Mods und Aktualisierungen einplanen. |
| Leistung fällt im warmen Zustand, CPU oder GPU meldet ein thermisches Limit | Luftwege, Lüfter, Staub, Leistungsprofil und Kühlung prüfen. | Kühlung oder Gehäusebelüftung nur bei belegtem Bedarf verbessern. |
| Nur eine konkrete Mehrspielermission läuft schlecht, mehrere Spieler melden es gleichzeitig | Vergleichsmission mit gleichem Preset und Servermessung organisieren. | Hardwarekauf bis zur Eingrenzung zurückstellen. |

### CPU – Warum einzelne schnelle Kerne und Cache zählen

Der Prozessor muss unter anderem Simulation, Skripte und die Vorbereitung sichtbarer Objekte rechtzeitig abschließen. Manche Arbeit kann gleichzeitig laufen. Andere Teile warten auf Ergebnisse des vorherigen Schritts. Die langsamste notwendige Abfolge bestimmt mit, wann das nächste Bild fertig wird.

- **Hohe Leistung pro Kern** hilft bei solchen Abhängigkeiten. Maximale GHz kannst du nur sehr eingeschränkt zwischen Architekturen vergleichen. Wichtig sind auch die Arbeit pro Takt und der tatsächlich gehaltene Takt unter Last.
- **Großer, schneller L3-Cache** hält häufig benötigte Daten nahe an den Rechenkernen. Das kann Wartezeiten auf den Arbeitsspeicher verringern. AMDs Ryzen-X3D-Modelle sind deshalb interessante Kandidaten für CPU-limitierte Arma-Systeme. Ein technisches Beispiel ist der [Ryzen 7 9800X3D mit 96 MB L3-Cache](https://www.amd.com/de/products/processors/desktops/ryzen/9000-series/amd-ryzen-7-9800x3d.html).
- **Mehrere schnelle Kerne** helfen parallelen Engine-Aufgaben, Funk, Browser und Aufnahme. Bei einem neuen, vor allem für Arma genutzten Rechner würde ich sechs bis acht leistungsfähige Kerne als Ausgangspunkt vergleichen. Eine hohe Gesamtzahl langsamerer Kerne oder ein großer Vorsprung beim 3D-Rendering sagt allein wenig über Arma aus.
- **Weitere Kerne** sind besonders interessant, wenn neben dem Client ein lokaler Server, eine VM oder CPU-basiertes Streaming läuft. Bei Prozessoren mit unterschiedlichen Kerntypen oder mehreren Kerngruppen zuerst mit aktuellen Chipsatztreibern und automatischer Zuteilung messen.

**Zur Größenordnung.** Ein Nutzer im [ComputerBase-Forum, Beiträge 515 und 518](https://www.computerbase.de/forum/threads/arma3-performance-of-ryzen.1672767/page-26), berichtet für das externe Testszenario Yet Another Arma Benchmark (YAAB) von etwa 95–100 FPS mit einem optimierten Ryzen 7 5800X und 120–125 FPS nach dem Wechsel auf einen 5800X3D. Er weist ausdrücklich auf manuelles Tuning hin. Das ist ein älterer Erfahrungswert mit einem bestimmten System. Daraus lässt sich weder der isolierte Cache-Effekt noch ein fester Prozentsatz für 2.22 oder EUDEF ableiten.

**Beim Vergleichen von CPUs** sind Ergebnisse mit gleicher Arma-Version, derselben Testmission, demselben RAM, derselben GPU und mehreren Läufen besonders hilfreich. Prüfe die Leistung für EUDEF zusätzlich in der gespeicherten Testszene mit dem gesamten Modset. Ein Bild aus dem leeren Editor ist mit einer laufenden Mission nur eingeschränkt vergleichbar.

### Arbeitsspeicher – Kapazität, Kanäle und Geschwindigkeit

| Größe | Praktische Einordnung für Arma 3 |
|---|---|
| **8 GB** | Offizielles Windows-Minimum. Bei großen Modsets und gleichzeitig geöffneten Programmen kann der Platz schnell knapp werden. |
| **16 GB** | Offizielle Empfehlung. Wenn deine vollständige Mission ohne Speicherdruck läuft, muss ein Ausbau die FPS nicht verbessern. |
| **32 GB** | Mein Planungswert für einen aktuellen, stark gemoddeten EUDEF-Spielrechner mit TeamSpeak und Browser. Beispielsweise ein passendes Kit aus 2 × 16 GB. |
| **64 GB und mehr** | Bei nachgewiesenem Bedarf durch große Projekte, mehrere Spielinstanzen, VMs, Videoschnitt oder lokale Server. Keine pauschale FPS-Empfehlung. |

1. Prüfe während einer vollen Mission den verfügbaren Speicher und das Commit-Limit. Viel belegter RAM allein ist normal, denn Windows nutzt freien Speicher auch als Cache.
2. Prüfe, ob die vorgesehenen Speicherkanäle genutzt werden. Setze zwei passende Module nach Mainboard-Handbuch ein, bei vielen Boards in A2 und B2. Die Beschriftung des eigenen Boards ist entscheidend.
3. Vergleiche die tatsächliche Datenrate im Task-Manager oder UEFI mit dem Speicherprofil. Die Angabe **MT/s** beschreibt Datentransfers pro Sekunde. Für die Zugriffszeit zählen auch Timings und Speichercontroller. Eine kleinere CL-Zahl allein reicht zum Vergleichen unterschiedlicher Datenraten nicht aus.
4. **XMP und EXPO** sind optionale Übertaktungsprofile. Prüfe Kompatibilität von Board, Prozessor und Kit. Wenn du bereits ein Profil verwendest und Arma abstürzt, teste die Standardwerte. Nach jeder Änderung einen Speichertest und eine längere Mission durchführen. Bei Fehlern zum letzten stabilen Zustand zurückkehren.

**Was Messungen zeigen.** [TechSpot](https://www.techspot.com/article/1171-ddr4-4000-mhz-performance/page3.html) ermittelte auf einem älteren System mit zwei GTX 980 Ti beim Wechsel von DDR4-3000 auf DDR4-4000 rund 10 % höhere Mindest-FPS in Arma 3. In einem [DDR5-Test von Kingston](https://www.kingston.com/de/blog/gaming/overclocking-ram-more-fps?linkId=256395810) bei 1080p und hohen Einstellungen lag der höchste Durchschnitt bereits bei 5.600 MT/s, während die Mindest-FPS bis 7.200 MT/s weiter stiegen. Der zweite Test stammt von einem Speicherhersteller. Beide Tests verwenden andere Systeme und Szenen. Sie zeigen, warum man Durchschnitt und Einbrüche separat betrachten sollte. **5.600 MT/s ist daraus kein allgemeines Optimum.**

[Intel zu XMP](https://www.intel.de/content/www/de/de/gaming/extreme-memory-profile-xmp.html) · [AMD zu EXPO und Speicherkompatibilität](https://www.amd.com/de/products/processors/ryzen-compatible-memory.html)

### Grafikkarte und VRAM

Die Grafikkarte wird besonders wichtig bei hoher interner Auflösung, Kantenglättung, AO, beleuchteten Nachtszenen und aktiven Kameras. Ein Wechsel von 1.920 × 1.080 auf 2.560 × 1.440 bedeutet rund **78 % mehr Pixel** bei gleichem Sampling. Der Wechsel auf 3.840 × 2.160 vervierfacht die Pixelzahl gegenüber Full HD.

**Vor einer GPU-Entscheidung** vergleiche die gewünschte Bildqualität mit 75 % Sampling. Stelle danach das ursprüngliche Sampling wieder her und reduziere nur FSAA. Bleiben die FPS trotz deutlich weniger Pixelarbeit fast gleich, wird eine schnellere GPU in dieser Szene vermutlich wenig helfen. Beim Gegenversuch in einem beleuchteten Cockpit kann das Ergebnis anders ausfallen.

Prüfe bei hochauflösenden Ausrüstungspaketen den **dedizierten** und **gemeinsam genutzten** GPU-Speicher. Ein voller Balken kann auch Reservierungen enthalten. Aussagekräftiger ist ein reproduzierbarer Zusammenhang zwischen starken Schwenks, plötzlich steigender Nutzung gemeinsamen Speichers, Hängern und Besserung nach Reduktion der Texturqualität. Bei integrierten GPUs ist gemeinsam genutzter Arbeitsspeicher regulärer Bestandteil der Grafiklösung.

### SSD, Kühlung und Stromversorgung

- **HDD → SSD** ist bei langen Ladezeiten und Nachladerucklern der naheliegende Schritt. Auch die Workshop-Daten unter `steamapps\workshop\content\107410` und lokale Modordner prüfen. Beim Verschieben die Steam-Speicherverwaltung verwenden.
- **SATA-SSD → NVMe** kann Ladezeiten weiter verändern. Ein verlässlicher großer FPS-Gewinn in einer bereits geladenen CPU-limitierten Szene lässt sich daraus nicht ableiten.
- **Kühlung und stabiler Takt** sind für lange Einsätze besonders relevant. Prüfe Leistung im aufgewärmten Zustand. Leg für CPU und GPU die spezifischen Herstellergrenzen zugrunde.
- **Netzteil und Mainboard** müssen das System stabil versorgen. Ein größer dimensioniertes Netzteil allein beschleunigt ein bereits stabil laufendes System nicht.

**Offizieller Bezugspunkt.** Die [aktuelle Steam-Seite von Arma 3](https://store.steampowered.com/app/107410/Arma_3/) nennt für Windows als Empfehlung einen Core i7-7700K oder Ryzen 3 3300X, 16 GB RAM, eine GTX 1060 oder RX 580 mit 6 GB VRAM oder besser, DirectX 11 und 80 GB freien SSD-Speicher. Der Platzbedarf eurer Workshop-Pakete kommt hinzu. Diese Angaben enthalten keine Zusage für eine bestimmte Bildrate mit umfangreichen Mods.

## 10 Multiplayer und Mods

### Was der Server beeinflusst

**Client-FPS** messen, wie viele Bilder dein Rechner erzeugt. **Server-FPS** beschreiben die Simulationsschritte des Servers. Die beiden Werte können weit auseinanderliegen. Ein Server mit 25 Simulationsschritten pro Sekunde setzt den Spielern kein automatisches 25-FPS-Limit. Allerdings kann dieselbe große Zahl an Einheiten den Server bei der Simulation und die Clients bei Darstellung und Verarbeitung belasten.

Wenn du dich flüssig umsehen kannst, während Fahrzeuge springen oder KI ungewöhnlich spät reagiert, prüft zuerst Verbindung und Server. Stockt bereits die eigene Kamerabewegung und springt gleichzeitig die Framezeit nach oben, liegt zusätzlich ein lokales Darstellungs- oder Verarbeitungsproblem vor.

```mermaid
flowchart TD
    A["Einbruch im Einsatz"] --> B{"Lokale Framezeit steigt?"}
    B -->|Ja| C{"Auch in lokaler Testszene?"}
    B -->|Nein| D{"Mehrere Spieler zeitgleich?"}
    C -->|Ja| E["Sampling, Sichtweite und Mods testen"]
    C -->|Nein| F["Missionsereignis mit Uhrzeit abgleichen"]
    D -->|Ja| G["Server-FPS und Netzwerk prüfen"]
    D -->|Nein| H["Eigene Verbindung und Upload prüfen"]
    F --> G
```

### Ein gemeinsamer EUDEF-Vergleich

1. **Spieler** laden das vollständige EUDEF-Preset und starten die leere Referenzmission aus Abschnitt 2 lokal auf Drakovac. Jeder notiert am vereinbarten Standort mit derselben Blickrichtung die eigenen Ausgangswerte.
2. **Spielleitung** startet die gleiche Referenzmission auf dem Dedicated Server. Alle vergleichen die wirksamen Sichtweiten, Wetter, Ausrüstung und Perspektive mit dem lokalen Lauf. Haltet die Spielerzahl während der Messung konstant.
3. **Testteam** wiederholt den Durchlauf mit der KI-Variante aus Abschnitt 2. Prüft danach die Einsatzmission. Liegt sie auf einer anderen Karte, erstellt die leere Vergleichsszene direkt dort, zum Beispiel auf Rosche, Anizay oder Sa’hatra. Verwendet für beide Szenen dieselbe Position.
4. **Zeus** löst das verdächtige Ereignis zum vereinbarten Zeitpunkt aus, etwa die Landung eines Hubschraubers. Nutzt den im Repack enthaltenen [Zeus Framerate Monitor Rework](https://steamcommunity.com/sharedfiles/filedetails/?id=3707546641), sofern verfügbar. Damit erkennt ihr, welche Spieler gleichzeitig FPS verlieren. Kurze Einzelhänger prüft jeder zusätzlich in seiner lokalen Framezeitaufzeichnung.
5. **Angemeldeter Admin** erfasst parallel im Spielchat mit `#monitor 5` die Serverwerte alle fünf Sekunden. `#monitor 0` beendet die Ausgabe. Bei kurzen Aussetzern für einen begrenzten Zeitraum `#monitor 1` verwenden. Zeitstempel mit den Client-Aufzeichnungen vergleichen.
6. **Testteam** ändert in einer Kopie der Mission nur einen Auslöser, etwa die Zahl aktiver KI-Gruppen oder die Zahl gleichzeitig geöffneter Livebilder. Lasst die EUDEF-Repacks vollständig geladen. Auch ein rein clientseitiger Bestandteil kann für die Spieler vorgesehen sein, obwohl er auf dem Server fehlt.

**Einordnung.** Für einen standardmäßig auf 50 Simulationsschritte pro Sekunde begrenzten Dedicated Server nennt die Dokumentation anhaltende Werte unter etwa 20 als Überlastungsindiz. Das ist ein grober Richtwert. Prüfe das tatsächlich gesetzte Limit, die Spielerzahl und den Verlauf. Ein leerer Server kann absichtlich langsamer laufen. Ein einzelner Tiefpunkt beim Beitritt ist anders zu bewerten als zehn Minuten niedrige Simulationsrate während des Gefechts.

[Serverbefehle](https://wiki.arma3.io/topics/Multiplayer_Server_Commands.html) · [Serverdiagnose und Richtwerte](https://wiki.arma3.io/topics/Basic_Server_Config_File.html) · [Konfigurierbare Bildratenlimits](https://wiki.arma3.io/topics/Startup_Parameters.html) · [Verteilung der Simulationsarbeit](https://wiki.arma3.io/topics/Multiplayer_Scripting.html)

### Fehlersuche mit dem EUDEF-Modset

**Grundlage** sind der Launcher-Export `EUDEF SPIELEN.html` und die Repack-Liste `eudef_mods.txt` im Ordner `mods`. Die HTML-Datei nennt die einzeln geladenen Mods und EUDEF-Pakete. Die TXT-Datei schlüsselt deren Inhalte auf. Als entfernt oder vorläufig herausgenommen markierte Einträge sind hier ausgenommen.

Die Tabelle nennt passende **Prüfkandidaten** für jedes Symptom. Ob eine Funktion in der konkreten Mission aktiv ist und wie viel Leistung sie kostet, müsst ihr in der Szene prüfen. Die verlinkten Workshop-Seiten erklären die Originalfunktionen. Ihr braucht die enthaltenen Mods für den Test nicht zusätzlich zu abonnieren.

| Symptom | EUDEF-Komponenten und Einstellungen | So grenzt ihr es ein |
|---|---|---|
| FPS fallen beim Einsteigen, Zoomen oder Wechsel zur Drohne | Dom's View Distance Mod, ACE View Distance, PiP | Vor und nach dem Wechsel Sichtweiten aus Abschnitt 3 ablesen. Erst mit festen Entfernungen vergleichen, dann die Kameraansichten getrennt zuschalten. |
| Einbrüche bei Explosionen, Einschlägen oder Rauch | Aaren's Blast Effects, Some Effects Rework – Impacts, Enhanced missile smoke + light, ACE-Option „particles“ | Wiederholt dasselbe Ereignis aus fester Entfernung. Vergleicht zuerst die Partikelstufen. Testet danach getrennt einen Einschlag auf freiem Feld und einen an einem Gebäude. |
| Einbruch beim Öffnen von Tablet oder Livebild | cTab 1erGTD, ATAK Enhancements by Iceman, Better CAS Environment | Vergleicht nacheinander Gerät geschlossen, Karte geöffnet, Livebild und Wärmebild mit Personenerkennung. Die [BCE-Dokumentation](https://steamcommunity.com/sharedfiles/filedetails/?id=2853828143) weist bei der Personenerkennung auf zusätzliche Last hin. |
| Probleme bei Nacht oder Leuchtmitteln | ITN – Illuminate The Night, BettIR NVG, Brighter Flares, Splendid Lighting Plus | Schaltet jeweils eine Lichtquelle hinzu. Prüft die dynamischen Lichter getrennt von Bloom und Nachtsicht. |
| Aussetzer bei vielen Schüssen und Explosionen | JSRS Soundmod [EuDef] mit Sonus und JSRS SOUNDMOD 2025, Echoes of War – Sound Upgrade, Partikeleffekte | Vergleicht eine feste Schussfolge mit und ohne sichtbare Einschläge. Prüft danach getrennt die Partikelqualität. Die Beobachtung allein belegt noch keine Audio-Ursache. |
| Im Gefecht sinkt gleichzeitig die Serverleistung | KI Mods [EuDef], darunter LAMBS_Danger.fsm, LAMBS_Suppression und LAMBS_Turrets | Haltet Spielerzahl, Fahrzeuge und Ausrüstung gleich. Ändert nur die Zahl der aktiven KI-Gruppen. Vergleicht Server-FPS und Spielerwerte zum gleichen Zeitpunkt. |
| Nur an bestimmten Orten brechen die FPS ein | Karten [EuDef], CUP Terrains, platzierte Gebäude, Innenräume und Dekoration | Vergleicht an derselben Position auf Drakovac oder Rosche die leere Karte mit der ausgebauten Mission. Blick auf die Häuser und ins freie Gelände getrennt messen. |
| Leistung nimmt im Missionsverlauf ab | Zurückbleibende Fahrzeuge, Wracks, Objekte, aktive Skripte, Speicher | Zum selben Ausgangspunkt zurückkehren. Zahl aktiver Einheiten und Objekte, RAM, VRAM, Temperaturen und neue RPT-Fehler mit dem Missionsbeginn vergleichen. |

### Maßnahmen für Missionsbauer

- **KI außerhalb des Geschehens** mit [dynamischer Simulation](https://wiki.arma3.io/topics/Dynamic_Simulation.html) nur dort pausieren, wo keine durchlaufende Bewegung oder Fernwirkung nötig ist. Verlegungen, Patrouillen und Anflüge anschließend testen.
- **Dekorationen** bei ausreichender Funktionalität als [Simple Objects](https://wiki.arma3.io/topics/Simple_Objects.html) anlegen. Ein sichtbares vereinfachtes Objekt verursacht weiterhin Renderarbeit. Türen, Zerstörbarkeit und Interaktionen an den tatsächlich verwendeten Modellen prüfen.
- **Bereinigung** von Leichen, Wracks und liegengelassener Ausrüstung auf die Missionsregeln abstimmen. Noch benötigte Objekte und laufende Interaktionen ausnehmen.
- **Lokale Skripte** auf häufige Schleifen, aufwendige Kartensymbole, dauernde Umgebungssuchen und mehrfach angelegte Eventhandler prüfen. Treten Hänger nach jedem Respawn häufiger auf, untersuche wiederholte Initialisierung.
- **Große Spawns** in einer Testkopie zeitlich verteilen. Beobachte, ob sich einzelne lange Hänger verkürzen und wie sich die Dauerlast anschließend entwickelt.
- **Headless Client** erst bei nachgewiesener KI-Last und geeigneter Missionslogik erproben. Er kann die Berechnung übertragener KI übernehmen. Die Spieler müssen sichtbare Einheiten weiterhin darstellen.
- **Netzwerkparameter** nur auf Basis einer separaten Netzwerkdiagnose ändern. `MaxMsgSend` und Bandbreitenwerte ersetzen keinen GPU- oder Skripttest.

[Bohemia Community Wiki zur Missionsoptimierung](https://wiki.arma3.io/topics/Mission_Optimisation.html) · [Headless Client](https://wiki.arma3.io/topics/Headless_Client.html) · [Bohemia zur KI- und Skriptlast](https://dev.arma3.com/post/oprep-performance-optimizations-in-220)

## 11 Messprotokoll

**Vor der nächsten Mission abhaken**

- [ ] Einstellungen gesichert und Startoptionen auf manuelle Eingriffe geprüft.
- [ ] Arma und benötigte Modordner liegen auf einer SSD.
- [ ] Richtige GPU, Auflösung und Monitorfrequenz bestätigt.
- [ ] Nur ein Messwerkzeug und höchstens eine gewünschte Aufnahme aktiv.
- [ ] Sichtwerte nach Einstieg, Zoom und Respawn geprüft.
- [ ] Benötigte Spiegel, Kameras, Optiken und Beleuchtung funktionieren.
- [ ] TeamSpeak und ACRE2 funktionieren mit dem verwendeten Preset.
- [ ] Einen längeren Test ohne neue Abstürze, Funkabbrüche oder Grafikfehler abgeschlossen.

**Kopiervorlage für den Leistungsvergleich**

| Messung | A – vorher | B – nachher |
|---|---|---|
| Datum, Spielversion, Build und Steam-Zweig | | |
| CPU, GPU, VRAM, RAM, Speicherdatenrate | | |
| Windows-Version und Grafiktreiber | | |
| Karte, Ort, Blickrichtung, Wetter und Uhrzeit | | |
| EUDEF-Mission, Karte, Spielerzahl und Sitz | | |
| Sichtweitenkategorie, Zoom-Erhöhung und aktive ACE-Vorgaben | | |
| Auflösung, Sampling, FSAA, AO und PiP | | |
| Gesamt-, Objekt-, Schatten- und PiP-Sicht | | |
| Veränderte Einstellung | | |
| Durchschnitts-FPS der drei Läufe | | |
| Median der drei FPS-Werte | | |
| P99 in ms oder 1%-Low in FPS, Werkzeug angeben | | |
| GPU-Auslastung, Takte, RAM und VRAM | | |
| Zeitpunkt und Dauer einzelner Hänger | | |
| Server-FPS, Ping und Paketverlust, falls bekannt | | |
| Lesbarkeit, Bedienung und Stabilität | | |

**Kurze Meldung für Discord**

```text
Arma-Build / Branch / EUDEF-Preset und Stand der Repacks
CPU / GPU / RAM / Auflösung
Mission / Karte / Uhrzeit / Rolle oder Sitz
Auslöser und Dauer des Problems
FPS vorher / währenddessen / danach
Gesamtsicht / Objektsicht / PiP
GPU-Last / auffällige Speicher- oder Taktwerte
Weitere Spieler zeitgleich betroffen?
Schon einzeln getestet und Ergebnis
```

Bei reproduzierbaren Fehlern hilft ein kurzer, bereinigter RPT-Ausschnitt zum passenden Zeitpunkt. `diag_fps` mittelt nur über die letzten 16 Bilder. Ein einzelner Konsolenwert kann einen langen Verlauf nicht beschreiben. [Dokumentation zu diag_fps](https://wiki.arma3.io/commands/diag_fps.html)

## 12 Einordnung der Forschung

**Versionsstand.** Grundlage sind die [offiziellen Hauptversionsmeldungen](https://dev.arma3.com/), das [Update 2.22 vom 11. August 2026](https://dev.arma3.com/post/spotrep-00120), der [Hotfix vom 26. August](https://dev.arma3.com/post/spotrep-00121), das [Mini-Update vom 30. September](https://dev.arma3.com/post/spotrep-00122) und das am Recherchetag verfügbare Profiling-Protokoll bis zum 17. Dezember 2026. Bei einem späteren Build zuerst die Änderungsnotizen abgleichen.

**Was belastbar ist.** Bohemias technische Berichte und Versionshinweise beschreiben Änderungen an der Engine. Die hier verlinkte Fassung des Bohemia Community Wiki auf wiki.arma3.io ist ein lesbarer Spiegel der Community-Dokumentation. Bei Abweichungen haben neuere, konkrete Versionshinweise Vorrang. Microsoft und die Treiberhersteller erklären die Funktionsweise ihrer Optionen. Eine dokumentierte Funktion verspricht noch keinen FPS-Gewinn in Arma.

**Wo die Messwerte Grenzen haben.** Für Arma 3 2.22 mit dem vollständigen EUDEF-Modset einschließlich der Repacks habe ich keine Messreihe gefunden, die sämtliche Grafikoptionen abdeckt. Die folgenden externen Tests dienen zur Einordnung der Technik. Die Zahlen lassen sich nicht direkt auf eure Einsätze übertragen.

| Quelle und Test | Beobachtung | Sinnvolle Übertragung |
|---|---|---|
| [Bohemia, Technikbericht zu 2.20](https://dev.arma3.com/post/oprep-performance-optimizations-in-220) | Im eigenen YAAB-Vergleich wurden die Framezeiten gleichmäßiger. Der mittlere FPS-Zuwachs fiel kleiner aus. | Bei einem Build-Wechsel die langsamen Bilder mitbewerten. |
| [GameStar, Grafikvergleich 2013](https://www.gamestar.de/artikel/arma-3-im-technik-check-systemanforderungen-und-grafikvergleich%2C3027937%2Cseite2.html) | Auf dem damaligen Testsystem brachten geringere Objektdetails etwa 10 % und abgeschaltete Schatten bis zu 20 % mehr FPS. | Historische Größenordnung. Die Schattentechnik wurde seitdem geändert. Der [Sichtweitenvergleich mit Bildern](https://www.gamestar.de/artikel/arma-3-im-technik-check-systemanforderungen-und-grafikvergleich%2C3027937%2Cseite4.html) zeigt den optischen Unterschied. |
| [Steam-Community, Einzeltest 2015](https://steamcommunity.com/app/107410/discussions/14/618460111798179332/) | Dynamische Lichter hatten in der Tagszene kaum Einfluss. Nachts kostete die höchste Stufe im Test bis zu 10 FPS gegenüber niedrig. | Licht nachts prüfen. Der absolute Wert ist weder auf heutige GPUs noch andere Karten übertragbar. |
| [PCGH-Community, Arma-3-Benchmarks](https://extreme.pcgameshardware.de/threads/community-benchmarks-arma-3.620527/) und [YAAB-Autor](https://steamcommunity.com/sharedfiles/filedetails/?id=375092418) | KI und unterschiedliche Szenen erschweren den Vergleich kleiner Messunterschiede. | Gleiche Szene, mehrere Läufe und eine Gegenprobe verwenden. |

**Eigene Vorschläge** sind die Startprofile, Entfernungen, Reihenfolge der Tests und qualitativen Laststufen. Es wurden für diese Recherche keine eigenen Ingame-Benchmarks auf einem EUDEF-Rechner durchgeführt. Übernimm eine Änderung dauerhaft, wenn sie in der relevanten Szene wiederholt hilft und die benötigten Funktionen erhalten bleiben.
