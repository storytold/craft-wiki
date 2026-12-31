---
title: Getting started
description: Install BoxCraft, check that your computer can boot a guest, create a machine from an ISO and use its console.
sidebar:
  order: 1
---

## 1. Install BoxCraft

The quickest way to try BoxCraft is [ArtCraft Launcher](https://github.com/storytold/craft-launcher/releases/latest):

1. Open ArtCraft Launcher and switch to **Developer Builds**. BoxCraft has no stable release yet.
2. Find **BoxCraft** and press **Install**.

To download a nightly package by hand or build from source, see [Install and update](/apps/boxcraft/install-update/).

## 2. Check your host

The manager opens without a hypervisor, but a guest needs one. The **This computer** panel at the bottom left of the window shows whether virtualization is available and which QEMU BoxCraft found.

| Host | To boot a guest |
| --- | --- |
| Linux `x86_64` | An account that can access `/dev/kvm`, and QEMU for x86 (`qemu-system-x86_64`) with `qemu-img`. For UEFI guests, install OVMF if QEMU did not bring its own firmware. Guided setup also needs `xorriso` and OpenSSL. The current nightly Flatpak does not include QEMU and cannot start guests; use the `.deb`, `.rpm` or AppImage. |
| Windows, 64-bit Intel/AMD | Hyper-V turned on, with its management tools, and an account allowed to manage local Hyper-V machines. BoxCraft never enables the feature or elevates itself. |
| macOS 13 or later, Apple silicon | Nothing else for Arm64 guests. |

If the panel says virtualization is not available, see [Troubleshooting](/apps/boxcraft/troubleshooting/#a-guest-doesnt-start).

## 3. Create a machine from an ISO

1. Choose **Download ISO** to pick an installer from the built-in catalog. BoxCraft checks the download against a pinned SHA-256 checksum, and an interrupted download resumes. If you already have an installer, choose **New**, then **Choose ISO**.
2. Review the suggested operating system, architecture, processors, memory and disk size, or open **Customize hardware** to change them.

![BoxCraft suggesting editable hardware for a verified Debian installer](https://media.craft.wiki/boxcraft/guided-setup-abab51beb7cc.webp)

3. Choose how to start:
   - **Install OS**, then **Guided setup**: BoxCraft creates a disk and installs the system unattended. Enter a username, hostname and password. It is available for the catalog's recent Ubuntu, Debian, Fedora Server, Alpine, openSUSE Leap, Rocky Linux, AlmaLinux and FreeBSD images and for Windows 11, on a Linux `x86_64` host, and for Arm64 images on an Apple silicon Mac with QEMU.
   - **Install OS**, then **Manual install**: the installer boots with a writable disk and you answer its questions yourself. Use this for any other media.
   - **Create machine**, then **Start live ISO**: try the ISO with no disk and no network. Powering off discards the session.
4. When guided setup powers the machine off, choose **Start from disk** and sign in.

## 4. Use the console

![The Debian 13 installer running in the BoxCraft console](https://media.craft.wiki/boxcraft/guest-debian-dea008fea02d.webp)

- Click inside the guest display to type in the guest. Press **Ctrl+Alt** to release the keyboard and pointer.
- The toolbar pauses and resumes the guest, sends **Ctrl+Alt+Del**, saves a screenshot and requests a shutdown. **Reset** and **Power off** ask first.
- Open **Keys** to send shortcuts your own system would intercept, such as **Alt+Tab**.
- With input released, press **F11** for full screen.
- Choose **Manager** to go back to the library. The guest keeps running and shows a live preview. Choose **Show console** to return.

Double-click a machine in the library to start it or open its console. Right-click it for everything else.

## 5. Take a snapshot before a change

With the machine powered off, right-click it, choose **Snapshots**, name the snapshot and create it. To go back later, select the snapshot and choose **Restore**. Restoring discards every disk change made since that snapshot, so take a second one first if you want to keep the current state.

## Next steps

- [Workflows](/apps/boxcraft/workflows/): networking, clones, importing existing machines, the CLI and connecting an AI assistant.
- [Troubleshooting](/apps/boxcraft/troubleshooting/): guests that don't start and current limitations.
