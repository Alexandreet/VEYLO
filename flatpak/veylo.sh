#!/bin/sh
# SPDX-License-Identifier: GPL-2.0-or-later
# Comando que abre o VEYLO dentro do Flatpak
exec /app/bin/vlc -I qt "$@"
