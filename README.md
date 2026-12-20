# VexelMini

Vexel Mini is the iOS companion app for Vexel.

## Repository layout

- `App/Sources/` — Swift and SwiftUI application source.
- `App/Resources/` — app assets and bundled resources.
- `Tools/import-builder.html` — browser-based generator for game-package `info.json` files.
- `index.html` — VexelMini project landing page (content to be added).

## Backend

The shared Vexel API, game catalog, and downloadable game packages remain in [techmaster2013/vexel](https://github.com/techmaster2013/vexel). VexelMini consumes that backend rather than maintaining a duplicate.

## Game package metadata

The import builder currently generates `info.json` metadata. The game ZIP format and validation rules are being finalized in the Vexel backend. The favicon named in the metadata is also the icon displayed in the game chooser.
