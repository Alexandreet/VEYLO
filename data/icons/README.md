# VEYLO app icon

[Português](README.pt-BR.md)

![VEYLO icon at several sizes](../../docs/img/icone-veylo.png)

The icon is a **V made of audio bars**: the waveform stands for sound and video
playback, and its outline forms the V of VEYLO. It uses the design's orange
accent (`#D37918` to `#F5A03A`) on a dark background (`#232323` to `#0E0E0E`).
It is an original work for VEYLO and does not use the VLC name or cone logo.

## Files

The folders follow the freedesktop
[hicolor icon theme](https://specifications.freedesktop.org/icon-theme-spec/latest/)
layout, so they can be copied straight into `/usr/share/icons/hicolor` or
`~/.local/share/icons/hicolor`.

| Path | Use |
|---|---|
| `hicolor/scalable/apps/veylo.svg` | Main icon (7 bars), any size from 48 px up |
| `hicolor/symbolic/apps/veylo-symbolic.svg` | Monochrome icon for panels and the tray |
| `hicolor/<N>x<N>/apps/veylo.png` | PNGs at 16, 22, 24, 32, 48, 64, 128, 256 and 512 px |
| `source/veylo.svg` | Source of the 7-bar version |
| `source/veylo-small.svg` | Simplified 5-bar version, used for the 16 to 32 px PNGs |

At 32 px and below the PNGs come from the 5-bar version, because the 7 thin bars
blur together at that size.

## Installing for testing

```sh
cp -r data/icons/hicolor ~/.local/share/icons/
cp data/veylo.desktop ~/.local/share/applications/
gtk-update-icon-cache ~/.local/share/icons/hicolor 2>/dev/null || true
```

The `.desktop` file runs `veylo`. The build still produces `vlc` for now, so this
entry will work once the binary is renamed.

## License

GPL-2.0-or-later, like the rest of the project.
