#!/usr/bin/env bash
# Abre GoHighLevel en una ventana visible para que el usuario entre con su cuenta (y su 2FA).
# Uso: bash ~/.claude/skills/ghl-navegador/abrir-ghl.sh [url]
set -euo pipefail
export BROWSE_PARENT_PID=0  # sin esto la ventana se cierra sola al terminar el comando
B="$HOME/.claude/skills/gstack/browse/dist/browse"
[ -x "$B" ] || { echo "Falta gstack. Instálalo: https://github.com/garrytan/gstack" >&2; exit 1; }
"$B" goto "${1:-https://app.gohighlevel.com}"
"$B" handoff "Inicia sesión en GHL, entra en tu sub-cuenta y avisa a Claude en el chat"
