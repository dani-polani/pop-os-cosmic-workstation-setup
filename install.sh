#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WAYCORNER_VERSION="0.2.3"
WAYCORNER_URL="https://github.com/AndreasBackx/waycorner/releases/download/${WAYCORNER_VERSION}/waycorner"

echo "==> Installing scripts to ~/.local/bin"
install -d "${HOME}/.local/bin"
install -m 755 "${ROOT}/scripts/"*.sh "${ROOT}/scripts/cosmic-set-layout" "${ROOT}/scripts/keyd-layout-switch" "${ROOT}/scripts/layout-osd.py" "${HOME}/.local/bin/"

echo "==> Installing waycorner binary"
curl -fsSL -o "${HOME}/.local/bin/waycorner" "${WAYCORNER_URL}"
chmod +x "${HOME}/.local/bin/waycorner"

echo "==> Installing configs"
install -d "${HOME}/.config/waycorner" "${HOME}/.config/layout-osd" "${HOME}/.local/share/keyd"
install -m 644 "${ROOT}/config/waycorner/config.toml" "${HOME}/.config/waycorner/config.toml"
install -m 644 "${ROOT}/config/layout-osd/style.css" "${HOME}/.config/layout-osd/style.css"

USER_NAME="$(id -un)"
# keyd config is user-agnostic — it calls the keyd-layout-switch wrapper, which
# resolves the active session user at runtime. No per-user substitution needed.
install -m 644 "${ROOT}/config/keyd/default.conf" "${HOME}/.local/share/keyd/default.conf"

install -d "${HOME}/.config/systemd/user"
install -m 644 "${ROOT}/systemd/waycorner.service" "${HOME}/.config/systemd/user/waycorner.service"

echo "==> Enabling waycorner service"
systemctl --user daemon-reload
systemctl --user enable --now waycorner.service

cat <<EOF

Done (user-level setup).

Next steps (require sudo):

  sudo ${HOME}/.local/bin/install-keyd-layout-switch.sh
  sudo ${HOME}/.local/bin/finish-layout-osd-deps.sh

Add Super+Space OSD shortcut — see config/cosmic/custom-shortcuts.snippet
and README.md (replace YOUR_USER with ${USER_NAME}).

EOF
