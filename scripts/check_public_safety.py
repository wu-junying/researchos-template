#!/usr/bin/env python3
from pathlib import Path
import sys

ROOT = Path.cwd()
SKIP_DIRS = {".git", ".obsidian", "__pycache__", "node_modules"}
DANGEROUS_SUFFIXES = {".pdf", ".pem", ".key", ".token", ".sqlite", ".db"}
ALLOWLIST_FILES = {
    ".gitignore",
    "PRIVACY.md",
    "docs/privacy-checklist.md",
    "scripts/check_public_safety.py",
}
DANGEROUS_PATTERNS = [
    "api_key",
    "apikey",
    "password",
    "secret",
    "private key",
    "/home/",
    "/mnt/c/",
    "/mnt/d/",
    "\\\\wsl.localhost",
]

errors = []

for path in ROOT.rglob("*"):
    if any(part in SKIP_DIRS for part in path.parts):
        continue
    if path.is_dir():
        continue
    rel = path.relative_to(ROOT).as_posix()
    if rel in ALLOWLIST_FILES:
        continue
    if path.suffix.lower() in DANGEROUS_SUFFIXES:
        errors.append(f"Dangerous file type: {path}")
        continue
    try:
        text = path.read_text(encoding="utf-8", errors="ignore").lower()
    except Exception:
        continue
    for pattern in DANGEROUS_PATTERNS:
        if pattern in text:
            errors.append(f"Pattern '{pattern}' found in {path}")

if errors:
    print("Public safety check failed:\n")
    for error in errors:
        print(f" - {error}")
    sys.exit(1)

print("Public safety check passed.")
