#!/usr/bin/env bash
set -euo pipefail

code="${1:-us}"

case "$code" in
    us) label="English (US)" ;;
    ru) label="Русский" ;;
    il) label="עברית" ;;
    *) label="$code" ;;
esac

if "${HOME}/.local/bin/layout-osd.py" "${code}" 2>/dev/null; then
    exit 0
fi

if command -v notify-send >/dev/null 2>&1; then
    notify-send \
        -t 300 \
        -a "layout-osd" \
        -h "string:x-canonical-private-synchronous:layout-osd" \
        -h "int:transient:1" \
        "${label}" ""
fi
