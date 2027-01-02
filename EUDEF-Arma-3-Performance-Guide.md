# EUDEF · Arma 3 Performance-Guide

**Windows · Arma 3 2.22.154258 · EUDEF-Modset · 2. Januar 2027**

| Wo die FPS einbrechen | Erste Änderung | Warum gerade diese Stufe? |
|---|---|---|
| GPU-Limit, native Auflösung | FSAA 8× → 4×, anschließend 4× → 2× | Jeder Schritt halbiert die Zahl der Multisampling-Samples pro Pixel. |
| GPU-Limit mit AO | HBAO+ → Aus als Gegenprobe | Leicht und Medium verwenden denselben Radius und Filter. Vor allem die Schattierung ändert sich. |
| Dichte Bebauung, GPU hat Reserven | Objektsicht 2.400 → 1.500 m | Der potenziell sichtbare Flächenausschnitt schrumpft um 61 %. Die Geländesicht bleibt erhalten. |
| Wald bei tief stehender Sonne | Schatten Sehr hoch → Hoch | Gleiche Shaderstufe und vier Kaskaden, aber 75 % weniger Texel pro Schattenkarte. |
| Nacht, viele Fahrzeuge und Lampen | Dynamische Lichter Ultra → Sehr hoch | Im untersuchten ITN-Repack fällt die Obergrenze von 256 auf 12 Lichtquellen. |
| Cockpit, Spiegel, Videofeed | PiP Sehr hoch → Hoch | Der Auflösungswert sinkt von 1.024 auf 512. Hoch → Standard lässt ihn bei 512. |
| Rauch und Explosionen | Partikel Hoch → Standard | Im EUDEF-Repack sinkt die konfigurierte maximale Rauchdistanz von 3.000 auf 1.400 m. |

**Lesart** · Die Tabellen trennen **gemessene FPS-Differenzen** von **technischen Größen** wie Pixelzahl, Filterradius und Lichtlimit. Die FPS-Reihen von 2015 zeigen die damaligen Unterschiede pro Stufe. Für Arma 3 2.22 mit dem EUDEF-Modset fehlen vergleichbare Messreihen. [Abschnitt 8](#8-messung) liefert dafür einen lokalen Vergleich in FPS, Prozent und Millisekunden.

[AO](#1-umgebungsverdeckung) · [Kantenglättung und Sampling](#2-kantenglättung-und-sampling) · [Schatten, Licht und Partikel](#3-schatten-licht-und-partikel) · [PiP](#4-bild-in-bild) · [Sichtweite und Detailgrad](#5-sichtweite-und-detailgrad) · [Bildausgabe und Effekte](#6-bildausgabe-und-effekte) · [Profile](#7-grafikprofile) · [Messung](#8-messung) · [Startparameter und Profiling](#9-startparameter-und-profiling) · [Windows und Apps](#10-windows-und-apps) · [Hardware](#11-hardware) · [EUDEF und Multiplayer](#12-eudef-und-multiplayer) · [Datenbasis](#13-datenbasis)

## 1 Umgebungsverdeckung

**Bei GPU-Limit zuerst HBAO+ ganz abschalten.** Medium → Leicht reduziert vor allem die Abdunklung. Wer Kontaktschatten behalten will, kann HBAO+ Medium direkt mit HDAO Niedrig vergleichen.

Im deutschen Menü heißt der Regler je nach Anzeige **SSAO**. Auswählbar sind Aus sowie je drei Varianten von HDAO und HBAO+. Beim Wechsel zwischen den Verfahren startet ein anderer Renderpfad. „Leicht“ bei HBAO+ ist deshalb kein Leistungsäquivalent zu „Niedrig“ bei HDAO.

| Menüoption | Effekt und technischer Unterschied | Auswirkung auf die Bildrate |
|---|---|---|
| **Deaktiviert** | Keine zusätzliche Umgebungsverdeckung. Reguläre Schatten bleiben aktiv. | Referenz, 0 FPS Differenz. |
| **HDAO Niedrig** | Erste aktive HDAO-Stufe. Abdunklung an Kanten und Kontaktflächen. | Historischer Einzeltest **−4 FPS** gegen Aus. |
| **HDAO Standard** | Zweite HDAO-Stufe. | Im selben Test **−5 FPS** gegen Aus, also 1 FPS weniger als bei Niedrig. |
| **HDAO Hoch** | Höchste HDAO-Stufe. | Im selben Test **−9 FPS** gegen Aus. Hoch → Standard brachte dort 4 FPS zurück. |
| **HBAO+ Leicht** | Radius 1,0 m. Gewichtung für feine und großflächige Verschattung 0,10 / 0,50. | Gleicher dokumentierter Filterradius wie Medium. Kein belegter FPS-Vorteil gegenüber Medium. |
| **HBAO+ Medium** | Radius 1,0 m. Gewichtung 0,30 / 0,75. Identischer Weichzeichner wie Leicht. | Gegenüber Leicht voraussichtlich sehr ähnliche GPU-Zeit. Die dokumentierten Unterschiede betreffen nur die Gewichtung. |
| **HBAO+ Stark** | Radius 1,2 m. Gewichtung 0,50 / 1,00. Gleicher Weichzeichner wie bei den beiden anderen Stufen. | Größerer Wirkungsradius. Kein belegter proportionaler Kostenanstieg und keine belastbare FPS-Differenz zu Medium. |

**Was sich daraus ableiten lässt.** Bei HBAO+ ändern die Stufen vor allem, wie dunkel feine Fugen und größere Flächen unter Fahrzeugen wirken. Zwischen Leicht und Medium steigen weder Radius noch Filterbreite. Stark erhöht den Wirkungsradius um 20 %. Eine erhöhte Zahl an Samples ist in den dokumentierten Profilen nicht ausgewiesen. Für mehr FPS ist **HBAO+ gegen Aus** der aussagekräftige Vergleich. Ob HDAO Niedrig auf derselben GPU schneller ist, lässt sich aus den Parametern nicht ablesen.

**Einordnung der drei HDAO-Werte.** Der [Test von CastledCard vom 23. April 2015](https://steamcommunity.com/app/107410/discussions/14/618460111798179332/) nennt die damaligen AO-Stufen Niedrig, Standard und Hoch. Bohemia hatte [SSAO in 1.32 durch HDAO ersetzt](https://dev.arma3.com/post/spotrep-00034). [HBAO+ kam erst mit 1.56 hinzu](https://dev.arma3.com/post/spotrep-00052). Die Zuordnung ergibt sich aus dem Versionszeitraum. Der Test liefert keine vergleichbaren HBAO+-Werte und keine belastbare Hochrechnung auf heutige GPUs. Die aktuellen HBAO+-Parameter stammen aus den [dokumentierten Arma-Voreinstellungen](https://wiki.arma3.io/topics/Post_Process_Effects.html#hbaoplus).

**Für Zahlen auf der eigenen GPU** steht in [Abschnitt 8](#8-messung) eine Messung direkt in der Eden-Vorschau. Sie zeigt pro Stufe die Abweichung von der Referenz in FPS, Prozent und Millisekunden an.

## 2 Kantenglättung und Sampling

### Sampling

Die interne 3D-Auflösung skaliert auf beiden Achsen. Maßgeblich für die Pixelarbeit ist `(Sampling / 100)²`. HUD und Menüs behalten bei unveränderter Ausgabeauflösung ihre Auflösung.

| Sampling | Pixelmenge relativ zu nativ | Änderung zu 100 % | 3D-Auflösung bei 2.560 × 1.440, gerundet |
|---:|---:|---:|---:|
| 50 % | 0,25× | −75 % | 1.280 × 720 |
| 67 % | 0,45× | −55 % | 1.715 × 965 |
| 75 % | 0,56× | −44 % | 1.920 × 1.080 |
| 83 % | 0,69× | −31 % | 2.125 × 1.195 |
| 88 % | 0,77× | −23 % | 2.253 × 1.267 |
| **100 %** | **1,00×** | **0 %** | **2.560 × 1.440** |
| 114 % | 1,30× | +30 % | 2.918 × 1.642 |
| 125 % | 1,56× | +56 % | 3.200 × 1.800 |
| 133 % | 1,77× | +77 % | 3.405 × 1.915 |
| 150 % | 2,25× | +125 % | 3.840 × 2.160 |
| 200 % | 4,00× | +300 % | 5.120 × 2.880 |

Rechenbeispiele für den Regler. Die Engine kann auf andere interne Maße runden. Für GPU-Probleme zuerst Werte oberhalb 100 % zurücknehmen. Unterhalb von 100 % verlieren dünne Leitungen, entfernte Konturen und Visierdetails sichtbar an Schärfe. Bleibt ein Wechsel von 100 auf 75 % trotz offenem FPS-Limit wirkungslos, lohnt weitere Reduktion in dieser Szene selten.

### FSAA

| Stufe | Samples pro Pixel | Samples bei 1440p und 100 % pro voll belegtem Multisample-Puffer | Bewertung |
|---|---:|---:|---|
| Deaktiviert | 1 | 3,69 Mio. | Geringster Speicher- und Bandbreitenbedarf. AToC entfällt. |
| 2× | 2 | 7,37 Mio. | Erster Glättungsschritt, guter Ausgangspunkt für 1440p. |
| 4× | 4 | 14,75 Mio. | Doppelte Samplezahl gegenüber 2×. Ruhigere Geometriekanten, vor allem an Masten und Geländern. |
| 8× | 8 | 29,49 Mio. | Nochmals doppelt so viele Samples. Bei knapper GPU-Zeit zuerst auf 4× reduzieren. |

**Kombinationseffekt.** 150 % Sampling mit FSAA 4× ergibt neunmal so viele Samplepositionen je Multisample-Puffer wie 100 % ohne FSAA. Die gesamte Shaderarbeit verneunfacht sich dadurch nicht. Für einen isolierten FSAA-Vergleich AToC vorher deaktivieren.

**Messgrenze bei FSAA** · Im [Einzeltest 2015](https://steamcommunity.com/app/107410/discussions/14/618460111798179332/) lagen 2× und 4× jeweils 3 FPS unter Aus. Das widersprüchliche Ergebnis für 8× erlaubt keine Rangfolge. Ein Test im CPU-Limit kann trotz deutlich größerer Puffer fast identische FPS liefern.

### AToC

Alpha to Coverage nutzt die FSAA-Samples an transparent ausgeschnittenen Texturen. In den aktiven Profilen ist außerdem das interne Flag `other` gesetzt. Die Auswahl der Baumgruppe bestimmt, welche Vegetationsmaterialien zusätzlich erfasst werden.

| Menüoption | Betroffene Vegetation | Wo zusätzliche Last entsteht |
|---|---|---|
| Deaktiviert | Keine | Referenz |
| Gras | Gras | Bodennähe und dichter Nahbewuchs |
| Arma 2-Bäume | Erste Baumgruppe | Nur dort relevant, wo entsprechende Materialien vorkommen |
| Arma 2-Bäume + Gras | Erste Gruppe und Gras | Zusätzlich Nahbewuchs |
| Arrowhead-Bäume | Zweite Baumgruppe | Kann auf einer anderen Karte stärker oder schwächer wirken als die erste Gruppe |
| Arrowhead-Bäume + Gras | Zweite Gruppe und Gras | Zusätzlich Nahbewuchs |
| Alle Bäume | Beide Baumgruppen | Größte Abdeckung der Baumkronen, Gras bleibt aus |
| Alle Bäume + Gras | Beide Gruppen und Gras | Größte Materialabdeckung. Im Wald zuerst Gras abwählen. |

Die Optionen sind Materialmasken. Eine allgemeine FPS-Rangfolge zwischen beiden Baumgruppen wäre irreführend. Im historischen Einzeltest war für keine Variante ein Unterschied in ganzen FPS sichtbar. Für Waldränder mit viel Vegetation ist das kein Nullkostenbeleg.

Im [Einzeltest 2015](https://steamcommunity.com/app/107410/discussions/14/618460111798179332/) lagen alle sieben AToC-Varianten auf dem Niveau von Aus. Für einen aussagekräftigen Vergleich die Kamera auf Baumkronen vor hellem Himmel richten und die FSAA-Stufe konstant halten.

### PPAA

Ein Filter über das fertige Bild. Bei vergleichbarer Auflösung ist der Einstieg meist günstiger als hohe FSAA-Stufen. Ein im Menü höherer Qualitätswert entspricht keinem festen Vielfachen der Laufzeit.

| Stufe | Technische Stufe | Bildwirkung und Entscheidung |
|---|---:|---|
| Deaktiviert | – | Ohne zusätzlichen Filter. Vergleichsbasis für FSAA. |
| FXAA Standard | 0 | Einstieg für knappe GPU-Reserve. Kontrastkanten können weicher werden. |
| FXAA Hoch | 1 | Erster Qualitätsschritt innerhalb von FXAA. |
| FXAA Sehr hoch | 2 | Bei noch sichtbaren Treppenkanten mit Hoch vergleichen. |
| FXAA Ultra | 3 | Höchste FXAA-Stufe. Bei zu weichen Details zu CMAA oder SMAA wechseln. |
| SMAA Standard | 0 | Einstieg mit musterbasierter Kantenerkennung. |
| SMAA Hoch | 1 | Vergleichsstufe für dünne diagonale Strukturen. |
| SMAA Sehr hoch | 2 | Arma-Vorgabe im Gesamtprofil Ultra. |
| SMAA Ultra | 3 | Höchste SMAA-Stufe. Arma-Vorgabe im Gesamtprofil Extrem. |
| CMAA | Einzelstufe | DX11. Für scharfe Instrumente mit FXAA Standard vergleichen. |

Der [Einzeltest von 2015](https://steamcommunity.com/app/107410/discussions/14/618460111798179332/) meldet für jede aufgeführte PPAA-Variante **0 FPS Differenz** bei der damaligen Messauflösung. Eine Rangfolge in Millisekunden lässt sich daraus nicht ableiten. Im GPU-Limit lohnt sich der Vergleich **FSAA 4× gegen FSAA 2× mit CMAA** eher als der Wechsel zwischen zwei benachbarten PPAA-Stufen.

### Anisotrope Filterung

| Deaktiviert | Niedrig | Standard | Hoch | Sehr hoch | Ultra |
|---:|---:|---:|---:|---:|---:|
| Aus | 2× | 4× | 8× | 12× | 16× |

Der Wert begrenzt die Anisotropie bei schräg betrachteten Oberflächen. Auf Straßen und Landebahnen ist der Unterschied zwischen Aus und 8× deutlich sichtbarer als zwischen 12× und 16×. **16× beibehalten**, bei knapper Speicherbandbreite 8× gegenprüfen. Die tatsächliche Filterarbeit hängt vom Blickwinkel ab.

[Bohemia zu CMAA](https://dev.arma3.com/post/sitrep-00084) · [Bekannte Probleme mit Vegetation und AToC](https://dev.arma3.com/known-issues) · [Historischer Vergleich der Filterstufen](https://steamcommunity.com/app/107410/discussions/14/618460111798179332/)

## 3 Schatten, Licht und Partikel

### Schattenqualität

Kaskaden teilen den sichtbaren Bereich nach Entfernung auf. Mehr Kaskaden können zusätzliche Geometriearbeit verursachen. Die nominelle Texelzahl unten ist `Kantenlänge² × Kaskaden` nach Konfiguration. Atlasbelegung, Culling und reale GPU-Zeit können davon abweichen.

| Stufe | Schattenkarte | Kaskaden | Shaderstufe | Nominale Texel | Änderung zur Vorstufe |
|---|---:|---:|---:|---:|---|
| Deaktiviert | – | 0 | – | 0 | Schattendarstellung entfällt |
| Niedrig | 1.024² | 2 | 0 | 2,10 Mio. | Erster aktiver Schattenpass |
| Standard | 1.024² | 3 | 1 | 3,15 Mio. | +50 % Texel und höhere Shaderstufe |
| **Hoch** | **1.024²** | **4** | **2** | **4,19 Mio.** | **+33 % Texel und höhere Shaderstufe** |
| Sehr hoch | 2.048² | 4 | 2 | 16,78 Mio. | 4× Texel bei gleicher Shaderstufe |
| Ultra | 2.048² | 4 | 3 | 16,78 Mio. | Unveränderte Auflösung, höhere Shaderstufe |
| Extrem | 4.096² | 8 | 3 | 134,22 Mio. | 8× Texel und doppelte Kaskadenzahl |

**Größte Einsparungen bei der Texelzahl** · Extrem → Ultra und Sehr hoch → Hoch. Ultra → Sehr hoch verändert nur die konfigurierte Shaderqualität. Bei vielen Bäumen zusätzlich die **Schattensicht** von 150 auf 75 m reduzieren, bevor die Schatten vollständig entfallen. Die alte Empfehlung „Niedrig läuft auf der CPU, Hoch auf der GPU“ ist seit dem [Austausch der niedrigsten Schattenstufe](https://dev.arma3.com/post/spotrep-00052) überholt.

**Historischer Vergleich** · Gegenüber Aus kosteten die damaligen Schattenstufen im [Einzeltest 2015](https://steamcommunity.com/app/107410/discussions/14/618460111798179332/) 5 FPS auf Niedrig, je 7 FPS auf Standard und Hoch und je 8 FPS auf Sehr hoch und Ultra. Besonders die unterste Stufe ist durch den späteren Wechsel der Schattentechnik mit 2.22 nur eingeschränkt vergleichbar.

### Dynamische Lichter

Der ITN-Bestandteil `gjb_itn_core.pbo` überschreibt **VeryHigh**. Diese interne Klasse heißt im deutschen Menü **Ultra**. Die später ergänzte Klasse **Extreme** hat einen eigenen Wert.

| Menü | Basisspiel | EUDEF mit ITN | Konsequenz für Nachteinsätze |
|---|---:|---:|---|
| Niedrig | 4 | 4 | Schon wenige Fahrzeuge können das Limit erreichen. |
| Standard | 6 | 6 | Zwei zusätzliche Lichtquellen gegenüber Niedrig. |
| Hoch | 8 | 8 | Ausgangspunkt für kleinere Gruppen. |
| **Sehr hoch** | **12** | **12** | Empfehlung für Nachtmissionen mit mehreren Fahrzeugen. |
| Ultra | 32 | **256** | 21,3-faches Limit gegenüber Sehr hoch. Größtes Potenzial für Lastspitzen bei vielen gleichzeitig wirksamen Lichtern. |
| Extrem | 32 | **32** | Ein Achtel des ITN-Ultra-Limits. Bei zu vielen ausblendenden Lichtern auf Sehr hoch die sinnvolle Zwischenstufe. |

Bei sechs wirksamen Lichtern bringt eine Absenkung von 256 auf 32 allein keinen Vorteil durch das Limit. Bei 40 potenziellen Lichtern können gegenüber Ultra höchstens acht davon zusätzlich entfallen. Wie stark das die GPU entlastet, hängt von Reichweite, Überlappung und beleuchteter Bildschirmfläche ab. Das zusammengeführte Laufzeitlimit lässt sich über `getVideoOptions get "dynLightsCount"` kontrollieren.

**Nachtszene im [Einzeltest 2015](https://steamcommunity.com/app/107410/discussions/14/618460111798179332/)** · Gegenüber Niedrig ergaben sich für Standard 0, Hoch −1, Sehr hoch −5 und Ultra −10 FPS. Schon mit einem anderen Grafikprofil kostete Ultra dort nur 5 FPS. Das heutige ITN-Limit von 256 wurde in diesem Test nicht untersucht.

### Partikel

Der EUDEF-Repack mit `ANZ_MissileEfxMod.pbo` verändert die Stufen Standard und Hoch. Die Stufe Sehr hoch stammt aus den erweiterten Videooptionen. Eine rein aufsteigende Lastkurve ergibt sich daraus nicht.

| Stufe | Softlimit / Hardlimit | `smokeGenMinDist` / `MaxDist` | `numFullSizeParticles` | Shader hoher Qualität |
|---|---:|---:|---:|---|
| Niedrig | 7.000 / 9.000 | 50 / 200 m | 20 | Aus |
| **Standard** | **10.000 / 12.000** | **100 / 1.400 m** | **40** | **Ein** |
| Hoch | 13.000 / 19.000 | 200 / 3.000 m | 60 | Ein |
| Sehr hoch | 16.000 / 18.000 | 400 / 1.600 m | 120 | Ein |

- **Hoch → Standard** senkt die konfigurierte obere Rauchdistanz um 53 % und die Zahl der Vollauflösungspartikel um ein Drittel. Erste Wahl bei großflächigem Beschuss.
- **Sehr hoch → Hoch** halbiert die Zahl der Vollauflösungspartikel, erhöht aber die obere Rauchdistanz um 87,5 %. Bei Rauch direkt vor der Kamera und weit entfernten Rauchfahnen kann der Wechsel deshalb unterschiedlich ausfallen.
- **Standard → Niedrig** reduziert die obere Rauchdistanz auf ein Siebtel und deaktiviert den höherwertigen Shader. Vor einem Einsatz die Sichtwirkung des Rauchs mit einem zweiten Spieler vergleichen.

Die Distanzparameter betreffen die Raucherzeugung. Sie garantieren keine einheitliche Sichtweite für jeden Effekt. Der Wert 19.000 steht in der Modkonfiguration. Das [Community Wiki](https://wiki.arma3.io/commands/setDropInterval.html) nennt zusätzlich eine feste Engine-Grenze von 18.000 Partikeln. Ob der aktuelle Build die vollen 19.000 nutzt, bleibt offen.

### HDR, Wasser und Wolken

| Option | Stufen im Menü und Konfigurationswerte | Relevanter Unterschied |
|---|---|---|
| HDR | Niedrig **8 Bit**, Standard **16 Bit** | Interne Präzision der Beleuchtung. Bei Nacht zuerst Standard behalten. Der Wechsel verdoppelt die angegebene Präzision, die Bildrate folgt daraus nicht. |
| Wasserreflexionen | Aus **0**, Standard **0,3**, Hoch **0,5**, Sehr hoch **1**, Ultra **1,5** | Spiegelungen im sichtbaren Bild. Über Wasser bei GPU-Limit zuerst Sehr hoch → Hoch oder Aus. Der Qualitätsfaktor ist kein Zeitmultiplikator. |
| Kaustik | Deaktiviert / Aktiviert | Unterwasser-Lichtmuster. An Land kein sinnvoller Ansatz für mehr FPS. |
| Wolken | Niedrig **32**, Standard **48**, Hoch **64**, Sehr hoch **96**, Ultra **128**, Extrem **128** im untersuchten Repack | `expeden.pbo` setzt Extrem von 256 auf 128. Ultra und Extrem teilen damit denselben Qualitätswert. Wirksamer Schritt bei viel Himmel im Bild ist Ultra → Hoch. |

**Wolken und Wasser im [Einzeltest 2015](https://steamcommunity.com/app/107410/discussions/14/618460111798179332/)** · Wolken Standard blieben auf dem Niveau von Niedrig, Hoch und Sehr hoch kosteten je 1 FPS, Ultra 2 FPS. Für HDR Standard wurden bei höherer Grafikqualität 2 FPS Verlust gemeldet, für aktive Kaustik unter Wasser ebenfalls 2 FPS. Die Werte hängen vom Bildausschnitt und von der Beleuchtung ab.

## 4 Bild in Bild

**PiP-Qualität** bestimmt den konfigurierten Auflösungswert der Zusatzbilder. **PiP-Sichtweite** begrenzt den darin dargestellten Raum. Die Regler sind seit [2.06 getrennt](https://dev.arma3.com/post/spotrep-00100). Ein vom Fahrzeug oder Script begrenztes Renderziel kann unter dem eingestellten Wert bleiben.

| Qualität | Konfigurationswert | Relative Fläche bei quadratischer Textur | Konsequenz |
|---|---:|---:|---|
| Deaktiviert | 0 | – | Die betreffenden Spiegel und Monitore verlieren ihr Bild. |
| Niedrig | 512 | 1× | Kleinster aktiver Wert. |
| Standard | 512 | 1× | Kein Auflösungsgewinn gegenüber Niedrig. |
| **Hoch** | **512** | **1×** | Kein Auflösungsvorteil gegenüber Standard. |
| Sehr hoch | 1.024 | 4× | Erster echter Auflösungssprung. |
| Ultra | 2.048 | 16× | Vierfache Fläche gegenüber Sehr hoch. |
| Extrem | 4.096 | 64× | Vierfache Fläche gegenüber Ultra. Nur bei tatsächlich genutzter Auflösung relevant. |

**Warum zuerst Aus gegen Niedrig messen?** Im [Einzeltest 2015](https://steamcommunity.com/app/107410/discussions/14/618460111798179332/) kostete bereits das Einschalten von PiP 18 FPS. Standard kostete 19, Hoch 20, Sehr hoch und Ultra je 21 FPS gegenüber Aus. Damals war die Sichtweite noch an die Qualitätswahl gekoppelt. Die Zahlen zeigen die Kosten der zusätzlichen Ansicht in jener Szene. Die heutige Auflösungsstaffelung lässt sich damit nicht bewerten.

**RHS-Sonderfall.** `rhs_main.pbo` und `rhsusf_main.pbo` deklarieren zusätzlich die Einträge `6000m`, `8000m` und `12000m` unter PiP-Qualität. Die Bezeichnungen stammen aus der älteren Logik. Ob die Engine diese Einträge anzeigt, begrenzt oder intern umsetzt, geht aus der Konfiguration nicht hervor. Für Reichweite den separaten Regler verwenden.

**Anwendung im EUDEF-Modset** · Für Rückspiegel mit 512 und 300–500 m beginnen. Bei einem unscharfen Bordmonitor auf 1.024 wechseln. Fehlen entfernte Objekte trotz scharfem Bild, die PiP-Distanz erhöhen. Bei einem BCE-Livebild den Feed und die Wärmebild-Personenerkennung separat vergleichen. Eine bildschirmfüllende Optik muss keinen zusätzlichen PiP-Pass nutzen.

## 5 Sichtweite und Detailgrad

### Sichtweite

| Regler | Konfigurierter Bereich | Beispiel | Wirkung |
|---|---:|---|---|
| Gesamtsicht | 5–40.000 m | 4.000 → 2.500 m | Kleinerer Geländeabschnitt. Bei gleicher Objektsicht besonders im Flug relevant. |
| Objektsicht | 5–30.000 m | 2.400 → 1.500 m | Potenziell sichtbare Fläche −61 %. Reduziert vor allem in bebauten Gebieten die Zahl zu verarbeitender Modelle. |
| Schattensicht | 5–3.000 m | 150 → 75 m | Potenzieller Flächenausschnitt −75 %. Relevant bei tiefem Sonnenstand und dichter Vegetation. |
| PiP-Sicht | 200–30.000 m | 1.500 → 500 m | Potenzieller Flächenausschnitt −89 %. Wirkt nur bei aktiven Zusatzansichten. |

Die Bereiche stammen aus `ui_f.pbo`. Engine, Mission, ACE und Dom’s View Distance Mod können den wirksamen Wert weiter begrenzen. Die Flächenbeispiele setzen einen konstanten Blickwinkel auf ebenem Gelände voraus. Verdeckung, Modellgröße und LOD-Wechsel entscheiden über die reale Zahl der Draw Calls.

### Objektqualität und Terrain

| Menü | Objektwert | Änderung zum Vorgänger | TerrainGrid | Historische FPS-Differenz Objekte / Gelände |
|---|---:|---:|---:|---|
| Sehr niedrig | 100.000 | – | 100 | Keine vergleichbare Messung |
| Standard | 600.000 | +500 % | 25 | −2 / −3 FPS |
| **Hoch** | **900.000** | **+50 %** | **12,5** | **−5 / −5 FPS** |
| Sehr hoch | 1.300.000 | +44 % | 6,25 | −7 / −8 FPS |
| Ultra | 1.800.000 | +38 % | 3,125 | −8 / −10 FPS |
| Extrem | 2.600.000 | +44 % | 2,6 | Keine vergleichbare Messung |

**Objekte** steuert die Detailstufen von Modellen. Der interne Wert ist weder eine Zahl sichtbarer Objekte noch eine FPS-Prognose. Hoch → Standard reduziert ihn um ein Drittel. Die Reichweite bleibt bei unveränderter Objektsicht gleich, Modellwechsel können früher auffallen.

**Gelände** regelt die Geometrie des Bodens. Eine Halbierung der Rasterweite ermöglicht auf gleicher Fläche theoretisch viermal so viele Rasterzellen. Die Engine arbeitet entfernungsabhängig. Hoch → Standard ist sinnvoll, wenn die lokale Terrain-Einstellung tatsächlich greift. Kontrollwert in der Mission ist `getTerrainGrid`.

**Zur untersten Stufe.** In der installierten 2.22-Konfiguration überschreibt `ui_f.pbo` bei Objekten, Terrain und Texturen die frühere Klasse `VeryLow` mit der Beschriftung „Sehr niedrig“. Deren ältere Basiswerte von 400.000, 50 und Mip-Bias 2 sind daher keine weitere separate Stufe. Die historischen FPS-Werte beziehen sich jeweils auf das damalige **Niedrig** des [Einzeltests von 2015](https://steamcommunity.com/app/107410/discussions/14/618460111798179332/). Objekte und Gelände wurden einzeln verändert.

### Texturen und anisotrope Filterung

| Texturen | Mip-Bias | Historischer Test gegen damaliges Niedrig | Konsequenz |
|---|---:|---:|---|
| Sehr niedrig | 13 | – | Extrem grobe Texturen. Nur zur Diagnose von Speicherdruck. |
| Standard | 1,5 | 0 FPS | Deutlich weichere Oberflächen, weniger Bedarf an feinen Mip-Stufen. |
| Hoch | 1,0 | −1 FPS | Ausgangspunkt bei knapperem VRAM. |
| **Sehr hoch** | **0,5** | **−2 FPS** | Kompromiss für detailreiche Fahrzeuge und Ausrüstung. |
| Ultra | 0 | −3 FPS | Volle Texturschärfe ohne zusätzlichen Bias. |
| Extrem | −1 | – | Bevorzugt eine feinere Mip-Stufe. Mehr Speicher- und Bandbreitendruck sowie mögliches Flimmern. |

Bei ausreichend VRAM kann Hoch → Ultra wenig an der durchschnittlichen Bildrate ändern. Bei Speicherdruck sind **Framezeitspitzen während Kameraschwenks** entscheidend. Ein niedrigerer Mip-Bias und eine höhere anisotrope Filterung adressieren unterschiedliche Ursachen für unscharfe Texturen.

[Bohemia zu Schatten](https://dev.arma3.com/post/spotrep-00052) · [Änderung der PiP-Regler](https://dev.arma3.com/post/spotrep-00100) · [PiP-Grenzen](https://wiki.arma3.io/commands/setPiPViewDistance.html) · [Gesamtsicht](https://wiki.arma3.io/commands/setViewDistance.html) · [Geländeraster](https://wiki.arma3.io/commands/setTerrainGrid.html)

## 6 Bildausgabe und Effekte

### Anzeige

| Einstellung | Optionen | Leistungswirkung |
|---|---|---|
| Anzeigemodus | Vollbild · Vollbildfenster · Fenster | Bei gleicher Renderauflösung primär Unterschiede im Präsentationspfad und bei der Latenz. Windows 11 kann DX11 im randlosen Modus über das Flip-Modell ausgeben. |
| Auflösung | 1.920 × 1.080 · 2.560 × 1.440 · 3.840 × 2.160 | 2,07 · 3,69 · 8,29 Mio. Pixel bei 100 %. Gegenüber Full HD sind das +78 % bzw. +300 % Pixelarbeit vor weiteren Effekten. |
| Bildwiederholrate | Monitorabhängig | 60 / 120 / 144 / 165 Hz entsprechen 16,67 / 8,33 / 6,94 / 6,06 ms je Aktualisierung. Ohne Synchronisierung kein direktes FPS-Limit. |
| VSync | Aus · Ein | Aus für offene Messungen. Ein synchronisiert die Ausgabe und kann Wartezeit hinzufügen. Bei VRR die obere Grenze des Monitorbereichs berücksichtigen. |
| Seitenverhältnis | Auto · Monitorformat · Benutzerdefiniert | Bei unveränderter Auflösung kein direkter Hebel. Ein verändertes Sichtfeld kann die sichtbare Objektmenge beeinflussen. |
| Interfacegröße | Alle angebotenen Größen | UI-Skalierung. Keine relevante Änderung der 3D-Last zu erwarten. |
| Helligkeit / Gamma | Stufenlos | Tonwertanpassung. Für die FPS-Optimierung irrelevant. Gamma ist laut Menü an den Vollbildmodus gebunden. |

[Microsoft zu Bildwiederholraten](https://support.microsoft.com/de-de/windows/hardware/display-graphics/change-the-refresh-rate-on-your-monitor-in-windows) · [Microsoft zu Fensterspielen](https://support.microsoft.com/de-de/windows/hardware/display-graphics/optimizations-for-windowed-games-in-windows-11) · [NVIDIA zu VSync und Limits](https://www.nvidia.com/content/Control-Panel-Help/vLatest/de-de/mergedProjects/nv3dDEU/Manage_3D_Settings_%28reference%29.htm)

### Nachbearbeitung

Die Regler verändern Effektstärken. Ein Wert von 200 % bedeutet weder doppelte Auflösung noch doppelte Shaderlaufzeit. Aussagekräftig ist zunächst der Vergleich **0 gegen aktiv**. Zwischen zwei aktiven Stufen sind bei reinen Gewichtungen kaum Unterschiede zu erwarten.

| Regler | Konfigurierter Bereich | Visueller Effekt und Messstand |
|---|---|---|
| Bloom | 0–300 % | Überstrahlen heller Flächen. Im historischen Einzeltest keine messbare FPS-Differenz. Bei Nachtsicht nach Lesbarkeit wählen. |
| Radiale Unschärfe | 0–200 % | Unschärfe am Bildrand bei Geschwindigkeit. Nur in Bewegung aussagekräftig. |
| Drehunschärfe | 0–200 % | Verwischen bei Kameradrehung. 0 % verbessert die Klarheit beim Schwenk. Für beide Unschärferegler fehlt eine belastbare getrennte Messung. |
| Tiefenschärfe | 0–500 % | Fokusabhängige Unschärfe. Beim Blick durch eine Optik messen. 0 % als Ausgangspunkt für scharfe Randbereiche. |
| Schärfefilter | 0–400 % | Kantenkontrast. Im historischen Test kein messbarer Verlust. Abhängig von AA und Nachtsicht sind 0–50 % meist ausreichend. |
| Dunst | Sehr niedrig · Niedrig · Standard | Interne Werte 0 / 1 / 2. Standard übernimmt die Weltvorgabe. Weniger Dunst erhöht weder Objekt- noch Geländedistanz. Keine belastbare FPS-Abstufung. |
| PP-Helligkeit | 0–200 % | Verschiebt die Bildhelligkeit. Durchsatz bei verschiedenen Stärken praktisch gleich zu erwarten. |
| Kontrast | 0–200 % | Spreizt die Tonwerte. Keine eigene Qualitätsstufe der Berechnung. |
| Sättigung | 0–200 % | Verändert die Farbintensität. Keine eigene Qualitätsstufe der Berechnung. |

**Farbprofile** · Helligkeit / Kontrast / Sättigung in Prozent. Klassisch 100/100/100, Splendid 101/106/108, Altis 101/108/110, Tanoa 102/105/95, Malden 100/108/100, Livonia 100/108/101, Entsättigt 100/100/0, Hoher Kontrast 120/150/100. Benutzerdefiniert übernimmt die individuellen Regler. Die Profile setzen dieselben drei Parameter.

[Bohemia zu Bildvorgaben und Extremwerten](https://dev.arma3.com/post/spotrep-00111) · [Dunst und Missionsvorgaben](https://dev.arma3.com/post/spotrep-00114)

## 7 Grafikprofile

### Was die Arma-Presets gleichzeitig ändern

Auszug aus `CfgVideoOptions → OverallSettings` für den primären DX11-Pfad. Entfernungen in Metern. Bei aktivem EUDEF-Modset können die wirksamen Entfernungen abweichen.

| Gesamtprofil | Gelände- / Objektsicht | Schatten / Sicht | FSAA | PPAA | AO | PiP-Wert / Sicht |
|---|---:|---|---|---|---|---:|
| Niedrig | 1.000 / 800 | Standard / 100 | Aus | Aus | Aus | 512 / 500 |
| Standard | 1.600 / 1.300 | Hoch / 100 | Aus | Aus | Aus | 512 / 800 |
| Hoch | 2.200 / 1.500 | Hoch / 100 | 2× | CMAA | HDAO Niedrig | 512 / 800 |
| Sehr hoch | 3.000 / 1.900 | Sehr hoch / 100 | 4× | CMAA | HBAO+ Medium | 512 / 1.000 |
| Ultra | 3.800 / 2.300 | Ultra / 100 | 8× | SMAA Sehr hoch | HBAO+ Medium | 1.024 / 1.500 |
| Extrem | 20.000 / 12.000 | Extrem / 500 | 4× | SMAA Ultra | HBAO+ Stark | 4.096 / 2.500 |

**Sehr hoch → Ultra lässt AO unverändert.** Bei einem FPS-Einbruch nach diesem Wechsel zuerst FSAA, PiP, Objektsicht und nachts die dynamischen Lichter vergleichen. **Ultra → Extrem halbiert sogar FSAA**, erhöht aber unter anderem die Objektsicht um 9.700 m. Ein Preset-Vergleich isoliert keinen Einzeleffekt. Automatische Erkennung wählt einen Ausgangszustand, benutzerdefiniert übernimmt Einzelwerte.

### EUDEF-Empfehlungen nach Engpass

| Option | CPU-Limit in bebautem Gelände | GPU-Limit bei 1440p | Ausgewogen |
|---|---|---|---|
| Gesamtsicht / Objekte zu Fuß | 1.800 / 1.000 m | 2.500 / 1.500 m | 2.500 / 1.500 m |
| Objektdetails / Terrain | Standard / Standard | Hoch / Standard | Hoch / Hoch |
| Schatten / Distanz | Standard / 50 m | Standard / 75 m | Hoch / 75 m |
| Texturen / Filterung | Sehr hoch / 16× | Hoch / 8× bei VRAM-Druck | Sehr hoch / 16× |
| Sampling / FSAA | 100 % / 4× bei GPU-Reserve | 100 % / Aus, dann 2× | 100 % / 2× |
| PPAA / AToC | Aus / nach Bewuchs | CMAA / Aus | CMAA / Aus |
| AO | HBAO+ Medium bei GPU-Reserve | Aus | HDAO Niedrig oder HBAO+ Medium nach Messung |
| Partikel / Wolken | Standard / Standard | Standard / Standard | Standard / Hoch |
| Dynamische Lichter / HDR | Hoch / Standard | Hoch / Standard | Sehr hoch / Standard |
| PiP | Aus, falls ungenutzt | Aus oder 512 | 512, für lesbare Monitore ggf. 1.024 |
| Wasserreflexionen / Kaustik | Nach GPU-Reserve | Aus / Aus | Standard / Aus |

Die Profile sind Startwerte. Bei reinem CPU-Limit können Auflösung, Texturfilterung und AA weitgehend erhalten bleiben. Bei GPU-Limit die Reichweite für die jeweilige Rolle beibehalten, solange die CPU sie bewältigt.

### Sichtweiten nach Rolle

Empfehlungen in Metern. Maßgeblich sind Sichtlinien und benötigte Kameras in der Mission.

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

[Dom’s View Distance Mod](https://steamcommunity.com/sharedfiles/filedetails/?id=2512672547) trennt die Kategorien zu Fuß, Wasserfahrzeug, Bodenfahrzeug, Hubschrauber und sonstige Luftfahrzeuge. Die drei Infanteriewerte sind Alternativen für dieselbe Kategorie. Die Menütaste steht in den CBA-Belegungen. Für reproduzierbare Messungen Zoom-Erhöhung und automatische Kopplung der Objektweite prüfen.

[ACE View Distance](https://ace3.acemod.org/wiki/feature/viewdistance) kann zusätzlich eigene Entfernungen, Limits und [Faktoren](https://github.com/acemod/ACE3/blob/master/addons/viewdistance/functions/fnc_changeViewDistance.sqf) anwenden. Bei wechselnden Werten nach dem Einsteigen, Zoomen oder Respawn zuerst klären, welches System die Distanz vorgibt. ACEView und ACEView Extended sind separate Erweiterungen.

## 8 Messung

### GPU, CPU oder Mission

| Kontrollierte Änderung | Ergebnis | Schlussfolgerung |
|---|---|---|
| Sampling 100 → 75 %, sonst unverändert | FPS steigen deutlich | GPU-Limit wahrscheinlich. FSAA, AO, Schattenauflösung und aktive PiP-Bilder isolieren. |
| Objektsicht 2.400 → 1.500 m bei 3.000 m Gesamtsicht | FPS steigen bei GPU-Reserve | Szenenvorbereitung und Objektmenge begrenzen. Objektdetails und Schattensicht separat reduzieren. |
| Beide Änderungen ohne Effekt | FPS bleiben exakt bei einem runden Wert | VSync, Treiberlimit, Radeon Chill und `-limitFPS` prüfen. Danach wirksame Sichtweite kontrollieren. |
| Leere Karte schnell, gleiche Position in der Mission langsam | Viele zusätzliche Objekte oder laufende Skripte | Mit identischer Kamera und isolierten Missionsbestandteilen erneut messen. |
| Lokale Framezeit stabil, entfernte Fahrzeuge springen | Keine entsprechende Renderverzögerung | Paketverlust und Server-Simulation gegenprüfen. |

**Messbedingungen** · Lokale Eden-Vorschau auf Drakovac, identische Kamera, Ausrüstung, Uhrzeit und Wetter. Pro Variante ein Aufwärmlauf und drei Messungen im Wechsel A/B. VSync, FPS-Limits und Zwischenbildberechnung während des Tests aus. Bei AO dieselbe Gebäudeecke mit einem geparkten Fahrzeug und aktivierten Schatten verwenden. Bei PiP denselben Sitz, bei dynamischen Lichtern dieselbe Nachtbeleuchtung.

**Auswertung** · [CapFrameX](https://github.com/CXWorld/CapFrameX) oder [PresentMon](https://github.com/GameTechDev/PresentMon), jeweils 60 Sekunden im Spielprozess `arma3_x64.exe`. Median der drei Durchschnittswerte und P99 der Framezeit getrennt vergleichen. Liegt die Differenz innerhalb der Streuung, ist eine Rangfolge nicht belegt. Für sporadische Hänger den zeitlichen Verlauf heranziehen. [Definitionen der Messgrößen](https://www.capframex.com/blog/post/Explanation%20of%20different%20performance%20metrics)

### Direkte Vergleichsmessung in Arma

Der folgende SQF-Block ermittelt die mittlere Bildrate und Framezeit eines 20-Sekunden-Fensters. Er vergleicht jeden Lauf mit der gespeicherten Referenz **in derselben lokalen Eden-Vorschau**. Die Differenz ist die Änderung der gesamten Framezeit einschließlich CPU-Wartezeiten. Für reine GPU-Zeiten ist eine GPU-Messung erforderlich.

1. AO deaktivieren. Den Block in der [Debug-Konsole](https://wiki.arma3.io/topics/Debug_Console.html) lokal ausführen und das Menü schließen. Die Aufnahme beginnt nach fünf Sekunden. Bis zur Ausgabe die Ansicht unverändert lassen.
2. AO-Stufe im Videomenü wechseln. In der ersten Zeile beispielsweise `["HBAO+ Medium", false]` einsetzen und erneut lokal ausführen. `true` setzt eine neue Referenz, `false` behält sie. Die Bezeichnung ist ein frei gewähltes Label.
3. Für jede weitere Stufe wiederholen. Die Ausgabe erscheint im Spiel und bei aktiver Protokollierung im RPT unter `EUDEF FPS`. Für andere Regler gilt derselbe Ablauf mit einer passenden Referenz.

```sqf
["AO Aus", true] spawn {
    params ["_label", "_reset"];
    if (missionNamespace getVariable ["EUDEF_perfBusy", false]) exitWith {};
    EUDEF_perfBusy = true;
    waitUntil {uiSleep 0.1; isNull (findDisplay 49) && {!isGamePaused}};
    hintSilent "";
    uiSleep 5;
    private _start = diag_tickTime;
    private _frame = diag_frameNo;
    uiSleep 20;
    private _elapsed = diag_tickTime - _start;
    private _frames = diag_frameNo - _frame;
    EUDEF_perfBusy = false;
    if (_frames < 1 || {_elapsed > 20.5}) exitWith {
        hintSilent "Messfenster unterbrochen. Lauf wiederholen.";
    };
    private _ms = 1000 * _elapsed / _frames;
    if (_reset) then {EUDEF_perfBase = _ms};
    private _base = missionNamespace getVariable ["EUDEF_perfBase", 0];
    if (_base <= 0) exitWith {hintSilent "Zuerst Referenz mit true messen."};
    private _result = format [
        "EUDEF FPS | %1 | %2 FPS | %3 ms | Delta %4 FPS (%5 Prozent) | Delta %6 ms",
        _label, (1000 / _ms) toFixed 2, _ms toFixed 3,
        (1000 / _ms - 1000 / _base) toFixed 2,
        (100 * (_base / _ms - 1)) toFixed 2, (_ms - _base) toFixed 3
    ];
    diag_log _result;
    hintSilent _result;
};
```

**Beispielrechnung** · 80 FPS ohne AO und 72 FPS mit AO ergeben −8 FPS, −10 % und +1,39 ms pro Bild. Diese Werte zeigen das Ausgabeformat. Sie sind keine gemessenen Kosten einer bestimmten AO-Stufe. Der Block verändert keine Grafikoption und speichert die Referenz nur in der laufenden Mission. Menüs oder Fokuswechsel während des Messfensters verfälschen das Ergebnis.

**Laufzeitprüfung in der Konsole** · Der erste Ausdruck liefert Gesamtsicht, Objekt- und Schattensicht, PiP-Distanz und Geländeraster. Der zweite zeigt das konfigurierte Lichtlimit, den PiP-Wert und die von Arma gemeldete AO-Bezeichnung. Jeweils einzeln auswerten.

```sqf
[viewDistance, getObjectViewDistance, getPiPViewDistance, getTerrainGrid]
```

```sqf
private _v = getVideoOptions;
[_v get "dynLightsCount", _v get "pipQuality", _v get "ppSSAOQualityName"]
```

[Objekte und Schatten](https://wiki.arma3.io/commands/getObjectViewDistance.html) · [PiP-Distanz](https://wiki.arma3.io/commands/getPiPViewDistance.html) · [Geländeraster](https://wiki.arma3.io/commands/getTerrainGrid.html) · [Videooptionen](https://wiki.arma3.io/commands/getVideoOptions.html)

[Framezähler](https://wiki.arma3.io/commands/diag_frameNo.html) · [Zeitbasis](https://wiki.arma3.io/commands/diag_tickTime.html) · [Pausenzustand](https://wiki.arma3.io/commands/isGamePaused.html)

## 9 Startparameter und Profiling

**Referenz für den EUDEF-Client** · 64-Bit-EXE, vollständiges Launcher-Preset, automatische Erkennung von CPU, Speicher und Threads. Zusätzliche Performance-Parameter sowohl in Steam als auch im Launcher entfernen. Die tatsächlich übergebene Befehlszeile steht am Anfang der aktuellen `.rpt` unter `%LOCALAPPDATA%\Arma 3`, sofern kein separater Profilpfad gesetzt ist.

Seit 2.20 verteilt die Engine Teile von Simulation und Rendering stärker auf mehrere Threads. Bohemia beobachtete vor allem bessere Mindestwerte. Manuelle Kernzahlen oder Affinitätsmasken aus älteren Guides können die verfügbare Parallelität einschränken.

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

**Zwei typische Konflikte** · `-cpuCount` und `-cpuAffinity` haben Vorrang vor `-enableHT`. Ein aktives `-limitFPS` kann einen Unterschied zwischen zwei Grafikstufen vollständig verdecken. Für einen Vergleich auch Treiberlimit und VSync prüfen.

[Bohemias Empfehlung zu den CPU-Parametern](https://dev.arma3.com/post/oprep-performance-optimizations-in-220) · [Parameterreferenz](https://wiki.arma3.io/topics/Startup_Parameters.html) · [Client-Limit seit 2.20](https://dev.arma3.com/post/spotrep-00118) · [Änderungen in 2.22](https://dev.arma3.com/post/spotrep-00120) · [Speicherverwaltung](https://wiki.arma3.io/topics/Custom_Memory_Allocator.html) · [Große Speicherseiten unter Windows](https://learn.microsoft.com/en-us/windows/win32/memory/large-page-support) · [RPT und Crashdateien](https://wiki.arma3.io/topics/Crash_Files.html)

### Profiling Branch

Der Zweig enthält vorab veröffentlichte Engine-Änderungen und ist grundsätzlich mit regulären Multiplayer-Servern kompatibel. Ein Versionswechsel ist vor allem dann interessant, wenn das Änderungsprotokoll den beobachteten Fehler nennt.

1. **Referenz** · Buildnummer, Startparameter und Framezeiten im Standardzweig festhalten.
2. **Wechsel** · Spiel und Launcher schließen. Steam → Arma 3 → Eigenschaften → Spielversionen und Betas → **profiling – Performance Profiling Build**. Kein Zugangscode erforderlich.
3. **Start** · Nach dem Download über den Launcher die reguläre 64-Bit-Datei des Zweigs starten. Die zusätzlichen EXE-Dateien mit `profiling` im Namen sind für erweiterte Diagnosen vorgesehen.
4. **Vergleich** · Gleiche Szene, identisches Preset, gleiche Einstellungen. Für den Einsatz zusätzlich Serverbeitritt, ACRE2, Optiken, Fahrzeugwechsel und Respawn prüfen.
5. **Rückwechsel** · Im selben Steam-Menü **Keine** bzw. **Standardversion** wählen und die Buildnummer nach dem Download kontrollieren.

**Beispiel für einen gezielten Vergleich** · Für einen Hänger im 60-Sekunden-Takt bei der Synchronisierung von Steam-Statistiken dokumentiert Bohemia eine Korrektur in 2.22.154245 v17. Für diesen Fehler wären vier Minuten mit Framezeitprotokoll sinnvoll. Ein 20-Sekunden-Mittelwert kann ihn komplett verpassen. Bei einem neueren Build zuerst prüfen, ob der Fix bereits enthalten ist.

[Offizielle Anleitung zum Profiling Branch](https://dev.arma3.com/profiling-branch) · [Technischer Bericht zu 2.20](https://dev.arma3.com/post/oprep-performance-optimizations-in-220) · [Profiling-Änderungen für 2.22](https://wiki.arma3.io/topics/Prof-Branch_Change_Log_v2.22.html) · [Fehlermeldung A3G-133](https://report.bistudio.com/issues/A3G-133) · [Steam-Oberfläche](https://steamcommunity.com/discussions/forum/10/797842431111481633/)

## 10 Windows und Apps

### Windows 11

| Einstellung | Pfad oder Messgröße | Konsequenz für Arma |
|---|---|---|
| GPU-Zuweisung | System → Anzeige → Grafik → `arma3_x64.exe` | Bei mehreren GPUs die dedizierte GPU zuweisen und im Task-Manager die tatsächlich aktive GPU prüfen. Eine Zuweisung nur für den Launcher reicht nicht. |
| Bildfrequenz | System → Anzeige → Erweiterte Anzeige | Gewünschte Hz am richtigen Monitor prüfen. Bei VSync bestimmt die Bildfrequenz die Obergrenze mit. |
| Energiemodus | System → Strom und Akku | Notebook am Netz testen. Bei sinkendem Dauertakt Leistungsprofil, Netzteilleistung und Temperatur nach zehn Minuten Last vergleichen. |
| Spielmodus | Spielen → Spielmodus | Aktiv als Referenz. Bei konkurrierenden Prozessen die langsamen Frames vergleichen. |
| Aufzeichnungen | Spielen → Aufzeichnungen | Rückwirkende Aufnahme für den Test deaktivieren. Zusätzliche Aufzeichnung in Steam und der GPU-App separat prüfen. |
| Optimierungen für Fensterspiele | System → Anzeige → Grafik | Für randlosen DX11-Betrieb testen. Präsentationslatenz und gleichmäßige Ausgabe können sich auch bei gleichen Durchschnitts-FPS ändern. |
| Hardwarebeschleunigte GPU-Planung (HAGS) | Grafik → Standardgrafikeinstellungen, falls angeboten | Bei reproduzierbarem Stottern mit Aufnahme oder Overlays beide Zustände nach Neustart vergleichen. Keine allgemeine Vorzugseinstellung für Arma belegt. |
| RAM / Auslagerungsdatei | Task-Manager → Leistung → Arbeitsspeicher, Ressourcenmonitor → Arbeitsspeicher | Zugesicherter Speicher nahe dem Limit erhöht das Risiko von Speicherfehlern. Auslagerungsdatei systemverwaltet lassen. Harte Seitenfehler zeitlich mit Rucklern und Datenträgerzugriffen abgleichen. |
| Treiber | GPU, Chipsatz, Notebook-Hersteller | Bei einer Regression Treiberversionen mit gleicher Szene vergleichen. Nach einem Update den ersten Durchlauf getrennt auswerten. |
| Installation | Steam → Einstellungen → Speicher, externe Modordner | Spiel und tatsächlich verwendete Workshop-/Repack-Dateien auf SSD. Besonders relevant beim Beitritt und schnellen Ortswechseln. |

[Microsoft zu Windows-Leistung](https://support.microsoft.com/de-de/windows/experience/performance-optimization/tips-to-improve-pc-performance-in-windows) · [GPU-Auswahl und Fensterspiele](https://support.microsoft.com/de-de/windows/hardware/display-graphics/optimizations-for-windowed-games-in-windows-11) · [Spielmodus](https://news.xbox.com/en-us/2018/10/02/october-windows-gaming-features-2018/) · [Speicherlimit](https://learn.microsoft.com/de-de/troubleshoot/windows-client/performance/introduction-to-the-page-file) · [HAGS](https://devblogs.microsoft.com/directx/hardware-accelerated-gpu-scheduling/) · [Steam zum Verschieben von Spielen](https://help.steampowered.com/en/faqs/view/4BD4-4528-6B2E-8327) · [Beispiel für Hardwaremesswerte](https://www.amd.com/en/resources/support-articles/faqs/DH3-038.html)

### Treiberprofil für arma3_x64.exe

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

[NVIDIA-Referenz](https://www.nvidia.com/content/Control-Panel-Help/vLatest/de-de/mergedProjects/nv3dDEU/Manage_3D_Settings_%28reference%29.htm) · [Radeon Chill und Anti-Lag](https://www.amd.com/en/resources/support-articles/faqs/DH3-033.html) · [AMD zu extern erzeugten Bildern](https://www.amd.com/en/resources/support-articles/release-notes/RN-RAD-WIN-24-9-1.html)

Echtzeitpriorität, pauschale Registry-Eingriffe, abgeschaltete Sicherheitsfunktionen und breite Virenscanner-Ausnahmen gehören nicht in ein Arma-Leistungsprofil. Bei auffälliger Scanlast zuerst den betroffenen Prozess und die Dateizugriffe zeitlich eingrenzen.

[Microsoft zu Virenscanner-Ausnahmen](https://support.microsoft.com/de-de/windows/security/threat-malware-protection/virus-and-threat-protection-in-the-windows-security-app) · [Microsoft zu Prozessprioritäten](https://learn.microsoft.com/de-de/windows/win32/cimwin32prov/setpriority-method-in-class-win32-process)

### Hintergrundlast

Die erste Vergleichsrunde sollte **ohne parallele Videoaufzeichnung, Stream und Downloads** stattfinden. Bei einem Unterschied die Verursacher einzeln zuschalten. Relevant sind auch kurze Spitzen im Abstand mehrerer Sekunden.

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

[OBS zur Fehlersuche](https://obsproject.com/kb/encoding-performance-troubleshooting) · [Discord zum Overlay](https://support.discord.com/hc/de/articles/217659737-Game-Overlay-101) · [Steam-Spielaufzeichnung](https://store.steampowered.com/gamerecording) · [ACRE2 und TeamSpeak](https://acre2.idi-systems.com/wiki/user/installation)

## 11 Hardware

| Befund in derselben Szene | Sinnvolle Priorität | Was vor einem Kauf zu prüfen ist |
|---|---|---|
| 75 % Sampling bringt kaum etwas, geringere Objektsicht dagegen deutlich mehr FPS | CPU mit hoher Leistung pro Kern und großem Cache | Takt unter Last, RAM-Konfiguration, Vergleich mit leerer Mission am selben Ort |
| 75 % Sampling verkürzt die Framezeit stark | GPU mit höherer Rasterleistung | Zielauflösung, FSAA, PiP und VRAM-Bedarf mit dem EUDEF-Preset |
| Lange Frames beim Drehen, VRAM am Budget, Texturen eine Stufe tiefer hilft | Mehr VRAM | Dieselbe Fahrt zweimal durchführen, dabei dedizierten und gemeinsam genutzten GPU-Speicher beobachten |
| Wenig verfügbarer RAM und gleichzeitige Auslagerung beim Ortswechsel | RAM-Kapazität | Hintergrundlast schließen und erneut messen |
| Nur der erste Anflug stockt, gleichzeitig viele Lesezugriffe | SSD und Speicherpfade | Auch die Workshop-Bibliothek und lokal eingebundene Repack-Verzeichnisse prüfen |
| Simulationsprobleme bei mehreren Spielern mit stabilen lokalen Framezeiten | Server und Mission | Vor einem Client-Upgrade Abschnitt 12 prüfen |

### CPU und Cache

Arma parallelisiert mehrere Aufgaben, Teile der Simulation und der Vorbereitung der Grafik bleiben voneinander abhängig. Hohe Leistung pro Kern, der über die Missionsdauer gehaltene Takt und geringe Speicherlatenzen sind deshalb zentral. Die Gesamtauslastung über alle Kerne ist als Nachweis eines CPU-Limits ungeeignet.

- **Großer, schneller L3-Cache** hält häufig benötigte Daten nahe an den Rechenkernen. Das kann Wartezeiten auf den Arbeitsspeicher verringern. AMDs Ryzen-X3D-Modelle sind deshalb interessante Kandidaten für CPU-limitierte Arma-Systeme. Ein technisches Beispiel ist der [Ryzen 7 9800X3D mit 96 MB L3-Cache](https://www.amd.com/de/products/processors/desktops/ryzen/9000-series/amd-ryzen-7-9800x3d.html).
- **Mehrere schnelle Kerne** helfen parallelen Engine-Aufgaben, Funk, Browser und Aufnahme. Bei einem neuen, vor allem für Arma genutzten Rechner würde ich sechs bis acht leistungsfähige Kerne als Ausgangspunkt vergleichen. Eine hohe Gesamtzahl langsamerer Kerne oder ein großer Vorsprung beim 3D-Rendering sagt allein wenig über Arma aus.
- **Weitere Kerne** sind besonders interessant, wenn neben dem Client ein lokaler Server, eine VM oder CPU-basiertes Streaming läuft. Bei Prozessoren mit unterschiedlichen Kerntypen oder mehreren Kerngruppen zuerst mit aktuellen Chipsatztreibern und automatischer Zuteilung messen.

**Zur Größenordnung.** Ein Nutzer im [ComputerBase-Forum, Beiträge 515 und 518](https://www.computerbase.de/forum/threads/arma3-performance-of-ryzen.1672767/page-26), berichtet für das externe Testszenario Yet Another Arma Benchmark (YAAB) von etwa 95–100 FPS mit einem optimierten Ryzen 7 5800X und 120–125 FPS nach dem Wechsel auf einen 5800X3D. Er weist ausdrücklich auf manuelles Tuning hin. Das ist ein älterer Erfahrungswert mit einem bestimmten System. Daraus lässt sich weder der isolierte Cache-Effekt noch ein fester Prozentsatz für 2.22 oder EUDEF ableiten.

### RAM

**32 GB in zwei passenden Modulen** sind meine Planungsgröße für einen EUDEF-Client mit Funk und üblichen Begleitprogrammen. 16 GB können bei ausreichend freiem Speicher genügen. 64 GB werden vor allem bei nachgewiesenem Kapazitätsbedarf, lokaler Serverinstanz, umfangreicher Missionsentwicklung oder paralleler Produktion interessant.

Beide Speicherkanäle gemäß Mainboard-Handbuch bestücken. Tatsächliche Datenrate prüfen. XMP oder EXPO ist ein Übertaktungsprofil und erfordert einen Stabilitätstest. Bei Abstürzen mit langen Missionslaufzeiten zunächst mit den Standardwerten gegenprüfen.

**Was Messungen zeigen.** [TechSpot](https://www.techspot.com/article/1171-ddr4-4000-mhz-performance/page3.html) ermittelte auf einem älteren System mit zwei GTX 980 Ti beim Wechsel von DDR4-3000 auf DDR4-4000 rund 10 % höhere Mindest-FPS in Arma 3. In einem [DDR5-Test von Kingston](https://www.kingston.com/de/blog/gaming/overclocking-ram-more-fps?linkId=256395810) bei 1080p und hohen Einstellungen lag der höchste Durchschnitt bereits bei 5.600 MT/s, während die Mindest-FPS bis 7.200 MT/s weiter stiegen. Der zweite Test stammt von einem Speicherhersteller. Beide Tests verwenden andere Systeme und Szenen. Sie zeigen, warum man Durchschnitt und Einbrüche separat betrachten sollte. **5.600 MT/s ist daraus kein allgemeines Optimum.**

[Intel zu XMP](https://www.intel.de/content/www/de/de/gaming/extreme-memory-profile-xmp.html) · [AMD zu EXPO und Speicherkompatibilität](https://www.amd.com/de/products/processors/ryzen-compatible-memory.html)

### Grafikkarte und Laufwerk

Bei gleichem Sampling rendert 1440p rund **78 % mehr Pixel** als 1080p, 4K **viermal so viele**. Für die GPU-Auswahl zählen die Kombination aus Zielauflösung, FSAA und den tatsächlich verwendeten Kameraansichten. Für die VRAM-Auslegung eine Fahrt durch dichtes Gelände mit den vorgesehenen Fahrzeugen, Uniformen und Optiken verwenden. Ein universeller VRAM-Bedarf lässt sich aus der Downloadgröße der Mods nicht ableiten.

Eine SSD verkürzt vor allem Ladezeiten und kann Nachladeruckler reduzieren. Für einen Wechsel von SATA-SSD auf NVMe ist ein Engpass bei der Datenübertragung der relevante Befund. Ein Vergleich bei unbewegter Kamera erfasst ihn kaum.

**Offizieller Bezugspunkt.** Die [aktuelle Steam-Seite von Arma 3](https://store.steampowered.com/app/107410/Arma_3/) nennt für Windows als Empfehlung einen Core i7-7700K oder Ryzen 3 3300X, 16 GB RAM, eine GTX 1060 oder RX 580 mit 6 GB VRAM oder besser, DirectX 11 und 80 GB freien SSD-Speicher. Der Platzbedarf eurer Workshop-Pakete kommt hinzu. Diese Angaben enthalten keine Zusage für eine bestimmte Bildrate mit umfangreichen Mods.

## 12 EUDEF und Multiplayer

**Client-FPS** messen die lokale Bildausgabe. **Server-FPS** beschreiben, wie oft der Server die Simulation fortschreibt. Der Server kann mit 20 FPS laufen, während ein Client 80 FPS rendert. Umgekehrt kann eine große Fahrzeuggruppe gleichzeitig den Server durch Simulation und die Clients durch zusätzliche Modelle, Lichter und Spiegel belasten.

### Vergleich auf Drakovac

1. **Spieler** · Mit dem vollständigen EUDEF-Preset eine feste Ansicht in der leeren Referenzmission lokal aufzeichnen. Ausrüstung, Uhrzeit und wirksame Sichtweiten festhalten.
2. **Spielleitung** · Dieselbe Mission auf dem Dedicated Server starten. Bei konstanter Spielerzahl zunächst ohne zusätzliche KI messen.
3. **Testteam** · In einer Kopie die vorgesehenen KI-Gruppen aktivieren. Dann die eigentliche Einsatzmission am selben Standort vergleichen. Bei anderen Karten die Referenz direkt auf der betreffenden Karte anlegen.
4. **Zeus** löst das verdächtige Ereignis zum vereinbarten Zeitpunkt aus, etwa die Landung eines Hubschraubers. Nutzt den im Repack enthaltenen [Zeus Framerate Monitor Rework](https://steamcommunity.com/sharedfiles/filedetails/?id=3707546641), sofern verfügbar. Damit erkennt ihr, welche Spieler gleichzeitig FPS verlieren. Kurze Einzelhänger prüft jeder zusätzlich in seiner lokalen Framezeitaufzeichnung.
5. **Angemeldeter Admin** erfasst parallel im Spielchat mit `#monitor 5` die Serverwerte alle fünf Sekunden. `#monitor 0` beendet die Ausgabe. Bei kurzen Aussetzern für einen begrenzten Zeitraum `#monitor 1` verwenden. Zeitstempel mit den Client-Aufzeichnungen vergleichen.
6. **Auswertung** · Ein synchroner Einbruch nach dem Einschalten der Fahrzeugscheinwerfer bei stabilen Server-FPS spricht für lokale Grafiklast. Stocken nur entfernte Einheiten, obwohl die lokalen Framezeiten stabil bleiben, zuerst Serverwerte, Paketverlust und Latenz abgleichen.

**Einordnung.** Für einen standardmäßig auf 50 Simulationsschritte pro Sekunde begrenzten Dedicated Server nennt die Dokumentation anhaltende Werte unter etwa 20 als Überlastungsindiz. Das ist ein grober Richtwert. Prüfe das tatsächlich gesetzte Limit, die Spielerzahl und den Verlauf. Ein leerer Server kann absichtlich langsamer laufen. Ein einzelner Tiefpunkt beim Beitritt ist anders zu bewerten als zehn Minuten niedrige Simulationsrate während des Gefechts.

[Serverbefehle](https://wiki.arma3.io/topics/Multiplayer_Server_Commands.html) · [Serverdiagnose und Richtwerte](https://wiki.arma3.io/topics/Basic_Server_Config_File.html) · [Konfigurierbare Bildratenlimits](https://wiki.arma3.io/topics/Startup_Parameters.html) · [Verteilung der Simulationsarbeit](https://wiki.arma3.io/topics/Multiplayer_Scripting.html)

### Symptome im EUDEF-Modset

Die Zuordnung nennt Komponenten für einen Vergleich. Sie belegt keine Fehlerursache. Für den ersten Lauf bleiben alle Repacks aktiv. Nur eine Sicht, Funktion oder Missionsvariable pro Durchlauf ändern.

| Symptom | EUDEF-Komponenten und Einstellungen | So grenzt ihr es ein |
|---|---|---|
| Einsteigen, Zoomen oder Drohnenansicht | Dom's View Distance Mod, ACE View Distance, PiP | Vor und nach dem Wechsel die Werte aus [Abschnitt 8](#8-messung) abfragen. Mit festen Distanzen wiederholen, dann PiP bei unveränderter Hauptansicht abschalten. |
| Explosionen, Einschläge oder Rauch | Aaren's Blast Effects, Some Effects Rework – Impacts, Enhanced missile smoke + light, ACE-Partikeleinstellungen | Gleiches Ereignis aus fester Entfernung. Zuerst Hoch gegen Standard, danach Sehr hoch gegen Hoch testen. Im Repack ändern sich Partikellimit und Rauchdistanz in unterschiedlicher Richtung. |
| Einbruch beim Öffnen von Tablet oder Livebild | cTab 1erGTD, ATAK Enhancements by Iceman, Better CAS Environment | Vergleicht nacheinander Gerät geschlossen, Karte geöffnet, Livebild und Wärmebild mit Personenerkennung. Die [BCE-Dokumentation](https://steamcommunity.com/sharedfiles/filedetails/?id=2853828143) weist bei der Personenerkennung auf zusätzliche Last hin. |
| Nacht, Fahrzeugkolonne, Leuchtmittel | ITN – Illuminate The Night, BettIR NVG, Brighter Flares, Splendid Lighting Plus | Bei identischen Lichtquellen Ultra → Extrem → Sehr hoch vergleichen. Wirksames Limit kontrollieren. Danach Nachtsicht und Bloom getrennt prüfen. |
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

## 13 Datenbasis

**Stand der Auswertung** · Arma 3 unter Windows, lokal installierte EXE-Version 2.22.154258. Menüeinträge, Vorgaben und Grenzwerte stammen aus `Dta\bin.pbo`, `Addons\ui_f.pbo` und den deutschen Sprachdateien. Der Abgleich berücksichtigt, dass UI- und Addon-Konfigurationen gleichnamige Einträge überschreiben können.

**Modgrundlage** · `mods\EUDEF SPIELEN.html` liefert das Launcher-Preset. `mods\eudef_mods.txt` schlüsselt den Inhalt der Repacks auf. Für 38 der 41 Workshop-IDs lagen lokal auswertbare PBOs vor. Zwei Kompatibilitätspakete enthielten nur EBOs, beim dritten Eintrag lag keine passende PBO vor. Die folgenden Änderungen sind statisch aus den Paketen ermittelt. Ladefolge, weitere Patches und Eingriffe der Mission lassen sich abschließend nur im laufenden Spiel prüfen.

| Quelle im Preset | Geprüfte Datei | Relevanz |
|---|---|---|
| [Kern Mods I \[EuDef\]](https://steamcommunity.com/sharedfiles/filedetails/?id=3840792628) | `gjb_itn_core.pbo` | ITN ändert das Lichtlimit für Ultra. |
| [Kern Mods II \[EuDef\]](https://steamcommunity.com/sharedfiles/filedetails/?id=3840792775) | `ANZ_MissileEfxMod.pbo` | Partikelgrenzen und Rauchdistanzen. |
| [3den und Zeus Erweiterungen \[EuDef\]](https://steamcommunity.com/sharedfiles/filedetails/?id=3840790585) | `expeden.pbo` | Wolkenqualität auf Extrem. |
| RHS | `rhs_main.pbo` und `rhsusf_main.pbo` | Zusätzliche PiP-Einträge. |

**Messqualität** · Die historischen FPS-Differenzen gehen auf [CastledCards Einzelvergleich vom April 2015](https://steamcommunity.com/app/107410/discussions/14/618460111798179332/) zurück. Ausgangspunkt waren weitgehend niedrige oder deaktivierte Optionen. Szene, Hardware und belastbare Streuungsmaße sind für eine heutige Reproduktion unzureichend dokumentiert. Die Differenzen sind weder addierbar noch direkt auf den EUDEF-Client übertragbar. Bei einem CPU-Limit kann eine reduzierte GPU-Last ohne Änderung der Gesamt-FPS bleiben.

**Weitere Referenzen** · [Bohemia zur Performance-Optimierung](https://wiki.arma3.io/topics/Performance_Optimisation.html) · [Arma 3 2.22](https://dev.arma3.com/post/spotrep-00120) · [Hotfix](https://dev.arma3.com/post/spotrep-00121) · [Mini-Update](https://dev.arma3.com/post/spotrep-00122) · [Profiling-Builds](https://wiki.arma3.io/topics/Prof-Branch_Change_Log_v2.22.html)
