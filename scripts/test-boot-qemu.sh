#!/usr/bin/env bash
# ============================================================================
# Boot-test a TileMX ISO in QEMU (UEFI and/or BIOS) to validate the GRUB menu
# and the live system booting. Requires: qemu-system-x86, ovmf (UEFI),
# seabios (BIOS, usually present).
#
# Usage:
#   ./scripts/test-boot-qemu.sh builds/amd64/tilemx-sway-1.0-desktop-amd64.iso
#   ./scripts/test-boot-qemu.sh <iso> uefi
#   ./scripts/test-boot-qemu.sh <iso> bios
#   ./scripts/test-boot-qemu.sh <iso> both     # default
#
# Tip: add `-no-reboot` to make QEMU exit on shutdown, and/or press Ctrl-A C to
# drop into QEMU's monitor during the run.
# ============================================================================
set -euo pipefail

ISO="${1:-}"
MODE="${2:-both}"
[ -n "$ISO" ] || { echo "E: usage: $0 <iso> [uefi|bios|both]" >&2; exit 1; }
[ -f "$ISO" ] || { echo "E: ISO not found: $ISO" >&2; exit 1; }
REPO_DIR="$(cd "$(dirname "$0")/.." && pwd)"

command -v qemu-system-x86_64 >/dev/null 2>&1 \
    || { echo "E: qemu-system-x86_64 is required (apt install qemu-system-x86 ovmf)." >&2; exit 1; }

MEM="${MEM:-2048}"
CPUS="${CPUS:-2}"

# Firmware paths (Debian: ovmf).
OVMF_CODE="$(find /usr/share/OVMF -name OVMF_CODE.fd 2>/dev/null | head -1 || echo /usr/share/OVMF/OVMF_CODE.fd)"
OVMF_VARS="$(find /usr/share/OVMF -name OVMF_VARS.fd 2>/dev/null | head -1 || echo /usr/share/OVMF/OVMF_VARS.fd)"

# Boot-log capture: the ISO's kernel cmdline includes console=ttyS0, so the
# guest writes its kernel/systemd/live-boot log to the serial port. Capture it
# to a file in the repo so it can be inspected when debugging a failed boot.
SERIAL_LOG="$REPO_DIR/base-$(basename "$ISO" .iso)-$MODE.serial.log"
mkdir -p "$(dirname "$SERIAL_LOG")"
echo "I: capturing guest serial (console=ttyS0) -> $SERIAL_LOG"

boot_uefi() {
    echo "==> Booting UEFI (OVMF) ..."
    qemu-system-x86_64 \
        -machine q35 \
        -m "$MEM" -smp "$CPUS" \
        -drive if=pflash,format=raw,readonly=on,file="$OVMF_CODE" \
        -drive if=pflash,format=raw,file="$OVMF_VARS" \
        -drive file="$ISO",media=cdrom,readonly=on \
        -boot order=d \
        -vga virtio \
        -serial "file:$SERIAL_LOG" \
        -display gtk || echo "W: UEFI boot exited non-zero (qemu-$MODE)."
}

boot_bios() {
    echo "==> Booting BIOS (SeaBIOS) ..."
    qemu-system-x86_64 \
        -machine pc \
        -m "$MEM" -smp "$CPUS" \
        -drive file="$ISO",media=cdrom,readonly=on \
        -boot order=d \
        -vga virtio \
        -serial "file:$SERIAL_LOG" \
        -display gtk || echo "W: BIOS boot exited non-zero."
}

case "$MODE" in
    uefi) boot_uefi ;;
    bios) boot_bios ;;
    both) boot_uefi; boot_bios ;;
    *) echo "E: mode must be uefi|bios|both" >&2; exit 1 ;;
esac

echo "==> Done. If the live desktop (Sway) appears and Calamares/tilemx-install is reachable, the boot is OK."
