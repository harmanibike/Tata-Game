#!/usr/bin/env python3
"""Create a .tata-game ZIP bundle from a validated game pack folder."""

from __future__ import annotations

import argparse
import sys
import zipfile
from pathlib import Path, PurePosixPath

from validate_game import validate


def create_pack(source: Path, output: Path) -> int:
    source = source.resolve()
    output = output.resolve()
    if output.suffix.lower() != ".tata-game":
        print("Output file must use the .tata-game extension.")
        return 1
    if validate(source) != 0:
        return 1
    output.parent.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(output, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=8) as archive:
        for item in sorted(source.rglob("*")):
            if item.is_symlink():
                print(f"Refusing symbolic link: {item}")
                return 1
            if item.is_file():
                relative = PurePosixPath(item.relative_to(source).as_posix())
                if relative.is_absolute() or ".." in relative.parts:
                    print(f"Unsafe path: {relative}")
                    return 1
                archive.write(item, relative.as_posix())
    print(f"PACKED: {output} ({output.stat().st_size} bytes)")
    return 0


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("source", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    raise SystemExit(create_pack(args.source, args.output))
