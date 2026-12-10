#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-2.0-or-later
#
# Configurações compartilhadas pelos scripts do VEYLO.
# Não execute este arquivo direto: os outros scripts o carregam com "source".

set -euo pipefail

# Raiz do repositório VEYLO (a pasta acima de scripts/)
VEYLO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Onde o código do VLC é baixado e onde o build acontece (os dois ficam fora do git)
VLC_DIR="${VEYLO_ROOT}/vlc"
BUILD_DIR="${VEYLO_ROOT}/build"
PATCH_DIR="${VEYLO_ROOT}/patches"

# Dependências compiladas pelo VEYLO (ex.: libmedialibrary), fora do git
DEPS_DIR="${VEYLO_ROOT}/deps"

# Origem do código do VLC 4 (espelho oficial no GitHub do repositório do VideoLAN)
VLC_REPO_URL="https://github.com/videolan/vlc.git"

# Commit exato do VLC em que o VEYLO se baseia. Trocar isto = atualizar o VLC.
VLC_COMMIT="$(tr -d '[:space:]' < "${VEYLO_ROOT}/vlc.commit")"

# Nome do container Distrobox
DISTROBOX_NAME="veylo-dev"
DISTROBOX_IMAGE="registry.fedoraproject.org/fedora:45"

info()  { printf '\033[1;33m==>\033[0m %s\n' "$*"; }
ok()    { printf '\033[1;32m OK\033[0m %s\n' "$*"; }
fail()  { printf '\033[1;31mERRO:\033[0m %s\n' "$*" >&2; exit 1; }
