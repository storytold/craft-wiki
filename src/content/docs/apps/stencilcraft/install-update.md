---
title: Install and update
description: Install StencilCraft Developer Builds on Windows, macOS, Linux or FreeBSD, or build from source.
sidebar:
  order: 2
---

:::note[Developer Builds only for now]
StencilCraft has not cut a stable release yet. Signed nightly **Developer Builds** are published on [GitHub Releases](https://github.com/storytold/stencilcraft/releases) and available through ArtCraft Launcher.
:::

## With ArtCraft Launcher

[ArtCraft Launcher](https://github.com/storytold/craft-launcher) installs, updates and opens every app in the Craft App Suite, including StencilCraft Developer Builds. It picks the right package for your operating system and processor and notifies you when a new build is ready.

Download it from its [latest release](https://github.com/storytold/craft-launcher/releases/latest), switch to **Developer Builds** (nightlies), and press **Install** on StencilCraft's card.

## Download a nightly

Choose a build on [GitHub Releases](https://github.com/storytold/stencilcraft/releases). The files available can vary by build.

| Platform | What to download |
| --- | --- |
| Windows (64-bit Intel or AMD) | Choose the Windows x86-64 ZIP. Extract it and run `stencilcraft.exe`. |
| macOS | Choose the Apple silicon (`aarch64`) or Intel (`x86_64`) ZIP. Unzip it and drag **StencilCraft** to **Applications**. |
| Linux | Look for your architecture (`x86_64` or `aarch64`) and a package for your distribution, such as a Flatpak, `.deb`, or `.rpm`. |
| FreeBSD 15.1 or later | Choose the native `.pkg` or tarball for `x86_64` or `aarch64`. |

Check your download against `SHA256SUMS.txt` when the release provides it.

## Build from source

StencilCraft builds with Rust 1.95 or newer. The Linux desktop build also needs graphics and D-Bus development headers. On Debian or Ubuntu, install them before building the editor.

```bash
sudo apt install pkg-config libxkbcommon-dev libwayland-dev libx11-dev libxrandr-dev libxi-dev libgl1-mesa-dev libdbus-1-dev
```

Clone the repository and run the editor.

```bash
git clone https://github.com/storytold/stencilcraft.git
cd stencilcraft
cargo run --release --locked -p stencilcraft
```

To build the headless CLI as well:

```bash
cargo build --release --locked -p stencilcraft-cli
```

The binary is in `target/release/` under the repository directory. Run it from there or add that directory to your shell’s `PATH`. On Windows the executable is `stencilcraft-cli.exe`.

## Update

Use the same installation method when updating.

For a source build, run `git pull --ff-only` on a clean `main` branch, then repeat the editor or CLI build above.

- **ArtCraft Launcher**: notifies you when a new build is out and updates StencilCraft in place.
- **macOS app, `.deb`, `.rpm`, Arch package**: install the newer package over the existing one.
- **AppImage, Flatpak, tarball, portable zip**: download the new build and replace the old one.

## Uninstall

- **Windows**: delete the extracted nightly folder.
- **macOS**: move **StencilCraft** from **Applications** to the Trash.
- **Linux**: remove the package with your package manager, run `flatpak uninstall ai.storyteller.stencilcraft` for the Flatpak, or delete the AppImage or unpacked tarball.

Your `.stencilcraft` documents are not removed.
