# Tata Game

Tata Game is a landscape-oriented Android game launcher for original retro-style games made for the Tata Game platform.

## Project direction

- **App name:** Tata Game
- **Repository:** `Tata-Game`
- **Engine:** Godot 4
- **Initial focus:** lightweight 2D retro games
- **Planned capability:** 2D and 3D game support in the core
- **Orientation:** landscape / handheld-console layout
- **Storage:** local game library and local save data
- **Game management:** download, import, update, and remove individual game packs

## Architecture

- `app/` — Godot Android application and launcher
- `app/scenes/` — boot, lobby, library, store, importer, and settings screens
- `app/scripts/` — launcher and game-library logic
- `game-packs/` — original game content
- `catalog/` — game catalog metadata
- `tools/` — pack validation and packaging tools
- `.github/workflows/` — automated project checks

## Game packs

The planned `.tata-game` package is a ZIP-based content bundle containing a manifest and game assets/data. Initial packs will use validated declarative content rather than arbitrary executable scripts. New gameplay systems that require engine changes may require a Tata Game Core update.

## Development status

The repository is at the starter-project stage. Android export presets, signing configuration, downloadable catalog delivery, and the first playable game will be added and tested in later milestones.

## Build

Open the `app/` folder with Godot 4. Use an Android export preset and matching Godot export templates to produce an APK. Do not commit signing keys or passwords; configure them as GitHub Actions secrets when automated release signing is added.

## Current implementation

- Landscape launcher lobby with a link to Game Library.
- Local Game Manager scans installed packs under the app's `user://games` storage.
- ZIP / `.tata-game` importer validates the manifest, rejects unsafe relative paths, limits package file count and uncompressed size, and extracts through a staging folder.
- Installed packs can be listed and removed from Game Library.
- Game saves are not yet implemented.
- The first runtime for actually launching imported games is not yet implemented; the current milestone covers library and package management only.

The Android file picker and archive import flow still require testing on a real Android device.

## First playable game milestone

Pixel Hero is the first data-driven 2D platformer demo. Its level is described in JSON and is loaded by the shared Tata Game runtime. The pack contains declarative data, not executable game scripts.

The runtime currently provides:
- left / right movement and jump
- keyboard controls for desktop testing
- touch buttons for Android
- coin collection and a finish flag
- a return path to Game Library

GitHub Actions validates the Pixel Hero manifest and builds a downloadable `.tata-game` artifact. Import and runtime behavior still need real-device testing; this repository update does not yet represent a tested Android APK.
