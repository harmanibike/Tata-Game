#!/usr/bin/env python3
"""Validate a Tata Game pack directory without executing its contents."""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path, PurePosixPath

ID_PATTERN = re.compile(r"^[a-z0-9]+(?:-[a-z0-9]+)*$")
ALLOWED_CONTENT_TYPES = {"2d"}
ALLOWED_ORIENTATIONS = {"landscape", "portrait"}


def fail(message: str) -> int:
    print(f"INVALID: {message}")
    return 1


def validate(pack_dir: Path) -> int:
    root = pack_dir.resolve()
    manifest_path = root / "manifest.json"

    if not manifest_path.is_file():
        return fail("manifest.json is missing")

    try:
        manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        return fail(f"manifest.json cannot be read: {exc}")

    required = {
        "format_version",
        "id",
        "title",
        "version",
        "engine_compatibility",
        "entry_scene",
        "orientation",
        "content_type",
    }
    missing = sorted(required - manifest.keys())
    if missing:
        return fail(f"missing fields: {', '.join(missing)}")

    if manifest["format_version"] != 1:
        return fail("unsupported format_version; expected 1")

    if not isinstance(manifest["id"], str) or not ID_PATTERN.fullmatch(manifest["id"]):
        return fail("id must use lowercase letters, numbers, and hyphens")

    for field in ("title", "version", "engine_compatibility", "entry_scene"):
        if not isinstance(manifest[field], str) or not manifest[field].strip():
            return fail(f"{field} must be a non-empty string")

    if manifest["orientation"] not in ALLOWED_ORIENTATIONS:
        return fail("orientation must be landscape or portrait")

    if manifest["content_type"] not in ALLOWED_CONTENT_TYPES:
        return fail("content_type must be 2d")

    if manifest.get("game_mode", "") not in {"", "snake"}:
        return fail("game_mode must be empty or snake")

    entry = PurePosixPath(manifest["entry_scene"])
    if entry.is_absolute() or ".." in entry.parts or not entry.parts:
        return fail("entry_scene must be a safe relative path")

    entry_file = (root / Path(*entry.parts)).resolve()
    if root not in entry_file.parents or not entry_file.is_file():
        return fail("entry_scene does not exist inside the package")

    levels = manifest.get("levels", [])
    if not isinstance(levels, list) or len(levels) > 100:
        return fail("levels must be an array of at most 100 entries")
    for index, level in enumerate(levels):
        if not isinstance(level, dict) or not isinstance(level.get("title"), str) or not level["title"].strip():
            return fail(f"level {index + 1} must have a non-empty title")
        scene = level.get("scene")
        if not isinstance(scene, str) or not scene:
            return fail(f"level {index + 1} must have a scene path")
        level_path = PurePosixPath(scene)
        if level_path.is_absolute() or ".." in level_path.parts or not level_path.parts:
            return fail(f"level {index + 1} has an unsafe scene path")
        level_file = (root / Path(*level_path.parts)).resolve()
        if root not in level_file.parents or not level_file.is_file():
            return fail(f"level {index + 1} scene does not exist inside the package")

    image_extensions = {".png", ".jpg", ".jpeg", ".webp"}
    media_paths: list[str] = []
    if "banner" in manifest and manifest["banner"]:
        if not isinstance(manifest["banner"], str):
            return fail("banner must be a package-relative image path")
        media_paths.append(manifest["banner"])
    if "previews" in manifest:
        if not isinstance(manifest["previews"], list) or len(manifest["previews"]) > 8:
            return fail("previews must be an array of at most 8 image paths")
        if not all(isinstance(item, str) for item in manifest["previews"]):
            return fail("every preview path must be a string")
        media_paths.extend(manifest["previews"])
    for media_path in media_paths:
        media = PurePosixPath(media_path)
        if media.is_absolute() or ".." in media.parts or not media.parts:
            return fail(f"unsafe image path: {media_path}")
        if media.suffix.lower() not in image_extensions:
            return fail(f"unsupported image format: {media_path}")
        media_file = (root / Path(*media.parts)).resolve()
        if root not in media_file.parents or not media_file.is_file():
            return fail(f"image does not exist inside package: {media_path}")

    for item in root.rglob("*"):
        if item.is_symlink():
            return fail(f"symbolic links are not allowed: {item.relative_to(root)}")
        resolved = item.resolve()
        if item.is_file() and root not in resolved.parents:
            return fail(f"file escapes package directory: {item.relative_to(root)}")

    print(f"VALID: {manifest['id']} ({manifest['version']})")
    return 0


if __name__ == "__main__":
    target = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(".")
    raise SystemExit(validate(target))
