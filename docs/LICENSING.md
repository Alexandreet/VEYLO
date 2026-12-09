# VEYLO licensing

<p align="center"><b>English</b> · <a href="LICENCAS.md">Português (Brasil)</a></p>

This document explains why VEYLO uses GPL-2.0-or-later and which licenses apply to
each part of the project. It is not legal advice.

## Project license

**GPL-2.0-or-later** (GNU General Public License, version 2 or any later version).
The full text is in [`LICENSE`](../LICENSE).

Recommended header for new code files:

```c
// SPDX-License-Identifier: GPL-2.0-or-later
// Copyright (C) 2026 VEYLO contributors
```

For QML and other formats, use the same text with the right comment syntax
(`//` in QML/JS, `#` in shell/Meson/CMake).

## Why GPL-2.0-or-later

VEYLO is built by modifying the VLC 4 Qt/QML interface. VLC's parts have
different licenses:

| VLC part | License | Effect on VEYLO |
|---|---|---|
| libVLC and libvlccore (the engine) | LGPL-2.1-or-later | Can be used by programs under any license. |
| Most modules (decoders, outputs, etc.) | LGPL-2.1-or-later | Same. |
| Qt interface (`modules/gui/qt`) and the VLC app | GPL-2.0-or-later | Anyone who modifies and distributes it must use a GPL-compatible license. |

Since VEYLO modifies the Qt interface, it is a derivative work of GPL-2.0-or-later
code. It must therefore be distributed under GPL-2.0-or-later or GPL-3.0-or-later.
We chose GPL-2.0-or-later because:

- it is exactly the license of the VLC interface, which makes it easy to share code
  both ways (including sending fixes back to VLC);
- the "or later" clause allows combining VEYLO with GPL-3 / LGPL-3 libraries such
  as Qt 6.

### What about a permissive license (MIT, Apache)?

That would only be possible if VEYLO stopped reusing the VLC interface and became
an app written from scratch that only uses libVLC (LGPL) as a library. That would
mean rewriting the whole interface and would change the project plan.

## What the GPL requires in practice

When distributing VEYLO (binaries, AppImage, Flatpak, etc.):

1. Make the corresponding source code available, including your changes.
2. Keep the copyright and license notices.
3. Distribute modified versions under the GPL too.

Using VEYLO on your own computer, without distributing it, creates no obligations.

## Third-party dependencies

| Component | License | Notes |
|---|---|---|
| VLC 4 (Qt interface) | GPL-2.0-or-later | Base of the interface. |
| libVLC / libvlccore | LGPL-2.1-or-later | Playback engine. |
| Qt 6 | LGPL-3.0 / GPL (and commercial) | Used under LGPL-3.0, compatible thanks to "or later". |
| FFmpeg and other VLC libraries | Various (LGPL/GPL) | Follow VLC's licenses. |
| Inter typeface | SIL Open Font License 1.1 | May be bundled; keep the OFL file. |

## Design and icons

The look is based on the community Figma file
[VLC Redesign (Community)](https://www.figma.com/design/obHOgsK72aMj3pgvjjmEMM/VLC-Redesign--Community-),
created by Juxtopposed. Free Figma Community files are published under
[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), which allows use,
adaptation and commercial use **with attribution** to the original author.
Attribution is in [`CREDITS.md`](../CREDITS.md).

Icons and images exported from that file remain under CC BY 4.0. Icons and artwork
created by the VEYLO project follow the project license unless the file states
otherwise.

## Trademarks

"VLC", "VideoLAN" and the cone logo are trademarks of VideoLAN. Software licenses
grant no right to use those marks. VEYLO:

- uses its own name and logo;
- does not use the VLC cone as its app icon;
- may say it is "based on VLC" or "uses libVLC", descriptively.

## References

- [Relicensing libVLC to LGPL (VideoLAN)](https://videolan.org/press/lgpl-libvlc.html)
- [VLC modules under LGPL (VideoLAN)](https://images.videolan.org/press/lgpl-modules.html)
- [Figma Community copyright and licensing](https://help.figma.com/hc/en-us/articles/360042296374-Figma-Community-copyright-and-licensing)
- [GPL-2.0 (GNU)](https://www.gnu.org/licenses/old-licenses/gpl-2.0.html)
