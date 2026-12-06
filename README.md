# Tata Game

Tata Game is a landscape-oriented Android game launcher and shared game runtime for original 2D and 3D games.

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

A `.tata-game` package is the only user-facing game-pack format. Internally it is a ZIP container with a manifest and game assets/data. Initial packs use validated declarative content rather than arbitrary executable scripts. New gameplay systems that require engine changes may require a Tata Game Core update.

## Development status

The project now includes an initial playable 2D runtime prototype and an Android arm64 debug export workflow. The debug APK must still pass the Android export job and be tested on a physical device before it is considered ready for normal use.

## Build

Open the `app/` folder with Godot 4.5.1. The repository includes an Android arm64 debug export preset. Run the **Build Tata Game Android APK** workflow and download the `Tata-Game-Android-debug` artifact. This is a debug-signed test APK, not a production release. Do not commit personal release signing keys or passwords.

## Current implementation

- Landscape launcher lobby with a link to Game Library.
- Local Game Manager scans installed packs under the app's `user://games` storage.
- `.tata-game` importer validates the manifest, rejects unsafe relative paths, limits package file count and uncompressed size, and extracts through a staging folder. Ordinary `.zip` files are not accepted by the app.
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

The 3D runtime is an early prototype. A shared Asset Library now provides reusable full-body 2D humanoid/monster shapes and 3D humanoid, animal, and monster templates; the 3D city sample uses full-body pedestrians and an animal model. These are starter procedural models, not final high-detail imported art. Validate through GitHub Actions and test on a physical Android device before treating performance or gameplay as production-ready.


## Shared Asset Library

- `app/scripts/asset_library.gd` provides reusable character templates for 2D and 3D.
- 2D templates: complete humanoid body parts and a creature/monster template.
- 3D templates: humanoid, quadruped animal, and monster body-part assemblies.
- Built-in templates live once in Tata Game Core; individual `.tata-game` packs may include unique `.glb`/`.gltf`, textures, sprite sheets, and audio.
- These procedural starter models establish the body-part and runtime contract. They are not intended to replace polished character art, rigged skeletal animation, or bespoke models in finished games.
- Character templates are deliberately stylized/semi-realistic rather than photorealistic and should be optimized for mobile.

## Multi-level campaigns

The 2D Pixel Hero and 3D City Driver sample packs now define three ordered stages/routes each. The shared runtimes display the current stage, advance after completing a level, offer retry after failure, and show a campaign-complete screen at the end. Pack authors can add up to 100 level entries through the manifest `levels` array; older single-scene packs remain supported.


## Tata Moto Racing

A new standalone 3D motorcycle racing pack, `game-packs/tata-moto-racing`, uses the shared 3D runtime with a rear follow camera, procedural sport motorcycle and rider, rider lean while steering, touch acceleration/braking/steering, AI racers, and three championship circuits. The pack is data-only and distributed as `.tata-game`; the runtime update is part of Tata Game Core and requires an updated APK to support the motorcycle vehicle mode. The pack is built by the project validation workflow.
