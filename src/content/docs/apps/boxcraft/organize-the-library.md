---
title: Organize the library
description: Group machines under headings, mark favorites, keep notes, search and sort the machine list in BoxCraft, and reach a machine's actions from its right-click menu.
sidebar:
  order: 13
type: guide
category: Set up machines
summary: Groups, favorites, notes, search and sort for the machine list.
cover: https://media.craft.wiki/boxcraft/library-1b42e1b05b6e.webp
parent: workflows
---

The list on the left of the BoxCraft window is your library. This guide shows how to keep it tidy once it holds more than a few machines: put machines under group headings, mark the ones you use most, keep a note on each, and find one by typing. None of this touches a machine's disk.

![The BoxCraft manager with three machines: Retro DOS at the top, and Web server and Build box under the group heading Lab. Web server is selected, marked with a star, and its page shows a note under its name](https://media.craft.wiki/boxcraft/library-1b42e1b05b6e.webp)

## Put machines in groups

Machines with the same group name are listed under one heading. Machines with no group come first.

1. Select the machine and open **Settings** (**Ctrl+S**, or **⌘S** on a Mac).
2. In **General**, type a name in **Group**. Type an existing name to join that group, or a new name to start one.
3. Choose **Save changes**.

To take a machine out of its group, right-click it and choose **Remove from group**.

## Mark favorites

A favorite is listed first in its group and has a star in the list and a **Favorite** badge on its page.

- Right-click a machine and choose **Add to favorites** or **Remove from favorites**.
- Or tick **Favorite, listed first in its group** in **Settings › General**.

## Keep notes

**Notes** in **Settings › General** holds free text of up to 2,000 characters, such as what the machine is for or which snapshot to go back to. The note shows under the machine's name on its page.

## Search and sort

![The machine list filtered by the word box in the search field, showing only Build box under the Lab heading](https://media.craft.wiki/boxcraft/library-search-7d0c294acb4a.webp)

- Type in **Search machines** to show only the machines that match. The **×** in the field clears the search. The page on the right keeps showing the selected machine, even when the search hides it from the list.
- **Sort** orders the list by **Date added**, **Name** or **Last started**. Groups and favorites keep their place: sorting orders the machines inside each group.
- The number beside **Machines** counts every machine in the library.

## Use the right-click menu

Right-click a machine, or select it and press **Shift+F10**, for the actions that apply to it. Actions the machine can't take right now are greyed out. In the picture, **Clone…** and **Export…** are off because the machine has no disk yet.

![The right-click menu of a machine with Create disk, Settings, Choose ISO, Port forwarding, Shared folders, Configuration, Clone, Export, Disk encryption, Remove, Remove from favorites and Remove from group](https://media.craft.wiki/boxcraft/library-menu-335f1bb4b588.webp)

The same actions are in the **Machine** menu, and the common ones are buttons on the machine's page.

| Shortcut | Action |
| --- | --- |
| **Ctrl+N** | New machine |
| **Ctrl+S** | Settings of the selected machine |
| **Ctrl+O** | Clone |
| **Ctrl+E** | Export the selected powered-off machine |
| **Ctrl+L** | Troubleshooting log |
| **Ctrl+R** | Remove, after a question |
| **Ctrl+B** | Start from its disk in the background, without its console |
| **Ctrl+,** | BoxCraft preferences |

**Help › Keyboard shortcuts** lists them all.

## Remove a machine

**Remove…** asks what to do with the machine's files. You can forget the machine and keep its folder and disk on your computer, or delete them for good. Deleting cannot be undone. A disk kept by a removal can become a machine again later from **File › Disks and media…**, which lists every disk and disc the library keeps or points at.

## Related guides

- [Create a machine](/apps/boxcraft/create-a-machine/)
- [Change a machine's settings](/apps/boxcraft/change-machine-settings/)
- [Take and restore snapshots](/apps/boxcraft/take-and-restore-snapshots/)
