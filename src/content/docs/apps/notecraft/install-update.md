---
title: Install and update
description: How to install and update NoteCraft on Windows, macOS, Linux, FreeBSD, Android and the web.
sidebar:
  order: 2
---

:::note[Third-Party Application]
NoteCraft is an independent open-source application maintained by AlienTech Software and the NoteCraft contributors.
:::

## With ArtCraft Launcher

[ArtCraft Launcher](https://github.com/storytold/craft-launcher) installs, updates and opens apps in the Craft ecosystem, NoteCraft included. It picks the right build for your system and processor and tells you when an update is out.

Download it from its [latest release](https://github.com/storytold/craft-launcher/releases/latest), then press **Install** on NoteCraft's card.

## By hand

Every build is on the [NoteCraft Releases page](https://github.com/AlienTechSoftware/notecraft/releases/latest). In the file names below, `<ver>` is the version number. `SHA256SUMS.txt` lists a checksum for every package, and `SHA256SUMS.txt.asc` is its signature.

:::caution[Builds are not code-signed yet]
Windows and macOS warn you before running NoteCraft. Check your download against `SHA256SUMS.txt` first. For a release built on GitHub you can also check its build attestation with `gh attestation verify <file> --repo AlienTechSoftware/notecraft`.
:::

## Windows

Download `notecraft-<ver>-windows-x64.msi` (installer) or `notecraft-<ver>-windows-x64-portable.zip` (portable) for 64-bit Intel and AMD PCs.

- The `.msi` installs NoteCraft in Program Files and needs administrator rights.
- In the portable zip, run `notecraft-setup.exe` for the first-run setup, or `notecraft.exe` to start without it.

Windows SmartScreen may show **Windows protected your PC**. Choose **More info**, then **Run anyway**. Only do this for a file you downloaded from the NoteCraft Releases page. Where Smart App Control is on, it blocks the app outright.

## macOS

Download `NoteCraft-<ver>-macos-aarch64.dmg` for Apple silicon or `NoteCraft-<ver>-macos-x86_64.dmg` for Intel, and drag **NoteCraft** into your Applications folder. For the command-line tool, download the matching `NoteCraft-cli-<ver>-macos-*.zip`.

macOS may say the app is from an unidentified developer. Right-click **NoteCraft** and choose **Open**.

## Linux

Packages are available for `x86_64` and `aarch64`: `.deb`, `.rpm`, `.pkg.tar.zst` (Arch Linux), `.flatpak`, `.AppImage` and `.tar.gz`. They need glibc 2.35 or later (Ubuntu 22.04, Debian 12, Raspberry Pi OS Bookworm or newer).

### Flatpak

```bash
flatpak install --user notecraft-*.flatpak
flatpak run com.alientechsoftware.notecraft
```

### AppImage

```bash
chmod +x notecraft-*-linux-x86_64.AppImage
./notecraft-*-linux-x86_64.AppImage
```

### Tarball

Extract the archive and run `usr/bin/notecraft` (the app) or `usr/bin/notecraft-cli` (the command line) from the extracted folder.

## FreeBSD

FreeBSD 15.1 or later on `x86_64` is required; the build does not start on FreeBSD 14. Extract the archive into `/usr/local` from a root shell, using the file name you downloaded:

```sh
tar -xzf notecraft-<ver>-freebsd-x86_64.tar.gz --strip-components 1 -C /usr/local
```

## Android

Download `notecraft-<ver>-android-arm64.apk` (64-bit ARM, Android 8 or later) and allow installs from your browser or file manager. The Android app is new, and the keyboard and pen still have known problems.

:::caution
On Android, notebooks live in the app's own storage, which Android removes with the app. Back up your notebooks before uninstalling.
:::

## Web

[notecraft.cloud](https://notecraft.cloud/) runs NoteCraft in a browser tab. `notecraft-web-<ver>.zip` is the same build as a static site you can host yourself.

## Updating

Every release is an alpha, and new builds are frequent. **File › About** and **File › Options** have **Check for updates**.

- **ArtCraft Launcher:** tells you when a new version is out and updates NoteCraft in place.
- **Windows installer:** run the newer `.msi`.
- **macOS:** drag the newer **NoteCraft** into Applications and replace the previous copy.
- **Linux packages, Flatpak and FreeBSD:** download the new release and install it the same way as before.
- **Android:** install the newer `.apk` over the existing app.

## Uninstalling

Remove NoteCraft the way you installed it. On desktop systems your notebooks are plain folders, and uninstalling leaves them in place.

## Building from source

NoteCraft builds with [Rust](https://rustup.rs).

```bash
git clone https://github.com/AlienTechSoftware/notecraft
cd notecraft
cargo run --release -p notecraft
```

To try it on a separate folder instead of `~/Documents/NoteCraft`, add `-- --notebooks ./my-notebooks`.
