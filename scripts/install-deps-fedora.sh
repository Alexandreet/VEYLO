#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-2.0-or-later
#
# Instala as dependências de build do VLC 4 + Qt 6 num Fedora.
# Normalmente é chamado pelo setup-distrobox.sh; dá para rodar de novo
# dentro do container a qualquer momento (é seguro repetir).

source "$(dirname "$0")/common.sh"

[[ -f /etc/fedora-release ]] || fail "Este script é para Fedora. Rode dentro do container: distrobox enter ${DISTROBOX_NAME}"

# Ferramentas de build
TOOLS=(
    git gcc gcc-c++ make autoconf automake libtool pkgconf-pkg-config
    gettext-devel flex bison meson ninja-build patch which
)

# Qt 6 (o VLC 4 exige Qt 6.8 ou mais novo)
QT=(
    qt6-qtbase-devel qt6-qtbase-private-devel
    qt6-qtdeclarative-devel qt6-qtdeclarative-private-devel
    qt6-qtsvg-devel qt6-qtshadertools-devel qt6-qtwayland-devel
    qt6-qt5compat-devel qt6-qtbase-gui
)

# Bibliotecas que o VLC 4 usa (vídeo, áudio, janelas)
LIBS=(
    libxcb-devel xcb-util-keysyms-devel libxkbcommon-devel libxkbcommon-x11-devel
    rsms-inter-fonts   # fonte Inter, usada pela interface do VEYLO
    libX11-devel mesa-libEGL-devel mesa-libGL-devel mesa-libGLES-devel vulkan-loader-devel
    wayland-devel wayland-protocols-devel
    pulseaudio-libs-devel alsa-lib-devel pipewire-devel
    libplacebo-devel libass-devel freetype-devel fontconfig-devel fribidi-devel harfbuzz-devel
    lua lua-devel   # extensões (Configurações > Extensions)
    zlib-devel libzstd-devel libgcrypt-devel gnutls-devel libidn-devel
    libxml2-devel libdvbpsi-devel libmatroska-devel libebml-devel
    libvorbis-devel libogg-devel opus-devel flac-devel speex-devel libtheora-devel
    libmpeg2-devel a52dec-devel libmad-devel libdav1d-devel
    libva-devel libvdpau-devel libdrm-devel libsecret-devel
    taglib-devel libnotify-devel libarchive-devel libsmbclient-devel
    libbluray-devel libdvdnav-devel libdvdread-devel libcddb-devel
    systemd-devel dbus-devel
    libspatialaudio-devel   # Mix Mode Binaural (som 3D no fone)
    sqlite-devel libjpeg-turbo-devel curl   # libmedialibrary (Fase 6)
)

# ffmpeg completo, do RPM Fusion. O ffmpeg-free do Fedora não decodifica
# H.265/HEVC (e outros formatos com patente), e o vídeo não aparece.
FFMPEG=( ffmpeg-devel )

# RPM Fusion: repositório com o ffmpeg completo (H.265/HEVC e outros)
if ! rpm -q rpmfusion-free-release >/dev/null 2>&1; then
    info "Ativando o RPM Fusion (ffmpeg completo)..."
    sudo dnf install -y \
        "https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm"
fi
if rpm -q ffmpeg-free >/dev/null 2>&1 || rpm -q libavcodec-free >/dev/null 2>&1; then
    info "Trocando o ffmpeg-free do Fedora pelo ffmpeg completo..."
    sudo dnf swap -y ffmpeg-free ffmpeg --allowerasing || true
    sudo dnf remove -y 'libavcodec-free-devel' 'libavformat-free-devel' 'libswscale-free-devel' 'libavutil-free-devel' 2>/dev/null || true
fi

info "Instalando pacotes (os que não existirem nesta versão do Fedora são pulados)..."
sudo dnf install -y --skip-unavailable --allowerasing "${TOOLS[@]}" "${QT[@]}" "${LIBS[@]}" "${FFMPEG[@]}"

QMAKE="$(command -v qmake6 || command -v qmake-qt6 || true)"
[[ -n "${QMAKE}" ]] || fail "qmake6 não foi instalado. Copie a saída acima e mande para o Claude."
QTVER="$("${QMAKE}" -query QT_VERSION)"
ok "Qt ${QTVER} instalado (o VLC 4 precisa de 6.8 ou mais novo)."
