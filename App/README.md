# VexelMini iOS app

This is the initial source migration from GamePlaza Go. Existing SwiftUI screens and services are preserved as the starting point; the app identity and Xcode project have been renamed for VexelMini.

## Open in Xcode

Open `VexelMini.xcodeproj` and select the `VexelMini` scheme.

## Firebase setup

The original private `GoogleService-Info.plist` was not included in the source archive and must not be committed. Add the VexelMini Firebase configuration file locally before enabling feedback submission. The app now skips Firebase initialization when that file is absent, and feedback reports a configuration error until Firebase is connected.

## Game catalog

`Resources/games.json` is intentionally an empty placeholder. VexelMini will load the shared catalog from the Vexel backend rather than carrying a second copy of the old GamePlaza catalog.
