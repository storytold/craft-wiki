---
title: Share folders and the clipboard
description: Offer a folder of your computer to a Linux guest in BoxCraft, mount it inside the guest, and allow clipboard text to move between your computer and the guest.
sidebar:
  order: 17
type: guide
category: Connect and share
summary: Mount a host folder in a Linux guest and allow clipboard text each way.
cover: https://media.craft.wiki/boxcraft/shared-folders-d51d3edc79ba.webp
parent: workflows
---

A guest shares nothing with your computer until you allow it, per machine. This guide shows how to offer a folder to a Linux guest and mount it there, and how to let clipboard text cross between your computer and the guest.

Both work for a machine that runs from a disk, on Linux `x86_64` and on an Apple silicon Mac. Sessions started from an ISO and guided setup never receive folders or the clipboard. Windows guests and the Windows host are not supported for shared folders.

## Share a folder

1. Power the machine off.
2. Select it and choose **Add a folder…** in the **Shared folders** section of its page, or **Machine › Shared folders…**. Once a folder is shared the button on the page reads **Change shared folders…**.
3. Choose **Add folder…** to pick the folder in your system's file dialog, or **Enter a path** to type it.
4. Give the folder a tag: 1 to 31 letters, digits, hyphens or underscores. The guest uses the tag to name the share.
5. Leave **Read-only** ticked unless the guest must write to the folder.
6. Choose **Save folders**.

![The Shared folders page of a machine with one folder: the tag docs, the path /var/tmp/demo/Shared and a ticked Read-only box. Below the row is the mount command to run in the guest, with Copy command and Remove](https://media.craft.wiki/boxcraft/shared-folders-d51d3edc79ba.webp)

A machine can have up to 8 folders. Tags and folders must be unique within the machine, and `/` cannot be shared. BoxCraft stores the real folder, so a link is saved as the folder it points to. The picture is the BoxCraft project's own, from a test library under `/var/tmp/demo`.

## Mount the folder in the guest

BoxCraft does not mount anything in the guest. Under each folder the page shows the command for this machine.

1. Choose **Copy command** under the folder.
2. Start the machine from its disk.
3. Run the command inside the guest. For a QEMU disk and a read-only folder with the tag `docs` it is:

```sh
sudo mkdir -p /mnt/docs && sudo mount -t 9p -o trans=virtio,version=9p2000.L,ro docs /mnt/docs
```

For a folder with **Read-only** cleared, the command the page shows ends its options with `rw` in place of `ro`. Always copy the command from the page, since it matches the folder's access and the machine's disk.

The guest's kernel needs 9p over virtio (the `9p` and `9pnet_virtio` modules). On a Mac, a disk run by Apple Virtualization serves folders over virtiofs instead, and the page shows that command.

## Keep a shared folder safe

- Share a dedicated folder, never your home folder.
- A writable folder lets the guest create, change and delete files there with your account's permissions.
- Read-only is enforced on your computer's side. Remounting inside the guest does not make the folder writable.
- If a shared folder is missing, moved or replaced by a link, the machine does not start until you review the list.
- A clone starts with no shared folders.

## Allow clipboard text

Clipboard sharing is text only, up to 64 KiB each way, and off in both directions by default.

1. Power the machine off.
2. Open **Settings** (**Ctrl+S**, or **⌘S** on a Mac). The boxes are under **Clipboard** in **General**.
3. Tick the directions you want, then choose **Save changes**.

![The General category of Machine settings. Under Clipboard are three boxes: Allow sending host clipboard text to the guest, Allow copying guest clipboard text to the host, and Keep the clipboards in step automatically](https://media.craft.wiki/boxcraft/settings-general-334f6992953c.webp)

| Box | What it allows |
| --- | --- |
| **Allow sending host clipboard text to the guest** | The console's **Devices › Send host clipboard text to guest** command. |
| **Allow copying guest clipboard text to the host** | The console's **Devices › Copy guest clipboard text to host** command. |
| **Keep the clipboards in step automatically** | While the console is shown, text copied on one side can be pasted on the other, in each direction allowed above. It needs at least one direction ticked. |

The choices apply from the next start from disk. Allowing a direction moves nothing by itself: without the automatic box, text crosses only when you choose one of the **Devices** commands.

The guest must run `spice-vdagent`. Without it nothing is shared, and BoxCraft cannot tell that it is missing. The **Guest tools** section of the machine's page names the packages for that guest.

## Type text without sharing the clipboard

**Keys › Type clipboard text** in the console types the text on your clipboard into the guest as key presses. It needs nothing installed in the guest, so it works in installers and boot menus. It accepts what a US keyboard can type, up to 2,000 characters, and asks first when the text is long or has line breaks, because each line break presses Enter.

## Related guides

- [Use the console](/apps/boxcraft/use-the-console/)
- [Forward ports to a guest](/apps/boxcraft/forward-ports-to-a-guest/)
- [Change a machine's settings](/apps/boxcraft/change-machine-settings/)
