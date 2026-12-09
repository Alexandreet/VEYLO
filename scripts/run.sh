#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-2.0-or-later
#
# Abre o VEYLO direto da pasta de build (sem instalar nada no sistema).
# Rode dentro do container. Argumentos extras vão para o VLC, por exemplo:
#   ./scripts/run.sh ~/Vídeos/filme.mkv

source "$(dirname "$0")/common.sh"

[[ -x "${BUILD_DIR}/vlc" ]] || fail "Ainda não há build. Rode antes: ./scripts/build.sh"

# No Wayland, o VLC 4 deixa sem pintar a sobra ao lado do vídeo (onde
# deveriam estar as barras pretas) e aparece o que está atrás da janela.
# Até corrigirmos isso, usamos o XWayland. Para testar o Wayland puro:
#   VEYLO_WAYLAND=1 ./scripts/run.sh
if [[ -z "${VEYLO_WAYLAND:-}" && -z "${QT_QPA_PLATFORM:-}" ]]; then
    export QT_QPA_PLATFORM=xcb
fi

exec "${BUILD_DIR}/vlc" -I qt "$@"
