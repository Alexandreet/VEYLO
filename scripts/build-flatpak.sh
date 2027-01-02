#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-2.0-or-later
#
# Gera o arquivo dist/VEYLO.flatpak a partir de flatpak/*.yml.
# Precisa do flatpak e do flatpak-builder, fora do container.
#
# Uso:  ./scripts/build-flatpak.sh

source "$(dirname "$0")/common.sh"

APP_ID="io.github.alexandreet.veylo"
MANIFEST="${VEYLO_ROOT}/flatpak/${APP_ID}.yml"
WORK="${VEYLO_ROOT}/.flatpak-builder"
DIST="${VEYLO_ROOT}/dist"
FLATHUB="https://dl.flathub.org/repo/flathub.flatpakrepo"

command -v flatpak-builder >/dev/null || fail "flatpak-builder não encontrado."
grep -q "vlc/archive/${VLC_COMMIT}.tar.gz" "${MANIFEST}" \
    || fail "O commit do VLC em ${MANIFEST} é diferente do de vlc.commit. Atualize a url e o sha256."

mkdir -p "${WORK}" "${DIST}"
info "Compilando (a primeira vez demora)..."
flatpak-builder --force-clean --disable-rofiles-fuse --state-dir="${WORK}/state" \
    --install-deps-from=flathub --repo="${WORK}/repo" --default-branch=alpha \
    "${WORK}/app" "${MANIFEST}"

info "Gerando o arquivo .flatpak..."
flatpak build-bundle --runtime-repo="${FLATHUB}" \
    "${WORK}/repo" "${DIST}/VEYLO.flatpak" "${APP_ID}" alpha

ok "Pronto: ${DIST}/VEYLO.flatpak ($(du -h "${DIST}/VEYLO.flatpak" | cut -f1))"
