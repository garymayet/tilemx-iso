# TileMX OS

**Minimal Debian Trixie + Sway desktop ISO builder.**

TileMX is a lightweight Linux distribution featuring Sway (Wayland compositor),
a custom axolotl-themed desktop, and Latin American keyboard/locale defaults.

## Quick start

Builds a bootable hybrid ISO. `live-build` needs **real root** (debootstrap,
chroot, mounts), so build it either natively as root or — recommended — inside a
**rootful podman** container so your host stays clean:

```bash
sudo ./scripts/build-with-podman.sh            # sway / stable
```

Or natively if you build on the host as root:

```bash
./build --desktop sway --release stable
```

The ISO lands in `builds/amd64/`.

### Fast boot-test loop (debugging the boot)

Building the full ISO takes a while (debootstrap + ~138 packages + squashfs).
While you're debugging the **boot** (GRUB → kernel → initramfs → live-boot →
greetd → Sway), iterate on a tiny profile that builds in minutes:

```bash
sudo ./build --desktop sway --release stable --profile minimal
```

`--profile minimal` uses `config/package-lists.minimal/` (no Calamares, no
firefox, no huge fonts) so the rootfs/squashfs are much smaller and the ISO
builds fast and boots quickly. Once it boots, build the real profile:

```bash
sudo ./build --desktop sway --release stable
```

Both ISO names differ (`tilemx-sway-1.0-minimal-amd64.iso` vs `.desktop-…`),
so you can keep both. Add `--profile minimal` to `scripts/build-with-podman.sh`
or `scripts/debug-build.sh` the same way (they forward all args to `./build`).

### Test the boot (QEMU)

```bash
sudo apt install -y qemu-system-x86 ovmf
./scripts/test-boot-qemu.sh builds/amd64/tilemx-sway-1.0-desktop-amd64.iso both
```

It boots the ISO as UEFI (OVMF) and BIOS (SeaBIOS) so you can confirm the GRUB
menu and that the live Sway session starts. Install it from the live session
with **Install TileMX** (Calamares).

## What's inside

- **Sway** — keyboard-driven tiling Wayland compositor
- **waybar** — status bar with workspace indicators, tray, clock
- **foot** — fast terminal emulator
- **greetd + tuigreet** — console-based login manager
- **fuzzel / wofi** — Wayland-native app launchers
- **pipewire** — audio/video routing
- **firefox-esr** — web browser (+ Tor Browser, Zen Browser, LibreWolf via post-install)
- **NetworkManager + iwd** — modern WiFi stack
- **LUKS full-disk encryption** support in the installer
- **First-boot post-install** (`tilemx-post-install`) — on the installed system's
  first boot (not the live demo) it adds Flathub + LibreWolf, Zen Browser,
  ProtonVPN, Mullvad VPN and a DeepSeek Harness desktop app. Runs exactly once,
  non-fatal on network errors, and is skipped on the live ISO.

## Directory structure

```
tilemx-iso/
  build               # Entry point (requires root/podman)
  options             # Version, arch, mirror config
  config/
    package-lists/    # apt package manifests
    hooks/            # live-build chroot hooks
    includes.chroot/  # files injected into the live ISO rootfs
    bootloaders/      # GRUB theme and config
  branding/           # TileMX logos and assets
  scripts/            # Helper scripts
  auto/               # live-build auto/config
```

## Installation

The ISO includes the Debian Calamares installer pre-configured for TileMX.

> **Note**: For production installs, we recommend using the [tilemx-setup](https://github.com/garymayet/tilemx-setup) script on top of a clean Debian 13 install instead — it avoids the complexity of Calamares + LUKS boot integration.

## License

GPL-3.0 — see [COPYING](COPYING)
