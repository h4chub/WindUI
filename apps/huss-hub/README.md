# Huss Hub application

This application consumes the maintained WindUI library through `Hub.Start({Library=WindUI})`.

The application owns Home/Game/Universal/Settings/About, configuration schemas and profiles, optional diagnostics, scope cleanup and the empty environment registry. Generic UI components and themes belong to root `src/`.

The library never requires this directory. `npm run build:app` has a separate entry point and output. Studio test harnesses belong to root `tests/studio/`.

Preferences use session storage unless a host explicitly supplies a trusted Read/Write adapter. Automatic saving is debounced, corrupt input blocks overwrites, profiles require explicit replacement, and import/export validates schema 1. No game-specific modules have been added.
