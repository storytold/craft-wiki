---
title: BoxCraft
description: An open-source virtual machine manager. Create, install, run and snapshot virtual machines on the hypervisor your computer already has, from a desktop app, a CLI or an MCP server.
sidebar:
  order: 0
---

BoxCraft is a desktop virtual machine manager. You keep a library of machines, install an operating system from an ISO, work in the guest from a console inside the same window, and take snapshots and clones before you change something. It uses the virtualization your computer already has: QEMU/KVM on Linux, Hyper-V and QEMU/WHPX on Windows, and Apple Virtualization and QEMU/HVF on macOS. There is no BoxCraft account and no cloud service. It is free and open source (MIT or Apache-2.0), and made by the ArtCraft team.

:::caution[Pre-release and changing fast]
BoxCraft is in active pre-release development and does not have a stable release yet. Developer Builds (nightlies) are available through ArtCraft Launcher and GitHub Releases, or you can build from source. What works depends on your host: check [What you need](#what-you-need) first. Use installer media you trust: BoxCraft is not a hardened sandbox for hostile guests. Keep backups of machines you care about, and report bugs on [GitHub](https://github.com/storytold/boxcraft/issues) or [Discord](https://discord.gg/artcraft).
:::

![The BoxCraft manager with three machines in the library on the left, the hardware summary of a running Debian machine in the middle and a live preview of its installer on the right](/assets/uploads/boxcraft/hero.webp)

## What it does

- **From an ISO to a working machine**: download a verified installer from the built-in catalog or choose an ISO you already have, review the suggested hardware, then run an unattended **Guided setup**, a **Manual install**, or a live session that keeps nothing.
- **A console in the same window**: click inside the guest to type and press **Ctrl+Alt** to get back out. Pause, send **Ctrl+Alt+Del**, save a screenshot, or return to the **Manager** while the guest keeps running.
- **Disks, snapshots and clones**: managed disks keep changes between boots. Take snapshots shown as a tree, make independent clones, grow a disk and add data disks.
- **Networking**: new machines use NAT. Depending on the host, a machine can also use port forwards, Host-only, Internal or Bridged networking, or start **Disconnected**.
- **Bring machines in, take disks out**: preview OVF and OVA appliances, import VDI, VHD and VMDK disks and cold VirtualBox or VMware machines, and export a disk or a powered-off machine.
- **CLI and AI automation**: `boxcraft-cli` runs the same engine as the desktop and prints JSON, and serves an MCP server so an assistant can manage a lab with the permissions you grant.

Guest integration such as shared folders, clipboard text, sound and a TPM is off until you turn it on for a machine.

## What you need

BoxCraft's manager opens on every host, but booting a guest needs a hypervisor, and each host has its own limits.

| Your computer | What works today |
| --- | --- |
| **Linux, `x86_64`** | The most complete host. QEMU/KVM guests, guided and manual installs, BIOS and UEFI, snapshots, clones, data disks, disk encryption, networking, guest integration, import and export. |
| **macOS, Apple silicon** | Arm64 guests through Apple Virtualization or QEMU/HVF, and x86 guests through slower software emulation. Guided Arm64 Linux and Windows 11 on Arm installs, snapshots, clones, NAT and Host-only networking, shared folders and clipboard. |
| **Windows, 64-bit Intel/AMD** | Hyper-V guests in the desktop with BIOS and UEFI, NAT, snapshots and full clones. Guided setup, port forwarding and import or export in the desktop are not available yet. |
| **Linux, `aarch64`** | The library and the CLI work. Guests do not boot yet. |
| **FreeBSD 15.1 or later** | The library, the CLI and the desktop are packaged. Guests do not start yet. |

No account or internet connection is required. The installer catalog contacts the network only when you ask it to.

The full, dated picture is in the repository's [status table](https://github.com/storytold/boxcraft#status) and [guest compatibility tests](https://github.com/storytold/boxcraft/blob/main/docs/GUESTS.md).

## Guides

- [Getting started](/apps/boxcraft/getting-started/): install BoxCraft, check your host, create a machine from an ISO and use the console.
- [Install and update](/apps/boxcraft/install-update/): install Developer Builds through ArtCraft Launcher, download packages by hand, or build from source.
- [Workflows](/apps/boxcraft/workflows/): installs, the console, snapshots and clones, networking, import and export, the CLI and AI assistants.
- [Troubleshooting](/apps/boxcraft/troubleshooting/): fix guests that don't start, input that seems stuck, and check current limitations.

Task guides, one job per page:

- [Create a machine](/apps/boxcraft/create-a-machine/)
- [Download an installer](/apps/boxcraft/download-an-installer/)
- [Change a machine's settings](/apps/boxcraft/change-machine-settings/)
- [Organize the library](/apps/boxcraft/organize-the-library/)
- [Use the console](/apps/boxcraft/use-the-console/)
- [Take and restore snapshots](/apps/boxcraft/take-and-restore-snapshots/)
- [Forward ports to a guest](/apps/boxcraft/forward-ports-to-a-guest/)
- [Share folders and the clipboard](/apps/boxcraft/share-folders-and-clipboard/)

[BoxCraft on GitHub](https://github.com/storytold/boxcraft)

BoxCraft is an independent project. It is not affiliated with Oracle or Broadcom, and bundles no guest tools or operating system installers.
