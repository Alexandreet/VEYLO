#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-2.0-or-later
#
# Abre o VEYLO direto da pasta de build (sem instalar nada no sistema).
# Rode dentro do container. Argumentos extras vão para o VLC, por exemplo:
#   ./scripts/run.sh ~/Vídeos/filme.mkv

source "$(dirname "$0")/common.sh"

[[ -x "${BUILD_DIR}/vlc" ]] || fail "Ainda não há build. Rode antes: ./scripts/build.sh"

exec "${BUILD_DIR}/vlc" -I qt "$@"
