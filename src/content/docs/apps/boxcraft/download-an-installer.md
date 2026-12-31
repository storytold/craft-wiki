---
title: Download an installer
description: Find an operating system installer in BoxCraft's built-in catalog, download it with its checksum verified, and use it for a new machine.
sidebar:
  order: 11
type: guide
category: Set up machines
summary: Pick a verified installer from the catalog and start a machine from it.
cover: https://media.craft.wiki/boxcraft/catalog-7be269cd27f9.webp
parent: workflows
---

BoxCraft has a built-in catalog of operating system installers. This guide shows how to find one, download it and use it for a new machine. The catalog itself is part of the app: opening it contacts no server, and nothing downloads until you choose **Download**.

## Open the catalog

Choose **Download ISO** in the toolbar, **File › Download ISO…**, or press **Ctrl+D** (**⌘D** on a Mac). The **New virtual machine** form has the same button, and the **Get started** page calls it **Download an OS**.

![The Download an operating system page listing popular installers for this computer in two columns, each with its architecture, size, source site and a Download or Open page button](https://media.craft.wiki/boxcraft/catalog-7be269cd27f9.webp)

Each row names the installer, its architecture, its size and the site it comes from.

| Button | What it does |
| --- | --- |
| **Download** | Downloads the image inside BoxCraft and checks it. |
| **Launch** | Shown for an image you already have. BoxCraft rechecks the file and opens setup. No machine starts yet. |
| **Open page** | Shown for Windows 11. BoxCraft does not download Windows: the button opens Microsoft's download page in your browser. |

## Find an installer

- The list opens with **Popular installers** for this computer's architecture, followed by **More current installers** and earlier releases.
- Type in **Search installers** to narrow the list by name.
- **Filters** has **Architecture**, **Popular only** and **Downloaded only**, and **Reset filters** to undo them. Change the architecture to prepare an installer for another kind of computer.
- **Back** returns to where you were.

## Download and verify

1. Choose **Download** on the row you want.
2. Wait for the download. The page shows the bytes done, the percentage, the speed and the time left. **Cancel download** stops it and removes the part already downloaded.
3. When the download ends, BoxCraft checks the file against its SHA-256 checksum. For most entries the checksum is pinned in the catalog. KDE Linux Nightly is checked against the checksum list KDE publishes for that day's build, and GNOME OS Nightly publishes no checksum, so it is not checked. Only a file that passes keeps its name and opens setup.

Downloads go to your system's Downloads folder, or to the library's **Media** folder when that is not available. A dropped connection resumes by itself, and a download cut short by closing BoxCraft continues from where it stopped the next time you start it. A download you cancelled starts again from the beginning. A file that fails its checksum is fetched once more before the download is refused. Rolling nightly images that have no checksum index, such as GNOME OS Nightly, do not resume.

## Use the installer

After verification BoxCraft opens the setup review with a suggested name, guest OS, processors, memory and disk size. Open **Customize hardware** to change them. The suggestions are starting points, not the vendor's minimum requirements.

From the review you can save the machine and decide later (**Create machine**, or **Create only** when a start is offered beside it), or go on to install. **Install OS** offers three ways:

| Choice | Use it when |
| --- | --- |
| **Guided setup** | The catalog image has a recipe. BoxCraft creates a disk and installs unattended after asking for a username, hostname and password. Recipes exist for recent Ubuntu, Debian, Fedora Server, Alpine, openSUSE Leap, Rocky Linux, AlmaLinux and FreeBSD images, for Arch Linux (which downloads its packages during setup and asks you to agree first), and for Windows 11 from your own ISO. |
| **Manual install** | Any other installer. It boots with a writable disk and you answer its questions. |
| **Blank disk** | You want the disk now and will install later. |

Guided setup needs a Linux `x86_64` host for x86-64 guests, or an Apple silicon Mac with QEMU and `xorriso` for Arm64 guests. On Linux it also needs `xorriso` and OpenSSL. Where it is not available the choice says why.

:::note[In the Flatpak]
The nightly Flatpak lists the catalog, but it does not include QEMU or `xorriso`, so it cannot install or start a guest. On a Linux `x86_64` computer, use the `.deb`, `.rpm` or AppImage with QEMU installed to go further than the download. On Linux ARM64 guests do not boot yet with any package. See [Install and update](/apps/boxcraft/install-update/#linux).
:::

Use installers you trust. A verified checksum shows that the file is the one the catalog pinned, not that the system inside is safe for your purpose.

## Related guides

- [Create a machine](/apps/boxcraft/create-a-machine/)
- [Use the console](/apps/boxcraft/use-the-console/)
- The repository's [catalog notes](https://github.com/storytold/boxcraft/blob/main/docs/CATALOG.md) and [guided setup guide](https://github.com/storytold/boxcraft/blob/main/docs/GUIDED-SETUP.md) list every image and recipe.
