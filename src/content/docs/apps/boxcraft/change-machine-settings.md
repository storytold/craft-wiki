---
title: Change a machine's settings
description: Open Machine settings in BoxCraft, find the right category, change hardware such as processors and memory, and read every saved setting in plain words on the Configuration page.
sidebar:
  order: 12
type: guide
category: Set up machines
summary: Edit a powered-off machine's hardware and read its whole configuration.
cover: https://media.craft.wiki/boxcraft/settings-system-d3ec157338eb.webp
parent: workflows
---

Every machine keeps its name, hardware and options in **Machine settings**. This guide shows how to open them, which category holds what, and how to read the whole configuration on one page. Power the machine off first: most settings apply at the next start.

## Open the settings

1. Select the machine in the list.
2. Choose **Settings** in the toolbar or on the machine's page, **Machine › Settings…**, or press **Ctrl+S** (**⌘S** on a Mac). **Settings…** is also in the machine's right-click menu.
3. Pick a category on the left.
4. Change what you need, then choose **Save changes**. **Cancel** drops every change made since you opened the page.

![The General category of Machine settings with the name, guest OS, group and notes of a machine, the favorite box and the three clipboard boxes](https://media.craft.wiki/boxcraft/settings-general-334f6992953c.webp)

## Find the right category

| Category | What it holds |
| --- | --- |
| **General** | Name, guest OS label, group, notes and favorite. Clipboard permissions. What happens when the guest resets, and the other starting and closing options. |
| **System** | Architecture, firmware, machine type, processors, CPU model, nested virtualization and memory. |
| **Display** | The display adapter, video memory and one or two monitors. |
| **Storage** | The planned or actual disk size, the disk controller, the disc in the optical drive and automatic snapshots. |
| **Sound** | Guest sound and the microphone. Both are off until you turn them on. |
| **Network** | The network mode, the network card and port forwarding. |
| **Serial port** | A serial port that writes to a log or a socket. |
| **Devices** | Devices of your computer that the guest may use. |
| **Shared folders** | Folders of your computer that the guest can mount. |
| **Security** | A TPM 2.0 device, Secure Boot and disk encryption. |

Some pages have a button that leads to a page of its own, such as **Port forwarding…** in **Network** or **Disk encryption…** in **Security**. Those pages save on their own. Changes you made in Machine settings are kept, unsaved, until you come back.

## Change processors and memory

![The System category of Machine settings with the architecture, firmware and machine type choices, two virtual CPUs, the CPU model and 2048 MiB of memory](https://media.craft.wiki/boxcraft/settings-system-d3ec157338eb.webp)

1. Open **System**.
2. Type the number of **Virtual CPUs**, from 1 to the number your computer has. Leave **Sockets** at 1 unless the guest's software counts sockets.
3. Type the **Memory (MiB)**. A start is refused when the machine asks for more memory than your computer has free.
4. Choose **Save changes**.

**Architecture** and **Firmware** can only be changed while the machine has no disk. A choice that is off says why when you point at it, and a line under a group of choices explains what the machine gets, for example **This machine gets: Virtualization hidden** under **Nested virtualization**.

## Read the whole configuration

**Machine › Configuration…**, also in the right-click menu, lists everything BoxCraft has saved for the machine in plain words. Each value has a sentence that says what it does, and each group has a button, such as **Open General settings…**, that opens the place to change it.

![The Configuration page of a machine listing its name, guest OS, group, notes, favorite and clipboard settings, each with a one-line explanation](https://media.craft.wiki/boxcraft/configuration-d50277ebc02b.webp)

Use this page to check a machine before you start it, or to compare two machines. `boxcraft-cli config UUID --explain` prints the same text. The command is named `boxcraft-nightly-cli` in the nightly `.deb` and `.rpm` and needs a `flatpak run` prefix in the Flatpak: see [Use the command line](/apps/boxcraft/workflows/#use-the-command-line).

## What a disk locks

| Setting | After the machine has a disk |
| --- | --- |
| Architecture and firmware | Locked. |
| Disk size | Can grow from **Storage** on Linux `x86_64`, and for a QEMU disk on a Mac. It never shrinks. |
| Disk controller | Can change, but a system installed on one controller may not start on another. |
| Name, guest OS label, processors, memory | Can change at any time while the machine is powered off. |

## Related guides

- [Create a machine](/apps/boxcraft/create-a-machine/)
- [Forward ports to a guest](/apps/boxcraft/forward-ports-to-a-guest/)
- [Share folders and the clipboard](/apps/boxcraft/share-folders-and-clipboard/)
