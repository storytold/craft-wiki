---
title: Activate and deactivate fonts
description: Activate single styles, families, selections, collections, tags, smart filters and folders, read the activation states, answer the dialog for fonts that share a name, and deactivate everything at once.
sidebar:
  order: 15
type: guide
category: Activate and maintain
summary: Turn fonts on for other apps by style, family or group, and resolve name conflicts.
parent: workflows
---

This page shows every way to activate and deactivate library fonts, what the states mean, and what to do when FontCraft asks for a decision. Activating a font makes it available to the other programs on the computer from the file where it is. Nothing in your folders is copied, moved or deleted. [Workflows](/apps/fontcraft/workflows/#activate-a-local-font) lists what activation does on each operating system.

Fonts that are installed on the computer are always available. FontCraft shows them as **Installed**, and activation leaves them alone.

## Activate one style or one family

| To change | Do this |
|---|---|
| One style | Select the family, open the **Styles** tab in the details pane and use the switch on the style's row |
| A whole family | Use the activation switch under the family's name in the details pane, or the circle on the family in the list |
| A family, from the list | Double-click it. A double click toggles the family's activation |
| The selected families | Press **Space**. It deactivates them when all their styles are active, and activates them otherwise |

## Activate a selection or a group

1. Select the families. With two or more selected, the selection bar over the list has **Activate** and **Deactivate**.
2. Choose **Fonts → Activate** (**Ctrl+Shift+A**, or **Cmd+Shift+A** on macOS) or **Fonts → Deactivate** (**Ctrl+Shift+D**, or **Cmd+Shift+D** on macOS). The right-click menu of the selection has the same items.

To switch a whole group, right-click a collection, a tag, a smart filter or a folder in the sidebar and choose **Activate** or **Deactivate**. The dot at the start of such a row does the same: it activates every font of the row, or deactivates them when all are on.

A notice reports the result, for example how many fonts were activated and how many were skipped.

## Read the activation state

| State | Meaning |
|---|---|
| **Active** | Every style of the family is on. The details pane reads **Active in all apps** |
| A count such as 2/5 | Some styles are on: 2 of 5 styles active |
| **Inactive** / **Not active** | No style is on |
| **Installed** | Installed on this computer and always available |
| **Changing activation** | A change is under way |
| **Needs attention** | Some styles you asked for aren't active. The details pane says how many are waiting or couldn't be activated |

To list only active or only inactive families, use **Status** in the filter column. To collect them permanently, make a smart filter with an **Activation** rule. Both are in [Find fonts with search and filters](/apps/fontcraft/find-fonts-with-search-and-filters/).

## Answer “Fonts Need a Decision”

FontCraft never silently replaces a font. When a font you activate has the same name as a font on the computer, or as another font in the same request, the **Fonts Need a Decision** dialog lists those fonts. The other fonts in the request are already done.

Each font shows where the clash is: **In your library**, **Already on this system** (shipped with the system, in the font store, or installed by you or another app), or **Active from your library**.

| Answer | Use it when |
|---|---|
| **Skip** | You want to leave this font inactive |
| **Activate anyway** | You mean to make this font the one in use under that name |
| **Keep the active one** | Another copy from your library is active and should stay |
| **Use this one** | This font should replace the active copy from your library |

**Apply to all like this** gives the same answer to every font with the same kind of clash. When several files in one request have the same name, only one can be active, and the dialog asks you to use one of the files.

Two kinds of font are never activated:

- A damaged file. The dialog lists these under **Damaged files**, and the style's row reads **Can't be used: the file is damaged.**
- A font the dialog marks **Blocked**: the system ships a font with this name, so this one can't be activated.

## Fix fonts that are waiting or failed

| Situation | What FontCraft shows | What to do |
|---|---|---|
| The font's folder isn't connected | The style reads **Not active yet: its file can't be reached**, and a notice counts the active fonts that are waiting | Reconnect the folder. FontCraft turns the fonts on and says the folder is connected again |
| The system refused the font | The style reads **Couldn't be activated** with the reason | Choose **Fonts → Retry Failed Fonts** |
| An active font's file is gone from the library | A notice counts the missing files | Put the file back, or choose **Fonts → Forget Missing Fonts** to stop asking for them |
| Another copy of FontCraft is running | **Another copy of FontCraft is managing activation.** | Change activation in that copy |
| **Activation is read-only** | The record of active fonts can't be used | Choose **Restore Backup** in the notice |

Families with such a problem are listed under **Needs Attention** in the sidebar, which appears only while there is one.

## Deactivate everything

- Choose **Fonts → Deactivate All Now**, or **Deactivate All Now** in **Settings → Activation**. This deactivates every font FontCraft activated.
- To do this every time, turn on **Settings → Activation → Deactivate all fonts when the app quits**.
- Without opening the window, run FontCraft with `--deactivate-all`, for example from an uninstall script. From a source checkout, that is `cargo run --locked --release -p fontcraft -- --deactivate-all`. Quit FontCraft first: the command fails while the app is running. It exits with a non-zero status when the fonts could not be deactivated, so check the status in a script.

Removing a folder from the library, moving fonts to the Trash and deleting duplicate files all deactivate the affected fonts first.

## Bring active fonts back at sign-in

On macOS, active fonts stay on until you log out, and FontCraft turns them back on when it starts. To have that happen without opening the app yourself, turn on **Settings → Start-up → Start at sign-in**. On Windows and Linux the same setting opens FontCraft when you sign in; active fonts stay on across restarts there. An installation that can't start at sign-in says so on that page.

## Related guides

- [Find duplicates and fix font problems](/apps/fontcraft/find-duplicates-and-fix-problems/)
- [Find fonts with search and filters](/apps/fontcraft/find-fonts-with-search-and-filters/)
- [Add fonts to your library](/apps/fontcraft/add-fonts-to-your-library/)
