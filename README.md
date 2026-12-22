# Bomber's Baedeker

„The Bomber's Baedeker. A Guide to the Economic Importance of German Towns and Cities“ (2. Auflage, 1944) wurde im Zweiten Weltkrieg vom britischen Foreign Office und dem Ministry of Economic Warfare zusammengestellt. Das zweibändige Werk verzeichnet deutsche Städte mit ihrer kriegswichtigen Infrastruktur und Industrie. Dieses Repository enthält den Volltext als TEI/XML, die Vorstufen und den Code, mit dem die ersten XML-Fassungen erzeugt wurden.

## Die TEI-Fassung

**[tei/bombers_baedeker.xml](tei/bombers_baedeker.xml)** ist die maßgebliche Fassung: beide Bände mit Register, Seitenumbrüchen und Links zum [Digitalisat der Universitätsbibliothek Mainz](https://gutenberg-capture.ub.uni-mainz.de/histbuch/content/titleinfo/452051).

* Veröffentlicht auf Zenodo: [10.5281/zenodo.25542120](https://doi.org/10.5281/zenodo.25542120) (Version v4, 2026), zusammen mit dem Schema und dem Änderungsverzeichnis
* Frühere Versionen: [10.5281/zenodo.25521563](https://doi.org/10.5281/zenodo.25521563) (Version v3, 2026), [10.5281/zenodo.25518486](https://doi.org/10.5281/zenodo.25518486) (Version v2, 2026) und [10.5281/zenodo.7056750](https://doi.org/10.5281/zenodo.7056750) (Version v1, 2022). Die Änderungen stehen in [tei/CHANGELOG.md](tei/CHANGELOG.md).
* Immer zur neuesten Version führt [10.5281/zenodo.7056749](https://doi.org/10.5281/zenodo.7056749).

Die Koordinaten stehen in der Form des Originals (Grad und Minuten) in der Datei, daneben umgerechnet in Dezimalgrad. Umrechnungen und Korrekturen offensichtlicher Fehler sind als Ergänzungen des DH Lab gekennzeichnet (`resp="#DHLab"`). Die Regeln dafür stehen im TEI-Header unter `editorialDecl`.

Maßgebliche Vorlage des Textes ist das [Digitalisat der Universitätsbibliothek Mainz](https://gutenberg-capture.ub.uni-mainz.de/histbuch/content/titleinfo/452051). Ab Version v3 sind Abweichungen vom Druck im Text gekennzeichnet: `orig`/`reg` für vereinheitlichte Formen, `sic`/`corr` für Berichtigungen, `supplied` für Ergänzungen. Fehler des Drucks bleiben stehen. Anmerkungen des DH Lab stehen in `note type="editorial"`.

Orte und Einträge haben ab Version v3 feste IDs (`xml:id`), zum Beispiel `kassel` für den Ort und `kassel.10` für einen Eintrag. Einmal vergebene IDs bleiben unverändert.

Prüfen lässt sich die Datei mit dem Projektschema:

```
xmllint --noout --relaxng common/bombers_baedeker.rng tei/bombers_baedeker.xml
```

Das Schema `common/bombers_baedeker.rng` ist eine Anpassung der TEI (P5, Version 4.3.0) und lässt nur die Elemente zu, die in der Datei vorkommen.

Die XSL-Transformation in `trans/` (XSLT 2.0) hat aus der korrigierten XML-Fassung das Grundgerüst der TEI-Datei erzeugt: Orte und Branchen. Sie besteht aus zwei Schritten, zuerst `xml_start2xml_1_structure.xsl`, dann `xml_start2xml_2_rework.xsl`. Header, einzelne Betriebe mit Prioritäten und Registerverweise wurden danach ergänzt. Die Eingabedatei ist nicht veröffentlicht.

Datenmodell und Transformation stammen von [textloop](https://textloop.de/) (Martina Gödel) in Zusammenarbeit mit Thorsten Wübbena.

## Zitieren

> Wübbena, Thorsten; Gödel, Martina: The Bomber's Baedeker. A Guide to the Economic Importance of German Towns and Cities. Version v4. Zenodo, 2026. https://doi.org/10.5281/zenodo.25542120

Die Angaben stehen maschinenlesbar in [CITATION.cff](CITATION.cff).

## In der Lehre

Schmunk, Stefan: Lehrszenario zur Vermittlung von Dateninterpretation, Kontextualisierung historischer Informationssysteme und Visualisierung: Datensatz „Bomber's Baedeker“. Zenodo, 2025. https://doi.org/10.5281/zenodo.16811548 (Sammlung von Lehrszenarien der Task Area „Data Literacy“, NFDI4Memory)

## Lizenz

* **Daten und Texte:** [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.de), siehe [LICENSE-DATA](LICENSE-DATA). Das gilt für alles, was kein Code ist. Die Zenodo-Version v1 der TEI-Fassung steht unter CC BY 4.0. Bitte das Leibniz-Institut für Europäische Geschichte (IEG) nennen.
* **Code:** GPL-3.0, siehe [LICENSE](LICENSE). Das betrifft `functions.py`, `run_extraction.py`, `show_entry` und die Skripte in `preprocessing_algorithm/` und `extract_city_page_url/`, das Schema in `common/` und die XSL-Dateien in `trans/`.
* **Hinweis:** Das Schema enthält Material des TEI Consortium, das unter der BSD-2-Lizenz oder CC BY-SA 3.0 steht. Der Vermerk in der Datei muss erhalten bleiben.

## Aufbau des Repositorys

Ordner | Inhalt
-------- | ----------
`tei/` | TEI-Fassung und Änderungsverzeichnis
`common/` | Projektschema (RELAX NG)
`trans/` | XSL-Transformation von der XML- zur TEI-Fassung
`archive/` | frühere Fassungen, siehe [archive/README.md](archive/README.md)
`bomber_input/` | OCR-Texte der beiden Bände, roh und bereinigt
`city_index/` | Städteregister
`extract_city_page_url/` | Zuordnung der Seiten zu den Links der UB Mainz
`preprocessing_algorithm/` | Skript zur Bereinigung des OCR-Textes
`visualisation/` | Karten der Orte und Koordinaten für den DARIAH-DE Geo-Browser, siehe [visualisation/README.md](visualisation/README.md)
`docs/` | Projektseite (GitHub Pages)

## Automatische Extraktion strukturierter Daten mit Python

Dieses Projekt beinhaltet die automatische Extraktion strukturierter Daten aus Text und deren Speicherung
in XML-Format.

Der folgende Teil beschreibt das Skript von 2020/21, mit dem die Vorstufen in `archive/bomber_output` erzeugt wurden. Er liefert einen Überblick über die Funktionsweise des Programmcodes. Bei Fragen können Sie gerne
Kontakt aufnehmen.

### Starten des Programms

Für das Ausführen des Programms muss ledeglich die Datei "run_extraction.py"
ausgeführt werden. Dabei ist zu beacheten, dass in dieser die Dateipfade für die Eingabedokumente (die 2 Bände des Bomber's Baedker)
sowie die der auszugebenden XML-Dateien festgelegt werden. Falls Sie das Programm lokal durchführen wollen, müssen die Pfade eventuell dementsprechend angepasst werden.

### Ein- und Ausgabe

Die Eingabedateien befinden sich im Ordner "bomber_input": 
* BB1_CLEAN_H_C_V2.txt für Band 1
* BB2_CLEAN_H_C_V2.txt für Band 2 

Das Skript schreibt in den Ordner "bomber_output", den es bei Bedarf anlegt. Die archivierten Ausgabedateien befinden sich im Ordner "archive/bomber_output":
* bomber_output_part1.xml für Band 1
* bomber_output_part2.xml für Band 2

#### Ergänzung
Im Verzeichnis "archive/bomber_output_ext" befinden sich nochmals überabeitete Ausgabedateien (Postscripts und Karten mit URLs hinzugefügt, fehlende Prios mit (N/A) ergänzt).

### Funktionsweise des Algorithmus

Der Algorithmus lässt sich in 3 Schritte aufteilen:
* Erkennen von Mustern im Text
* Sammeln der erkannten Textinhalte
* Speichern der gesammelten Daten im XML-Format

#### Erkennen von Mustern im Text

Die Funktionen mit denen gearbeitet wird befinden sich in der Datei "functions.py".
Für die Erkennung der Textmuster gibt es folgende Funktionen:
* find_cities_detailed für Städtenamen
* find_city_state für das Bundesland
* find_city_coordinates für die Koordinaten
* find_city_distances für die Entfernungen der Städte zu London
* find_city_population für die Einwohnerzahl
* extract_description für die Beschreibung, sowie die strategischen Ziele jeder Stadt
* generate_url Erzeugt anhand einer URL-Liste, zu jeder Seitenzahl, die passende URL der UB Mainz

Für das Erkennen der Städtenamen wurde mit regulären Ausdrücken gearbeitet. Beispielsweise können alle Städtenamen von A-K mit folgendem Ausdruck erkannt werden:
> regex = r'^[A-K][A-ZÄÖÜ_\s-]{3,}'

Dieser legt fest, dass das aktuelle Element nur aus Großbuchstaben von A-Z (inkl. Umlaute) bestehen darf und mindestens 3 Zeichen lang sein muss. Da der Text Zeile für Zeile untersucht wird und die Städtenamen im Originaltext
immer in Großbuchstaben dargestellet werden, können so die Städte erkannt werden.
Diese Zeilen dienen auch als Identifikation für den Beginn eines Eintrages zu einer Stadt. Ausserdem werden sie benutzt um das Bundesland zu finden, dieses folgt immmer in Klammern auf einen Stadtnamen.

Die auf einen Stadtnamen folgende Zeile ist immer die, die die Koordinaten, Entfernung zu London und die Einwohnerzahlen beinhaltet. 
Diese Zeile wird von den entsprechenden Funktionen aufgeteilt um Informationen ausfindig zu machen.
Im Falle der Koordinaten wird nach dem Zeichen "°" gesucht, da dieses immer enthalten sein muss. Bei der Entfernung zu London wird nach dem Ausdruck "miles:" gesucht. Da nun zwei von drei Elementen dieser Zeile identifiziert 
werden können, wird die Einwohnerzahl als das dritte Element definiert, also das, auf das keine der beiden vorhergehenden Muster zutreffen.

Bei den Beschreibungstexten wird das ganze etwas komplexer. Hier wurde per Hand eine Liste der strategischen Kategorien definiert, die in einer Stadt vorkommen können. Sobald einer dieser im Fließtext auftaucht, wird der
darrauffolgende Text, bis zum nächsten Vorkommen einer Kategorie, mit dem Kategorienamen gespeichert. Der Text, der vor der ersten Kategorie vorkommt, wird als allgemeine Beschreibung übergeben.

### Sammeln der erkannten Textinhalte

Jede der oben genannten Funktionen liefert eine Liste der erkannten Inhalte. Diese haben alle die gleiche Länge, ein Eintrag pro Eintrag im Original. Das bedeutet der 3. Eintrag in der Liste der Einwohnerzahlen, gehört zum
3. Eintrag in der Städteliste. Für die weitere Verarbeitung werden diese Listen nun in der Funktion "create_data_dic" in eine Dictionary umgewandelt. Im Gegensatz zu einer Liste die Werte enthält ([A, B, C]), wird bei einem
Dictionary jedem Wert ein Schlüssel zugeordnet ({Key1: A, Key2: B, Key3: C}). Dadurch können die Daten nun so gespeichert werden, dass klar ist welche Informationen sie enthalten ({'cities': city_names}).
Auf diese Weise haben wir eine Dictionary mit Listen erstellt, die schon alle benötigten Informationen enthalten.

### Speichern der gesammelten Daten im XML-Format

Im letzten Schritt muss dieses Dictionary dann in eine XML-Datei eingefügt werden. Die Grundstruktur diese wurde vorher schon erstellt, damit nicht in eine komplett leere Datei geschrieben wird.
Der gesamte Prozess des Exports wird mithilfe der Funktion "insert_cities_xml" durchgeführt. 
Nun werden alle Inhalte aus dem Data-Dictionary eingelesen, sowie, aus einer externen CSV-Datei, die Seitenzahlen aus dem Originaldokument. Nun kann eine XML-Baumstruktur erzeugt werden, an die zuerst die Städtenamen angefügt
werden. Anschließend wird jeder Stadt-Eintrag mit den dazugehörigen Informationen gefüllt.
Als letzten Schritt wird die XML-Datei exportiert und entstandene HTML-Entitäten werden aufgelöst.



### Legende zu Änderungen im Raw-ABBYY-Digitalisat des Bombers Baedeker

Diese Änderungen sind notwendig, damit die Python-Pipeline fehlerfrei laufen kann:

1. "PRIORITY RATING" der "LOCATIONS" wurden mit "(N/A)" aufgefüllt, wenn keine Priorität angegeben wurden. (In der TEI-Fassung ab Version v2 wieder entfernt.)

2. Mehrfachklammern 
)								(3)
) (3) wurden umgeschrieben zu   (3)
) 								(3)

3. Fehler und Abweichungen durch Verfasser für "industrial headings" wurden korrigiert.

4. Fehler und Abweichungen durch Verfasser für Formatierungen wurden korrigiert.

5. Einfügen beschreibender Seitenzahlen z.B. "- T -" für den Buchtitel.

6. Abgekürzte "industrial headings", wenn diese im Fließtext vorkommen:
	"Transportation" => Tr.
	"Public Utility Services" => Pus.
	"Solid Fuels" => SolF.
	"Liquid Fuels and Substitutes" => LqiFaS.
	"Shipbuilding" => Sb.
	"Engineering and Armaments" => EngA.
	"Chemicals and Explosives" => CaE.
	"Textiles, Rayon, Pulp and Paper" => TRPP.
	"Iron and Steel" => IrSt.
	"Rubber and Tyres" => RuTy.
	"Leather" => Leat.
	"Foodstuffs" => Foods.
	"Non-Ferrous Metal Manufacture and Fabrication" => NFmmaF.
	"Iron, Steel and Ferro-Alloys" => ISaFA.

7. Ergänzung fehlender Metadaten
	Betroffen sind: BRAUBACH (Rhineland), BRAUNSCHWEIG (Brunswick), BURSCHEID (Rhineland)
	Ergänzt wurde jeweils: 10° 10' N. 10° 10' E: 100 miles: ( )


