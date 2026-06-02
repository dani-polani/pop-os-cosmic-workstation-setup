#!/usr/bin/env bash
set -euo pipefail

if [[ -n "${SUDO_USER:-}" ]]; then
    USER_HOME="$(getent passwd "${SUDO_USER}" | cut -d: -f6)"
else
    USER_HOME="${HOME}"
fi

KEYD_SRC="${KEYD_SRC:-${USER_HOME}/.cache/keyd-build}"
KEYD_CONF_SRC="${USER_HOME}/.local/share/keyd/default.conf"

if [[ "${EUID}" -ne 0 ]]; then
    echo "Run with sudo: sudo ${USER_HOME}/.local/bin/install-keyd-layout-switch" >&2
    exit 1
fi

if [[ ! -f "${KEYD_CONF_SRC}" ]]; then
    echo "Missing keyd config: ${KEYD_CONF_SRC}" >&2
    exit 1
fi

if [[ ! -x "${KEYD_SRC}/bin/keyd" ]]; then
    echo "Building keyd in ${KEYD_SRC}..." >&2
    rm -rf "${KEYD_SRC}"
    git clone --depth 1 https://github.com/rvaiya/keyd "${KEYD_SRC}"
    chown -R "${SUDO_USER}:${SUDO_USER}" "${KEYD_SRC}"
    make -C "${KEYD_SRC}"
fi

if [[ ! -x /usr/local/bin/keyd ]]; then
    echo "Installing keyd..." >&2
    make -C "${KEYD_SRC}" install
fi

install -d /etc/keyd
install -m 644 "${KEYD_CONF_SRC}" /etc/keyd/default.conf

systemctl enable keyd
systemctl restart keyd

echo "keyd installed and running." >&2
/usr/local/bin/keyd --version 2>/dev/null || true
