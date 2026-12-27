---
title: Organize fonts with collections and tags
description: Create collections and tags, add families by dragging or from the family menu, mark favourites, and rename, recolour or delete a collection.
sidebar:
  order: 11
type: guide
category: Build a library
summary: Group families into collections, tags and Favourites without moving a file.
parent: workflows
---

This page shows how to group font families in **Library** with collections, tags and **Favourites**. None of these moves, copies or changes a font file: they are lists that FontCraft keeps beside your library.

## Choose a kind of group

| Group | Use it for | Notes |
|---|---|---|
| **Collection** | A set of families for one job, such as a client or a project | Has a colour. Can be exported; see [Export and share a collection](/apps/fontcraft/export-and-share-a-collection/) |
| **Tag** | A label you reuse across jobs | A family can carry several tags |
| **Favourites** | The families you return to most | One list, marked with a star |
| **Smart filter** | A saved set of rules that updates by itself | See [Find fonts with search and filters](/apps/fontcraft/find-fonts-with-search-and-filters/) |

FontCraft also gives families automatic tags from their design, such as **Serif**, **Sans**, **Mono**, **Light**, **Condensed** and **High contrast**. You do not create or edit these. A family's **Info** tab lists them under **Looks**, and a smart filter can match them with its **Automatic tag** field.

## Create a collection or a tag

1. Choose **File → New Collection** (**Ctrl+N**, or **Cmd+N** on macOS) or **File → New Tag** (**Ctrl+T**, or **Cmd+T** on macOS). The **Add** button under the sidebar and the right-click menu of the **Collections** or **Tags** heading have the same commands.
2. Type a name for the new row in the sidebar and press Enter.

An empty **Collections** or **Tags** section shows a hint row in place of its items.

## Add families

There are three ways to put families into a collection, a tag or **Favourites**.

**Drag.** Select one or more families and drag them onto a collection, a tag or **Favourites** in the sidebar.

**Use the family menu.**

1. Select the families. Right-click one of them. If you right-click a family that is not selected, the menu acts on that family alone.
2. Choose **Add to Collection** or **Tag**, then pick the collection or tag in the submenu.
3. To make a new group for these families in one step, choose **New Collection…** or **New Tag…** at the end of the submenu.

**Use the selection bar.** While two or more families are selected, a bar over the list shows how many are selected, with **Activate**, **Deactivate**, **Add to Collection**, **Tag** and **Clear**.

The details pane of a family lists its collections and tags under its name.

## Mark favourites

- Click the star on a family, or
- select the families and choose **Fonts → Toggle Favourite** (**Ctrl+D**, or **Cmd+D** on macOS), or
- right-click the families and choose **Add to Favourites**.

**Toggle Favourite** marks the selected families, or unmarks them when all of them are favourites already. The menu item reads **Remove from Favourites** in that case. Select **Favourites** in the sidebar to list them.

## Take families out of a group

1. Select the collection or the tag in the sidebar.
2. Right-click the families to take out and choose **Remove from This Collection** or **Remove from This Tag**.

The fonts stay in the library and in their other groups.

## Rename, recolour or delete

Right-click a collection or a tag in the sidebar. The menu has:

| Item | What it does |
|---|---|
| **Activate** and **Deactivate** | Activate or deactivate every font in the group. See [Activate and deactivate fonts](/apps/fontcraft/activate-and-deactivate-fonts/) |
| **Rename** | Edits the name in the sidebar. **F2** renames the collection, tag or folder that is selected |
| **Colour** | Collections only: pick one of the colours in the row of swatches |
| **Copy CSS @font-face**, **Export to Folder…**, **Export Web Font Kit…** | Collections only |
| **Delete…** | Asks before deleting the group and says how many fonts it holds |

Deleting a collection or a tag never deletes a font. The fonts stay in the library.

## If the groups can't be changed

If FontCraft can't read its library data when it starts, it shows **Your library data couldn't be read** and makes folders, collections, tags and favourites read-only. Menu items that would change them are unavailable and say why. Choose one of the two buttons:

| Button | What it does |
|---|---|
| **Restore Backup** | Puts the last backup of the library data in place |
| **Start Over** | Starts with an empty library. The file that could not be read is kept beside it |

Neither choice touches a font file.

## Related guides

- [Add fonts to your library](/apps/fontcraft/add-fonts-to-your-library/)
- [Find fonts with search and filters](/apps/fontcraft/find-fonts-with-search-and-filters/)
- [Export and share a collection](/apps/fontcraft/export-and-share-a-collection/)
