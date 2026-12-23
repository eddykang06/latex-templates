#!/usr/bin/env python3
"""usage: python new.py <template> <name> [dir]"""
import shutil
import sys
from pathlib import Path

root = Path(__file__).parent
if len(sys.argv) not in (3, 4):
    sys.exit(__doc__)
src = root / "templates" / sys.argv[1]
dst = Path(*sys.argv[3:], sys.argv[2]).expanduser()

if not src.is_dir():
    names = ", ".join(sorted(p.name for p in (root / "templates").iterdir()))
    sys.exit(f"no template '{sys.argv[1]}'. available: {names}")
if dst.exists():
    sys.exit(f"{dst} already exists")

shutil.copytree(root / "common", dst)
shutil.copytree(src, dst, dirs_exist_ok=True)
shutil.make_archive(str(dst), "zip", dst)
print(f"created {dst} and {dst}.zip")
