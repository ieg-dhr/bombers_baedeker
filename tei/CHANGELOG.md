# Änderungen an der TEI-Fassung

## Version v3 (in Vorbereitung)

Änderungen gegenüber der Version v2. Alle Eingriffe in Einträge wurden am Digitalisat geprüft.

### Feste IDs

**Achtung bei automatischer Auswertung:** Die Zahl der Einträge steigt von 3.128 auf 3.178, siehe unten.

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

### Schreibfehler der Transkription

* `kassel.10`: „Henschel“ statt „enschel“, Schlusspunkt ergänzt. `kassel.9`: überzähliges „H“ entfernt, „programme“ statt „progranme“.
* `breslau.5`: „are of local importance only.“ statt „are. of local importance only“.
* Prioritäten „(—)“ und „()-)“ im Text sind jetzt als „(-)“ ausgezeichnet: `dortmund.61`, `hanover.32`, `riesa.4`, `weida.2`.

### Unverändert

Alle übrigen Teile des transkribierten Textes entsprechen der Version v2. Das Schema wurde nicht geändert.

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
