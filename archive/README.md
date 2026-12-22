# Frühere Fassungen

Diese Dateien dokumentieren die Entstehung der TEI-Fassung und werden nicht mehr gepflegt. Maßgeblich ist [tei/bombers_baedeker.xml](../tei/bombers_baedeker.xml).

Datei oder Ordner | Inhalt | Wohlgeformtes XML
-------- | ---------- | ----------
`bomber_ocr_final.txt` | OCR-Text | –
`bomber_output.xml` | früher Stand der XML-Ausgabe | nein
`bomber_output/` | Ausgabe von `run_extraction.py`, dazu eine eingerückte Fassung (`validlb`) | ja
`bomber_output_ext/` | mit Postscripts, Karten und ergänzten Prioritäten „(N/A)“; auf Zenodo: [10.5281/zenodo.5562243](https://doi.org/10.5281/zenodo.5562243) | nein
`bomber_output_edited/` | redaktionell korrigierter Text; auf Zenodo: [10.5281/zenodo.6370214](https://doi.org/10.5281/zenodo.6370214) | nein

Der Inhalt der XML- und Textdateien ist unverändert. Damit sich die nicht wohlgeformten Dateien einlesen lassen, sind Korrekturen nötig:

* `bomber_output_ext/` und `bomber_output_edited/` (alle vier Dateien): Die erste Zeile mit den Namen vor der XML-Deklaration entfernen.
* `bomber_output_edited/bomber_output_part1_ed.xml`: Zusätzlich passt das Start-Tag `Rubber_and_Textiles` (Zeile 4796) nicht zum End-Tag `Rubber_and_Tyres` (Zeile 4799).
* `bomber_output_edited/bomber_output_part2_ed.xml`: Zusätzlich gibt es rund zehn fehlerhafte Stellen, etwa `<city name"MANSFELD">` ohne Gleichheitszeichen (Zeile 983), falsch geschriebene Start-Tags wie `<Descritpion>` und nicht geschlossene Elemente.
* `bomber_output.xml`: Unter anderem enthalten Elementnamen Leerzeichen, etwa `<Public Utility Services>`.

Lizenz: CC BY-SA 4.0, siehe [LICENSE-DATA](../LICENSE-DATA).
