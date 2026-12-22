# Workman Keyboard Layout

**An alternative keyboard layout designed for comfort, with less lateral finger movement and balanced hand usage.**

![Workman layout](workman_layout.png)

## Why Workman?

Layouts like Colemak and Dvorak cut finger travel by packing frequent letters onto the home row. This pushes a lot of typing onto the two middle columns and makes the index fingers and wrists twist sideways. Typing "HE" on Colemak is the example, since H sits to the left of N and E. Workman instead places keys by how comfortable they are to reach within the hand's natural range of motion, not only by row.

- **Less lateral movement.** The two middle columns carry about 6% of keystrokes on Workman. Colemak carries 12%, Dvorak 14%, and QWERTY 22%.
- **Less load on the right pinky.** About 9% of keystrokes, compared with 11% on Colemak and Dvorak.
- **Balanced hands.** Load is split about 50/50 between left and right.
- **Low finger travel.** It's slightly lower than Colemak in the author's book-text tests.
- **Familiar.** Only 21 keys move from QWERTY, and Z, X, C, and V stay reachable with one hand.

**Trade-offs:** 21 keys move, compared with 17 for Colemak. C and V shift slightly to the right. The left ring finger carries a bit more load. Workman also has a somewhat higher same-finger rate than Colemak. It is also worth mentioning that the layout is not included by default in many places, so you will usually need to install it.

Read the full [philosophy and test results](https://workmanlayout.org) for the details.

## Overview

Workman is a keyboard layout created by [OJ Bucao](https://workmanlayout.org). This repository collects ready-to-use implementations of the layout for many operating systems, window systems, and hardware keyboards.

Two official layouts are provided:

| Layout | Description |
| --- | --- |
| **Workman** | The standard layout. |
| **Workman-P** | A variant of Workman tuned for programmers, with the number row producing symbols by default. |

## Installation

Layout files are organized by platform:

| Platform | Directory |
| --- | --- |
| macOS | [`mac/`](mac) |
| Windows | [`windows/`](windows) |
| Windows (AutoHotkey) | [`autohotkey/`](autohotkey) |
| Razer Synapse | [`windows/razer/`](windows/razer) |
| Linux (X.Org) | [`xorg/`](xorg) |
| Linux (xmodmap) | [`xmodmap/`](xmodmap) |
| XFree86 | [`xfree86/`](xfree86) |
| Linux console | [`linux_console/`](linux_console) |
| FreeBSD console | [`freebsd_console/`](freebsd_console) |
| NetBSD console | [`netbsd_console/`](netbsd_console) |
| OpenBSD console | [`openbsd_console/`](openbsd_console) |
| Solaris console | [`solaris_console/`](solaris_console) |
| Kinesis | [`kinesis/`](kinesis) |

## Contributing

Contributions are welcome, especially ports to new platforms. See [CONTRIBUTING.md](CONTRIBUTING.md).

## Website

The [workmanlayout.org](https://workmanlayout.org) website is maintained on the [`gh-pages`](../../tree/gh-pages) branch.

## License

The Workman layout is free to use and implement. Attribution to OJ Bucao is requested, and the name "Workman" is reserved. See [LICENSE](LICENSE) for the full terms.

## Acknowledgments

- **OJ Bucao**, creator of the Workman layout.
- **David Norman**, for fixing and maintaining the key mapping files.
- All [contributors](https://github.com/workman-layout/Workman/graphs/contributors) who have ported the layout to new platforms.
