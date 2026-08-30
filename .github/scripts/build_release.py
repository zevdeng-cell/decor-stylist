#!/usr/bin/env python3
"""Build the distributable decor-stylist zip for GitHub Releases.

Runs from the repo root (as a GitHub Actions step). The archive name is
derived from VERSION, e.g. decor-stylist-v1.1.0.zip.
"""
import os
import re
import zipfile

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
os.chdir(ROOT)

with open("VERSION", encoding="utf-8") as f:
    version = f.read().strip()
if not re.match(r"^\d+\.\d+\.\d+$", version):
    raise SystemExit(f"Bad VERSION: {version!r}")

OUT_DIR = "dist"
os.makedirs(OUT_DIR, exist_ok=True)
out = os.path.join(OUT_DIR, f"decor-stylist-v{version}.zip")

include = [
    "decor-stylist",
    "install.sh",
    "README.md",
    "README.zh-CN.md",
    "CHANGELOG.md",
    "VERSION",
    "LICENSE",
    "CONTRIBUTING.md",
]

with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED) as z:
    for name in include:
        if os.path.isdir(name):
            for root, dirs, files in os.walk(name):
                for f in sorted(files):
                    p = os.path.join(root, f)
                    z.write(p, p.replace(os.sep, "/"))
        elif os.path.isfile(name):
            z.write(name, name)
        else:
            raise SystemExit(f"Missing path: {name}")

print(f"Built {out} ({os.path.getsize(out)} bytes)")
