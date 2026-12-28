# MinimalMinimap

Addon for WoW Forever: hides the zone bar and the clock on the default minimap and moves the map up so that it sits directly below a panel such as Titan Panel. Tracking, calendar, mail and the day/night dial stay available at the map edge.

## Installation

Extract the zip from the [latest release](https://github.com/KeldorDE/WoW-Minimal-Minimap/releases/latest) into `Interface/AddOns` and restart WoW.

## Adjusting the height

- `/mmm` shows the current value.
- `/mmm 25` moves the map higher, `/mmm 15` lower (default: 20, allowed: -100 to 100).

## Releases

Every push to `main` automatically creates a release with an installable zip and raises the patch version (1.2.0 → 1.2.1). For a bigger step, set the version in `MinimalMinimap.toc` yourself, for example `1.3.0`; it is then used as is.
