---
title: Install and update
description: Install StencilCraft on Windows, macOS, Linux or FreeBSD with ArtCraft Launcher or standalone downloads, or build from source.
sidebar:
  order: 2
---

## With ArtCraft Launcher

[ArtCraft Launcher](https://github.com/storytold/craft-launcher) installs, updates and opens every app in the Craft App Suite, including StencilCraft. It picks the right package for your operating system and processor and notifies you when a new release is ready.

Download ArtCraft Launcher from [getartcraft.com/apps/stencilcraft](https://getartcraft.com/apps/stencilcraft) or its [latest release](https://github.com/storytold/craft-launcher/releases/latest), find **StencilCraft**, and press **Install**. Stable releases (`v0.1.0` and newer) are installed by default; you can also switch to **Developer Builds** (nightlies) if you want the latest changes from `main`.

## Standalone downloads

Signed pre-built packages are available from [getartcraft.com/apps/stencilcraft](https://getartcraft.com/apps/stencilcraft) (with automatic OS and architecture detection) and on [GitHub Releases](https://github.com/storytold/stencilcraft/releases). In the file names below, `<ver>` is the release version (for example, `0.1.0`).

### Windows

| Your PC | Installer | Portable |
| --- | --- | --- |
| 64-bit Intel / AMD | `stencilcraft-<ver>-windows-x64.msi` | `stencilcraft-<ver>-windows-x64-portable.zip` |
| ARM64 (e.g. Snapdragon) | `stencilcraft-<ver>-windows-arm64.msi` | `stencilcraft-<ver>-windows-arm64-portable.zip` |

The `.msi` installer installs StencilCraft and `stencilcraft-cli.exe` and creates Start menu shortcuts. The portable `.zip` requires no installation: extract it and run `stencilcraft.exe`.

### macOS

Download `stencilcraft-<ver>-macos-universal.dmg`, open it, and drag **StencilCraft** to **Applications**. Universal builds run natively on both Apple silicon and Intel Macs (architecture-specific `macos-aarch64.dmg` and `macos-x86_64.dmg` images are also published).

For the headless command-line tool and MCP server on macOS, download `stencilcraft-cli-<ver>-macos-universal.zip` (or the `aarch64` / `x86_64` archive) and place `stencilcraft-cli` on your `PATH`.

### Linux

| Package format | Package file | Notes |
| --- | --- | --- |
| Flatpak | `stencilcraft-<ver>-linux-x86_64.flatpak` | Install with `flatpak install --user <file>` |
| AppImage | `stencilcraft-<ver>-linux-x86_64.AppImage` | Make executable (`chmod +x <file>`) and run |
| Debian / Ubuntu | `stencilcraft-<ver>-linux-x86_64.deb` | Install with `sudo apt install ./<file>` |
| Fedora / RHEL | `stencilcraft-<ver>-linux-x86_64.rpm` | Install with `sudo dnf install ./<file>` |
| openSUSE | `stencilcraft-<ver>-linux-x86_64.rpm` | Install with `sudo zypper install ./<file>` |
| Arch Linux | `stencilcraft-<ver>-linux-x86_64.pkg.tar.zst` | Install with `sudo pacman -U <file>` |
| Tarball | `stencilcraft-<ver>-linux-x86_64.tar.gz` | Extract and run |

ARM64 (`aarch64`) packages are published in all formats above, and RISC-V (`riscv64`) builds are published as `.deb`, `.rpm`, and `.tar.gz`.

You can also install and update StencilCraft through the signed [ArtCraft Linux repositories](https://getartcraft.com/linux) (APT for Debian/Ubuntu, RPM for Fedora/RHEL/openSUSE, Pacman for Arch Linux, and Flatpak OCI). If you installed the Flatpak, run the command-line tool with `flatpak run --command=stencilcraft-cli ai.storyteller.stencilcraft`.

### FreeBSD

FreeBSD 15.1 or later is required (`amd64` or `aarch64`).

You can install and update StencilCraft from the signed ArtCraft `pkg` repository — follow the repository setup steps at [getartcraft.com/freebsd](https://getartcraft.com/freebsd), then run:

```sh
pkg install stencilcraft
```

Or download `stencilcraft-<ver>-freebsd-x86_64.pkg` / `stencilcraft-<ver>-freebsd-aarch64.pkg` (or the matching `.tar.gz`) directly from GitHub Releases.

### Verify checksums

Every release ships `SHA256SUMS.txt` and its detached PGP signature `SHA256SUMS.txt.asc` (with `release-signing-key.asc`) so you can verify downloads before installing.

## Build from source

StencilCraft builds with Rust 1.95 or newer. The Linux desktop build also needs graphics and D-Bus development headers. On Debian or Ubuntu, install them before building the editor:

```bash
sudo apt install pkg-config libxkbcommon-dev libwayland-dev libx11-dev libxrandr-dev libxi-dev libgl1-mesa-dev libdbus-1-dev
```

Clone the repository and run the editor:

```bash
git clone https://github.com/storytold/stencilcraft.git
cd stencilcraft
cargo run --release --locked -p stencilcraft
```

On a Linux host without `libdbus-1-dev`, you can build without Bluetooth transport using `--no-default-features --features usb`.

To build the headless CLI as well:

```bash
cargo build --release --locked -p stencilcraft-cli
```

The binary is in `target/release/` under the repository directory. Run it from there or add that directory to your shell’s `PATH`. On Windows the executable is `stencilcraft-cli.exe`.

## Update

Use the same installation method when updating. Your preferences and `.stencilcraft` documents are stored outside the install directory and stay intact.

- **ArtCraft Launcher**: notifies you when a new version is out and updates StencilCraft in place.
- **Windows installer**: run the newer `.msi` to upgrade in place.
- **Windows portable & tarballs**: download the newer archive and replace the old folder.
- **macOS**: drag the updated **StencilCraft** app from the new `.dmg` into **Applications** and replace the previous copy.
- **Linux packages**: upgrade through your configured [ArtCraft Linux repository](https://getartcraft.com/linux) (`apt upgrade`, `dnf upgrade`, `pacman -Syu`, or `flatpak update`), install the newer package over the existing one, or replace the `.AppImage`.
- **FreeBSD**: run `pkg upgrade` (with the ArtCraft repository configured) or install the newer `.pkg`.
- **Source build**: run `git pull --ff-only` on a clean `main` branch (or check out the new release tag), then repeat the Cargo build above.

## Uninstall

- **Windows**: uninstall **StencilCraft** in **Settings › Apps** (for the `.msi`), or delete the extracted portable folder.
- **macOS**: move **StencilCraft** from **Applications** to the Trash.
- **Linux**: remove the package with your package manager, run `flatpak uninstall ai.storyteller.stencilcraft` for the Flatpak, or delete the AppImage or unpacked tarball.
- **FreeBSD**: run `pkg delete stencilcraft` or remove the unpacked tarball.

Your `.stencilcraft` documents are not removed.
