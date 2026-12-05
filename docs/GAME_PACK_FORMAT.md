# Tata Game Pack Format (Draft v1)

A `.tata-game` file is planned as a ZIP archive with a different extension.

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

## 2D and 3D runtime selection

- `content_type: "2d"` loads the built-in 2D runtime.
- `content_type: "3d"` loads the built-in 3D runtime.
- `content_type: "hybrid"` currently uses the 2D entry runtime until a hybrid scene contract is added.
- Packages remain declarative JSON/assets; runtime behavior is implemented by Tata Game Core, not imported scripts.

## Package rules

- IDs use lowercase letters, numbers, and hyphens.
- The entry scene and every referenced asset must stay inside the package.
- Reject absolute paths, parent-directory traversal (`..`), and symbolic links.
- Initial packages contain scenes, images, audio, and declarative game data only.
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

This format is a draft and will be finalized with the first importable game pack.
