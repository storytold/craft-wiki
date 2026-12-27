---
title: Preview and compare fonts
description: Set the sample text, size, alignment and colours for every family, switch between the list and tiles, and put up to six families on one comparison sheet.
sidebar:
  order: 13
type: guide
category: Preview and inspect
summary: Set one sample for every family and compare up to six families side by side.
parent: workflows
---

This page shows how to control what the families in **Library** display, and how to compare up to six families on one sheet with the same text, size and OpenType features.

## Set the sample for every family

The sample bar runs along the bottom of the window. What you set there applies to every family in the list and to the comparison.

1. Click the sample field (it reads **Type to preview…** while empty) and type your text. Each family redraws as you type.
2. Drag the **Size** slider or type a size in points. The range is 12 to 120 pt, and the default is 32 pt.
3. Choose an **Alignment**: **Start**, **Centre**, **End**, or one of the three justified settings, which differ in where the last line goes.
4. To see the samples light on dark, turn on **Swap Colours** in the sample bar, choose **View → Swap Colours**, or press **Ctrl+Shift+I** (**Cmd+Shift+I** on macOS).

You can drag the top edge of the sample bar to make it taller.

| Command | Shortcut | What it does |
|---|---|---|
| **View → Bigger** | **Ctrl+=** (**Cmd+=** on macOS) | Makes the samples one step (4 pt) larger |
| **View → Smaller** | **Ctrl+-** (**Cmd+-** on macOS) | Makes the samples one step smaller |
| **View → Reset Preview** | **Ctrl+0** (**Cmd+0** on macOS) | Sets the size back to 32 pt and empties the sample text |

### Use a preset text

The **Samples** menu in the sample bar fills the sample field for you:

| Group | Entries |
|---|---|
| Sentences | Seven ready-made sentences. Each menu item is the sentence itself |
| Character sets | **Upper-Case Alphabet**, **Lower-Case Alphabet**, **Numerals and Punctuation** |
| **Right to Left** | **Arabic**, **Persian**, **Urdu**, **Hebrew**, **Arabic and Latin** |
| **By Script** | A sentence in the script you pick, such as Cyrillic, Greek, Devanagari, Thai or Han |
| **Each family's own sample** | Empties the field, so each family shows a sample in a script it covers |

With your own text, FontCraft marks the letters a font does not have: they show as boxes in the highlight colour, and the family's row says how many characters are missing. Turn this off with **Settings → Font list → Mark letters a font doesn't have**.

## Switch between the list and tiles

| Layout | Command | Shows |
|---|---|---|
| List | **View → List**, **Ctrl+1** (**Cmd+1** on macOS) | One family per row with a full sample line |
| Tiles | **View → Grid**, **Ctrl+2** (**Cmd+2** on macOS) | A tile per family with a few letters |

The **Layout** control over the list switches between **List** and **Tiles** too. The defaults for the layout, the alignment and the size are in **Settings → Font list**, and the buttons over the list change the same values.

## Look at one family

Click a family to open the details pane beside the list. If you closed the pane, choose **View → Show Details** (**Ctrl+I**, or **Cmd+I** on macOS). **Esc** closes it and keeps the family selected.

To give the details the whole width, choose **View → Widen Details** (**Ctrl+Enter**, or **Cmd+Enter** on macOS). The list folds away. While the pane is widened, **Ctrl+Up** and **Ctrl+Down** (**Cmd+Up** and **Cmd+Down** on macOS) step to the previous and next family. **Back to list**, **Esc**, or **Widen Details** again brings the list back.

The tabs of the details pane are described in [Inspect glyphs, features and font details](/apps/fontcraft/inspect-glyphs-features-and-details/).

## Compare families

A comparison holds two to six families. There are two ways to fill it.

**From a selection.**

1. Select the families in the list.
2. Choose **Fonts → Compare**, or right-click the selection and choose **Compare**.

**With compare mode.**

1. Click **Compare** over the list, or choose **View → Compare**. The details pane now shows the comparison sheet. Families that were selected are added to it.
2. Click a family in the list to add it. Click it again to take it out.
3. Click **Compare** again, or press **Esc**, to leave compare mode. The comparison keeps its members.

When you try to add a seventh family, FontCraft leaves it out and says that a comparison holds at most 6 families.

While a comparison has members, **Comparison** appears in the sidebar with the number of members. Select it, or choose **Show Comparison** in the sheet's controls, to give the sheet the whole area beside the sidebar.

### Work with the sheet

The sample bar sets the text, size, alignment and colours of the sheet, as it does for the list. The controls over the sheet are:

| Control | What it does |
|---|---|
| **Features** | Turns OpenType features on for every member. A member that lacks a feature that is on says so under its name, for example “No Small capitals”. **Reset** in the list turns them off again |
| **Rows** or **Columns** | **Rows** gives each member a full-width band with the text on one line. **Columns** puts the members side by side with the text as a paragraph |
| **Guides** | Draws the baseline as a solid line, the x-height as a dashed line and the cap-height as a dotted line across each member |
| **Show Comparison** | Shows the sheet in its own place. Only in compare mode |
| **Clear Comparison** | Empties the comparison. Its place leaves the sidebar |

Each member has its own controls on its caption line:

- A style menu picks which style of the family the member shows.
- **Axes** appears for a variable style and sets that member's axis values.
- The remove button on a member takes it out of the comparison.

The members, their styles, the layout and the guides are saved with your settings, so the comparison is still there the next time you open FontCraft. The features that are turned on are not saved.

## Related guides

- [Inspect glyphs, features and font details](/apps/fontcraft/inspect-glyphs-features-and-details/)
- [Find fonts with search and filters](/apps/fontcraft/find-fonts-with-search-and-filters/)
- [Export and share a collection](/apps/fontcraft/export-and-share-a-collection/)
