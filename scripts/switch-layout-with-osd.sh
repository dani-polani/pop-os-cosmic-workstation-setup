#!/usr/bin/env bash
set -euo pipefail

CONFIG="${HOME}/.config/cosmic/com.system76.CosmicComp/v1/xkb_config"

busctl --user call com.system76.CosmicSettingsDaemon \
    /com/system76/CosmicSettingsDaemon \
    com.system76.CosmicSettingsDaemon InputSourceSwitch >/dev/null

layout="$(grep -oP 'layout:\s*"\K[^"]+' "${CONFIG}" | cut -d, -f1)"
"${HOME}/.local/bin/layout-osd.sh" "${layout}"
