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

# libmedialibrary compilada por ./scripts/build-medialibrary.sh (Fase 6)
if [[ -f "${DEPS_DIR}/lib/pkgconfig/medialibrary.pc" ]]; then
    export PKG_CONFIG_PATH="${DEPS_DIR}/lib/pkgconfig${PKG_CONFIG_PATH:+:${PKG_CONFIG_PATH}}"
    export LDFLAGS="-Wl,-rpath,${DEPS_DIR}/lib ${LDFLAGS:-}"
    HAVE_ML=1
else
    HAVE_ML=0
    info "Sem libmedialibrary: Vídeos, Música e Playlists não vão aparecer."
    info "Para ter a biblioteca, rode antes: ./scripts/build-medialibrary.sh"
fi

# Lua: necessário para as extensões (Configurações > Extensions). O VLC
# precisa da biblioteca e do compilador luac.
if command -v luac >/dev/null 2>&1 && \
   { pkg-config --exists lua5.2 || pkg-config --exists lua5.1 || pkg-config --exists 'lua >= 5.1'; }; then
    HAVE_LUA=1
    LUA_OPTION="--enable-lua"
else
    HAVE_LUA=0
    LUA_OPTION="--disable-lua"
    info "Sem Lua: as extensões não vão aparecer nas configurações."
    info "Para ter as extensões, rode antes: ./scripts/install-deps-fedora.sh"
fi

mkdir -p "${BUILD_DIR}"
cd "${BUILD_DIR}"

# Builds antigos foram configurados com --disable-lua: configura de novo
if [[ -f Makefile && "${HAVE_LUA}" == 1 ]] && ! grep -q 'BUILD_LUA_TRUE"\]=""' config.status; then
    info "Lua encontrado: reconfigurando o VLC..."
    rm -f Makefile
fi

# Se a biblioteca apareceu depois do primeiro configure, configura de novo
if [[ -f Makefile && "${HAVE_ML}" == 1 ]] && ! grep -q '^LTLIBmedialibrary = libmedialibrary_plugin.la' modules/Makefile 2>/dev/null; then
    info "libmedialibrary encontrada: reconfigurando o VLC..."
    rm -f Makefile
fi

# O mesmo para a libspatialaudio (opção Binaural do Mix Mode)
if [[ -f Makefile ]] && pkg-config --exists spatialaudio && \
   ! grep -q '^LTLIBspatialaudio = libspatialaudio_plugin.la' modules/Makefile 2>/dev/null; then
    info "libspatialaudio encontrada: reconfigurando o VLC..."
    rm -f Makefile
fi

# Ao reconfigurar, os arquivos de recursos QML gerados (res.qrc, qml.deps)
# podem ficar velhos e o qmlcachegen falha com "No resource path for file".
# Apagá-los é barato: o make os gera de novo em segundos.
if [[ ! -f Makefile ]]; then
    rm -f modules/gui/qt/*/res.qrc modules/gui/qt/*/qml_modules.stamp \
          modules/gui/qt/*/qml.deps modules/gui/qt/*/qmlcachegen.rsp
fi

if [[ ! -f Makefile ]]; then
    info "Configurando (configure)..."
    "${VLC_DIR}/configure" \
        --prefix="${VEYLO_ROOT}/install" \
        --enable-qt \
        "${LUA_OPTION}"
fi

info "Compilando com $(nproc) núcleos..."
make -j"$(nproc)"

ok "Build concluído. Para abrir:  ./scripts/run.sh"
