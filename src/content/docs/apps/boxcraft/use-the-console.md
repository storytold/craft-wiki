---
title: Use the console
description: Work in a running guest from BoxCraft's console, give it the keyboard and pointer and take them back, send special keys, pause, take a screenshot and leave the guest running.
sidebar:
  order: 14
type: guide
category: Run and protect
summary: Enter and leave a guest, send special keys, pause it and keep it running.
cover: https://media.craft.wiki/boxcraft/console-menu-07c1ecf32634.webp
parent: workflows
---

When a machine starts, its display opens in the BoxCraft window. This is the console. This guide covers how to give the guest your keyboard and pointer and take them back, the menus and toolbar, the keys your own system would otherwise catch, and how to leave a guest running while you do something else.

The console needs a running guest. The pictures of it on this page are the BoxCraft project's own, taken with its test guests on Linux.

## Enter and leave the guest

1. Start the machine: select it and choose **Start VM**, or double-click it in the list. The console opens.
2. Click inside the display, or press **Ctrl+G**, to send your keyboard and pointer to the guest.
3. Press **Ctrl+Alt** to release them. The status line at the bottom says which state you are in, for example **Click or Ctrl+G to send input**.

BoxCraft never takes your input just because the guest finished booting: you always click first. Losing focus, pausing the guest or opening a menu releases input as well.

An older guest with no tablet driver, such as DOS, holds the pointer after your first click: your own pointer disappears and the mouse moves the guest's pointer until you press **Ctrl+Alt**. On Windows, a guest with no Hyper-V mouse driver, such as FreeDOS, has no pointer at all: the first click shows **No pointer** in the status line, and the keyboard still works.

## Use the menus and the toolbar

![The console of a running Ubuntu Server guest with the Console menu open, listing Manager, Send input to guest, Pause, Ctrl+Alt+Del, Screenshot, Full screen, Shut down, Reset and Power off with their shortcuts](https://media.craft.wiki/boxcraft/console-menu-07c1ecf32634.webp)

With input released, press **F10** to open the console menus. The toolbar has the same commands as the **Console** menu.

| Menu | What it has |
| --- | --- |
| **Console** | **Manager**, **Send input to guest**, **Pause**, **Ctrl+Alt+Del**, **Screenshot**, **Full screen**, **Shut down**, **Reset** and **Power off**. |
| **Keys** | Keys and combinations your own system would catch: Escape, Print Screen, Super, Ctrl+Esc, Alt+Tab, Alt+F4, Ctrl+Alt+Backspace and Ctrl+Alt+F1 through F12. **Type clipboard text** types the text on your clipboard into the guest as key presses. |
| **View** | **Fit to window**, **Actual size**, **Center display**, and **Resize guest to window** where the host and the guest's display driver support it. |
| **Devices** | Shown for a guest that runs from a disk: eject the installer disc, connect or disconnect the network cable, and the clipboard commands. |

These shortcuts work while the console shows and input is released:

| Keys | Action |
| --- | --- |
| **Ctrl+G** | Send keyboard and pointer input to the guest |
| **Ctrl+Alt** | Release input |
| **Ctrl+M** | Switch between the console and the manager |
| **Ctrl+P** | Pause or resume the guest |
| **Ctrl+Del** | Send Ctrl+Alt+Del to the guest |
| **Ctrl+Shift+S** | Save a screenshot of the guest |
| **Ctrl+R** | Ask to reset the guest |
| **Esc** | Cancel a pending reset, power-off or close question |
| **F10** | Open the console menus |
| **F11** | Full screen |

In the manager, **Help › Keyboard shortcuts** lists the manager's own shortcuts with the main console keys.

![The Keyboard shortcuts page with three groups: Manager, Selected machine and Console](https://media.craft.wiki/boxcraft/keyboard-shortcuts-0fbdb40a61c9.webp)

On a Mac the console calls the release keys Control and Option. To send Ctrl+Alt itself to a guest, change **Release input shortcut** to **Ctrl+Alt+Shift** in the preferences, under **Running guests › Console**.

## Pause, shut down or power off

![A paused Debian installer under a dim overlay with a Resume guest button in the middle, and Resume in place of Pause in the toolbar](https://media.craft.wiki/boxcraft/console-paused-28d66b5c0d40.webp)

| Command | What happens |
| --- | --- |
| **Pause** | Freezes the guest in memory. The display dims and **Resume guest** continues it. Special keys are off while it is paused. |
| **Shut down** | Asks the guest to shut down, as pressing a computer's power button does. A guest that does not listen keeps running. |
| **Reset** | Restarts the guest at once, after a question. |
| **Power off** | Cuts the power, after a question. Unsaved work is lost and a writable disk can be damaged, so use it when **Shut down** does not work. |

The power controls stay reachable even when the guest hangs.

## Take a screenshot

**Screenshot** saves the whole guest display as a PNG at the guest's own resolution, without the BoxCraft window around it, in the **Screenshots** folder beside the library. The file holds the entire display even when the window shows only part of it.

## Leave the guest running

- **Manager**, or **Ctrl+M**, goes back to the machine list. The guest keeps running and its page shows a live preview. **Show console** returns to it.
- A machine that runs from a disk QEMU manages can keep running when you close BoxCraft: choose **Keep running** when asked, and **Reconnect** after you open BoxCraft again. This works on Linux, and on a Mac for a QEMU disk.
- **Start in background** (**Ctrl+B** in the manager) starts a disk machine with no console at all, on Linux and on an Apple silicon Mac. The machine shows **In background**, and a guest QEMU runs offers **Reconnect** to open its console. It is not offered on Windows, where a guest runs only while its console is open, or for a machine that boots only an ISO. Where it is off, the choice says why.
- A session started with **Start from ISO** lives in the window. Closing BoxCraft ends it and loses its changes.

## Related guides

- [Take and restore snapshots](/apps/boxcraft/take-and-restore-snapshots/)
- [Share folders and the clipboard](/apps/boxcraft/share-folders-and-clipboard/)
- The repository's [console notes](https://github.com/storytold/boxcraft/blob/main/docs/CONSOLE.md) cover file transfer, traffic capture, sound and the remote display.
