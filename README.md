<div align="center">

# VEYLO

**A modern media player built on the VLC engine.**

[![License: GPL v2+](https://img.shields.io/badge/license-GPL--2.0--or--later-blue.svg)](LICENSE)
![Status: alpha](https://img.shields.io/badge/status-alpha-orange.svg)
![Platform: Linux](https://img.shields.io/badge/platform-Linux-lightgrey.svg)

</div>

<p align="center"><b>English</b> · <a href="README.pt-BR.md">Português (Brasil)</a></p>

---

> ⚠️ **Alpha.** VEYLO is ready to try, but expect bugs, and things still change
> all the time.

## Download

Get `VEYLO.flatpak` from the [first alpha](https://github.com/Alexandreet/VEYLO/releases/tag/v0.1.0-alpha1) and, in the folder where you
saved it, run:

```bash
flatpak remote-add --user --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak install --user ./VEYLO.flatpak
flatpak run io.github.alexandreet.veylo
```

The alpha does not update itself yet: to move to a newer one, download it and
install it over the old one. Found a bug? [Open an issue](https://github.com/Alexandreet/VEYLO/issues).

## What it is

VEYLO is an open-source video and music player that rethinks the VLC interface
without giving up what VLC does best: playing pretty much anything.

Playback stays in the hands of the VLC engine (libVLC). What changes is
everything you see and touch: a clean dark interface with a configurable accent
color, controls that are easier to find, and the library built into the player
itself, so you never have to leave your video.

VEYLO is **not an official VideoLAN product** and is not affiliated with the VLC
project.

## What VEYLO adds on top of VLC

Everything below is already merged and working in the current code. Playback
still runs on the VLC engine, with a few fixes of our own.

### New look, from a community Figma design

- **Dark, light or system theme**, with **9 accent colors** that change the
  whole interface instantly, no restart needed.
- **The VEYLO logo follows the accent color**, including the window, taskbar
  and system tray icons.
- **Inter typeface** throughout the interface and **new icons** drawn from the
  Figma design.
- **Menus in the theme's colors** (no more blue system style), showing the
  keyboard shortcut next to each action.

<p align="center"><img src="docs/img/fase7-logo-cor.png" width="720" alt="Themes and accent colors"></p>

### Player

- **Thick seek bar** with the time on each side, a continuous track for videos
  with chapters (each chapter is a thin mark) and **video thumbnails** above the
  time while you hover (local files; can be turned off).
- **Single-row control bar:** previous / play / next, time, volume up to 200%,
  shortcuts to effects, subtitles and speed, and fullscreen.
- **Simple top bar** with the media title centered and a **Library** button to
  open your videos and music without leaving the video.

<p align="center"><img src="docs/img/fase8-miniaturas-barra.png" width="720" alt="Seek-bar thumbnail"></p>

### Side panel with tabs

A rail on the left of the player with four tabs, so you don't have to dig
through menus and dialogs:

- **Subtitles:** pick a track, open a subtitle file, main and secondary
  subtitle delay, subtitle speed, and **appearance** (size, color, outline and
  background). If you choose to, it also restyles ASS/SSA subtitles and
  **image subtitles** such as Blu-ray PGS, which are common in MKV files.
- **Audio:** track, audio delay, a **built-in equalizer**, **compressor** and
  **reverb**.
- **Video:** track and **picture adjustments** (brightness, contrast,
  saturation, hue, gamma).
- **Playback:** speed.

Every effect can be switched on and off, values can be typed in directly, and
a **Reset** button brings back VLC's defaults.

<p align="center"><img src="docs/img/fase5-equalizador.png" width="360" alt="Equalizer in the side panel"></p>

### Subtitle timeline

- Shows the lines of the subtitle file (SRT, WebVTT, ASS/SSA) on a strip around
  the current time. **Drag** it until the subtitles are in sync.
- Or pick a line and press **Line starts now** the moment it is spoken.
- Delay and size can be **remembered per folder**, so the next episode of the
  show opens already adjusted.
- Works with separate subtitle files. Tracks embedded in the video keep the
  regular delay controls.

<p align="center"><img src="docs/img/fase8-linha-tempo-legendas.png" width="360" alt="Subtitle timeline in the side panel"></p>

### Sound

- **AC-3, E-AC-3 and DTS decoded by default:** VEYLO decodes them instead
  of sending them raw to a device that may not understand them. If you have a
  receiver or TV that decodes them, turn on **HDMI/SPDIF passthrough** in
  Settings ▸ Audio.
- **Effects switch without gaps:** turning the equalizer, compressor or reverb
  on and off no longer cuts the sound or freezes the video.
- **Mix mode and stereo mode** can be changed during playback without the video
  falling behind. The sound pauses for about a second on each change.

### Library

- **Icon rail** with Videos, Music, **Playlists** and **Recent**.
- **Video cards** in the Figma style, with duration badges, grouped by folder,
  an item count and an always-visible search field.
- **Folder path** at the top ("Videos ▶ folder"), click to go back.
- **Queue separate from playlists:** save the queue as a playlist or clear it
  without touching your saved playlists.
- Your Videos and Music folders are added automatically the first time.

<p align="center"><img src="docs/img/fase6-videos.png" width="720" alt="Library"></p>

### Settings in a card

- Opens as a card inside the player with **Ctrl+P**, from any screen.
- **Search** (Ctrl+F) across option names and descriptions.
- Categories with plain names in three groups (App, Media, System): General,
  Interface, Privacy, Controls, Playback, Video, Audio, Subtitles, Library,
  Network, Performance, Recording, Extensions.
- Every row is a real VLC option; advanced options stay one click away and the
  classic VLC preferences are still there if you need them.

<p align="center"><img src="docs/img/fase7-configuracoes.png" width="720" alt="Settings card"></p>

### Extensions

- **Settings ▸ Extensions** lists your VLC Lua extensions: start, stop, search,
  add a `.lua` file and remove it (removed files go to the trash).
- VLSub, which searches OpenSubtitles.org for subtitles, comes included.
- Running extensions show their options in the View menu.
- Many extensions on the web were written for VLC 3 and may not work, because
  VEYLO is based on VLC 4. They are scripts with access to your files, so add
  only the ones you trust.

<p align="center"><img src="docs/img/extensoes.png" width="720" alt="Extensions category in the settings"></p>

### Welcome screens

On first launch, VEYLO replaces VLC's wizard with three screens: pick a media
folder for the library, choose the theme and accent color, and learn the basic
shortcuts (read from your actual VLC hotkey settings). You can show them again
from Settings ▸ General.

<p align="center"><img src="docs/img/fase8-onboarding.png" width="720" alt="Welcome screens"></p>

### Customize the player

Tools ▸ **Customize Player** turns the top bar and the control bar into
editable strips: drag buttons between them, drop new ones from the box in the
middle, or give the progress bar its own line. Nothing is kept until you press
Save. Layouts are saved as **profiles** (one for movies, one for music...) and
switched in Tools ▸ Profile.

<p align="center"><img src="docs/img/fase8-personalizacao.png" width="720" alt="Customization mode"></p>

### Coming next

The "add subtitles to a folder" dialog and automatic updates for the Flatpak.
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
| 8 | Extras (customization, onboarding, etc.) | ✅ done |

## How it works

VEYLO starts from the **VLC 4** development tree, whose interface is written in
**Qt/QML**. VEYLO's work is focused on the interface layer. The playback engine
(libVLC, decoders, filters) is VLC's, with a few small patches for subtitle
appearance and audio output.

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

The initial target is **Linux**, especially **Bazzite** and other immutable
systems (Fedora Silverblue, Kinoite, etc.). The build runs inside a Fedora
**Distrobox** container, so the base system stays untouched. The VLC source is
not stored in this repository: the scripts download VLC 4 at the commit pinned
in `vlc.commit` and apply VEYLO's changes from `patches/`.

```bash
git clone https://github.com/Alexandreet/VEYLO.git && cd VEYLO
./scripts/setup-distrobox.sh        # on the host: creates the "veylo-dev" container
distrobox enter veylo-dev
./scripts/build-medialibrary.sh     # optional: enables the library (Videos, Music, Playlists)
./scripts/fetch-vlc.sh              # downloads VLC 4 and applies the patches
./scripts/build.sh
./scripts/run.sh
```

To add a `veylo` command and a menu shortcut, run
`./scripts/install-launcher.sh` on the host after the first build.

### Flatpak

`./scripts/build-flatpak.sh` builds `dist/VEYLO.flatpak` from the recipe in
`flatpak/` (needs `flatpak` and `flatpak-builder`, outside the container).
Install it with the commands in [Download](#download).

The Flatpak reads media from any folder but only writes to Videos, Music,
Pictures and Downloads. Its settings and library are separate from the ones of
the Distrobox build.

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
