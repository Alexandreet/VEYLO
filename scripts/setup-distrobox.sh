#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-2.0-or-later
#
# Rode no Bazzite (fora do container). Cria o container Fedora "veylo-dev"
# e instala dentro dele tudo o que é preciso para compilar o VLC 4.
#
# Uso:  ./scripts/setup-distrobox.sh

source "$(dirname "$0")/common.sh"

command -v distrobox >/dev/null 2>&1 || fail "distrobox não encontrado. No Bazzite ele já vem instalado."

if distrobox list 2>/dev/null | grep -qw "${DISTROBOX_NAME}"; then
    ok "O container ${DISTROBOX_NAME} já existe."
else
    info "Criando o container ${DISTROBOX_NAME} (${DISTROBOX_IMAGE})..."
    distrobox create --yes --name "${DISTROBOX_NAME}" --image "${DISTROBOX_IMAGE}"
fi

info "Instalando as dependências dentro do container (pode pedir sua senha)..."
distrobox enter "${DISTROBOX_NAME}" -- "${VEYLO_ROOT}/scripts/install-deps-fedora.sh"

ok "Ambiente pronto. Para entrar no container:  distrobox enter ${DISTROBOX_NAME}"
