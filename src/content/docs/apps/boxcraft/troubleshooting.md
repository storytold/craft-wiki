---
title: Troubleshooting
description: Fix guests that don't start, input that seems stuck and disk problems in BoxCraft, and check current development limitations.
sidebar:
  order: 4
---

## A guest doesn't start

1. **Read the troubleshooting log.** Right-click the machine and choose **Troubleshooting log**, or press **Ctrl+L**. It records each start request and the messages the hypervisor printed when a start failed. **Copy log** puts the text on the clipboard.
2. **Check the This computer panel** at the bottom left of the manager. It says whether virtualization is available and which QEMU was found.
3. **Check what your host needs**:
   - **Linux**: your account must be able to open `/dev/kvm` (on most distributions, membership of the `kvm` group), and `qemu-system-x86_64` and `qemu-img` must be installed. UEFI guests need OVMF firmware. The current nightly Flatpak does not include QEMU, so guests do not start from it: use the `.deb`, `.rpm` or AppImage with QEMU installed.
   - **Windows**: Hyper-V and its management tools must be turned on, and your account must be allowed to manage local Hyper-V machines. BoxCraft never enables the feature or elevates itself.
   - **macOS**: guests are supported on Apple silicon, on macOS 13 or later.
   - **Linux ARM64 and FreeBSD**: guests do not boot on these hosts yet.

`boxcraft-cli host` and `boxcraft-cli check` print the same findings as JSON.

## A control is greyed out

Not every feature exists on every host or disk engine. Point at the control: it says why it is off. Common reasons are a running guest (power it off first), a disk run by Apple Virtualization or Hyper-V, or a feature that only Linux has today.

## The keyboard or pointer seems stuck in the guest

Press **Ctrl+Alt** to release input. The status line reads **Ctrl+Alt to release** while the guest has it. An older guest without a tablet driver, such as DOS, holds the pointer after your first click until you release it the same way.

To send a shortcut your own system intercepts, such as **Alt+Tab** or **Ctrl+Alt+F2**, use the console's **Keys** menu.

## Guided setup isn't offered

Guided setup needs an installer BoxCraft has a recipe for and a host that can run it: a Linux `x86_64` host for x86-64 guests, or an Apple silicon Mac with QEMU for Arm64 guests. On Linux it also needs `xorriso`, OpenSSL and temporary space for a verified copy of the installer. For any other media or host, use **Manual install**.

## Clipboard or file drop doesn't work

Both are off until you allow them for the machine, and both need software in the guest: `spice-vdagent` for clipboard text and `qemu-guest-agent` for file transfer. The machine's **Guest tools** section, or `boxcraft-cli guest-tools UUID`, names the packages for that guest.

## "Disk busy"

Another operation may still hold the disk, or the guest may still be running in the background. Check the machine's status, **Reconnect** to it or shut it down, then try again.

## A machine has no disk after an interrupted setup

Choose **File › Reload library**, select the machine and choose **Recover disk**. BoxCraft checks the disk before attaching it and leaves the machine powered off.

## A suspended guest won't resume

The message names the cause, such as a changed setting, a changed disc or another QEMU version. Undo the change and start again, or discard the saved state and start from the disk.

## Current limitations

- There is no stable release yet, and packaged installs and updates are still being validated.
- BoxCraft is not a hardened sandbox. Use trusted installer media and run it as a normal user.
- Snapshots with memory for UEFI guests and linked clones are not implemented.
- On Windows, guided setup, port forwarding and import or export in the desktop are not available yet.
- On an Apple silicon Mac, disk encryption, Internal and Bridged networking and snapshots with memory are not available.
- GPU acceleration, USB and device passthrough and Secure Boot with enrolled keys need more hardware testing.
- Importing machines with snapshots, linked clones or split disks is refused.

The repository's [status](https://github.com/storytold/boxcraft#status), [feature matrix](https://github.com/storytold/boxcraft/blob/main/docs/FEATURES.md) and [roadmap](https://github.com/storytold/boxcraft/blob/main/ROADMAP.md) track what is working, partial and planned, and the [security notes](https://github.com/storytold/boxcraft/blob/main/SECURITY.md) explain what a guest, a shared folder and a log can expose.

## Still stuck?

- Ask in the [ArtCraft Discord](https://discord.gg/artcraft).
- [Report a bug on GitHub](https://github.com/storytold/boxcraft/issues). Include your operating system, the build version and the machine's troubleshooting log. **Help › Support bundle** writes a redacted ZIP you can preview first; nothing is sent anywhere.
