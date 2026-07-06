#!/usr/bin/env python3
"""Diagnose PyFluent imports and dependency versions without launching Fluent."""

from __future__ import annotations

import importlib
import platform
import sys
from importlib import metadata


PACKAGES = [
    "ansys-fluent-core",
    "protobuf",
    "grpcio",
    "grpcio-health-checking",
]


def package_version(name: str) -> str:
    try:
        return metadata.version(name)
    except metadata.PackageNotFoundError:
        return "not installed"


def main() -> int:
    print(f"python: {sys.version.split()[0]} ({platform.platform()})")
    for package in PACKAGES:
        print(f"{package}: {package_version(package)}")

    try:
        pyfluent = importlib.import_module("ansys.fluent.core")
    except Exception as exc:
        print("pyfluent import: failed")
        print(f"{type(exc).__name__}: {exc}")
        return 1

    print("pyfluent import: ok")
    print(f"pyfluent version: {getattr(pyfluent, '__version__', 'unknown')}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
