---
title: Format text with styles
description: Make, apply and edit paragraph and character styles in DesignCraft so headings and body text stay consistent.
sidebar:
  order: 13
type: guide
category: Text and tables
summary: Make, apply and edit paragraph and character styles.
cover: https://media.craft.wiki/designcraft/paragraph-styles-f37daceae7c5.webp
parent: workflows
---

A style is a named set of formatting. Apply a style to text, and the text takes the style's font, size, spacing and so on. Change the style later, and all the text that uses it changes with it. This page shows how to apply paragraph styles, make and edit them, and use character styles for words inside a paragraph.

Shortcuts on this page use **Ctrl**. On a Mac, use **⌘** in place of **Ctrl**, and **Option** in place of **Alt**.

## Paragraph styles and character styles

| Kind | Applies to | Use it for |
| --- | --- | --- |
| Paragraph style | Whole paragraphs | Headlines, subheads, body text, captions |
| Character style | The characters you select | A bold name, an italic title, a colored word |

Every document starts with one paragraph style, **[Basic Paragraph]**. Text you type uses it until you apply another.

## Apply a paragraph style

1. Choose the **Type Tool** (**T**) and click in the paragraph. To style several paragraphs, drag across them.
2. Open the **Paragraph Styles** panel with **Type › Paragraph Styles** (**Ctrl+F11**). In the default workspace it opens as a floating panel that it shares with **Character Styles**.
3. Click a style name. The paragraph changes, and the panel shows the style of the paragraph the cursor is in at its top and outlines it in the list.

The **Properties** panel does the same job without another panel. While you edit text, its **Text Style** section has **Paragraph Styles** and **Character Styles** buttons and a list of styles below them. Pick a style from the list to apply it.

![A two-page spread of a newsletter with the cursor in the bold subhead The fish market. The Paragraph Styles panel at the bottom right lists Basic Paragraph, Body, Subhead, Headline and Deck, with Subhead outlined. The Properties panel above it shows Text Style set to Subhead and the character settings Source Serif 4, Bold, 13 pt on 16 pt leading](https://media.craft.wiki/designcraft/paragraph-styles-f37daceae7c5.webp)

**Edit › Quick Apply…** (**Ctrl+Return**) is the fastest way when you know the name: type a few letters of the style and press **Enter**.

## Make a paragraph style

1. Click in a paragraph with the **Type Tool**.
2. In the **Paragraph Styles** panel, click **+** at the bottom. DesignCraft adds a style with a name such as **Paragraph Style 1** and applies it to the paragraph.
3. Double-click the new style in the panel. **Paragraph Style Options** opens.
4. Type a name under **Style Name**, set the formatting in the sections on the left, and click **OK**.

## Edit a paragraph style

1. Double-click the style in the **Paragraph Styles** panel.
2. Click a section in the list on the left and change its settings.
3. Turn on **Preview** to watch the text change as you work.
4. Click **OK**. Every paragraph with that style updates.

![The Paragraph Style Options dialog for the style Subhead. The list on the left runs from General and Basic Character Formats to Export Tagging. The General section shows Style Name Subhead, Based On set to No Paragraph Style, Next Style set to Body, a Shortcut field, and Style Settings that read Space after 3 pt, Space before 10 pt, Font style Bold, Leading 16 and Size 13 pt](https://media.craft.wiki/designcraft/paragraph-style-options-7cb28a0ae0c5.webp)

The **General** section has these settings:

| Setting | What it does |
| --- | --- |
| **Style Name** | The name in the panel. |
| **Based On** | A style this one takes its formatting from. A change to that style carries over to this one, except for what this style sets itself. |
| **Next Style** | The style of the paragraph that follows when you press **Enter**. A subhead can hand over to body text this way. |
| **Shortcut** | A key combination that applies the style. |
| **Reset To Base** | Removes what this style sets itself, so it matches its **Based On** style. |
| **Style Settings** | A summary of what the style sets. |

The other sections hold the formatting:

| Section | What it holds |
| --- | --- |
| **Basic Character Formats** and **Advanced Character Formats** | The font, size, leading and other character settings. |
| **Indents and Spacing** | Alignment, indents, and the space before and after the paragraph. |
| **Tabs** | Tab stops. |
| **Paragraph Rules**, **Paragraph Border** and **Paragraph Shading** | Lines, a border or a tint with the paragraph. |
| **Keep Options** | Which lines and paragraphs stay together at a column or page break. |
| **Hyphenation** and **Justification** | How lines break and how justified text is spaced. |
| **Span Columns** | A paragraph that runs across the columns of its frame. |
| **Drop Caps and Nested Styles** | A large first letter, and character styles applied by rule inside the paragraph. |
| **GREP Style** | A character style applied to text that matches a pattern. |
| **Bullets and Numbering** | List bullets and numbers. |
| **Character Color**, **OpenType Features**, **Underline Options** and **Strikethrough Options** | The color of the text and its finer type settings. |
| **Export Tagging** | The tags the style gets in exported files. |

## Clear formatting that doesn't match the style

Formatting you add by hand on top of a style, such as a different size on one paragraph, is called an override. To remove the overrides and go back to the style, hold **Alt** and click the style name in the **Paragraph Styles** panel.

## Use a character style

A character style changes only what it sets, such as the font style or the color, and leaves the rest to the paragraph style.

1. Select the words with the **Type Tool**.
2. Open **Type › Character Styles** (**Ctrl+Shift+F11**), or click **Character Styles** in the **Text Style** section of the **Properties** panel.
3. Click the style.

In the picture above, the words *market hall* in the second section use a character style that sets bold italic. The paragraph around them still uses the body style, so a change to the body style's size changes those words too.

## Related guides

- [Thread text across frames](/apps/designcraft/thread-text-across-frames/)
- [Add a table](/apps/designcraft/add-a-table/)
- [Use parent pages](/apps/designcraft/use-parent-pages/)
- [Workflows](/apps/designcraft/workflows/#format-with-styles)
