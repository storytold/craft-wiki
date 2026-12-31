---
title: Create a machine
description: Create a virtual machine in BoxCraft from the New virtual machine form, choose its hardware and network, and give it an installer and a disk.
sidebar:
  order: 10
type: guide
category: Set up machines
summary: Fill in the New virtual machine form, then add an installer and a disk.
cover: https://media.craft.wiki/boxcraft/new-machine-d1550d35875c.webp
parent: workflows
---

This guide creates a machine by hand: you name it, pick the guest operating system and hardware, and save it to the library. A saved machine is only a definition. It takes no disk space until you create its disk, and nothing starts until you ask. To start from an installer in the built-in catalog, see [Download an installer](/apps/boxcraft/download-an-installer/).

The steps describe the Developer Build of 27 December 2026 on Linux. On a Mac, use **⌘** in place of **Ctrl**.

## Open the form

Any of these opens **New virtual machine**:

- **New** in the toolbar, or **Ctrl+N**.
- **Machine › New…**.
- **New machine** on the **Get started** page. That page shows when no machine is selected, and **File › Get started** brings it back.

![The Get started page with the buttons New machine, Download an OS, Open appliance, Add existing and Remote host, each with a one-line explanation](https://media.craft.wiki/boxcraft/get-started-9564d89e5c5f.webp)

## Fill in the form

![The New virtual machine form with the name Mail server, the guest OS Linux, and the architecture, firmware, machine type, virtual CPU and CPU model choices](https://media.craft.wiki/boxcraft/new-machine-d1550d35875c.webp)

1. Optional: choose **Choose ISO** to pick an installer file you already have, or **Download ISO** to open the catalog. BoxCraft reads the installer and suggests a name, guest OS, processors, memory and disk size. You can also skip this and add the installer later.
2. Under **Machine**, type a **Name** and pick the **Guest OS**. The guest OS is a label: it picks the icon and a few defaults, and installs nothing. No two machines share a name.
3. Under **Hardware**, set what the machine needs. The defaults suit most guests.
4. Choose **Create machine**. The machine appears in the list, powered off. **Cancel** closes the form without saving.

| Field | What it sets |
| --- | --- |
| **Architecture** | **Native** matches your computer. **x86 (32-bit)**, **x86-64** and **Arm64** choose a specific one. |
| **Firmware** | **Auto**, **BIOS** or **UEFI**. |
| **Machine type** | The chipset of an x86-64 guest: **Automatic**, **Q35** or **i440FX**. Automatic chooses Q35 for SATA, VirtIO block and NVMe disks, and i440FX for IDE. |
| **Virtual CPUs**, **Sockets**, **Threads per core** | How many processors the guest sees and how they are arranged. **Cores per socket** is worked out from them. |
| **CPU scheduling priority** | **Normal**, **Low** or **Idle**: how much of your computer's processor time the guest may compete for. |
| **CPU model** | **Host passthrough** by default. **Copy host CPU (host-model)**, **Baseline (Nehalem)** and **Named model** trade features for compatibility. |
| **Memory (MiB)** | The guest's memory. |
| **Planned disk (GiB)** | The size the disk will have when you create it. Saving the form does not create it. |
| **Network** | **NAT** by default. See [Forward ports to a guest](/apps/boxcraft/forward-ports-to-a-guest/) for the other modes. |
| **Network card** | **Intel e1000** by default. **AMD PCnet** is for DOS and other older systems with no e1000 driver. |

Architecture and firmware are locked once the machine has a disk, so choose them before you create one. Everything else can be changed later in [the machine's settings](/apps/boxcraft/change-machine-settings/).

## Add an installer and a disk

Select the new machine. Its page shows what it has: under **Storage**, the **Optical drive** reads **Empty** and the **Virtual disk** reads **Not created yet** with the planned size.

1. Choose **Choose ISO…** on the machine's page and pick the installer. This opens your system's file dialog.
2. Choose **Install OS…** to review the disk and choose how to install: **Guided setup** where BoxCraft has a recipe for the installer, **Manual install** to answer the installer's questions yourself, or **Blank disk** to create the disk and nothing else. Without an installer the button reads **Create disk…**.
3. To try an installer without keeping anything, choose **Start from ISO** in the toolbar instead. The session has no disk and no network, and powering off discards it.

Once the machine has a disk, **Start VM** boots it. Double-clicking the machine in the list does the same.

:::note[Starting a guest needs QEMU]
On Linux, BoxCraft starts guests with QEMU and KVM. The nightly Flatpak does not include QEMU, `qemu-img` or `xorriso`: it opens the library and its settings, but **Create disk…** fails with a message that `qemu-img` cannot be started, and it cannot run guided setup or start a guest. On a Linux `x86_64` computer, use the `.deb`, `.rpm` or AppImage with QEMU installed. On Linux ARM64 guests do not boot yet with any package. See [Install and update](/apps/boxcraft/install-update/#linux).
:::

## Related guides

- [Download an installer](/apps/boxcraft/download-an-installer/)
- [Change a machine's settings](/apps/boxcraft/change-machine-settings/)
- [Organize the library](/apps/boxcraft/organize-the-library/)
