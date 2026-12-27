---
title: Find duplicates and fix font problems
description: Choose which copy of a duplicated font the library uses, delete extra copies, read the integrity check, move fonts to the Trash and undo it, and clean other apps' font caches.
sidebar:
  order: 16
type: guide
category: Activate and maintain
summary: Resolve duplicate files, check damaged fonts, trash fonts safely and clean font caches.
parent: workflows
---

This page shows how to keep a library tidy: deal with a font that is in your folders more than once, find damaged files, remove fonts you no longer want, and clean the font caches that other apps keep.

## How FontCraft treats duplicates

A duplicate is the same font in more than one file of your library's folders, for example in two project folders. FontCraft shows and activates one copy of such a font. Fonts installed on the computer are not counted as duplicates of your files and are never deleted.

There are two tools, for two jobs:

| Tool | Use it to |
|---|---|
| **Fonts → Resolve Duplicates…** | Go through the affected families one by one and choose which copy the library uses |
| **Fonts → Duplicate Files…** | See every duplicated font with all its files and delete the extra copies |

**Resolve Duplicates…** is available only while the library has a duplicate.

## Choose which copy to use

1. Choose **Fonts → Resolve Duplicates…**. FontCraft shows **Needs Attention**, which lists the families with a font in more than one file.
2. Select a family and open the **Info** tab in the details pane.
3. Find the style with a **Copies** list. Each copy shows its folder, then its file name, date, size and version, and where it stands:

   | Standing | Meaning |
   |---|---|
   | **Active** | The font is active from this copy's file |
   | **In use** | The font isn't active, and the library shows and activates it from this copy |
   | **Not in use** | Another copy is the one in use |
   | **Installed** | The file is installed on the computer, not in your library's folders |

4. Choose **Use This Copy** on the copy the library should show and activate. If the font is active, FontCraft deactivates it, switches to the copy you picked and activates it again.
5. Choose **Hide This Copy** to take a copy out of the library without touching the file. Hidden copies are listed under **Hidden copies**, each with **Show** to bring it back.
6. Choose **Show in Folder** on a copy to see its file in the system's file manager.

## Delete extra copies

Deleting from the Duplicates page is permanent. The files do not go to the Trash (the Recycle Bin on Windows), and the deletion can't be undone.

1. Choose **Fonts → Duplicate Files…**. **Settings** opens on its **Duplicates** page. The page says how many fonts have how many extra copies and lists each font with its files and the date each file changed.
2. Tick the copies to delete. **Tick All but the Oldest Copy** ticks every copy except each font's oldest, and **Untick All** clears the ticks. **Show** on a row shows that file in its folder.
3. Choose **Delete Ticked Files…**. The button names the number of files.
4. Read the **Delete Fonts** dialog, which states how many files will be deleted permanently, and confirm with **Yes, Delete**. The confirm button becomes available after a short delay.

FontCraft protects you from deleting a font entirely:

- If the ticked files hold the last copy of a font, the delete button is unavailable and the page names the fonts. Untick one copy of each to keep it.
- Active fonts in the ticked files are deactivated first and activated again from a copy that stays.
- If active fonts in the files can't be deactivated at that moment, nothing is deleted.

## Check a font's integrity

FontCraft checks each font file when it reads it.

1. Select the family and open the **Info** tab.
2. Read **Integrity** under each style. It reads **No problems found**, or names what makes the file damaged, such as a table that is missing or lies outside the file. Findings that don't stop the font working, such as a wrong checksum or a missing version, are listed under **Technical notes**; they matter mostly to people who make fonts.

A damaged font is refused for activation, and its row in the **Styles** tab reads **Can't be used: the file is damaged.** To gather such fonts in one place, make a smart filter with the rule **Activation is Damaged**; see [Find fonts with search and filters](/apps/fontcraft/find-fonts-with-search-and-filters/).

In the list, a family whose file is too big to preview reads **Too large to preview**, and one that can't be drawn reads **Can't be previewed**.

## Move fonts to the Trash

Unlike deleting duplicates, this can be undone.

1. Select the families.
2. Choose **Fonts → Move to Trash…**, press **Delete** (**Cmd+Backspace** on macOS), or right-click the selection and choose **Move to Trash…**.
3. Read the dialog. It says how many families and files will move, how many active fonts will be deactivated first, and warns when some of the files also hold other families' fonts, which go with them.
4. Confirm.

Only fonts in your library's folders can be moved. System fonts and the font store's fonts stay where they are, and the command is unavailable for a selection that holds nothing else. A file the system can't move to the Trash stays where it is, and FontCraft lists it with the reason.

To put the files back, choose **Edit → Undo Move to Trash**, or **Undo** in the notice. Each Undo takes back the most recent move. FontCraft records the last 20 moves, so this works in a later session too, as long as the files are still in the Trash. Files of an older move have to be put back from the Trash by hand.

Undo is offered only for files FontCraft can still reach in the Trash. macOS keeps apps without Full Disk Access out of the Trash folder, so there the notice may have no **Undo**, or say that Undo can put back only some of the files. Put the others back from the Trash yourself.

## Clean other apps' font caches

Many apps keep their own list of your fonts. When a font is missing from an app's font menu, shows twice or looks wrong there, cleaning that app's font cache usually helps.

1. Quit the app whose cache you want to clean. An app that is open writes its cache again, and the dialog reminds you.
2. Choose **Fonts → Clean Font Caches…**. FontCraft looks for the font caches of the design and office apps it knows and, on Linux, your user's fontconfig cache.
3. Tick the caches to clean and choose **Clean**.

The cache files go to the Trash and your fonts stay as they are. Each app builds its font list again the next time it starts. Caches that need administrator rights are named in the dialog and are not cleaned.

## Related guides

- [Activate and deactivate fonts](/apps/fontcraft/activate-and-deactivate-fonts/)
- [Inspect glyphs, features and font details](/apps/fontcraft/inspect-glyphs-features-and-details/)
- [Troubleshooting](/apps/fontcraft/troubleshooting/)
