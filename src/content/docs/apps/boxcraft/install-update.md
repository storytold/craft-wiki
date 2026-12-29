---
title: Install and update
description: Install BoxCraft Developer Builds on Windows, macOS, Linux or FreeBSD, or build from source.
sidebar:
  order: 2
---

:::note[Developer Builds only for now]
BoxCraft has not cut a stable release yet. Nightly **Developer Builds** are published on [GitHub Releases](https://github.com/storytold/boxcraft/releases) and available through ArtCraft Launcher.
:::

## With ArtCraft Launcher

[ArtCraft Launcher](https://github.com/storytold/craft-launcher) installs, updates and opens every app in the Craft App Suite, including BoxCraft Developer Builds. It picks the right package for your operating system and processor and notifies you when a new build is ready.

Download it from its [latest release](https://github.com/storytold/craft-launcher/releases/latest), switch to **Developer Builds** (nightlies), and press **Install** on BoxCraft's card.

A Developer Build keeps its own settings and machine library, separate from a future stable BoxCraft.

## By hand

All builds are listed on BoxCraft's [GitHub Releases](https://github.com/storytold/boxcraft/releases) page. In the file names below, `<ver>` is the nightly version. `SHA256SUMS.txt` lists a SHA-256 checksum for every file, and the Linux and FreeBSD packages each have a detached PGP signature (`.asc`).

Installing BoxCraft does not turn on virtualization for you. See [what your host needs to boot a guest](/apps/boxcraft/getting-started/#2-check-your-host).

### Windows

Download `boxcraft-<ver>-windows-x86_64-nightly.zip`, unpack it and run `boxcraft.exe`. The nightly zip holds the desktop app only, without `boxcraft-cli`.

### macOS

Download `boxcraft-<ver>-macos-aarch64-nightly.zip` for Apple silicon or `boxcraft-<ver>-macos-x86_64-nightly.zip` for Intel. Unzip it and move **BoxCraft Nightly** to **Applications**. Guests have been tested on Apple silicon; the nightly zip holds the desktop app only, without `boxcraft-cli`.

### Linux

| Format | File | Notes |
| --- | --- | --- |
| Flatpak | `boxcraft-<ver>-linux-x86_64.flatpak` | Install with `flatpak install --user <file>`. The current nightly does not include QEMU, so it cannot start guests |
| AppImage | `boxcraft-<ver>-linux-x86_64.AppImage` | Make executable (`chmod +x <file>`) and run |
| Debian, Ubuntu | `boxcraft-<ver>-linux-x86_64.deb` | Install with `sudo apt install ./<file>` |
| Fedora, RHEL, openSUSE | `boxcraft-<ver>-linux-x86_64.rpm` | Fedora/RHEL: `sudo dnf install ./<file>`; openSUSE: `sudo zypper install ./<file>` |
| Tarball | `boxcraft-<ver>-linux-x86_64-nightly.tar.gz` | Unpack anywhere. Desktop app only |

ARM64 builds (`aarch64` in place of `x86_64`) are published for Flatpak, AppImage, `.deb` and `.rpm`. On a Linux ARM64 host the library and the CLI work, but guests do not boot yet.

The `.deb` and `.rpm` install the nightly as `boxcraft-nightly`, with `boxcraft-nightly-cli` and `boxcraft-nightly-server` beside it. They recommend your distribution's QEMU, `qemu-img`, OVMF, `xorriso` and `swtpm` packages, which guests need. The nightly Flatpak has none of these inside its sandbox and cannot use the ones on your system: it opens the library and its settings, but to start a guest on Linux use the `.deb`, `.rpm` or AppImage with QEMU installed. In the Flatpak, run the command-line tool with:

```sh
flatpak run --command=boxcraft-cli ai.storyteller.boxcraft.nightly
```

### FreeBSD

FreeBSD 15.1 or later is required. Download `boxcraft-<ver>-freebsd-x86_64.pkg` (install with `sudo pkg add ./<file>`) or `boxcraft-<ver>-freebsd-x86_64.tar.gz`, or the `freebsd-aarch64` variants for ARM64.

The FreeBSD build manages the library and runs the CLI, but guests do not start on FreeBSD yet, including with QEMU installed.

## Build from source

BoxCraft builds with [Rust 1.95 or newer](https://rustup.rs/), Git and a native linker. On macOS, install the Xcode command line tools: the build compiles and locally signs the virtualization helper.

```bash
git clone https://github.com/storytold/boxcraft.git
cd boxcraft
cargo run --release --locked
```

To build the command-line tool and MCP server as well:

```bash
cargo build --release --locked -p boxcraft-cli
```

Cargo writes the executable to `target/release/boxcraft-cli` (`target\release\boxcraft-cli.exe` on Windows). Run it by that path or copy it into a folder on your `PATH`.

## Update

BoxCraft checks for updates when it starts only if you turn that on in **File › Preferences…** (**BoxCraft › Settings…** on a Mac). **Help › Check for Updates** checks once.

- **ArtCraft Launcher**: notifies you when a new build is out and updates BoxCraft in place.
- **`.deb`, `.rpm`, FreeBSD `.pkg`**: install the newer package over the existing one.
- **Flatpak**: download the newer `.flatpak` bundle and reinstall it with `flatpak install --user <file>`.
- **AppImage, tarball, macOS or Windows nightly zip**: download the new build and replace the old one.
- **Source build**: run `git pull --ff-only`, then repeat the Cargo build above.

Shut down or power off running guests before you update.

## Uninstall

- **Windows**: delete the unpacked nightly folder.
- **macOS**: move **BoxCraft Nightly** from **Applications** to the Trash.
- **Linux**: remove the `boxcraft-nightly` package with your package manager, run `flatpak uninstall ai.storyteller.boxcraft.nightly` for the Flatpak, or delete the AppImage or unpacked tarball.
- **FreeBSD**: find the package's name with `pkg info | grep boxcraft` and remove it with `sudo pkg delete <name>`, or delete the unpacked tarball.

Uninstalling does not remove your machine library or its disks. To free that space, remove machines inside BoxCraft first with **Remove…**, which can delete a machine's files and says how much it freed. The Flatpak keeps its library in the app's own data folder under `~/.var/app/`, which `flatpak uninstall --delete-data` removes.
