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

The project now includes an initial playable 2D runtime prototype and an Android arm64 debug export workflow. The debug APK must still pass the Android export job and be tested on a physical device before it is considered ready for normal use.

## Build

Open the `app/` folder with Godot 4.5.1. The repository includes an Android arm64 debug export preset. Run the **Build Tata Game Android APK** workflow and download the `Tata-Game-Android-debug` artifact. This is a debug-signed test APK, not a production release. Do not commit personal release signing keys or passwords.

## Current implementation

- Landscape launcher lobby with a link to Game Library.
- Local Game Manager scans installed packs under the app's `user://games` storage.
- ZIP / `.tata-game` importer validates the manifest, rejects unsafe relative paths, limits package file count and uncompressed size, and extracts through a staging folder.
- Installed packs can be listed and removed from Game Library.
- Game saves are not yet implemented.
- A first data-driven 2D runtime prototype is implemented for Pixel Hero; it still requires physical-device testing.

The Android file picker, archive import flow, touch controls, and runtime performance still require testing on a real Android device.

## First playable game milestone

Pixel Hero is the first data-driven 2D platformer demo. Its level is described in JSON and is loaded by the shared Tata Game runtime. The pack contains declarative data, not executable game scripts.

The runtime currently provides:
- left / right movement and jump
- keyboard controls for desktop testing
- touch buttons for Android
- coin collection and a finish flag
- a return path to Game Library

GitHub Actions validates the Pixel Hero manifest and builds a downloadable `.tata-game` artifact. Import and runtime behavior still need real-device testing; this repository update does not yet represent a tested Android APK.

## Android debug build

The `Build Tata Game Android APK` GitHub Actions workflow exports an arm64 debug APK using Godot 4.5.1 and Android SDK build tools. It uses a temporary Android debug keystore in the CI runner; no personal release signing key is stored in the repository. The APK artifact is intended for installation testing only.

## 3D Runtime (prototype)

The Core now routes packages with `content_type: "3d"` to a built-in lightweight 3D runtime. The first sample package is City Driver 3D (`game-packs/city-driver-3d`): low-poly city road, a controllable car, follow camera, touch/keyboard controls, and Low/Medium/High graphics selection. The game pack is declarative JSON and does not contain executable scripts.

The 3D runtime is an early prototype. Validate it through GitHub Actions and test on a physical Android device before treating performance or gameplay as production-ready.
