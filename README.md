Workman keyboard layouts
========================

Workman keyboard layout originally proposed by OJ Bucao at https://workmanlayout.org.

When learning cold-turkey, try printing the included keyboard image as a desk reference.

## Important design notes

The original Workman-P proposal by OJ Bucao sought to reverse keys for backtick (`) and brackets ([]), however when considering the Objective-C and PHP programming languages, both make heavy use of the original, primary characters. Swapping them makes those frequent characters more work. **In this repository, only the number keys are reversed** to special characters.

Some of the original key mapping files written by OJ used Colemak positions for alternate/multi/dead key configurations, therefore all the configurations proposed by OJ on his wordpress blog have been modified and bug-fixed by David Norman and hosted at http://github.com/workman-layout/Workman.

## Platform folders

Each folder covers both **Workman** and **Workman-P**, grouped by OS family. Several console and legacy X11 folders contain raw keymap files without a README yet; check the folder contents directly for those.

### Windows
| Folder | Notes |
| --- | --- |
| [`windows/`](windows/) | Windows installers/layouts (also includes PKL and Razer files) |
| [`autohotkey/`](autohotkey/) | AutoHotkey scripts for Windows |

### macOS
| Folder | Notes |
| --- | --- |
| [`mac/`](mac/) | macOS keyboard layout bundles |

### Linux and X11
| Folder | Notes |
| --- | --- |
| [`xorg/`](xorg/) | X.Org layout files (recommended for most Linux desktop users) |
| [`xmodmap/`](xmodmap/) | `xmodmap` configuration files |
| [`linux_console/`](linux_console/) | Console keymaps (`.kmap`) for the TTY — most Linux desktop users want `xorg/` or `xmodmap/` |
| [`xfree86/`](xfree86/) | Legacy XFree86 X server files |

### BSD and Solaris
| Folder | Notes |
| --- | --- |
| [`freebsd_console/`](freebsd_console/) | FreeBSD console keymaps |
| [`netbsd_console/`](netbsd_console/) | NetBSD console keymaps |
| [`openbsd_console/`](openbsd_console/) | OpenBSD console keymaps |
| [`solaris_console/`](solaris_console/) | Solaris console keymaps |

### Keyboards
| Folder | Notes |
| --- | --- |
| [`kinesis/`](kinesis/) | Kinesis hardware keyboard layout files |
