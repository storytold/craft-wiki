---
title: Workflows
description: Organize families, compare samples, and understand the difference between activating, installing, and sharing fonts.
---

## Organize and compare families

Use a **Collection** for a project set, a **Tag** for a reusable label, or a **Smart filter** for a saved search that updates as your library changes. To collect a family without moving its files, drag it onto a collection, tag, or **Favourites** in the sidebar.

Select two to six families and choose **Compare**. Use the same sample text and size across the group, then pick a style or variable axis values for each member. **Guides** adds the baseline, x-height, and cap-height. In the family details, the **Test**, **Features**, **Glyphs**, and **Variable** tabs let you check different aspects of a typeface; the tabs shown depend on the selected font.

## Activate a local font

Activation tells your operating system about a font from **Library**. It does not move or delete the original. Use a family button, the style switch, or the context menu for a selection. Deactivate it when you no longer need it.

- **macOS:** activated fonts stay available until you log out. FontCraft restores their activation on the next launch.
- **Windows:** activation persists for your user. Deactivate an active font before moving or renaming its file.
- **Linux:** FontCraft links activated files under `~/.local/share/fonts/fontcraft`. Restart an already-open app if it doesn't see the change. Flatpak and Snap apps may not see these fonts.

If you prefer temporary activation, turn on **Settings → Activation → Deactivate all fonts when the app quits**.

## Install a font from the catalog

Installing from **Browse** downloads a copy into the Craft App Suite's shared font store. Craft apps read fonts from that store; a catalog family can also be made available to other programs where the platform supports that option. To undo a catalog install, use **Remove** for its installed style. Deactivating a library style is not the same as removing a downloaded copy.

| Platform | Shared font store |
| --- | --- |
| macOS | `~/Library/Application Support/Craft Fonts` |
| Windows | `%LOCALAPPDATA%\Craft Fonts` |
| Linux and BSD | `$XDG_DATA_HOME/craft-fonts`, usually `~/.local/share/craft-fonts` |

## Guides

Task guides, one job per page:

- [Add fonts to your library](/apps/fontcraft/add-fonts-to-your-library/): add folders in place, import font files and set the import folder.
- [Organize fonts with collections and tags](/apps/fontcraft/organize-with-collections-and-tags/): collections, tags, Favourites and their menus.
- [Find fonts with search and filters](/apps/fontcraft/find-fonts-with-search-and-filters/): search, sort, the filter column and smart filters.
- [Preview and compare fonts](/apps/fontcraft/preview-and-compare-fonts/): the sample bar, list and tiles, and the comparison sheet.
- [Inspect glyphs, features and font details](/apps/fontcraft/inspect-glyphs-features-and-details/): the Test, Features, Glyphs, Variable and Info tabs.
- [Activate and deactivate fonts](/apps/fontcraft/activate-and-deactivate-fonts/): styles, families and groups, activation states and name conflicts.
- [Find duplicates and fix font problems](/apps/fontcraft/find-duplicates-and-fix-problems/): duplicate copies, the integrity check, the Trash and font caches.
- [Export and share a collection](/apps/fontcraft/export-and-share-a-collection/): export to a folder, web font kits, CSS and printed specimens.
