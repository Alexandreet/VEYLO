#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-2.0-or-later
#
# Baixa e compila a libmedialibrary, a biblioteca de mídia do VLC 4
# (Vídeos, Música, Playlists, Recentes). Nem o Fedora nem o Ubuntu têm a
# versão 0.14 que o VLC 4 pede, então ela é compilada aqui e instalada em
# deps/ dentro do repositório (fora do git). Rode dentro do container:
#   distrobox enter veylo-dev
#   ./scripts/build-medialibrary.sh
#
# Depois rode ./scripts/build.sh: ele encontra a biblioteca sozinho e
# reconfigura o VLC na primeira vez.

source "$(dirname "$0")/common.sh"

# Mesma versão e mesmo checksum que o VLC usa nos contribs
# (vlc/contrib/src/medialibrary/rules.mak e SHA512SUMS)
ML_VERSION="0.14.1"
ML_SHA512="e7a67a7a2a7158e5b75517a82b8540efedb73e5d5f27b660a50d14e82e5d40ec64d9dbc90cf11dcaa7879d2c92a24b1e2007e3a8f0a9fe2f508d6826384c96cb"
ML_URL="https://code.videolan.org/videolan/medialibrary/-/archive/${ML_VERSION}/medialibrary-${ML_VERSION}.tar.bz2"

SRC_ROOT="${DEPS_DIR}/src"
TARBALL="${SRC_ROOT}/medialibrary-${ML_VERSION}.tar.bz2"
SRC_DIR="${SRC_ROOT}/medialibrary-${ML_VERSION}"

command -v meson >/dev/null || fail "meson não encontrado. Rode: ./scripts/install-deps-fedora.sh"
pkg-config --exists sqlite3 || fail "sqlite3 não encontrado. Rode: ./scripts/install-deps-fedora.sh"

mkdir -p "${SRC_ROOT}"

if [[ ! -f "${TARBALL}" ]]; then
    info "Baixando medialibrary ${ML_VERSION}..."
    curl -fL --retry 3 -o "${TARBALL}.part" "${ML_URL}"
    mv "${TARBALL}.part" "${TARBALL}"
fi

info "Conferindo o checksum..."
echo "${ML_SHA512}  ${TARBALL}" | sha512sum -c --quiet - \
    || { rm -f "${TARBALL}"; fail "Checksum não confere; o arquivo foi apagado. Rode de novo."; }

if [[ ! -d "${SRC_DIR}" ]]; then
    info "Extraindo..."
    tar -xjf "${TARBALL}" -C "${SRC_ROOT}"
fi

cd "${SRC_DIR}"
if [[ ! -f build/build.ninja ]]; then
    info "Configurando (meson)..."
    # -Dlibvlc=disabled: o VLC é quem fornece o leitor de metadados e as
    # miniaturas para a biblioteca, pelo módulo media_library
    meson setup build \
        --prefix="${DEPS_DIR}" \
        --libdir=lib \
        --buildtype=release \
        -Dlibvlc=disabled \
        -Dtests=disabled \
        -Dlibtool_workaround=true
fi

info "Compilando..."
meson compile -C build
meson install -C build --quiet

ok "medialibrary ${ML_VERSION} instalada em ${DEPS_DIR}. Agora rode: ./scripts/build.sh"
