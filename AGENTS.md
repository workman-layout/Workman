# Workman keyboard layouts

Ports of the Workman layout (OJ Bucao, https://workmanlayout.org) to many operating
systems and keyboard formats. The repo holds layout data and install files, not
application code. Workman and Workman-P are the two main variants.

In this repo only the number keys are reversed in Workman-P. Backtick and brackets keep
their QWERTY roles (see `README.md`).

## Verify before you finish

Run and report the result of:

```
pre-commit run --all-files
```

This is what CI runs (`.github/workflows/validate.yml`). It covers:

- `python scripts/validate.py`: `mac/` `.keylayout` and `.plist` files are well-formed XML
  with no duplicate key codes in a key map, and `openbsd_console/*.sh` pass `bash -n`.
- `ruff check` and `ruff format` for `scripts/`, with settings in `ruff.toml`.
- YAML syntax, merge-conflict markers, case conflicts, private keys, files over 1 MB.

The Python version is in `.python-version` (3.14). `default_language_version` in
`.pre-commit-config.yaml` must match it. There is no test suite beyond these checks.

Not covered: xorg, xkb, xmodmap, `.kmap`, BSD, Solaris, Windows `.klc`, PKL and
AutoHotkey files. Nothing verifies that key positions are correct, so for a layout
change compare against the same variant in the other platform folders by hand.

## Other commands

- Set up the hook once: `pre-commit install`.
- Release: run the "Release" workflow (`workflow_dispatch`) with a version like `1.2.3`.
  It tags `vX.Y.Z` and runs `gh release create --generate-notes`.

## Layout

Each platform folder holds the same layouts in its own format.

- `mac/Workman.bundle/Contents/Resources/`: macOS `.keylayout` files.
- `windows/installer/`: prebuilt installers and `.klc` sources. `windows/pkl/`: PortableKeyLayout.
- `xorg/`, `xfree86/`, `xmodmap/`: X11 layouts.
- `*_console/`: console keymaps for Linux, FreeBSD, NetBSD, OpenBSD and Solaris.
- `autohotkey/`, `kinesis/`: AutoHotkey script and Kinesis layout text.
- `scripts/validate.py`: the validator described above.

## Conventions

- Update Workman and Workman-P together when a change applies to both.
- Any new implementation file includes the attribution requested in `LICENSE`:
  "The Workman Keyboard Layout created by OJ Bucao. https://workmanlayout.org".
- Update the platform folder's README or install steps when behavior changes.
- Follow `.github/PULL_REQUEST_TEMPLATE.md`: say what you tested on, and describe any
  compiled files.

## Do not touch

- Compiled files under `windows/installer/` (`.msi`, `.dll`, `.exe`) and the Razer
  bundle. Inferred: they cannot be rebuilt from this repo. Do not add new ones.
- `.icns`, `.ico` and `.png` assets, unless asked.
- Do not run whitespace or end-of-file fixers over layout files. They would rewrite them.
- `&#x0008;` in `.keylayout` files is intentional (backspace). Apple's tools accept it
  although strict XML 1.0 does not. `scripts/validate.py` allows it.

## Keeping this file current

Change this file in the same commit as any change to a command, directory or convention
it documents.
