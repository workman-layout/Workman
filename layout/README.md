# Canonical layout

The Workman Keyboard Layout created by OJ Bucao. <https://workmanlayout.org>

`workman.json` is the one definition of where each Workman key goes. The platform files in the
rest of the repo can be compared with it.

## Files

| File | Contents |
| --- | --- |
| `workman.json` | Workman: every key with its `base` and `shift` character. |
| `workman-p.json` | Workman-P: `"extends": "workman"` plus only the keys that differ. |
| `workman-p-umlauts.json` | Workman-P plus German umlauts, ß and € on AltGr: the `workman-p` block in `xorg/workman-p`. |
| `workman-intl.json` | International extension, xorg design: the `workman-intl` block in `xorg/workman`. |
| `workman-p-intl.json` | The same for Workman-P: the `workman-p-intl` block in `xorg/workman-p`. |
| `workman-deadkeys.json` | International extension, older dead-key design, taken from `xfree86/workman`. |
| `workman-p-deadkeys.json` | Workman-P with that same layer. |

## Format

```json
{
  "name": "Workman",
  "keys": {
    "AD02": { "base": "d", "shift": "D" }
  }
}
```

- Positions are xkb names (`AD02`, `AC03`, ...), which name the physical key, not the
  QWERTY letter on it. `AD02` is the key that holds `W` on QWERTY and `D` on Workman.
- A layout that has `"extends": "workman"` starts from that layout's keys and replaces the
  ones it lists. A chain of `extends` is followed to its root.
- `"layer": "<name>"` adds another file's keys on top, so Workman and Workman-P can share one
  set of AltGr keys.
- A dead key is written `dead:<name>` (`dead:diaeresis`), because it types no character by itself.
- Base and shift define Workman. Everything above shift is an **extension**: a layout with
  `"levels": 4` whose keys may add `altgr` and `altgr_shift`. An absent `altgr` or
  `altgr_shift` means the key types the same character as `base` or `shift`, so `{}` marks a
  key that is part of the layer but adds nothing.
- Extensions describe what a port already contains. They are not a recommendation, and
  they don't say one international design is the right one (see below).
- JSON has no comments, so notes go here. The rows in `workman.json` are grouped by
  keyboard row: number row, top, home, bottom.

## Two international designs

The repo has two different AltGr layouts, so there is no single "Workman-intl":

- The **xorg design** (`workman-intl` in `xorg/workman`, from 2012) puts accented letters and
  symbols on AltGr (`ð` on D, `å` on W, `ñ` on N) and takes its dead keys from `us(intl)`.
  Dead keys it inherits from `us(intl)` are not part of the extension.
- The **older dead-key design** puts dead keys on many AltGr letters (`dead:diaeresis` on D,
  `dead:grave` on R).

Other files carry the dead-key design too. Compared by hand in December 2026, none puts a
different character on a key; each has `~` where it leaves one out.

| Files | AltGr characters left out (of the 47 keys) |
| --- | --- |
| `xmodmap/` | none |
| Linux console | 21: several dead keys, curly quotes, dashes, `‹ ›`, `ħ đ ł` |
| NetBSD and OpenBSD consoles | 24: the same, plus `€` and `œ` |
| Solaris console | 15 at AltGr, including `ö`; it has no AltGr+Shift column |

Where `xfree86/` itself has `~` (the AltGr+Shift slot of most dead-key letters, and both AltGr
slots on the backslash key), the definition records `~`, because that is what gets typed.

PKL (`windows/pkl/workman/Workman.klc`), the FreeBSD `.acc` files and macOS `Workman-Dead` are
separate accent schemes and are not described.
