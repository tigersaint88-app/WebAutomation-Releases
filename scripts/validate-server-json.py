#!/usr/bin/env python3
"""Validate the registry entry before copying it to server.json."""

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def validate(path: Path) -> None:
    with path.open(encoding="utf-8") as handle:
        server = json.load(handle)

    name = server["name"]
    description = server["description"]
    version = server["version"]

    assert re.fullmatch(r"[a-zA-Z0-9.-]+/[a-zA-Z0-9._-]+", name), name
    assert len(description) <= 100, f"description is {len(description)} characters, limit is 100"
    assert re.fullmatch(r"\d+\.\d+\.\d+", version), version

    package = server["packages"][0]
    assert package["registryType"] == "npm"
    assert package["version"] == version, "package and server versions differ"
    assert package["transport"]["type"] == "stdio"

    print(f"OK {name} {version}")


if __name__ == "__main__":
    validate(Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / "registry" / "server.json.example")
