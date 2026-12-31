---
title: Take and restore snapshots
description: Save a powered-off machine's disk as a snapshot in BoxCraft, read the snapshot tree, restore, rename or delete a snapshot, and turn on automatic snapshots before each start.
sidebar:
  order: 15
type: guide
category: Run and protect
summary: Save a machine's disk before a change and go back to it later.
cover: https://media.craft.wiki/boxcraft/snapshot-tree-21684857c649.webp
parent: workflows
---

A snapshot records the state of a machine's disk so that you can return to it. Take one before an upgrade or an experiment, and restore it if the change goes wrong. This guide covers taking, restoring, renaming and deleting snapshots, how to read the snapshot tree, and automatic snapshots.

Snapshots need a machine with a disk. They work for disks QEMU runs, on Linux `x86_64` and on an Apple silicon Mac, and as full copies for Hyper-V disks on Windows. A disk run by Apple Virtualization has none. The picture on this page is the BoxCraft project's own.

## Take a snapshot

1. Shut the guest down. A snapshot records a powered-off machine.
2. Select the machine and choose **Machine › Snapshots…**.
3. Under **New snapshot**, type a name. Start with a letter, and use up to 64 letters, numbers, spaces, dots, dashes or underscores.
4. Choose **Create**.

The snapshot holds the system disk, every attached data disk, the UEFI variables of a UEFI machine and the hardware settings that travel with a machine, such as processors, memory and network mode. The machine's name, group, notes, shared folders and port forwarding rules are not part of it and stay as they are.

A disk holds up to 128 snapshots.

## Read the snapshot tree

![The Snapshots page with a name field and a Create button, and below it a tree of four snapshots with Current state under the snapshot named Experiment. The selected snapshot offers Restore, Rename and Delete](https://media.craft.wiki/boxcraft/snapshot-tree-21684857c649.webp)

Snapshots are listed as a tree. Each snapshot sits below the one it was taken from. **Current state**, marked **You are here**, sits below the snapshot the disk's present contents are based on: the one you took or restored last.

- Taking a snapshot puts it below the snapshot the current state was based on, and the current state moves below the new one.
- Taking a snapshot after a restore makes it a sibling of the ones taken there earlier. That is how the tree branches.
- An automatic snapshot is marked as automatic, and one that holds a running guest's memory is marked as including memory.

## Restore a snapshot

1. Shut the guest down. This is the path for every snapshot taken while the machine was powered off: a running guest refuses to restore one.
2. Open the **Snapshots** page and select the snapshot, with the pointer or the arrow keys.
3. Choose **Restore**.

:::caution
Restoring discards every disk change made since the chosen snapshot, including files you saved. To keep the current state, take another snapshot first.
:::

After a restore, **Current state** sits below the restored snapshot.

A snapshot that includes memory, taken from a running BIOS guest on Linux `x86_64`, can be restored either way. Restored into the running guest, without shutting it down, it replaces disk, memory and devices and the guest continues from the saved moment. Restored while the guest is powered off, only its disk comes back, as if power had been cut at that moment, and the guest then boots normally.

## Rename, describe or delete a snapshot

Select a snapshot, then:

- **Rename** gives it a new name. It keeps its place in the tree and its time.
- **Edit description** adds one line of up to 256 characters, shown when the snapshot is selected. Leave it empty to clear it.
- **Delete** removes the saved point and leaves the current disk contents as they are. Snapshots taken from it move up to its parent. Nothing else is lost, because every snapshot holds a whole disk state.

Renaming and describing need a powered-off guest.

## Take snapshots automatically

BoxCraft can take a snapshot by itself before each start from disk. It is off by default.

1. Open the machine's **Snapshots** page while it is powered off.
2. Turn on automatic snapshots and choose how many to keep, from 1 to 32.

| | |
| --- | --- |
| **When** | Before each start from disk. Guided setup and sessions started from an ISO take none. |
| **Name** | `Auto` with the date and time in UTC, for example `Auto 2026-12-20 08.31.55`. |
| **What is deleted** | The oldest automatic snapshots beyond the number kept. Snapshots you created or renamed are never deleted. |
| **If it fails** | The guest starts anyway, and the troubleshooting log (**Ctrl+L**) says why the snapshot was skipped, for example low disk space. |

Nothing is saved while the guest runs, so a guest left on for days gets its next automatic snapshot at its next start. Automatic snapshots are not available on Windows or for a disk run by Apple Virtualization.

## Know the limits

- **A snapshot is not a backup.** Snapshots live inside the machine's disk file, so losing that file loses them too. On Windows each snapshot is a separate file beside the disk in the machine's folder, so losing the folder loses them.
- A machine with a TPM cannot be snapshotted.
- On Linux `x86_64`, a running or paused BIOS guest with one disk can be snapshotted with its memory, and restoring that snapshot into the running guest continues from the saved moment. A running UEFI guest refuses: power it off first.
- A clone starts with no snapshots, unless you tick **Include offline snapshot history** when you clone a disk QEMU runs.
- A disk with snapshots cannot be grown. Delete its snapshots first.
- Keep other disk tools away from a machine's disk while BoxCraft works on it.

The command line does the same: `boxcraft-cli snapshot UUID create "Before upgrade"`, `list`, `restore NAME --confirm`, `delete NAME --confirm` and `rename NAME --to NEW`, and `boxcraft-cli auto-snapshot UUID --keep 3`. The command is named `boxcraft-nightly-cli` in the nightly `.deb` and `.rpm` and needs a `flatpak run` prefix in the Flatpak: see [Use the command line](/apps/boxcraft/workflows/#use-the-command-line).

## Related guides

- [Use the console](/apps/boxcraft/use-the-console/)
- [Organize the library](/apps/boxcraft/organize-the-library/)
- The repository's [storage guide](https://github.com/storytold/boxcraft/blob/main/docs/STORAGE.md) has the details on clones, growing a disk and data disks.
