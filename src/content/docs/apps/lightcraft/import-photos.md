---
title: Import photos
description: Bring photos into a LightCraft library from files, folders or a drag and drop, choose whether they are added in place, copied or moved, and add an album, a preset and keywords on the way in.
sidebar:
  order: 10
type: guide
category: Organize
summary: Review a batch, choose Add in place, Copy or Move, and tag it as it comes in.
cover: /assets/uploads/lightcraft/import-review.webp
parent: workflows
---

This guide shows how to bring photos into your library. You pick the files, review them in the **Import Photos** window, decide whether LightCraft leaves the files where they are or copies them, and optionally give the whole batch an album, a preset and keywords. The short version is in [Getting started](/apps/lightcraft/getting-started/#3-import-your-photos).

## Start an import

There are three ways to open the **Import Photos** window:

- Choose **File › Import Photos…** (**Ctrl+Shift+I**, or **⌘⇧I** on a Mac) and pick the files.
- Choose **File › Import from Folder…** and pick a folder. Its subfolders are included.
- Drag photos or a folder from your file manager onto the LightCraft window.

A new library also has **Import Photos…** and **Import from Folder…** links in the **Folders** section of the sidebar.

Nothing is added to the library until you click the import button, so you can cancel at any point.

## Review the batch

The top of the window shows a thumbnail for each photo LightCraft found, with a count such as **6 found · 6 selected**.

1. Clear the checkbox on any photo you want to leave out. **Check All** and **Uncheck All** change every photo at once.
2. Drag **Thumbnail size** if you need bigger thumbnails to tell similar shots apart.
3. Check **Source**. It names the folder the photos come from.

![The Import Photos window with six checked thumbnails of colored gradients named sample-0001.jpg to sample-0006.jpg. Below them, Source reads Folder "card" (and its subfolders), Transfer is set to Add in place, Album and Preset are None, the Keywords field holds "gradient, test card", and the button at the bottom right reads Import 6 Photos](/assets/uploads/lightcraft/import-review.webp)

## Choose how the files are transferred

**Transfer** decides what happens to the files themselves. A line under the buttons explains the one you picked.

| Transfer | What happens | Use it when |
| --- | --- | --- |
| **Add in place** | The library points to the files where they are. Nothing is copied or moved. | The photos already sit where you want to keep them. |
| **Copy** | The files are copied, and the library uses the copies. The originals are left as they are. | You are importing from a memory card or a temporary folder. |
| **Move** | The files end up in the destination folder instead of where they were. | You want one copy only, inside the library. |

**Add in place** needs no other choices. With **Copy** or **Move**, more rows appear:

| Row | What it sets |
| --- | --- |
| **Copy to** | Where the files go. It starts at **Library Originals**, the library's own folder. **Choose…** picks another folder. |
| **Backup to** | A second copy somewhere else. It starts at **No backup copy**. |
| **Folders** | How the files are sorted: **By day (YYYY/YYYY-MM-DD)**, **By month (YYYY/YYYY-MM)** or **Into one folder**. |
| **No capture date** | What to use for a photo with no capture date. It starts at **Use file date**. |
| **Raw files** | **Copy as DNG** converts raw files to DNG as they are copied. |
| **Rename** | Leave it empty to keep the file names, or type a template such as `{date}_{seq:3}`. **Tags** lists the tags you can use. |

An **Example** line under **Rename** shows the full path the first file will get, so you can check your folder and name choices before you import.

## Add an album, a preset and keywords

The last rows apply to every checked photo:

- **Album** adds the photos to an album you already have.
- **Preset** applies one of your presets as each photo comes in. The list is grouped the same way as the **Presets** panel.
- **Keywords** takes a list separated by commas, for example `harbor, test shoot`.
- **Batch edits** has an **Adjust…** button for edits to apply to the whole batch. It reads **None** until you set something.

## Import

Click the import button at the bottom right. Its label counts the checked photos, for example **Import 6 Photos**.

When the import finishes:

- **Recently Added** in the sidebar shows the new photos.
- The **Folders** section of the sidebar lists the folder they were imported from, inside the folders that hold it.
- **All Photos** shows them with everything else.

## Work on a folder without importing it

The **Import Photos** window says it itself: importing scans the source for photos, and it does not add the folder to **Local**. To look through a folder and edit photos in it without importing, use **Local › Browse Folder…** in the sidebar instead. **Photo › Add to My Photos** then adds the browsed photos you want to keep.

## Related

- [Workflows](/apps/lightcraft/workflows/)
- [Rate, flag and filter photos](/apps/lightcraft/rate-flag-and-filter-photos/)
- [Organize with albums and keywords](/apps/lightcraft/organize-with-albums-and-keywords/)
- [Use presets and copy edits](/apps/lightcraft/use-presets-and-copy-edits/)
