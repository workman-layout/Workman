#!/usr/bin/env python3
"""Validate layout files in this repo. Standard library only.

Checks:
  - macOS .keylayout and .plist files are well-formed XML.
  - Within each <keyMap>, no two <key> elements share a `code`.
  - Shell scripts pass `bash -n`.

Run from the repo root: python3 scripts/validate.py
Exits non-zero if any check fails.
"""
import re
import subprocess
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

# Apple's .keylayout files write backspace as &#x0008;, which strict XML 1.0
# forbids. Apple's tools accept it, so swap it for a placeholder before parsing.
CONTROL_REF = re.compile(r"&#x0*([0-8BCEF]|1[0-9A-F]);", re.IGNORECASE)
XML11_DECL = re.compile(r'(<\?xml\s+version=")1\.1(")')


def tracked(*patterns):
    for pattern in patterns:
        yield from sorted(ROOT.glob(pattern))


def parse_xml(path):
    text = path.read_text(encoding="utf-8")
    text = CONTROL_REF.sub("&#xFFFD;", text)
    # Python's parser only reads XML 1.0.
    text = XML11_DECL.sub(r"\g<1>1.0\g<2>", text)
    return ET.fromstring(text.encode("utf-8"))


def check_keylayout(path):
    errors = []
    try:
        root = parse_xml(path)
    except ET.ParseError as exc:
        return [f"{path.relative_to(ROOT)}: not well-formed XML: {exc}"]
    for index, key_map in enumerate(root.iter("keyMap")):
        seen = set()
        for key in key_map.findall("key"):
            code = key.get("code")
            if code in seen:
                errors.append(
                    f"{path.relative_to(ROOT)}: keyMap index "
                    f"{key_map.get('index', index)} has duplicate key code {code}"
                )
            seen.add(code)
    return errors


def check_plist(path):
    try:
        parse_xml(path)
    except ET.ParseError as exc:
        return [f"{path.relative_to(ROOT)}: not well-formed XML: {exc}"]
    return []


def check_shell(path):
    result = subprocess.run(
        ["bash", "-n", str(path)], capture_output=True, text=True
    )
    if result.returncode != 0:
        return [f"{path.relative_to(ROOT)}: bash -n failed: {result.stderr.strip()}"]
    return []


def main():
    checks = [
        (check_keylayout, ["mac/**/*.keylayout"]),
        (check_plist, ["mac/**/*.plist"]),
        (check_shell, ["openbsd_console/*.sh"]),
    ]
    errors = []
    count = 0
    for check, patterns in checks:
        for path in tracked(*patterns):
            count += 1
            errors.extend(check(path))
    for error in errors:
        print(f"error: {error}")
    if count == 0:
        print("error: no files matched; run from the repo root")
        return 1
    print(f"checked {count} files, {len(errors)} problem(s)")
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main())
