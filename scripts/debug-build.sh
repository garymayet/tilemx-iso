#!/usr/bin/env bash
# ============================================================================
# TileMX build with FULL logging + automatic diagnostics (for remote debugging).
#
# Run instead of ./build when you want me to troubleshoot an expected failure:
#     sudo ./scripts/debug-build.sh --desktop sway --release stable
#
# It:
#   1. Snapshots system resources (cpu/ram/swap/disk/live-build version) to
#      build-diag/pre.txt.
#   2. Runs ./build and tees ALL output to build.log (in the repo root, so I can
#      read it afterward).
#   3. On failure, writes a diagnostic bundle to build-diag/post.txt (stage state,
#      mount state, tail of log, chroot size, any partial ISO/squashfs).
#
# Then I can read build.log + build-diag/ + tmp/amd64/ and fix iteratively.
# ============================================================================
set -uo pipefail

REPO="$(cd "$(dirname "$0")/.." && pwd)"
LOG="$REPO/build.log"
DIAG="$REPO/build-diag"
mkdir -p "$DIAG"

ARGS=("$@")
if [ ${#ARGS[@]} -eq 0 ]; then
    ARGS=(--desktop sway --release stable)
fi

# --- 1. Pre-build system snapshot -------------------------------------------------
{
    echo "=== host ==="; uname -a
    echo "=== cpu ==="; grep -m1 "model name" /proc/cpuinfo; echo "nproc=$(nproc)"
    echo "=== mem/swap ==="; free -h
    echo "=== disk ==="; df -h "$REPO"
    echo "=== swap devs ==="; swapon --show 2>/dev/null || echo "(no swap)"
    echo "=== live-build ==="; lb --version 2>/dev/null || echo "(lb not on PATH yet)"
    echo "=== date ==="; date
    echo "=== report: compressed ==="; sum=$(du -sh "$REPO/tmp/amd64/chroot" 2>/dev/null | cut -f1) || sum="n/a"; echo "chroot size=$sum"
    echo "=== args ==="; printf '%s ' "${ARGS[@]}"; echo
} > "$DIAG/pre.txt" 2>&1

echo "I: Building with full logging. Log -> $LOG   (diag dir -> $DIAG)"
echo "I: args: ${ARGS[*]}"

# Run the build, tee everything. Preserve the real exit code.
cd "$REPO" || { echo "E: cannot cd to $REPO" >&2; exit 1; }
"$REPO/build" "${ARGS[@]}" 2>&1 | tee "$LOG"
RC="${PIPESTATUS[0]}"

# --- 2. On failure, capture diagnostics ------------------------------------------
if [ "$RC" -ne 0 ]; then
    {
        echo "=== BUILD FAILED rc=$RC at $(date) ==="
        echo
        echo "=== last 120 lines of log ==="
        tail -120 "$LOG"
        echo
        echo "=== stage files (.build/) ==="
        ls -la "$REPO/tmp/amd64/.build/" 2>/dev/null || echo "(no .build)"
        echo
        echo "=== mount state (chroot/self) ==="
        mount | grep -E "chroot|tilemx|proc-live|devpts-live" | head -30 || true
        echo
        echo "=== chroot size / partial squashfs ==="
        du -sh "$REPO/tmp/amd64/chroot" 2>/dev/null || echo "(no chroot)"
        ls -la "$REPO/tmp/amd64/chroot/filesystem.squashfs" 2>/dev/null || echo "(no partial squashfs)"
        echo
        echo "=== binary dir ==="
        # shellcheck disable=SC2012
        ls -la "$REPO/tmp/amd64/binary/" 2>/dev/null | head -20 || echo "(no binary)"
        find "$REPO/tmp/amd64/binary" -maxdepth 2 -name "*.iso" -o -name "*.img" 2>/dev/null | head || true
        echo
        echo "=== warnings/errors in the log ==="
        grep -niE "error|warn|fail|unexpected|missing|not found|cannot" "$LOG" 2>/dev/null | head -40 || true
    } > "$DIAG/post.txt" 2>&1
    echo
    echo "E: build failed (rc=$RC). Diagnostics written to $DIAG/post.txt"
fi

exit "$RC"
