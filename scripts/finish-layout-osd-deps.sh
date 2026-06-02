#!/usr/bin/env bash
set -euo pipefail

if [[ "${EUID}" -ne 0 ]]; then
    echo "Run with sudo: sudo ~/.local/bin/finish-layout-osd-deps" >&2
    exit 1
fi

export DEBIAN_FRONTEND=noninteractive
apt-get install -y libgtk-layer-shell0 gir1.2-gtklayershell-0.1

echo "Installed. Test: ~/.local/bin/layout-osd.sh ru"
