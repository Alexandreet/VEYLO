#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-2.0-or-later
#
# Transforma os commits feitos em vlc/ (branch veylo) em arquivos .patch
# dentro de patches/, que é o que vai para o GitHub.
#
# Fluxo:  edite em vlc/  ->  git -C vlc commit -am "mensagem"  ->  ./scripts/save-patches.sh
#         ->  commit e push no repositório VEYLO.

source "$(dirname "$0")/common.sh"

[[ -d "${VLC_DIR}/.git" ]] || fail "Código do VLC não encontrado em ${VLC_DIR}."

if git -C "${VLC_DIR}" status --short --untracked-files=no | grep -q .; then
    fail "Há mudanças sem commit em vlc/. Faça antes: git -C vlc commit -am \"descrição\""
fi

info "Gerando patches a partir de veylo-base..."
rm -f "${PATCH_DIR}"/*.patch
mkdir -p "${PATCH_DIR}"
git -C "${VLC_DIR}" format-patch --quiet --zero-commit --no-signature --no-numbered \
    -o "${PATCH_DIR}" veylo-base..veylo

ok "$(ls "${PATCH_DIR}"/*.patch 2>/dev/null | wc -l) patch(es) em patches/."
