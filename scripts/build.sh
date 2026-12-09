#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-2.0-or-later
#
# Compila o VLC com a interface do VEYLO. Rode dentro do container:
#   distrobox enter veylo-dev
#   ./scripts/build.sh
#
# A primeira vez demora (de 15 a 40 minutos). Depois, só o que mudou é
# recompilado e costuma levar um ou dois minutos.
#
# Uso:  ./scripts/build.sh           (compila tudo o que mudou)
#       ./scripts/build.sh --clean   (apaga build/ e começa do zero)

source "$(dirname "$0")/common.sh"

[[ -d "${VLC_DIR}/.git" ]] || fail "Código do VLC não encontrado. Rode antes: ./scripts/fetch-vlc.sh"

if [[ "${1:-}" == "--clean" ]]; then
    info "Apagando ${BUILD_DIR}..."
    rm -rf "${BUILD_DIR}"
fi

if [[ ! -x "${VLC_DIR}/configure" ]]; then
    info "Preparando o sistema de build (bootstrap)..."
    (cd "${VLC_DIR}" && ./bootstrap)
fi

mkdir -p "${BUILD_DIR}"
cd "${BUILD_DIR}"

if [[ ! -f Makefile ]]; then
    info "Configurando (configure)..."
    "${VLC_DIR}/configure" \
        --prefix="${VEYLO_ROOT}/install" \
        --enable-qt \
        --disable-lua
fi

info "Compilando com $(nproc) núcleos..."
make -j"$(nproc)"

ok "Build concluído. Para abrir:  ./scripts/run.sh"
