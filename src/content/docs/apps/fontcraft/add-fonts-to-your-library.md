---
title: Add fonts to your library
description: Add font folders in place, import font files into the import folder, choose what happens to fonts the library already has, and remove a folder again.
sidebar:
  order: 10
type: guide
category: Build a library
summary: Add folders in place or import font files, and control where copies go.
parent: workflows
---

This page shows the two ways to bring fonts into **Library**: adding a folder, which FontCraft reads where it is, and importing font files, which FontCraft copies into one folder of your choice. It also covers the import settings, rescanning and removing a folder.

FontCraft reads `.ttf`, `.otf`, `.ttc`, `.otc`, `.woff` and `.woff2` files.

## Add a folder in place

Adding a folder does not copy, move or change its files. FontCraft lists the fonts in the folder and its subfolders by family and watches the folder for changes.

1. Choose **File → Add Folder…**, or press **Ctrl+O** (**Cmd+O** on macOS). The **Add** button under the sidebar has the same command.
2. Pick the folder in the system's folder dialog.
3. Wait for the status line at the bottom of the window to finish counting. It shows **Reading fonts** with how many files are done.

The folder appears under **Folders** in the sidebar, with the folders inside it as a tree. Select a folder to list only its families.

You can also drop a folder onto the window. What a dropped folder does depends on **Settings → Import → When importing folders**:

| Choice | What happens |
|---|---|
| **Add the folder to the library where it is (nothing is copied)** | The same as **Add Folder…**. This is the default |
| **Copy all its fonts into the import folder, together** | Every font in the folder and its subfolders is copied into the import folder, side by side |
| **Copy its fonts into the import folder and keep its folder structure** | The fonts are copied into the import folder under a folder with the dropped folder's name, with its subfolders |

## Import font files

Importing copies font files into the import folder, so the originals can stay on a download folder or a removable drive.

1. Choose **File → Import Fonts…** and pick the font files, or drop font files onto the window.
2. If some of the fonts are already in the library, FontCraft asks what to do with them, unless you turned the question off in **Settings → Import**; it then uses the answer saved there. See [Fonts already in the library](#fonts-already-in-the-library).
3. Read the report. It shows after every import while **Show a report after importing** is on, and only when something went wrong while it is off. It says how many fonts were imported and into which folder, and counts the files that were skipped, already in the library, unreadable, or not fonts at all.

To import into a particular library folder instead, drop the font files onto that folder in the sidebar. To put the imported fonts straight into a collection or a tag, drop the files onto that collection or tag.

### Choose the import folder

Until you choose a folder, imported fonts go into FontCraft's own folder. To use a folder of yours:

1. Open **Settings** (**Ctrl+,**, or **Cmd+,** on macOS) and choose **Library**.
2. Under **Import folder**, choose **Choose…** and pick the folder. A folder that is not in the library yet is added to it.
3. Choose **Clear** to go back to FontCraft's own folder.

You can also right-click a folder in the sidebar and choose **Use as Standard Folder**. The sidebar marks the import folder with a star. **Stop Using as Standard Folder** in the same menu undoes it.

### Choose what happens after an import

**Settings → Import** has three options under **After importing**:

| Option | Effect | Default |
|---|---|---|
| **Activate imported fonts** | Activates each imported font once the library has read it | Off |
| **Show a report after importing** | Shows the report after every import. When off, the report shows only when something went wrong | On |
| **Put imported fonts into a new collection (“Imported” with the date)** | Creates a collection for each import | Off |

## Fonts already in the library

FontCraft tells two cases apart. A font is *from the same place* when the file you import is the very file the library already reads, for example a font inside one of your library folders. A font is *already in the library* when the library has the same font in another file: the same content, or the same PostScript name and version.

When an import has fonts that are already in the library, the **Fonts Already in the Library** dialog lists them with where the library has each one. The choices in it are:

| Choice | What it does |
|---|---|
| **Keep both: copy the new one with a number after its name** | Copies the new file beside the old one under a numbered name |
| **Use the font already in the library** | Copies nothing and uses the font that is there |
| **Replace the file in the import folder** | Writes the new file over the old one. FontCraft offers this only for the same font inside the import folder, and never writes over a file outside it |
| **Skip them** | Leaves those fonts out of the import |

To stop the question, turn on **Don't ask if a font is already in the library from the same place** or **Don't ask if a font is already in the library** in **Settings → Import**, and pick the answer FontCraft should use each time below each option.

## Show or hide groups of fonts

These settings change which fonts the library lists. None of them changes a file.

| Setting | Where | Effect |
|---|---|---|
| **Show fonts installed on this computer** | **Settings → Font list** | When off, installed fonts are left out of **All Fonts** and the counts. The fonts in your folders still show |
| **Show hidden fonts** | **Settings → Library** | Lists fonts in files and folders whose names start with a dot |
| **Show symbol, maths and emoji fonts** | **Settings → Library** | When off, these fonts stay out of **All Fonts** and **Recently Added** unless you pick their category in the filters |
| **Group styles into families** | **Settings → Font list** | When off, each style is listed on its own, named by family and style |

## Rescan or remove a folder

FontCraft notices most changes in a library folder by itself. If a change does not show, choose **File → Rescan Folders**, or press **Ctrl+R** (**Cmd+R** on macOS) or **F5**.

When a folder can't be reached, for example on a drive that is not connected, the sidebar marks it **Unavailable**. Its fonts stay in the library as they were until the folder is back.

To remove a folder from the library:

1. Right-click the folder under **Folders** and choose **Remove from Library…**. **Settings → Library → Folders** has a **Remove** button for each folder too.
2. Confirm with **Remove**.

The folder and its fonts stay on your computer. Collections, tags and favourites keep their fonts and get them back if you add the folder again. Active fonts in the folder are deactivated, and the confirmation says how many.

## Related guides

- [Organize fonts with collections and tags](/apps/fontcraft/organize-with-collections-and-tags/)
- [Find fonts with search and filters](/apps/fontcraft/find-fonts-with-search-and-filters/)
- [Activate and deactivate fonts](/apps/fontcraft/activate-and-deactivate-fonts/)
- [Find duplicates and fix font problems](/apps/fontcraft/find-duplicates-and-fix-problems/)
