---
title: Troubleshooting
description: Installer warnings, logs, sync and import problems, and known limits in NoteCraft.
sidebar:
  order: 4
---

:::note[Third-Party Application]
NoteCraft is an independent open-source application maintained by AlienTech Software. Report problems to the [NoteCraft issue tracker](https://github.com/AlienTechSoftware/notecraft/issues), not to ArtCraft.
:::

## Windows or macOS warns before running NoteCraft

The desktop builds are not code-signed yet, so this is expected.

- **Windows SmartScreen** shows **Windows protected your PC**. Choose **More info**, then **Run anyway**.
- **Smart App Control**, where it is on, blocks the app outright.
- **macOS** says the app is from an unidentified developer. Right-click **NoteCraft** and choose **Open**.

Only do this for a file you downloaded from the [NoteCraft Releases page](https://github.com/AlienTechSoftware/notecraft/releases), and check it against `SHA256SUMS.txt` first.

## NoteCraft doesn't start

- **Linux:** the packages need glibc 2.35 or later (Ubuntu 22.04, Debian 12 or newer).
- **FreeBSD:** FreeBSD 15.1 or later is required. The build does not start on FreeBSD 14.

## Find the log

The desktop app writes `notecraft.log` next to its settings, in `%APPDATA%\NoteCraft\` on Windows. It records the start, warnings and errors, and any crash. Attach it to a bug report. Page text is not logged on purpose, but a crash message can quote what the app was handling, so read the log before you share it.

## A notebook isn't syncing

NoteCraft does not sync by itself: your sync provider's own app copies the files, so it must be installed and running on each device. If **File › New › Cloud storage** doesn't list a provider, its folder was not found on this computer. Use **Browse** to pick the folder yourself.

## An import left sections out

Open `import-errors.txt` inside the imported notebook: it lists each section that could not be read and why. Password-protected sections are not read yet, so unlock them in the app that wrote them and import again. A section with pictures, files or ink may lose its tags.

## A diagram shows as text

A Mermaid diagram that cannot be drawn says why and stays as text. Very large diagrams are refused. Click the diagram to check its source.

## Dictation isn't available

Dictation is included in the Linux, Windows and macOS packages. A plain build from source has no microphone support unless it was built with the `voice` feature.

## Known limits

- NoteCraft is alpha. The folder format can still change before version 0.1, so keep a backup of notebooks you care about.
- Lines that mix left-to-right and right-to-left text still have limits, and the window is not mirrored for right-to-left languages.
- A selection can span several blocks, but typing over it is not built yet.
- On Android the keyboard and the pen have known problems, and notebooks live in the app's own storage, which Android removes with the app.

The full list is in [docs/gaps.md](https://github.com/AlienTechSoftware/notecraft/blob/main/docs/gaps.md), and the order of work in the [roadmap](https://github.com/AlienTechSoftware/notecraft/blob/main/ROADMAP.md).

## Still stuck?

- Ask in the [NoteCraft Discord](https://discord.gg/63P7scMPyt).
- [Report a bug on GitHub](https://github.com/AlienTechSoftware/notecraft/issues). Include your operating system, the NoteCraft version and `notecraft.log`.
