---
title: Inspect glyphs, features and font details
description: Use the details pane's Test, Features, Glyphs, Variable and Info tabs to try a font on text, switch OpenType features, find and copy glyphs, set variable axes and read what the font files say.
sidebar:
  order: 14
type: guide
category: Preview and inspect
summary: Try text, OpenType features, glyphs and variable axes, and read a font's facts.
parent: workflows
---

This page shows how to examine one family in the details pane: test it on text, turn OpenType features on, browse and copy its glyphs, move the axes of a variable font, and read the facts in its files.

## Open the details pane

1. Click a family in **Library**. The details pane opens beside the list with the family's name in its own face, its activation switch, and its collections and tags.
2. Pick a tab. **Ctrl+Tab** and **Ctrl+Shift+Tab** step through the tabs while the keyboard focus is in the pane.

| Tab | Shows | When it appears |
|---|---|---|
| **Styles** | Every style in its own face, with a switch to activate it | Always |
| **Test** | The font on text, as a waterfall of sizes or as a paragraph you type | When the family has a style to preview |
| **Features** | The OpenType features of the style, each with a tick box | When the style has features to turn on |
| **Glyphs** | Every character and glyph of the style | When the family has a style |
| **Variable** | The axes of a variable style as sliders | When the family has a variable style |
| **Info** | The facts in the font files and the integrity check | Always |

A tab that does not apply to a family is left out, not shown disabled.


The preview tabs share one **Style** choice, the features ticked in **Features** and the axis values set in **Variable**. A style you pick in one tab is the style the others show, so each tab shows the same in-between style of a variable font.

## Test a font on text

The **Test** tab has two layouts.

| Layout | Shows |
|---|---|
| **Waterfall** | The sample text from the sample bar, one line per size, from 8 pt up to 120 pt |
| **Text** | A paragraph you type, set in the font and wrapped to the tab. It has its own **Size** (8 to 120 pt) and **Alignment** |

1. Choose the **Style** to test.
2. Choose **Waterfall** or **Text**.
3. In **Text**, type in the paragraph. The paragraph is the same for every family, so you can step through families and read the same words in each. **Reset Text** goes back to the family's sample sentence.
4. Turn on **Show default below** to repeat each line under itself in muted ink without the features and axis values you set. This makes the effect of a feature or an axis easy to see.

## Try OpenType features

1. Open the **Features** tab. It says how many features the style has and lists them in groups such as **Ligatures & contextual**, **Numerals**, **Capitals & case** and **Stylistic sets & variants**.
2. Click a row to select a feature. The tab explains what the feature does and what to use it for, and shows a sample **Without** and **With** it.
3. Tick the feature's box in the **On** column to turn it on. The sample at the top of the tab shows the text with every ticked feature.
4. Under **Sample**, choose **Feature sample** to see a text the selected feature changes, or **Your text** to use your own.

Features that a font turns on by itself are marked **On by default**. **Reset to defaults** puts every tick back.

The bar at the end of the tab shows the CSS for the ticked features. Choose **Copy CSS** to put it on the clipboard.

## Find and copy glyphs

1. Open the **Glyphs** tab and choose the **Style**.
2. Type in **Find a glyph**. You can search by the character itself, by a code point such as `U+0026`, or by a glyph name.
3. To limit the grid to one Unicode block, pick it under **Block**. **All blocks** shows everything, under a heading per block. The tab says how many glyphs it is displaying.
4. Use the slider beside the search field to change the size of the cells.
5. Click a cell. The card above the grid shows the glyph large with its code point, its Unicode name, the glyph name in the font and its position.

Glyphs that no character maps to are listed as **Extra glyphs**.

To copy from a cell:

| Action | Result |
|---|---|
| Double-click a cell, or press **Enter** on it | Copies the character |
| **Copy** on the card, or right-click a cell | Offers **Copy Character**, **Copy Code Point**, **Copy HTML Entity** and **Copy Glyph Name** |

An extra glyph has no character of its own, so it can't be copied as text.

### Print the glyphs

1. In the print row at the top of the **Glyphs** tab, set **Print all glyphs at** to a size from 6 to 48 pt.
2. Choose **Print…** to open the **Print Glyphs** dialog, which previews the pages, or **Save as PDF…** to save the sheet without the dialog.

## Set the axes of a variable font

1. Open the **Variable** tab. It says how many axes the family has.
2. Pick one of the family's variable styles in the **Style** menu. Every axis moves to that style's values, and the other preview tabs show the style too.
3. Drag the sliders under **Axes**. Once an axis moves off the style's values, the menu reads **Custom**.
4. Compare the two samples marked **Default** and **Current**. Choose **Sample text** or **Your text** for what they show.
5. The bar at the end shows the CSS for the axis values. Choose **Copy CSS** to copy it, and **Reset to defaults** to put the axes back.

## Read the font's facts

The **Info** tab starts with a **Family** section. Facts with no value are left out.

| Fact | Meaning |
|---|---|
| **Format** | The file formats of the family's fonts |
| **Designer**, **Foundry**, **Version** | As the font files state them |
| **Category**, **Main script**, **Scripts** | How FontCraft classifies the family and which scripts it covers |
| **Colour** | The colour tables found: COLR with its version and palettes, bitmap sbix or CBDT, or SVG, which is not shown |
| **Added** | When the family came into the library |
| **Looks** | The automatic tags, such as Serif or Condensed |

Below it, each style has its own facts: **PostScript name**, **Version**, **Format**, **File**, **File size**, **Integrity** and **Technical notes**. **Integrity** reads **No problems found** or names what the check found. The buttons under a style are **Copy PostScript Name**, **Copy CSS**, which copies that style's `@font-face` rule, and **Print…**, which opens the **Print Specimen** dialog.

A style that is in the library in more than one file also lists its **Copies**. See [Find duplicates and fix font problems](/apps/fontcraft/find-duplicates-and-fix-problems/).

## Related guides

- [Preview and compare fonts](/apps/fontcraft/preview-and-compare-fonts/)
- [Activate and deactivate fonts](/apps/fontcraft/activate-and-deactivate-fonts/)
- [Export and share a collection](/apps/fontcraft/export-and-share-a-collection/)
