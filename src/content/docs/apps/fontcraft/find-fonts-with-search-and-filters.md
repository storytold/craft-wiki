---
title: Find fonts with search and filters
description: Search the library by name, sort the list, narrow it with the filter column, and save a set of rules as a smart filter that stays up to date.
sidebar:
  order: 12
type: guide
category: Build a library
summary: Search by name, narrow by source, status, category, language and look, and save smart filters.
parent: workflows
---

This page shows how to find families in **Library**: the search field, the sort order, the filter column beside the list, and smart filters, which are saved rules that update as the library changes.

## Pick a place first

Search and filters work on the place selected in the sidebar. The top of the sidebar has the fixed places:

| Place | Lists |
|---|---|
| **All Fonts** | Every family in the library |
| **Recently Added** | The families added most recently |
| **Favourites** | The families you marked with the star |
| **Needs Attention** | Families with a problem. It shows only while there is one; see [Find duplicates and fix font problems](/apps/fontcraft/find-duplicates-and-fix-problems/) |

Below them are your **Collections**, **Smart Filters**, **Tags** and **Folders**. The status line at the bottom of the window says how many families are shown and how many are selected.

## Search by name

1. Press **Ctrl+F** (**Cmd+F** on macOS), or choose **Edit → Find**. The keyboard focus moves to the **Search** field at the top of the window.
2. Type part of a family name. The list narrows as you type.
3. To empty the field, choose **Edit → Clear Search**.

While you search, FontCraft also names the collections, tags, smart filters and folders whose names match, in a row over the families. Click one to go to it. To turn this off, open **Sort and Filter** (the button beside the search field) and clear **Collections, tags and folders** under **Search also finds**.

When nothing matches, the list says so and suggests checking the spelling or trying other words.

## Sort the list

Open **Sort and Filter** beside the search field and choose an order under **Sort**:

- **Name A–Z**
- **Name Z–A**
- **Recently added**
- **Most styles**

## Narrow the list with the filter column

1. Choose **View → Show Filters**, press **Ctrl+Alt+F** (**Cmd+Option+F** on macOS), or click the funnel button over the list. The filter column opens beside the families. In a narrow window it opens over the start of the list instead; press **Esc** to close it.
2. Tick choices in the sections. Each choice shows how many families ticking it would show.
3. Each filter that is set appears as a chip over the list. Remove one chip to drop that filter, or choose **Clear Filters** (also **View → Clear Filters**) to drop all of them.

| Section | Choices |
|---|---|
| **Source** | **System**, **Google Fonts**, and each of your library folders. **System** is not offered while **Show fonts installed on this computer** is off |
| **Status** | **Any**, **Active** or **Inactive**. Installed fonts are always available, so they count as neither |
| **Category** | Sans serif, Serif, Slab, Mono, Script & handwriting, Display, and Symbols, maths & emoji |
| **Language** | A language to support, and **Only fonts with every character** |
| **Properties** | **Variable**, **Monospaced**, **Has italics** |
| **Look** | A range for each of **Weight**, **Width**, **x-height** and **Contrast** |

The **Look** ranges use measurements FontCraft takes from the font files. The section says how many fonts can't be measured.

### Fonts that can't show your sample text

When you type your own sample text, families that lack some of its characters are hidden, and a line over the list says how many fonts can't show the text. Choose **Show them** to list those families dimmed, and **Hide them** to hide them again. See [Preview and compare fonts](/apps/fontcraft/preview-and-compare-fonts/) for the sample text.

## Save a search as a smart filter

1. Type the search words.
2. Open **Sort and Filter** and choose **Save Search as Smart Filter…**, or choose **File → Save Search as Smart Filter…**. The command needs something in the search field.
3. The **New Smart Filter** dialog opens with a rule made from your words. Name the filter and choose **Save**.

The filter appears under **Smart Filters** in the sidebar.

## Build a smart filter from rules

1. Choose **File → New Smart Filter…**. The **Add** button under the sidebar and the right-click menu of the **Smart Filters** heading have the same command.
2. Type a **Name**.
3. Under **Match**, choose **All rules** or **Any rule**.
4. For each rule choose a **Field**, a **Comparison** and a **Value**. Choose **Add Rule** for another rule, and **Remove Rule** to take one out.
5. Check the count of matching families in the dialog, then choose **Save**.

A rule can test these fields:

| Kind | Fields |
|---|---|
| Names | **Name**, **Designer**, **Foundry** |
| Classification | **Class**, **Category**, **Main script**, **Script**, **Automatic tag** |
| Your groups | **Tag**, **Collection**, **Folder**, **Favourite** |
| The files | **File format**, **Variable font**, **Number of styles**, **Date added** |
| State | **Activation**: Active, Partly active, Inactive, Waiting, Conflict, Damaged or Installed |
| Look | **Weight**, **Width**, **x-height**, **Contrast** |

The comparisons offered depend on the field: **is** and **is not**, **contains** and **does not contain**, **is fewer than** and **is more than** for numbers, **is below** and **is above** for the look measurements, and **is before** and **is after** for dates. A **Date added** rule can compare with a date typed as `YYYY-MM-DD` or with a number of days ago.

The dialog warns under a rule when its value doesn't fit the field or when nothing has the name you typed.

## Edit, duplicate or delete a smart filter

Right-click a smart filter in the sidebar:

| Item | What it does |
|---|---|
| **Activate** and **Deactivate** | Activate or deactivate every font the filter lists now |
| **Edit…** | Opens the **Edit Smart Filter** dialog. **File → Edit Rules…** does the same for the smart filter that is selected |
| **Duplicate** | Makes a copy named after the original with “copy” added |
| **Delete…** | Asks before deleting the filter. The fonts stay in your library |

When a smart filter lists nothing, the list says **No fonts match these rules**.

## Related guides

- [Organize fonts with collections and tags](/apps/fontcraft/organize-with-collections-and-tags/)
- [Preview and compare fonts](/apps/fontcraft/preview-and-compare-fonts/)
- [Activate and deactivate fonts](/apps/fontcraft/activate-and-deactivate-fonts/)
