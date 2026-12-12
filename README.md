<div align="center">

# VEYLO

**A modern media player built on the VLC engine.**

[![License: GPL v2+](https://img.shields.io/badge/license-GPL--2.0--or--later-blue.svg)](LICENSE)
![Status: pre-alpha](https://img.shields.io/badge/status-pre--alpha-orange.svg)
![Platform: Linux](https://img.shields.io/badge/platform-Linux-lightgrey.svg)

</div>

<p align="center"><b>English</b> · <a href="README.pt-BR.md">Português (Brasil)</a></p>

---

> ⚠️ **Early-stage project.** There is no release to download yet. Code,
> documentation and visuals are changing all the time.

## What it is

VEYLO is an open-source video and music player that rethinks the VLC interface
without giving up what VLC does best: playing pretty much anything.

Playback stays in the hands of the VLC engine (libVLC). What changes is
everything you see and touch: a clean dark interface with a configurable accent
color, controls that are easier to find, and the library built into the player
itself, so you never have to leave your video.

VEYLO is **not an official VideoLAN product** and is not affiliated with the VLC
project.

## Key ideas

- **New look:** dark (and light) theme with a choice of accent color, rounded
  corners, the Inter typeface and its own icon set.
- **Reworked control bar:** a thicker seek bar, a cone-shaped volume control and
  clear shortcuts for audio, subtitles and the queue.
- **Tabbed sidebar:** subtitles, audio, video and playback settings in one place,
  with no hidden menus.
- **Built-in library:** videos, music, playlists and recent items in a side
  panel, with the queue kept separate from playlists.
- **Organized settings:** categories with plain names, plus search.
- **Seek-bar thumbnails:** a small picture of the video above the time while
  hovering.
- **Onboarding:** welcome screens on first launch to pick a media folder, theme,
  accent color and learn the basic shortcuts.
- **Later on:** a subtitle timeline, per-show presets and an interface
  customization mode.

The full roadmap is in [docs/ROADMAP.md](docs/ROADMAP.md).

## Status

| Phase | Description | Status |
|---|---|---|
| 1 | Build environment (VLC 4 in Distrobox/Fedora) | ✅ done |
| 2 | Design tokens (colors, fonts, spacing) | ✅ done |
| 3 | Theme and icons | ✅ done |
| 4 | Control bar, top bar and menus | ✅ done |
| 5 | Sidebar and subtitle tools | ✅ done |
| 6 | Library, queue and playlists | ✅ done |
| 7 | Settings | ✅ done |
| 8 | Extras (customization, onboarding, etc.) | 🚧 in progress |

## How it works

VEYLO starts from the **VLC 4** development tree, whose interface is written in
**Qt/QML**. The playback engine (libVLC, decoders, filters) is used as is; VEYLO's
work is focused on the interface layer.

```
┌──────────────────────────────┐
│  VEYLO interface (Qt / QML)  │  ← what this project changes
├──────────────────────────────┤
│  libVLC + VLC modules        │  ← VideoLAN's playback engine
├──────────────────────────────┤
│  System (Linux, FFmpeg…)     │
└──────────────────────────────┘
```

## Building

> Detailed instructions are still being written and tested. This section will
> be updated once the first build is validated.

The initial target is **Linux**, especially **Bazzite** and other immutable
systems (Fedora Silverblue, Kinoite, etc.). On those systems the build runs inside
a Fedora **Distrobox** container, so the base system stays untouched.

Overview:

1. Create a Fedora container with Distrobox.
2. Install the VLC 4 build dependencies inside it.
3. Clone this repository and the VLC source code.
4. Build and run VEYLO from the container.

## Design

VEYLO's look is based on the community Figma file
[VLC Redesign (Community)](https://www.figma.com/design/obHOgsK72aMj3pgvjjmEMM/VLC-Redesign--Community-),
created by **[Juxtopposed](https://www.youtube.com/@juxtopposed)** and published
under the [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) license. Full
credits are in [CREDITS.md](CREDITS.md).

## Contributing

Contributions are welcome: code, design, translations, testing or bug reports.
Please read the [contributing guide](CONTRIBUTING.md) and the
[code of conduct](CODE_OF_CONDUCT.md) before you start. Issues and pull requests
are welcome in English or Portuguese.

## License

VEYLO is free software, distributed under the **GNU General Public License,
version 2 or (at your option) any later version** (GPL-2.0-or-later), the same
license as the VLC interface. See [LICENSE](LICENSE).

In short: you may use, study, modify and redistribute VEYLO, including
commercially, as long as distributed versions stay under the same license with
their source code available.

Details on the licenses of each part (VLC, libVLC, Qt, design and icons) are in
[docs/LICENSING.md](docs/LICENSING.md).

## Trademarks

"VLC", "VideoLAN" and the cone logo are trademarks of VideoLAN. VEYLO uses its own
name and visual identity and is not endorsed by VideoLAN.
