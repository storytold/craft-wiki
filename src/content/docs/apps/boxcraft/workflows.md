---
title: Workflows
description: Installing guests, the console, snapshots and clones, networking, import and export, the CLI and AI assistants in BoxCraft.
sidebar:
  order: 3
---

What a machine can do depends on the host and on which engine runs its disk. A control that is off says why when you point at it. On a Mac, use **⌘** in place of **Ctrl** in the manager's keyboard shortcuts.

## Manage the library

The library on the left lists your machines. Search, group and sort them, mark favorites and keep notes on each one.

| Action | Shortcut |
| --- | --- |
| New machine | **Ctrl+N** |
| Settings | **Ctrl+S** |
| Inspect an appliance to import | **Ctrl+I** |
| Clone | **Ctrl+O** |
| Troubleshooting log | **Ctrl+L** |
| Remove | **Ctrl+R** |
| Start in the background | **Ctrl+B** |

Double-click a machine, or press **Enter** on it, to start it or open its console. Right-click it, or press **Shift+F10**, for everything else.

**File › Disks and media…** lists every disk and disc the library keeps or points at, with its size, the machine that uses it and what can be deleted. **Remove…** either keeps a machine's files or deletes them for good. A disk kept by a removal can become a machine again later.

## Install an operating system

Start from **Download ISO** (the built-in catalog of verified installers and vendor links) or **New › Choose ISO**. Then pick one of three ways to start:

- **Guided setup** creates a new disk and installs the system unattended from a recipe. It asks for a username, hostname and password, and runs with no network adapter unless a recipe says it must download packages and you agree.
- **Manual install** boots the installer with a writable disk. The guest's own installer controls partitioning.
- **Start live ISO** runs the ISO with no disk and no network, and keeps nothing.

Guided setup needs a Linux `x86_64` host for x86-64 guests, or an Apple silicon Mac with QEMU for Arm64 guests. It can also install Windows 11. BoxCraft cannot verify Microsoft's x64 image, so the review shows the file's SHA-256 for you to compare with Microsoft's value. Without a product key Windows is not activated.

Recipes, versions and requirements are listed in the [guided setup guide](https://github.com/storytold/boxcraft/blob/main/docs/GUIDED-SETUP.md).

## Work in the console

- Click inside the display to send keyboard and pointer input to the guest. Press **Ctrl+Alt** to release it.
- Press **F10** or **Alt+C** with input released to open the **Console** menu.
- Use **Keys** for Escape, Print Screen, Super, **Alt+Tab**, **Alt+F4** and **Ctrl+Alt+F1** through **F12**. The toolbar sends **Ctrl+Alt+Del** directly.
- Choose **View** to fit the window or pan at actual size. On Linux and on macOS 14 or later, the guest can also resize its display to the window.
- With input released, **F11** toggles full screen.
- **Manager** leaves the guest running. On Linux, and on a Mac for a disk QEMU runs, you can also choose **Keep running** when you close BoxCraft, then **Reconnect** after reopening it.

**Machine › Remote display** lets another VNC client view and control a running disk guest on Linux, or on a Mac for a disk QEMU runs. It is off by default and weakly protected: read [its limits](https://github.com/storytold/boxcraft/blob/main/docs/CONSOLE.md#remote-display) before turning it on.

## Snapshots and clones

A snapshot records a powered-off machine's disks and hardware settings. Snapshots are shown as a tree, and each can be restored, renamed or deleted.

![The Snapshots page with a name field, the automatic snapshot choices and one disk snapshot offering Restore, Rename and Delete](https://media.craft.wiki/boxcraft/snapshots-f2da8e9bf830.webp)

- **Restoring discards every disk change made since the chosen snapshot.** Take another snapshot first to keep the current state.
- Snapshots share the machine's disk file. Losing that file loses the snapshots too, so a snapshot is not a backup.
- BoxCraft can take an automatic snapshot before each start if you turn that on.
- A running BIOS guest on Linux can be snapshotted with its memory.
- A clone is a full, independent copy of a machine.

On Windows a Hyper-V machine's snapshots and clones are full copies of a powered-off disk. On a Mac, a disk run by Apple Virtualization has no snapshots or clones; create the machine with a QEMU disk if you need them.

You can also grow a disk, add data disks, and on Linux `x86_64` encrypt the system disk. Details are in the [storage guide](https://github.com/storytold/boxcraft/blob/main/docs/STORAGE.md).

## Networking

New machines use **NAT**. Power off a machine before changing its network mode in **Settings › Network**.

| Mode | What the guest reaches | Where |
| --- | --- | --- |
| **NAT** | Outbound connections through your computer | Every host |
| **Port forwarding** (with NAT) | Lets your computer reach a guest service, on the loopback address only | Linux, and QEMU disks on an Apple silicon Mac |
| **Host-only** | Nothing. Your computer reaches it through port forwards | Linux, and QEMU disks on an Apple silicon Mac |
| **Internal** | Only the library's other Internal guests | Linux |
| **Bridged** | Your LAN, through a bridge or switch the host already has | Linux and Windows. BoxCraft never creates one |
| **Disconnected** | No network adapter | Every host |

For example, forward port 2222 on your computer to SSH in the guest, then connect to `127.0.0.1:2222`.

## Share with a guest

Guest integration is off until you turn it on for a machine. On Linux, and partly on an Apple silicon Mac, a disk guest can mount host folders, exchange clipboard text in the directions you allow, receive a file dropped on its console, play sound and have a TPM 2.0 device.

- Shared folders are read-only unless you choose otherwise. Share a dedicated folder, never your home folder.
- Clipboard text needs `spice-vdagent` in the guest and file transfer needs `qemu-guest-agent`. Guided setup installs the agent. For other guests, the machine's **Guest tools** section names what to install.

## Import and export

- **File › Add existing machine or disk…** shows what a file holds before anything is copied. It imports standalone VDI, VHD and sparse VMDK disks, OVF and OVA appliances with one disk, cold VirtualBox machines and single-disk VMware machines.
- **Machine › Export…** writes a stopped disk as VDI, VHD or VMDK, or a powered-off machine as OVA or OVF.

Imports and exports work on Linux `x86_64` and on an Apple silicon Mac with QEMU. The Windows desktop does not import or export yet. An import never changes its source, and the copy is compared with it. Snapshots, linked clones and split disks are refused, so keep existing machines where they are until you have tested the copy.

## Use the command line

`boxcraft-cli` runs the same engine as the desktop and prints JSON. Linux and FreeBSD packages include it (as `boxcraft-nightly-cli` in the nightly `.deb` and `.rpm`); on Windows and macOS, [build it from source](/apps/boxcraft/install-update/#build-from-source).

```sh
boxcraft-cli host                       # what this computer can run
boxcraft-cli catalog                    # the installer catalog
boxcraft-cli plan /path/to/installer.iso
boxcraft-cli create "Linux lab" --iso /path/to/installer.iso --cpus 4
boxcraft-cli list
boxcraft-cli edit UUID --memory-mib 8192
boxcraft-cli config UUID --explain      # every setting in plain words
boxcraft-cli snapshot UUID create "Before upgrade"
```

Replace `UUID` with the ID that `create` returns. `boxcraft-cli --help` lists every command, and `--library PATH` works with a separate library.

## Use it with an AI assistant

`boxcraft-cli mcp` is a local MCP server on standard input and output, with no network listener. It needs two folders, which are the only places a tool may read an installer ISO from or download one to:

```json
{
  "mcpServers": {
    "boxcraft": {
      "command": "/absolute/path/to/boxcraft-cli",
      "args": [
        "mcp",
        "--automation-read-root", "/absolute/path/to/installers",
        "--automation-write-root", "/absolute/path/to/downloads"
      ]
    }
  }
}
```

With the Flatpak, use `flatpak` as the command and put `run`, `--command=boxcraft-cli` and `ai.storyteller.boxcraft.nightly` before `mcp` in the arguments. The Flatpak sees only its own data folder and files you have picked in it, so choose the two folders inside `~/.var/app/ai.storyteller.boxcraft.nightly/`.

By default the assistant can only read: host capabilities, machines, status, snapshots, logs and the catalog. Each further permission is a separate flag:

| Flag | Allows |
| --- | --- |
| `--allow-capture` | Seeing guest screens |
| `--allow-write` | Creating, editing, starting, snapshotting and removing machines, and downloads |
| `--machine UUID` with `--allow-input` | Keys, typed text and clicks in that one guest |
| `--allow-guest-agent` | Running commands and copying files in a guest that runs `qemu-guest-agent` |

Grant these only to a client you trust, and prefer a dedicated library (`--library /path/to/lab.json` before `mcp`). See [Connect an AI assistant](/apps/connect-ai/overview/) for client setup, and the [MCP reference](https://github.com/storytold/boxcraft/blob/main/docs/MCP.md) for every tool.
