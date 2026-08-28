#!/usr/bin/env bash
# ============================================================================
# Collect machine health info needed to diagnose a TileMX build that crashes or
# powers off mid-build (OOM vs thermal vs power). Writes a file I can read.
#
# Usage (as root for dmesg/journal; works partially without):
#     sudo ./scripts/collect-system-info.sh
#
# Output: build-diag/system-info.txt  (in the repo root)
# ============================================================================
set -uo pipefail
REPO="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$REPO/build-diag/system-info.txt"
mkdir -p "$(dirname "$OUT")"

{
    echo "=== date ==="; date
    echo "=== uptime ==="; uptime
    echo "=== uname ==="; uname -a
    echo "=== virt/container ==="; systemd-detect-virt 2>/dev/null || echo "(unknown)"
    echo "=== cpu ==="; grep -m1 "model name" /proc/cpuinfo; echo "nproc=$(nproc)"
    echo "=== mem/swap ==="; free -h; swapon --show 2>/dev/null || echo "(no swap)"
    echo "=== disk ==="; df -h "$REPO"
    echo "=== cgroup memory limit ==="; \
        cat /sys/fs/cgroup/memory.max 2>/dev/null \
        || cat /sys/fs/cgroup/memory/memory.limit_in_bytes 2>/dev/null \
        || echo "(no cgroup limit)"
    echo "=== thermal zones ==="; \
        for t in /sys/class/thermal/thermal_zone*/temp; do [ -r "$t" ] && echo "$t: $(cat "$t")"; done 2>/dev/null | head
    echo "=== power/battery ==="; \
        (upower -i /org/freedesktop/UPower/devices/battery_BAT0 2>/dev/null \
         || upower -e 2>/dev/null | head || echo "(no upower info)")
    echo "=== kernel OOM / killed (dmesg) ==="; \
        (dmesg 2>/dev/null | grep -iE "out of memory|oom|killed process" | tail -20 \
         || echo "(dmesg needs root: run with sudo)")
    echo "=== journal OOM / thermal (last 200) ==="; \
        (journalctl -k -n 200 2>/dev/null | grep -iE "out of memory|oom|killed process|thermal" | tail -20 \
         || echo "(journal needs root: run with sudo)")
} > "$OUT" 2>&1

echo "Wrote $OUT"
