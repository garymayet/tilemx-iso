# TileMX OS

**Minimal Debian Trixie + Sway desktop ISO builder.**

TileMX is a lightweight Linux distribution featuring Sway (Wayland compositor),
a custom axolotl-themed desktop, and Latin American keyboard/locale defaults.

## Quick start

Requires `podman` or `docker` (rootless). Builds a bootable hybrid ISO.

```bash
./build --desktop sway --release stable
```

The ISO lands in `builds/amd64/`.

## What's inside

- **Sway** — keyboard-driven tiling Wayland compositor
- **waybar** — status bar with workspace indicators, tray, clock
- **foot** — fast terminal emulator
- **greetd + tuigreet** — console-based login manager
- **fuzzel / wofi** — Wayland-native app launchers
- **pipewire** — audio/video routing
- **firefox-esr** — web browser
- **NetworkManager + iwd** — modern WiFi stack
- **LUKS full-disk encryption** support in the installer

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
