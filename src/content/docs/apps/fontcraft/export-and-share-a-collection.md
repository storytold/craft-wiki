---
title: Export and share a collection
description: Copy a collection's font files and licences to a folder, make a web font kit with WOFF2 files and CSS, copy @font-face rules, and print or save a specimen as PDF.
sidebar:
  order: 17
type: guide
category: Build a library
summary: Hand a collection to someone else as files, a web font kit, CSS or a printed specimen.
parent: workflows
---

This page shows how to get fonts out of FontCraft for other uses: copy a collection's files to a folder, turn a collection into a web font kit, copy CSS `@font-face` rules, and print a specimen or save it as PDF.

Exporting works on a collection. If the fonts you want to hand over are not in one yet, see [Organize fonts with collections and tags](/apps/fontcraft/organize-with-collections-and-tags/). Check each font's licence before you share its files: the **Info** tab shows what the font files state.

## Choose an export

| Command | Produces | Where to find it |
|---|---|---|
| **Export to Folder…** | The collection's font files as they are, with the licence files found beside them | Right-click the collection in the sidebar. **File → Export Collection…** does the same for the collection that is selected |
| **Export Web Font Kit…** | Each font as a WOFF2 file, a `fonts.css` with their `@font-face` rules, and the licences | Right-click the collection in the sidebar |
| **Copy CSS @font-face** | The `@font-face` rules on the clipboard, with no files | Right-click a collection, a family or a selection |

**File → Export Collection…** is available while a collection is selected in the sidebar.

## Export a collection to a folder

1. Right-click the collection under **Collections** and choose **Export to Folder…**.
2. Pick the target folder in the system's folder dialog.
3. Watch the status line. It shows **Exporting fonts** with how many files are done.
4. Read the notice when the export ends. It says how many font files and licence files were copied, of which collection, and into which folder.

Details of what is copied:

- Each font file is copied once, even when several styles of the collection live in it.
- A licence file is a text, Markdown, HTML or PDF file beside the fonts whose name says licence, OFL, EULA or copying.
- When two files have the same name, the second gets a number added to its name.
- If a font of the collection is no longer in the library, the notice says how many fonts are missing.

Only one export runs at a time. The export commands are unavailable until the running one ends.

## Make a web font kit

1. Right-click the collection and choose **Export Web Font Kit…**.
2. Pick the target folder.
3. Read the notice. It says how many fonts were written as WOFF2 and that their `@font-face` rules are in `fonts.css`.

The folder then holds:

| File | Content |
|---|---|
| One `.woff2` file per font file | The font, converted to WOFF2 |
| `fonts.css` | One `@font-face` rule per font, naming its file by file name, so the rules work beside the files |
| Licence files | The licence files found beside the fonts. For a font in a folder with no licence file, FontCraft writes the licence text from the font itself to a text file named after the family, when the font states one |

For a variable font, the rule spans the font's axis ranges, such as a weight range, instead of listing each named instance.

Two kinds of file can't go into a kit. The notice lists each one as **Not exported** with the reason:

- a font collection file (`.ttc` or `.otc`), which WOFF2 can't hold
- a WOFF file, which FontCraft can't turn into WOFF2

## Copy the CSS only

Use this when the font files are already where your site serves them from.

1. Right-click a family, a selection of families or a collection.
2. Choose **Copy CSS @font-face**. FontCraft says **Copied the CSS @font-face rules**.
3. Paste the rules into your style sheet. Each rule names its font file by file name, so adjust the path in `url()` to where your files are.

To copy the rule of a single style, open the family's **Info** tab and choose **Copy CSS** under that style. The **Features** and **Variable** tabs have their own **Copy CSS** for the features you ticked and the axis values you set; see [Inspect glyphs, features and font details](/apps/fontcraft/inspect-glyphs-features-and-details/).

To copy only names, select the families and choose **Edit → Copy Family Name** (**Ctrl+Shift+C**, or **Cmd+Shift+C** on macOS).

## Print a specimen or save it as PDF

A specimen is a sheet that shows a family for review on paper or as a PDF to send.

1. Select the family. To print one style, pick it in the details pane first.
2. Choose **File → Print Specimen…**, or press **Ctrl+P** (**Cmd+P** on macOS). The **Print…** button under a style in the **Info** tab opens the same dialog for that style.
3. In the **Print Specimen** dialog, set the options under **Sheet**:

   | Option | Choices |
   |---|---|
   | **Styles** | **This style** or **Every style** |
   | **Paper** | **A4** or **Letter** |

4. Check the preview. The dialog shows the paper and the number of pages.
5. Choose the print button to send the pages to the printer you picked, or **Save as PDF** and choose where to save the file.

When no printer is found, the dialog says so, and **Save as PDF** still works. A notice confirms how many pages were sent or saved.

To print every glyph of a style instead, use the print row of the **Glyphs** tab.

## Related guides

- [Organize fonts with collections and tags](/apps/fontcraft/organize-with-collections-and-tags/)
- [Inspect glyphs, features and font details](/apps/fontcraft/inspect-glyphs-features-and-details/)
- [Preview and compare fonts](/apps/fontcraft/preview-and-compare-fonts/)
