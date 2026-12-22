# Karten

## Aktuelle Karte (2026)

![Karte der 519 Orte mit gedruckten Koordinaten. Blaue Punkte zeigen die umgerechneten Angaben des Originals, orangefarbene Rauten die 19 durch das DH Lab berichtigten Orte.](Koordinaten_Karte_2026.png)

Die Karte zeigt die 519 Orte, für die das Original Koordinaten angibt. Grundlage sind die Dezimalgrade in [tei/bombers_baedeker.xml](../tei/bombers_baedeker.xml) (`reg/geo[@decls='#WGS84']`), umgerechnet aus den gedruckten Graden und Minuten.

* Bei 19 Orten hat das DH Lab einen offensichtlichen Fehler des Originals berichtigt. Sie sind auf der Karte als Rauten gekennzeichnet.
* Zweifelhafte Angaben des Originals sind nicht korrigiert. Solche Orte erscheinen dort, wo das Original sie verortet.
* Die gedruckten Minuten sind meist auf 5 gerundet, die Lage ist daher nur auf einige Kilometer genau.

Datei | Inhalt
-------- | ----------
`Koordinaten_Karte_2026.png` | Karte, Kartengrundlage: Natural Earth (gemeinfrei), heutige Grenzen
`coords_dariah_format_2026.csv` | Koordinaten der Karte im Format für den [DARIAH-DE Geo-Browser](https://geobrowser.de.dariah.eu/), mit der gedruckten Angabe im Feld `Description`

## Veraltet: Karte von 2021

> **Bitte nicht mehr verwenden.** Diese Karte und ihre Daten zeigen falsche Positionen. Sie bleiben nur zur Dokumentation erhalten.

Damals wurden Grad und Minuten wie Dezimalgrade gelesen, zum Beispiel 50° 47' als 50,47 statt 50,783. Die Orte liegen dadurch im Durchschnitt etwa 30 km falsch. Erkennbar ist das an den leeren Streifen zwischen den Punkten: Minuten gehen nur bis 59, deshalb bleibt der Bereich von ,60 bis ,99 immer frei. `Koordinaten_Raster_2021_veraltet.PNG` macht diese Streifen mit roten Linien sichtbar.

![Veraltete Karte von 2021 mit falschen Positionen](Koordinaten_Dariah_visualisierung_2021_veraltet.PNG)

Datei | Inhalt
-------- | ----------
`Koordinaten_Dariah_visualisierung_2021_veraltet.PNG` | Bildschirmfoto aus dem DARIAH-DE Geo-Browser
`Koordinaten_Raster_2021_veraltet.PNG` | dieselbe Karte mit eingezeichnetem Raster
`coords_dariah_format_2021_veraltet.csv` | zugehörige Koordinaten
