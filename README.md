# Retro GTA — iOS app

The Retro GTA game (single HTML file) wrapped in a full-screen iOS app.
Every push builds an unsigned `RetroGTA.ipa` on a free GitHub macOS runner and attaches it to a release.
Sideload it with SideStore, LiveContainer or similar.

- `RetroGTA/game.html` — the game
- `RetroGTA/RetroGTAApp.swift` — the app (one full-screen web view, landscape, no zoom)
- `project.yml` — XcodeGen project
