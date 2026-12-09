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
    zlib-devel libzstd-devel libgcrypt-devel gnutls-devel libidn-devel
    libxml2-devel libdvbpsi-devel libmatroska-devel libebml-devel
    libvorbis-devel libogg-devel opus-devel flac-devel speex-devel libtheora-devel
    libmpeg2-devel a52dec-devel libmad-devel libdav1d-devel
    libva-devel libvdpau-devel libdrm-devel libsecret-devel
    taglib-devel libnotify-devel libarchive-devel libsmbclient-devel
    libbluray-devel libdvdnav-devel libdvdread-devel libcddb-devel
    systemd-devel dbus-devel
)

# ffmpeg completo vem do RPM Fusion; no Fedora puro usamos o ffmpeg-free
FFMPEG=( ffmpeg-free-devel libavcodec-free-devel libavformat-free-devel libswscale-free-devel )

info "Instalando pacotes (os que não existirem nesta versão do Fedora são pulados)..."
sudo dnf install -y --skip-unavailable "${TOOLS[@]}" "${QT[@]}" "${LIBS[@]}" "${FFMPEG[@]}"

QMAKE="$(command -v qmake6 || command -v qmake-qt6 || true)"
[[ -n "${QMAKE}" ]] || fail "qmake6 não foi instalado. Copie a saída acima e mande para o Claude."
QTVER="$("${QMAKE}" -query QT_VERSION)"
ok "Qt ${QTVER} instalado (o VLC 4 precisa de 6.8 ou mais novo)."
