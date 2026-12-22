# Änderungen an der TEI-Fassung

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
