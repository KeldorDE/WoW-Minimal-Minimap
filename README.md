# MinimalMinimap

Addon für WoW Forever: blendet an der Standard-Minimap die Gebietsleiste und die Uhr aus und rückt die Karte nach oben, damit sie direkt unter einem Panel wie Titan Panel sitzt. Verfolgung, Kalender, Post und Tageszeit bleiben am Kartenrand erreichbar.

## Installation

Das Zip aus dem [neuesten Release](https://github.com/KeldorDE/WoW-Minimal-Minimap/releases/latest) nach `Interface/AddOns` entpacken und WoW neu starten.

## Höhe anpassen

- `/mmm` zeigt den aktuellen Wert.
- `/mmm 25` schiebt die Karte höher, `/mmm 15` tiefer (Standard: 20, erlaubt: -100 bis 100).

## Releases

Jeder Push auf `main` erstellt automatisch ein Release mit fertigem Zip und erhöht dabei die letzte Stelle der Version (1.2.0 → 1.2.1). Für einen größeren Sprung die Version in `MinimalMinimap.toc` selbst eintragen, zum Beispiel `1.3.0`; sie wird dann unverändert übernommen.
