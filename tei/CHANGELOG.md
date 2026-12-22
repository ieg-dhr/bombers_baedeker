# Änderungen an der TEI-Fassung

## Version v3 (in Vorbereitung)

Reservierte DOI, bis zur Veröffentlichung nicht aktiv: 10.5281/zenodo.25521563

Änderungen gegenüber der Version v2 ([10.5281/zenodo.25518486](https://doi.org/10.5281/zenodo.25518486)). Alle Eingriffe in Einträge und alle berichtigten Schreibungen wurden am Digitalisat geprüft, bei Einwohnerzahlen und Schlusspunkten dient der OCR-Text als Grundlage.

### Digitalisat als maßgebliche Vorlage

* Der TEI-Header erklärt das Digitalisat der Universitätsbibliothek Mainz zur maßgeblichen Vorlage des Textes (`sourceDesc`, `editorialDecl`). Der OCR-Text war nur Arbeitsgrundlage. Weicht die Datei ohne Kennzeichnung vom Digitalisat ab, gilt das Digitalisat.
* Wo der Text vom Druck abweicht, ist das jetzt an der Stelle selbst gekennzeichnet, immer mit `resp="#DHLab"`:

| Abweichung | Auszeichnung | Stellen |
|---|---|---|
| Branchenüberschrift vereinheitlicht, auch bei Groß- und Kleinschreibung oder Satzzeichen | `orig` (Druck) und `reg` | 292 |
| Branchenüberschrift ergänzt, im Druck nicht vorhanden (Finkenheerd, S. 221) | `supplied reason="omitted-in-original"` | 1 |
| Priorität wiederholt, im Druck nur einmal für mehrere Betriebe | `supplied reason="repeated-from-group"` | 138 |
| Ort wiederholt, im Druck nur einmal für mehrere Betriebe | `supplied reason="repeated-from-group"` | 15 |
| Wiederholungszeichen („"“) aufgelöst | `orig` (Druck) und `reg` | 35 |
| Schreibfehler des Drucks berichtigt: „Ashaffenburg“ in `aschaffenburg.5` bis `aschaffenburg.8` | `sic` (Druck) und `corr` | 4 |

* Lässt man `reg`, `corr`, `supplied` und das Wort „priority“ in `unit` weg, bleibt der Text des Drucks.
* Ohne Kennzeichnung bleiben nur Eingriffe in Satz und Layout, etwa aufgelöste Worttrennungen oder weggelassene Kolumnentitel. Sie sind im Header unter `normalization method="silent"` aufgezählt.
* Verglichen wurden dafür alle 1.179 Branchenüberschriften, fast alle am Digitalisat, einzelne Schlusspunkte nach dem OCR-Text, und die Gruppen von Betrieben mit gemeinsamer Beschreibung.
* Im übrigen Text wurden von rund 4.000 Wörtern, bei denen OCR-Text und Transkription auseinandergehen, etwa 500 am Digitalisat nachgesehen, darunter die meisten Fälle mit Umlauten. Nur „Ashaffenburg“ war stillschweigend berichtigt. Weitere Einzelfälle lassen sich nicht ausschließen.
* Das Schema kennt jetzt das Element `supplied`.

### Feste IDs

**Achtung bei automatischer Auswertung:** Die Zahl der Einträge steigt von 3.128 auf 3.179, siehe unten.

* Jeder Ort und jeder Eintrag hat jetzt eine feste `xml:id`, zum Beispiel `kassel` und `kassel.10`. Die IDs sind eine Ergänzung des DH Lab.
* Gezählt wurde einmalig in der Reihenfolge des Drucks. Die Nummern bleiben künftig unverändert, auch wenn Einträge hinzukommen oder wegfallen.
* Die vier Kraftwerke, die in Herne unter einem Eintrag aufgezählt sind, heißen `herne.4.1` bis `herne.4.4`.

### Einwohnerzahlen wie im Druck

* 511 Einwohnerzahlen haben wieder das Komma des Originals: 8,000 statt 8.000. Grundlage ist der OCR-Text. Wo er unklar war, entschied das Digitalisat. Forbach steht im Druck ohne Trennzeichen (2800).
* Fallersleben: 39,000 statt 30.000.

### Einträge, die in anderen steckten

Bei der automatischen Aufbereitung wurden Einträge an der Priorität getrennt. Nennt der Druck keine Priorität, geriet der Eintrag in die Beschreibung oder in das Namensfeld seines Nachbarn. Der Text war vorhanden, aber nicht als Eintrag ausgezeichnet. 51 Einträge sind jetzt eigenständig:

* **Bisher in der Ortsbeschreibung.** Der Druck hat hier keine Branchenüberschrift, deshalb steht auch in der TEI-Datei keine: Böblingen (1), Eisenberg (1), Mannheim (1 bis 6), Mechernich (1), Mittweida (1), Niesky (1), Nordhausen (1 bis 6), Wasseralfingen (1).
* **Bisher in einem anderen Eintrag:** `berlin.137`, `berlin.182`, `bitterfeld.8`, `breslau.5`, `castrop-rauxel.1`, `dortmund.7`, `dortmund.39`, `dortmund.61`, `frankfort-on-main.20`, `gelsenkirchen.31`, `goslar.4`, `hamburg.17`, `hamburg.25`, `hamburg.112`, `hamburg.114`, `hanau.7`, `hanau.10`, `hanover.32`, `kassel.11`, `koblenz.4`, `koeln-am-rhein.21`, `kosel.2`, `kosel.3`, `krefeld.1`, `mannheim.37`, `muelheim-ruhr.6`, `riesa.4`, `weida.2`, `witten.2`, `witten.8`, `wuerzburg.24`, `wuerzburg.28`, `zella-mehlis.1`.

Ein doppelter Eintrag in Braunschweig (Brunswick-Ost) ist entfallen. Der Druck hat ihn nur einmal.

### Name und Beschreibung richtig getrennt

* Bei 15 Einträgen stand der Anfang des Namens noch im Eintrag davor, meist nach einer Abkürzung wie „Gebr.“ oder „vorm.“: `augsburg.15`, `berlin.18`, `berlin.123`, `berlin.143`, `essen.4`, `frankfort-on-main.32`, `fuerstenwalde.7`, `hamburg.32`, `hamburg.76`, `koeln-am-rhein.15`, `koeln-am-rhein.18`, `koeln-am-rhein.20`, `koeln-am-rhein.32`, `remscheid.20`, `solingen-and-district.18`.
* Weitere falsche Grenzen berichtigt: `frankfort-on-main.21`, `frankfort-on-main.23`, `hamburg.60`, `hamburg.92`, `hamburg.113`, `hamburg.115`, `herne.4`, `koeln-am-rhein.22`, `koeln-am-rhein.23`, `remscheid.7`, `remscheid.8`, `velbert.3`, `velbert.4`, `waldenburg.1`, `waldenburg.2`, `worms.4`, `worms.5`.
* Wo der Druck nur eine Lage und keinen Namen nennt, steht im `label` jetzt nur die Lage: `aschaffenburg.4` bis `aschaffenburg.6`, `braunschweig.3`.
* Mannheim: Die Einleitung zu „Foodstuffs“ steht als eigener Absatz vor den Einträgen. Der Seitenumbruch 464 steht jetzt richtig vor „Inland Port Rheinau“.

### Fehlender und verdoppelter Text

* **Siegen (S. 626):** Der Eintrag „Dango & Dienenthal“ mit der Priorität (3) fehlte ganz und ist nach dem Digitalisat ergänzt. Er ist `siegen.14`, der folgende Eintrag „Dynamit A.G.“ ist `siegen.15`.
* **Bremen (S. 97):** In der Ortsbeschreibung stand ein Satzstück doppelt, mitten im Satz über „Hastedt and Hemelingen“. Die überzählige Stelle ist entfernt.
* **Stuttgart (S. 666/666a):** Im Eintrag Hahn & Tessky fehlte „centreless“ vor „grinders“. Das Wort steht im Druck nur als Kustode am Fuß von S. 666 und in der Datei deshalb vor dem Seitenumbruch.
* **Leverkusen (S. 439):** Der Zusatz „(incl. Schlebusch)“ in der Ortsüberschrift fehlte.
* **Lübeck (S. 446):** Der Hinweis „(See also under Engineering and Armaments.)“ gehört zur Überschrift „Shipbuilding“ und stand im Namen von `luebeck.8`.
* **Berlin (S. 56):** „Zeiss-Ikon A.G. formerly“ stand am Ende von `berlin.164` und gehört zum Namen von `berlin.165`. Bei `berlin.163` ist die Priorität (2) entfernt: Der Druck gibt sie mit „a)“ nur für `berlin.162` an.
* **`hamburg.59` (S. 317):** überzähliges „and“ entfernt, es steht im Druck nur einmal, hier bei `hamburg.60`.

### Seitenumbrüche

Zehn Seitenumbrüche saßen vor oder hinter ihrer richtigen Stelle: 28 (Bautzen), 143 (Dortmund), 258 (Geislingen), 417 (Krefeld), 502 (Neunkirchen), 588 (Ruhr), 607 (Schöningen), 638 (Sonnenburg), 746 (Wurzen) und 755 (Zweibrücken). Sie stehen jetzt dort, wo die Seite im Druck beginnt.

### Ortsnamen

* „WOLFENBÜTTEL“ statt „WOLFENHÜTTEL“ (S. 734) und „MÜHLDORF“ statt „MÖHLDORF“ (S. 482). Die IDs lauten `wolfenbuettel` und `muehldorf`.
* „MÜNCHEN GLADBACH“ statt „MÜNCHEN/GLADBACH“ (S. 497) und „UERDINGEN/RHINE“ statt „UERDINGEN-RHINE“ (S. 679).

### Schreibfehler der Transkription

* `kassel.10`: „Henschel“ statt „enschel“, Schlusspunkt ergänzt. `kassel.9`: überzähliges „H“ entfernt, „programme“ statt „progranme“.
* `breslau.5`: „are of local importance only.“ statt „are. of local importance only“.
* Prioritäten „(—)“ und „()-)“ im Text sind jetzt als „(-)“ ausgezeichnet: `dortmund.61`, `hanover.32`, `riesa.4`, `weida.2`.
* An 216 Stellen fehlte der Punkt am Ende eines Absatzes, meist am Ende einer Seite oder eines Ortes. Er ist ergänzt, wo der OCR-Text ihn belegt.
* `merseburg.4`, `meuselwitz.1`: Der Punkt der Branchenüberschrift stand am Anfang des Namens und ist entfernt.
* `hameln.4`: „silk eaving plant“ statt „silk saving plant“. Im Druck fehlt der erste Buchstabe von „weaving“.
* 103 weitere Stellen, an denen die Transkription vom Druck abwich:

| Eintrag | Seite | bisher | jetzt wie im Druck |
|---|---|---|---|
| `berlin` | 32a | conmunications | communications |
| `berlin` | 33 | to befound here | to be found here |
| `berlin.54` | 41 | castings aid pressings | castings and pressings |
| `bernburg.2` | 59 | torpedo bomding | torpedo bombing |
| `blechhammer.3` | 75 | "Pusblic Utilities" | "Public Utilities" |
| `bochum.17` | 79 | the ooking plant | the coking plant |
| `bochum.19` | 79 | the ooking plant | the coking plant |
| `breslau` | 105 | one of the stain routes | one of the main routes |
| `chemnitz` | 118 | Chemnits ranks | Chemnitz ranks |
| `chemnitz.8` | 119 | machine topis | machine tools |
| `coburg.1` | 124 | Cobung | Coburg |
| `danzig.12` | 128 | inmediately | immediately |
| `darmstadt.10` | 133 | of ths production | of the production |
| `dessau.5` | 138 | speed boat and | speed boats and |
| `dortmund.2` | 143 | shaft look | shaft lock |
| `dortmund.48` | 150 | "Pubic Utilities" | "Public Utilities" |
| `duisburg.41` | 171 | of ths steel output | of the steel output |
| `ebingen` | 195 | a nunber of | a number of |
| `eisleben.1` | 198 | over tne following | over the following |
| `emden` | 200 | via the look at | via the lock at |
| `erfurt.7` | 203 | Masohinenges. | Maschinenges. |
| `essen` | 207 | up to to the outbreak | up to the outbreak |
| `frankenthal.2` | 226 | with eaoh other | with each other |
| `frankfort-on-main` | 228 | another imortant chemical | another important chemical |
| `geisweid.4` | 259 | steam hamsters | steam hammers |
| `halberstadt.4` | 299 | for these planks | for these planes |
| `hamburg.11` | 307 | Hamhurg | Hamburg |
| `hindenburg.6` | 358 | ooking plant | coking plant |
| `jauer` | 371 | with tie surrounding | with the surrounding |
| `koeln-am-rhein.38` | 402 | obtained fron the | obtained from the |
| `kosel.2` | 415 | miles fron Kosel | miles from Kosel |
| `landau` | 422 | line fron Karlsruhe | line from Karlsruhe |
| `lauta.4` | 426 | are enployed | are employed |
| `lehrte.2` | 427 | inmediately | immediately |
| `leipzig` | 428 | large conmercial public | large commercial public |
| `leipzig` | 428 | an inportant base | an important base |
| `leipzig.28` | 434 | 1938 enployed | 1938 employed |
| `leipzig.50` | 437 | Wollkänmerei | Wollkämmerei |
| `letmathe.2` | 438 | This fim has | This firm has |
| `leverkusen.2` | 440 | pignents | pigments |
| `liegnitz.3` | 442 | Henriettenhüte | Henriettenhütte |
| `ludwigsburg` | 450 | powerstation at | power station at |
| `mannheim.1` | 463 | quay aid loading | quay and loading |
| `mannheim.8` | 465 | Farbeniniustrie | Farbenindustrie |
| `mannheim.10` | 466 | Ludwigshafen-0ppau | Ludwigshafen-Oppau |
| `mannheim.19` | 467 | Diesel ergines | Diesel engines |
| `mannheim.23` | 468 | Honmelwerke | Hommelwerke |
| `mannheim.35` | 470 | factory vas very | factory was very |
| `marienburg` | 472 | line fron Northern | line from Northern |
| `meissen.3` | 476 | filters ard drying | filters and drying |
| `merseburg.3` | 478 | in Germary and | in Germany and |
| `mittweida` | 480 | damnmed | dammed |
| `moers.1` | 480 | Niederzrheinische | Niederrheinische |
| `muenchen.10` | 489 | reservoir fron which | reservoir from which |
| `muenchen.11` | 489 | bought a farther | bought a further |
| `muenchen.13` | 489 | This fim has | This firm has |
| `muenchen.16` | 490 | 0berpfaffenhofen | Oberpfaffenhofen |
| `muenchen.17` | 490 | 0berpfaffenhofen | Oberpfaffenhofen |
| `muenchen.30` | 493 | of this film are | of this firm are |
| `naumburg` | 499 | The industiy normally | The industry normally |
| `neumuenster.4` | 501 | which enployed | which employed |
| `neunkirchen.2` | 502 | Governnent | Government |
| `neuss.8` | 505 | 60O-80O | 600-800 |
| `nuremberg.6` | 515 | thermal powfer station | thermal power station |
| `oberhausen.6` | 522 | mediun/ and | medium/and |
| `offenbach-on-main` | 529 | ackninistrative | administrative |
| `offenbach-on-main.13` | 532 | Ludwig Krunm | Ludwig Krumm |
| `osnabrueck.4` | 538 | which enploy some | which employ some |
| `piesteritz` | 548 | electxic | electric |
| `rastenburg` | 559 | Rastehburg | Rastenburg |
| `recklinghausen.4` | 563 | dry ooal capacity | dry coal capacity |
| `regensburg.12` | 568 | Südddeutsche | Süddeutsche |
| `remscheid.6` | 571 | von der Nahme A.G. | von der Nahmer A.G. |
| `remscheid.19` | 573 | This fim has | This firm has |
| `saarbruecken.7` | 594 | other ooal mines | other coal mines |
| `saarbruecken.8` | 595 | Sulzbaoh | Sulzbach |
| `saarbruecken.11` | 595 | Gottelborn ooal mine | Gottelborn coal mine |
| `saarbruecken.13` | 595 | Burbaoh-Eich | Burbach-Eich |
| `saarbruecken.18` | 597 | some l,500 | some 1,500 |
| `schoeningen` | 606 | Brunswick andis on | Brunswick and is on |
| `schweinfurt.6` | 613 | to ths S.W | to the S.W |
| `schweinfurt.10` | 614 | based op the | based on the |
| `siegen.3` | 624 | gas fron the | gas from the |
| `soest.4` | 631 | hyrdro-electric | hydro-electric |
| `solingen-and-district.18` | 635 | equipmentfor | equipment for |
| `stettin.12` | 649 | Hoohofenwerk | Hochofenwerk |
| `stolberg.8` | 654 | this canpany | this company |
| `stolberg.8` | 654 | Mönsterbusch | Münsterbusch |
| `stuttgart.13` | 660 | experimental wort | experimental work |
| `stuttgart.39` | 665 | is owed and | is owned and |
| `stuttgart.43` | 666 | Fr.Besser Maschninenfabrik | Fr.Hesser Maschinenfabrik |
| `uelzen` | 678 | lines fron Hamburg | lines from Hamburg |
| `ulm.10` | 686 | thatsome | that some |
| `velbert.1` | 688 | supply fron the | supply from the |
| `velten.2` | 690 | anmunition | ammunition |
| `waldeck.1` | 694 | pumped-storage plan, | pumped-storage plant, |
| `waldenburg.3` | 696 | pits ip the | pits in the |
| `waldenburg.3` | 696 | of the towm. | of the town. |
| `weimar.1` | 708 | are inportant makers | are important makers |
| `witten.4` | 729 | the punps, | the pumps, |
| `witten.6` | 729 | number cf 10/50 | number of 10/50 |
| `wolfenhuettel` | 734 | Wolfenbättel | Wolfenbüttel |
| `wuerzburg.12` | 744 | Eisenbahhbedarfs | Eisenbahnbedarfs |

Tippfehler des Drucks bleiben stehen, zum Beispiel „workres“ (`duesseldorf.58`), „caapcity“ (`duesseldorf.8`) oder „ciruit“ (`berlin.35`). Auch die doppelten Einträge in Düsseldorf (`duesseldorf.65` bis `duesseldorf.68`) und Stuttgart (`stuttgart.42`, `stuttgart.43`) stehen so im Druck.

### Unverändert

Alle übrigen Teile des transkribierten Textes entsprechen der Version v2.

## Version v2 (22. Dezember 2026)

DOI: [10.5281/zenodo.25518486](https://doi.org/10.5281/zenodo.25518486)

Änderungen gegenüber der Version v1 vom 7. September 2022 ([10.5281/zenodo.7056750](https://doi.org/10.5281/zenodo.7056750)).

### Seiten, Register und Einträge

* Links zum Digitalisat der Seiten 62, 75, 210, 290 und 345 berichtigt.
* Fehlende Seitenumbrüche 112, 346, 370 und 552 ergänzt.
* Fehlende `xml:id` bei weiteren 24 Seitenumbrüchen ergänzt, damit Verweise auf sie funktionieren.
* 41 defekte Seitenverweise im Register berichtigt und elf Einträge ohne Verweis verlinkt.
* Lizenz von CC BY 4.0 auf CC BY-SA 4.0 geändert. Die Zenodo-Version v1 bleibt unter CC BY 4.0.
* Fehlende Betriebe nach dem Digitalisat ergänzt: Bous (Mannesmann), Burscheid (Goetzwerke), Lechfeld (Airfield) und Oschersleben (AGO). Sie waren bei der XSL-Transformation verloren gegangen, weil bei diesen Orten die Einwohnerzahl fehlt.

### Schreibweise und Prioritäten nach dem Original

* „&“ wiederhergestellt: An 622 Stellen stand „and“, wo das Original „&“ hat, meist in Firmennamen. Grundlage sind der OCR-Text und, wo er unklar war, das Digitalisat. Wo das Original „and“ schreibt, bleibt es dabei.
* „(N/A)“ entfernt: Der Vermerk stand an 38 Stellen, an denen das Original keine Priorität angibt. Er stammte aus der automatischen Aufbereitung.
* Vier Prioritäten nach dem Digitalisat berichtigt: Westendorp & Wehner in Köln (-) statt (3), Schuhfabrik Herz in Offenbach (3) statt (-). Bei den Aircraft Assembly Plants in Leipzig und bei Hermann Kliss in Mettmann gibt das Original keine Priorität an.
* „Lederfabrik Becker und Co.“ (Offenbach) statt „Becker and Co.“
* Schon in v1 vorhandene Vereinheitlichungen sind jetzt im TEI-Header unter `editorialDecl` beschrieben: einheitliche Branchenüberschriften, Wiederholung einer gemeinsamen Priorität bei jedem Betrieb, Wegfall von Kolumnentiteln und Kustoden.

### Koordinaten

**Achtung bei automatischer Auswertung:** `geo` kommt je Ort jetzt zwei- oder dreimal vor und steht in `choice`. Die Dezimalgrade stehen in `reg/geo[@decls='#WGS84']`, Breite und Länge sind durch ein Leerzeichen getrennt.

* Die Angabe des Originals in Grad und Minuten steht in `orig` (`decls="#printed"`). Bisher waren Grad und Minuten wie Dezimalgrade geschrieben (`50.47` statt 50° 47').
* Die umgerechneten Dezimalgrade stehen in `reg`. Sie sind eine Ergänzung des DH Lab (`resp="#DHLab"`).
* Offensichtliche Fehler des Originals sind bei 19 Orten mit `sic` gekennzeichnet und in `corr` berichtigt, ebenfalls durch das DH Lab: Allenstein, Amberg, Anklam, Eisenberg, Emden, Emmerich, Finkenheerd, Frankfort/Oder, Freiberg, Fürstenwalde, Hameln, Heidenau, Ilsenburg, Oppeln, Osterode, Waltershausen, Werder, Zittau und Zoppot.
* Die Regeln stehen im TEI-Header unter `editorialDecl`. Das Projektschema wurde um die nötigen Elemente erweitert.
* Braunschweig: Platzhalter für Koordinaten, Entfernung und Einwohnerzahl entfernt. Das Original macht dazu keine Angaben.
* Salzgitter, Singen und Oelsnitz: Buchstaben in Zahlen (O, l) durch Ziffern ersetzt.

### Unverändert

Alle übrigen Teile des transkribierten Textes entsprechen der Version v1.
