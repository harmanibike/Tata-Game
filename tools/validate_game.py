#!/usr/bin/env python3
"""Validate a Tata Game pack directory without executing its contents."""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path, PurePosixPath

ID_PATTERN = re.compile(r"^[a-z0-9]+(?:-[a-z0-9]+)*$")
ALLOWED_CONTENT_TYPES = {"2d", "3d", "hybrid", "moba"}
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
        return fail("content_type must be 2d, 3d, hybrid, or moba")

    entry = PurePosixPath(manifest["entry_scene"])
    if entry.is_absolute() or ".." in entry.parts or not entry.parts:
        return fail("entry_scene must be a safe relative path")

    entry_file = (root / Path(*entry.parts)).resolve()
    if root not in entry_file.parents or not entry_file.is_file():
        return fail("entry_scene does not exist inside the package")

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
