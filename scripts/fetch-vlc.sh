#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-2.0-or-later
#
# Baixa o código do VLC 4 no commit fixado em vlc.commit e aplica por cima
# as mudanças do VEYLO que estão em patches/.
#
# Uso:  ./scripts/fetch-vlc.sh           (primeira vez)
#       ./scripts/fetch-vlc.sh --reset   (apaga suas mudanças não salvas em vlc/ e recomeça)

source "$(dirname "$0")/common.sh"

vlc_ready() { git -C "${VLC_DIR}" rev-parse -q --verify veylo-base >/dev/null 2>&1; }

if vlc_ready && [[ "${1:-}" != "--reset" ]]; then
    ok "O VLC já está em ${VLC_DIR}. Use --reset para baixar e aplicar os patches de novo."
    exit 0
fi

if vlc_ready; then
    git -C "${VLC_DIR}" status --short | grep -q . && \
        info "Atenção: mudanças não salvas em vlc/ serão descartadas. Ctrl+C em 5 s para cancelar." && sleep 5
else
    info "Criando ${VLC_DIR}..."
    git init -q "${VLC_DIR}"
    git -C "${VLC_DIR}" remote remove upstream 2>/dev/null || true
    git -C "${VLC_DIR}" remote add upstream "${VLC_REPO_URL}"
fi

info "Baixando o VLC no commit ${VLC_COMMIT:0:12} (só esse commit, sem histórico)..."
git -C "${VLC_DIR}" fetch --depth 1 upstream "${VLC_COMMIT}"
git -C "${VLC_DIR}" checkout -q -f -B veylo FETCH_HEAD
git -C "${VLC_DIR}" tag -f veylo-base FETCH_HEAD >/dev/null

# O build regenera as traduções (po/). Pedimos ao git para ignorar essas
# mudanças, senão elas entrariam por engano nos patches do VEYLO.
git -C "${VLC_DIR}" ls-files -z -- po/ | xargs -0 git -C "${VLC_DIR}" update-index --skip-worktree

shopt -s nullglob
PATCHES=( "${PATCH_DIR}"/*.patch )
if (( ${#PATCHES[@]} )); then
    info "Aplicando ${#PATCHES[@]} patch(es) do VEYLO..."
    git -C "${VLC_DIR}" -c user.name="VEYLO" -c user.email="veylo@localhost" \
        am --quiet --3way "${PATCHES[@]}" || fail "Um patch não aplicou. Rode 'git -C vlc am --abort' e peça ajuda."
fi

ok "VLC pronto em ${VLC_DIR} (branch veylo)."
