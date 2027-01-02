# VEYLO roadmap

<p align="center"><b>English</b> · <a href="ROADMAP.pt-BR.md">Português (Brasil)</a></p>

Planned build order. Each phase delivers something usable before the next one.

## Phase 1: build environment
- [x] Fedora Distrobox container on Bazzite (`scripts/setup-distrobox.sh`)
- [x] VLC 4 build dependencies installed (`scripts/install-deps-fedora.sh`, used in the Fedora distrobox)
- [x] VLC 4 building and launching (`scripts/build.sh` and `scripts/run.sh`)
- [x] First visible change ("hello world", `patches/0001`)

## Phase 2: design tokens
- [x] Single color token file (`style/veylotokens.hpp`, `patches/0002`)
- [x] Figma font sizes (10/12/14/16, `patches/0008`); radii and spacing come with the Phase 3 components
- [x] Dark and light themes
- [x] All 9 Figma accent colors (`patches/0008`)

## Phase 3: theme and icons
- [x] App icon (V made of audio bars, `data/icons`)
- [x] Inter typeface (`patches/0004`; on Fedora it comes from the `rsms-inter-fonts` package)
- [x] Figma icons in the icon font (`patches/0011`, 65 of 97 glyphs; map in `design/icon-map.json`, converter in `tools/figma2glyph.py`)
- [x] Base components: seek bar, sliders, toggles, dropdowns (`patches/0009`, `0010`); buttons come with the Phase 4 control bar

## Phase 4: player interface
- [x] 40 px top bar with centered title (`patches/0013`); window buttons stay with the system title bar
- [x] Figma control bar on a single row, 54x28 play button (`patches/0012`)
- [x] Figma 88x28 volume (`patches/0012`)
- [x] Bars hide when the mouse stops (VLC behaviour, checked on Bazzite)
- [x] Right-click menu with shortcuts and theme colors (`patches/0014`)

## Phase 5: sidebar
- [x] Subtitles, Audio, Video and Playback tabs (`patches/0015`)
- [x] 10-band equalizer with presets in the Audio panel (`patches/0016`)
- [x] Compressor, reverb and image adjustments in the panel (`patches/0019`)
- [x] Subtitle and audio sync in the sidebar (`patches/0015`) and subtitle appearance: size, color, outline and background (`patches/0019`), also for image (PGS) and ASS subtitles (`patches/0034`)

## Phase 6: library
- [x] Icon rail (`patches/0020`): Home, Videos, Music, Network and Discover
- [x] Playlists (video and music together) and Recent as their own rail items (`patches/0023`)
- [x] Script to build `libmedialibrary` 0.14 (`scripts/build-medialibrary.sh`); Videos and Music folders added on first run
- [x] Compact library panel inside the player: "Library" button in the top bar (`patches/0024`)
- [x] Grid library with Figma video cards, item count, sorting and an always visible search field (`patches/0023`)
- [x] Folder breadcrumb in the header (Videos ▶ The Wand), videos grouped by folder by default (`patches/0026`)
- [x] Queue separate from playlists: "Queue" panel with "Save queue as playlist" and "Clear the queue" (`patches/0027`)

## Phase 7: settings
- [x] Settings window with search and categories, following the Figma (`patches/0028`): 12 categories wired to real VLC options, "Advanced Options" per category and a link to all VLC preferences
- [x] Theme and accent color picker, applied instantly (`patches/0028`)
- [x] Extensions category (`patches/0041`): VLC built with Lua; list, start, stop, add and remove extensions

## Phase 8: extras
- [x] Customization mode with profiles (`patches/0036`): drag and drop buttons on the top bar and the control bar, give the progress bar its own line, save layouts as profiles and switch them in Tools ▸ Profile
- [ ] Customization items drawn in Figma without a VLC feature behind them yet: HDR, zoom, 15 s skips, thumbnail, playlist name, replay, favorite
- [x] Onboarding (`patches/0032`): welcome and media folder, theme and accent color, basic keyboard shortcuts; replaces VLC's first-run wizard and can be shown again from Settings ▸ General
- [x] Subtitle timeline and per-show presets (`patches/0033`): the lines of the subtitle file on a strip around the current time, drag to shift the delay, "Line starts now" to sync a line; delay and size remembered per folder (season/show)
- [ ] "Add subtitles to folder" dialog from Figma (match a subtitle file to each episode)
- [x] Seek-bar thumbnails: a small picture of the video above the time while hovering (`patches/0031`, local files; can be turned off in Interface ▸ Playback Controls)

## Phase 9: Flatpak distribution
- [ ] Flatpak manifest (KDE runtime with Qt 6) building VLC 4 with the VEYLO patches
- [ ] Icon, launcher (`veylo.desktop`) and AppStream metainfo
- [ ] Minimal permissions (media files, audio, video acceleration)
- [ ] Automatic GitHub Actions build producing the `.flatpak`
- [ ] Own repository to install and update from Discover/GNOME Software
- [ ] Flathub release under VEYLO's own name and branding
- [ ] Later: AppImage build
