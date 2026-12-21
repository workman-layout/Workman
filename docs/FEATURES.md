# Workman feature tracking

Features group the work on the [Workman Project board](https://github.com/orgs/workman-layout/projects/2).
The board is the source of truth for status. This file is a snapshot for visibility.

Last updated: 2026-12-21

Design discussion issues (#25, #40, #56, #57, #59, #66) are intentionally not tracked here or on the board.

Labels: `platform: linux|macos|windows|android|hardware`, `regional`, `ci`, `packaging`, `triage`, plus `bug`, `enhancement`, `documentation`.

## 1. Linux install experience
Goal: Installing on Linux is one safe command.

| # | Title | Type | Status |
|---|---|---|---|
| [#15](https://github.com/workman-layout/Workman/issues/15) | Can't add acute (^) accents using xorg's workman-p international with dead keys | Issue | Backlog |
| [#70](https://github.com/workman-layout/Workman/issues/70) | The left arrow key is non-functional when using xmodmap | Issue | Backlog |
| [#92](https://github.com/workman-layout/Workman/issues/92) | Quick install script | Issue | Backlog |
| [#93](https://github.com/workman-layout/Workman/issues/93) | Safe install and uninstall | Issue | Backlog |
| [#94](https://github.com/workman-layout/Workman/issues/94) | Per-user install (no root) | Issue | Backlog |
| [#95](https://github.com/workman-layout/Workman/issues/95) | Self-check command | Issue | Backlog |
| [#74](https://github.com/workman-layout/Workman/pull/74) | These keycodes were set to mode switch instead of left arrow key on xmodmap | PR | In Review |

## 2. Documentation and onboarding
Goal: A new visitor finds the right instructions for their setup.

| # | Title | Type | Status |
|---|---|---|---|
| [#44](https://github.com/workman-layout/Workman/issues/44) | There is a mistake on the site | Issue | Backlog |
| [#55](https://github.com/workman-layout/Workman/issues/55) | Is this picture open such that I can add it to Wikipedia? | Issue | Backlog |
| [#58](https://github.com/workman-layout/Workman/issues/58) | Documentation for wayland? | Issue | Backlog |
| [#91](https://github.com/workman-layout/Workman/issues/91) | Fix xorg/ paths in Linux desktop readme | Issue | Ready |
| [#96](https://github.com/workman-layout/Workman/issues/96) | Readme: Xorg vs Wayland and distro-provided layouts | Issue | Backlog |
| [#100](https://github.com/workman-layout/Workman/issues/100) | Per-platform install index | Issue | Backlog |
| [#76](https://github.com/workman-layout/Workman/pull/76) | Updated Linux desktop instructions | PR | In Review |
| [#90](https://github.com/workman-layout/Workman/pull/90) | Update README and recreate keyboard layout image | PR | In Review |

## 3. Quality and CI
Goal: Changes to any port are verified automatically. Existing: `.github/workflows/validate.yml` runs `scripts/validate.py` (keylayout XML, plists, shell scripts).

| # | Title | Type | Status |
|---|---|---|---|
| [#97](https://github.com/workman-layout/Workman/issues/97) | Distro compatibility table | Issue | Backlog |
| [#98](https://github.com/workman-layout/Workman/issues/98) | CI container matrix for Linux install | Issue | Backlog |
| [#101](https://github.com/workman-layout/Workman/issues/101) | Syntax checks for AutoHotkey and XKB files | Issue | Backlog |
| [#102](https://github.com/workman-layout/Workman/issues/102) | PR template with tested-on checklist | Issue | Backlog |

## 4. Layout source of truth
Goal: One definition of the layout, checked against every port.

| # | Title | Type | Status |
|---|---|---|---|
| [#86](https://github.com/workman-layout/Workman/issues/86) | I & O swapped? | Issue | Backlog |
| [#103](https://github.com/workman-layout/Workman/issues/103) | Machine-readable layout definition | Issue | Backlog |
| [#104](https://github.com/workman-layout/Workman/issues/104) | Consistency check per platform | Issue | Backlog |

## 5. Upstream and distro integration
Goal: Distros and package managers ship Workman, so users install nothing. Upstream `xkeyboard-config` has `workman` and `workman-intl` in `base.xml`, and `workman-p` in `base.extras.xml` only.

| # | Title | Type | Status |
|---|---|---|---|
| [#88](https://github.com/workman-layout/Workman/issues/88) | Offering to help maintain, and get Workman packaged (Homebrew, Nix) | Issue | Backlog |
| [#99](https://github.com/workman-layout/Workman/issues/99) | Upstream parity with xkeyboard-config | Issue | Backlog |

## 6. macOS support
Goal: Mac layouts are complete and installable.

| # | Title | Type | Status |
|---|---|---|---|
| [#2](https://github.com/workman-layout/Workman/issues/2) | Mac icns files don't quite match the system icons like Colemak | Issue | Backlog |
| [#6](https://github.com/workman-layout/Workman/issues/6) | CTRL+SHIFT outputs lowercase characters on Mac keylayout files | Issue | Backlog |
| [#12](https://github.com/workman-layout/Workman/issues/12) | Layout not showing on OS X login screen | Issue | Backlog |
| [#13](https://github.com/workman-layout/Workman/issues/13) | Some shortcuts on OS X don't work | Issue | Backlog |
| [#24](https://github.com/workman-layout/Workman/issues/24) | Setting keyboard for Login / Lockscreen on Mac OS X Yosemite | Issue | Backlog |
| [#64](https://github.com/workman-layout/Workman/issues/64) | Qwerty CMD for Workman Dead Keys | Issue | Backlog |
| [#68](https://github.com/workman-layout/Workman/issues/68) | [REQUEST] UK Workman Layout | Issue | Backlog |
| [#73](https://github.com/workman-layout/Workman/pull/73) | CTRL+key properly recognized on Workman-P | PR | In Review |
| [#82](https://github.com/workman-layout/Workman/pull/82) | Mac workman uk | PR | In Review |

## 7. Windows support
Goal: One maintained, working Windows install path.

| # | Title | Type | Status |
|---|---|---|---|
| [#4](https://github.com/workman-layout/Workman/issues/4) | Are Ctrl+ keys working as they displayed on Windows? | Issue | Backlog |
| [#10](https://github.com/workman-layout/Workman/issues/10) | Chrome keyboard shortcuts don't work | Issue | Backlog |
| [#63](https://github.com/workman-layout/Workman/issues/63) | Workman with dead keys for Windows | Issue | Backlog |
| [#65](https://github.com/workman-layout/Workman/issues/65) | [Windows] Can't tell which layout is active | Issue | Backlog |
| [#71](https://github.com/workman-layout/Workman/issues/71) | Windows PKL workman-p states wrong | Issue | Backlog |
| [#77](https://github.com/workman-layout/Workman/issues/77) | [REQUEST] ARM64 Windows installer | Issue | Backlog |
| [#87](https://github.com/workman-layout/Workman/issues/87) | Loading it crashes the desktop on my Windows 11 machine | Issue | Backlog |
| [#105](https://github.com/workman-layout/Workman/issues/105) | Policy for compiled binaries | Issue | Backlog |
| [#80](https://github.com/workman-layout/Workman/pull/80) | Create QWERTYtoWorkman_v2.ahk | PR | In Review |
| [#85](https://github.com/workman-layout/Workman/pull/85) | Autohotkey: Full support the US / UK layout, and add some exe version. | PR | In Review |

## 8. Regional and language layouts
Goal: Layouts for non-US keyboards and languages.

| # | Title | Type | Status |
|---|---|---|---|
| [#17](https://github.com/workman-layout/Workman/issues/17) | ABNT2 for Brazilian Users ... | Issue | Backlog |
| [#45](https://github.com/workman-layout/Workman/issues/45) | Scandinavian layout (FIN/SWE) missing? | Issue | Backlog |
| [#52](https://github.com/workman-layout/Workman/issues/52) | Adding French accents | Issue | Backlog |
| [#60](https://github.com/workman-layout/Workman/issues/60) | How can I apply workman methodoly to another language than english ? | Issue | Backlog |
| [#61](https://github.com/workman-layout/Workman/issues/61) | Support for the 105-key ISO physical keyboard layout? | Issue | Backlog |
| [#83](https://github.com/workman-layout/Workman/issues/83) | [REQUEST] Officially support British keyboards | Issue | Backlog |
| [#84](https://github.com/workman-layout/Workman/issues/84) | ä, ü and ö | Issue | Backlog |

## 9. Other platforms and hardware
Goal: Android, keyboard firmware and other ports.

| # | Title | Type | Status |
|---|---|---|---|
| [#54](https://github.com/workman-layout/Workman/issues/54) | Capslock o is lower-case on Android | Issue | Backlog |
| [#62](https://github.com/workman-layout/Workman/issues/62) | Workman-P for Kinesis | Issue | Backlog |
| [#75](https://github.com/workman-layout/Workman/issues/75) | [REQUEST] Workman PIO layout | Issue | Backlog |
| [#79](https://github.com/workman-layout/Workman/issues/79) | Android AOSP keymap | Issue | Backlog |

## 10. Contribution and review process
Goal: Issues and PRs get triaged, reviewed and decided.

| # | Title | Type | Status |
|---|---|---|---|
| [#42](https://github.com/workman-layout/Workman/issues/42) | A lot of old issues | Issue | Backlog |
| [#78](https://github.com/workman-layout/Workman/issues/78) | Request | Issue | Backlog |
| [#81](https://github.com/workman-layout/Workman/issues/81) | Exception: read 52.192.50.157:443 timeout after 30 seconds in  | Issue | Backlog |
| [#106](https://github.com/workman-layout/Workman/issues/106) | Triage open PRs | Issue | Backlog |
| [#107](https://github.com/workman-layout/Workman/issues/107) | Set a review cadence | Issue | Backlog |
