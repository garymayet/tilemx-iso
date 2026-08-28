#!/usr/bin/env bash
# ============================================================================
# Build the TileMX ISO inside a rootful podman container.
#
# Why a container: `live-build` needs real root (debootstrap, chroot, mounts).
# Running it inside a rootful container keeps your host clean and makes the
# build reproducible. Run this with your host's root/sudo.
#
# Usage:
#   sudo ./scripts/build-with-podman.sh                 # sway / stable
#   sudo ./scripts/build-with-podman.sh --desktop sway --release testing
#
# The ISO lands in builds/amd64/.
# ============================================================================
set -euo pipefail

REPO="$(cd "$(dirname "$0")/.." && pwd)"
CACHE="${CACHE:-$HOME/.cache/tilemx-apt}"
mkdir -p "$CACHE"

ARGS=("$@")
if [ ${#ARGS[@]} -eq 0 ]; then
    ARGS=(--desktop sway --release stable)
fi

command -v podman >/dev/null 2>&1 || { echo "E: podman is required." >&2; exit 1; }

echo "I: Building TileMX in a rootful podman container."
echo "I: repo=$REPO"
echo "I: cache=$CACHE"
echo "I: args=${ARGS[*]}"

# --user 0 + --cap-add=ALL: make sure the container has the privileges needed
#   for debootstrap/mount/chroot. --security-opt label=disable avoids SELinux
#   relabel issues with the bind mounts. -w runs inside the checkout.
exec podman run --rm -it \
    --user 0 \
    --cap-add=ALL \
    --security-opt label=disable \
    --security-opt no-new-privileges=false \
    -v "$REPO":/tilemx:z \
    -v "$CACHE":/cache:z \
    -w /tilemx \
    debian:trixie \
    bash -c "
        set -euo pipefail
        apt-get update -qq
        apt-get install -y --no-install-recommends \
            live-build debian-keyring binutils patch zstd xz-utils lsb-release

        # live-build in a container can leave chroot /proc,/dev/pts,/sys mounts
        # busy from an interrupted run (bug: unmount 'target is busy'). Force
        # them down before building so chroot_mount doesn't fail.
        echo 'I: cleaning stale live-build mounts...'
        for m in tmp/amd64/chroot/proc tmp/amd64/chroot/sys \
                 tmp/amd64/chroot/dev/pts tmp/amd64/chroot/dev; do
            if mountpoint -q \"\$m\" 2>/dev/null; then
                umount -l \"\$m\" 2>/dev/null || true
                echo \"  unmounted \$m\"
            fi
        done
        if command -v lb >/dev/null 2>&1; then
            lb clean --all 2>/dev/null || true
        fi
        rm -rf tmp

        ./build ${ARGS[*]}
    "
