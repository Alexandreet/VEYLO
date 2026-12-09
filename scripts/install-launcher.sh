#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-2.0-or-later
#
# Rode no Bazzite (fora do container), depois do primeiro build.
# Cria o comando "veylo" e o atalho no menu de aplicativos, com o ícone novo.
# Ao clicar no atalho, o VEYLO abre de dentro do container veylo-dev.
#
# Uso:  ./scripts/install-launcher.sh             (instala)
#       ./scripts/install-launcher.sh --remove    (remove)

source "$(dirname "$0")/common.sh"

BIN="${HOME}/.local/bin/veylo"
APPS="${HOME}/.local/share/applications"
ICONS="${HOME}/.local/share/icons/hicolor"

if [[ "${1:-}" == "--remove" ]]; then
    rm -f "${BIN}" "${APPS}/veylo.desktop"
    find "${ICONS}" \( -name 'veylo*.png' -o -name 'veylo*.svg' \) 2>/dev/null | xargs -r rm -f
    ok "Atalho e comando veylo removidos."
    exit 0
fi

[[ -x "${BUILD_DIR}/vlc" ]] || fail "Ainda não há build. Rode antes, dentro do container: ./scripts/build.sh"

mkdir -p "$(dirname "${BIN}")"
cat > "${BIN}" <<SCRIPT
#!/usr/bin/env bash
# Gerado por scripts/install-launcher.sh do VEYLO
if [[ -f /run/.containerenv || -f /.dockerenv ]]; then
    exec "${VEYLO_ROOT}/scripts/run.sh" "\$@"
fi
exec distrobox enter ${DISTROBOX_NAME} -- "${VEYLO_ROOT}/scripts/run.sh" "\$@"
SCRIPT
chmod +x "${BIN}"
ok "Comando criado: ${BIN}"

DESKTOP_SRC="${VEYLO_ROOT}/data/veylo.desktop"
if [[ -f "${DESKTOP_SRC}" ]]; then
    mkdir -p "${APPS}"
    # Caminho completo no Exec, porque o menu nem sempre enxerga ~/.local/bin
    sed -e "s|^Exec=veylo|Exec=${BIN}|" -e "s|^TryExec=veylo|TryExec=${BIN}|" \
        "${DESKTOP_SRC}" > "${APPS}/veylo.desktop"
    ok "Atalho criado no menu de aplicativos."
else
    info "data/veylo.desktop não existe ainda; o atalho do menu fica para depois."
fi

if [[ -d "${VEYLO_ROOT}/data/icons/hicolor" ]]; then
    mkdir -p "${ICONS}"
    cp -r "${VEYLO_ROOT}/data/icons/hicolor/." "${ICONS}/"
    command -v gtk-update-icon-cache >/dev/null 2>&1 && gtk-update-icon-cache -q -t "${ICONS}" || true
    ok "Ícone do VEYLO instalado."
fi

command -v update-desktop-database >/dev/null 2>&1 && update-desktop-database -q "${APPS}" 2>/dev/null || true
ok "Pronto. Procure \"VEYLO\" no menu ou rode: veylo"
