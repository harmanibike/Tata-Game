# Tata Game Pack Format v1

A `.tata-game` file is the official and only user-facing Tata Game package extension. Internally, the file is a ZIP archive so the Core can validate and extract its contents. Rename a `.zip` file to `.tata-game` only when it was deliberately built to satisfy this package specification; ordinary ZIP archives are rejected by the importer.

## Required manifest

Every package contains `manifest.json` at its root:

```json
{
  "format_version": 1,
  "id": "pixel-hero",
  "title": "Pixel Hero",
  "version": "1.0.0",
  "engine_compatibility": ">=1.0.0",
  "entry_scene": "scenes/main.tscn",
  "orientation": "landscape",
  "content_type": "2d"
}
```

## Game identity, banner, and previews

Each package may include its own presentation metadata in `manifest.json`:

- `banner`: optional path to the main banner image shown in the game library.
- `previews`: optional array of up to 8 gameplay screenshots shown on the game information page.
- `description`: short game description.
- `genre`: genre label.
- `controls`: short control instructions.

All image files are bundled inside the same `.tata-game` package. Supported image formats are PNG, JPG/JPEG, and WebP. Image paths must be relative to the package root and cannot escape the package folder. If no banner is supplied, Tata Game displays its built-in fallback cover.

Example:

```json
{
  "banner": "media/banner.png",
  "previews": [
    "media/screenshot-01.jpg",
    "media/screenshot-02.jpg"
  ],
  "genre": "action-adventure",
  "description": "Jelajahi dunia dan selesaikan berbagai tantangan.",
  "controls": "Joystick kiri untuk bergerak, tombol kanan untuk aksi."
}
```

Place those image files at the matching paths before building the package. The library shows the banner on each game card and an INFO page with the description and screenshots.

## Runtime selection

- `content_type: "moba"` loads the built-in single-player MOBA runtime. The player controls one hero; allied heroes, minions, and opponents are controlled by AI.

## 2D and 3D runtime selection

- `content_type: "2d"` loads the built-in 2D runtime.
- `content_type: "3d"` loads the built-in 3D runtime.
- `content_type: "hybrid"` currently uses the 2D entry runtime until a hybrid scene contract is added.
- Packages remain declarative JSON/assets; runtime behavior is implemented by Tata Game Core, not imported scripts.

## Package rules

- IDs use lowercase letters, numbers, and hyphens.
- The entry scene and every referenced asset must stay inside the package.
- Reject absolute paths, parent-directory traversal (`..`), and symbolic links.
- Initial packages contain scenes, images, audio, 2D sprites, 3D models (`.glb`/`.gltf`), textures, and declarative game data only.
- Packages may use shared built-in templates from Tata Game Core's Asset Library. Unique character models, animations, textures, and sounds belong inside the individual `.tata-game` package.
- The shared Asset Library includes starter templates for complete humanoids, animals, and monsters in 2D/3D. Packs can select a visual style such as semi-realistic, cartoon, or pixel art.
- Arbitrary GDScript or native executable code is not accepted by the initial importer.
- A game requiring a new engine capability must declare a minimum Tata Game Core version.

## Installation lifecycle

1. Read and validate the manifest.
2. Check package size and supported format version.
3. Check compatibility with the installed Tata Game Core.
4. Extract into a temporary staging directory.
5. Verify required files and paths.
6. Move the validated package into the local game library.
7. Keep game saves separate from package files so updating or removing a game does not silently erase progress.

The `.tata-game` extension is enforced by the desktop and Android import flows and by the package build tool. ZIP is an internal container detail, not the file type shown to players.

## Campaign / multi-level games

A manifest may include an ordered `levels` array (1–100 entries). Each item requires a non-empty `title` and a safe package-relative `scene` path; `id` is recommended. Every referenced JSON scene must be included in the `.tata-game` package. The importer validates every path and confirms every level file exists before installation. The runtime shows level progress, offers retry after failure, and advances to the next level after a win. If `levels` is omitted, `entry_scene` is treated as a single-level game for backward compatibility.

Example:

```json
"levels": [
  { "id": "stage-1", "title": "Stage 1 — Forest", "scene": "game.json" },
  { "id": "stage-2", "title": "Stage 2 — Ruins", "scene": "levels/stage-02.json" },
  { "id": "stage-3", "title": "Stage 3 — Castle", "scene": "levels/stage-03.json" }
]
```
