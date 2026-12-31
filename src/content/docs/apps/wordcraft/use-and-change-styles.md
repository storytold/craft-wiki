---
title: Use and change styles
description: Apply styles from the gallery and the Styles pane, create a style from formatted text, change a style everywhere at once, and find out why text looks the way it does.
sidebar:
  order: 10
type: guide
category: Format and layout
summary: Apply, create and change styles in the Styles pane.
cover: https://media.craft.wiki/wordcraft/guide-styles-pane-6ef947c7de23.webp
parent: workflows
---

A style is a named set of formatting, such as **Heading 1** or **Quote**. In this guide you apply styles, make a style of your own from a paragraph you have formatted, change a style so that every paragraph using it follows, and use the Style Inspector to see where a paragraph's look comes from. To try the steps, open the **Studio handbook** template from the **File** tab's start page.

## Apply a style

1. Click in the paragraph. For a style that formats only some words, select the words.
2. On the **Home** tab, click a style in the **Styles** gallery. The arrows at the right of the gallery show its other rows.

The gallery shows a few styles. The **Styles** pane lists the rest:

1. Click the small button in the corner of the **Styles** group, or press **Ctrl+Alt+Shift+S** (**⌥⇧⌘S** on a Mac). The pane opens at the right of the window.
2. Click a style in the list to apply it.

At the top, **Current style** names the style of the paragraph the cursor is in. In the list, **¶** marks a style that formats a whole paragraph and **a** marks one that formats characters.

![The Styles pane open at the right of the Studio handbook sample. The cursor is in a bold, dark blue quotation, the pane reads Current style: Pull quote, and under the New Style, Update to Match, Clear, Manage Styles and Style Inspector buttons is the list of styles from Book Title to Heading 9](https://media.craft.wiki/wordcraft/guide-styles-pane-6ef947c7de23.webp)

**Clear** in the pane does the same as **Clear All Formatting** on the **Home** tab.

Headings have shortcuts: **Ctrl+Alt+1**, **2** and **3** (**⌥⌘1**, **2** and **3** on a Mac) apply **Heading 1** to **Heading 3**, and **Ctrl+Shift+N** (**⇧⌘N**) applies **Normal**. The rest are in [Keyboard shortcuts](/apps/wordcraft/keyboard-shortcuts/#styles-and-headings).

## Create a style from formatted text

1. Format a paragraph the way you want the style to look: font, size, color, spacing.
2. Keep the cursor in that paragraph and click **New Style…** in the Styles pane.
3. In **Create New Style**, type a **Name**. **Style based on** names the style yours starts from. Text that your style does not set follows that style.
4. Click **OK**.

The new style takes the formatting of the current paragraph, and it appears in the pane's list. Apply it to other paragraphs like any other style.

## Change a style

Changing a style updates every paragraph that uses it, in one step. There are two ways.

**By example.** Reformat one paragraph that uses the style, keep the cursor in it and click **Update to Match** in the Styles pane. The style takes on the paragraph's formatting.

**In a dialog.**

1. In the Styles pane, right-click the style and choose **Modify…**. The **…** button that appears on the row when you point at it opens the same menu.
2. On the **Font** tab, set the **Font**, **Size**, **Color**, **Bold** and **Italic**.
3. On the **Paragraph** tab, set the **Alignment**, the **Left**, **Right** and **First line** indents, and the space **Before** and **After**.
4. Click **OK**.

![The Modify Style dialog for Heading 1, with a Name box, Font and Paragraph tabs, Font, Size and Color boxes, Bold and Italic check boxes, and a check box labeled New documents based on this template](https://media.craft.wiki/wordcraft/guide-styles-modify-0ae653901562.webp)

The menu on a style's row has three commands:

| Command | What it does |
|---|---|
| **Modify…** | Opens **Modify Style** for that style. |
| **Update to Match Selection** | Gives the style the formatting of the selected text. |
| **Delete** | Removes a style you created. Built-in styles can't be deleted. |

**New documents based on this template** in the dialog also saves the change for new documents. [Set up your default new document](/apps/wordcraft/default-new-document/) explains that option.

## Choose which styles are listed

Click **Manage Styles…** in the Styles pane. The dialog lists the document's styles, with a preview and a description of the selected one, such as its font, size and the style it is based on.

| Option | What it does |
|---|---|
| **Sort order** | Changes the order of the list. |
| **Show in the Styles gallery** | Puts the selected style in the gallery on the **Home** tab, or takes it out. |
| **Hide from style lists** | Hides the selected style from style lists. |
| **New Style…**, **Modify…**, **Delete** | The same commands as in the Styles pane. |

## Find out why text looks the way it does

Text gets its look from its paragraph style, from a character style, and from formatting applied directly on top, such as bold from the **Home** tab. The Style Inspector shows each of these separately.

1. Click in the text.
2. Click **Style Inspector** in the Styles pane, or press **Shift+F1**.

The pane has a **Paragraph** part and a **Characters** part. Each shows the **Style** and any **Direct formatting**. The button beside each line removes that one layer, and **Clear All** removes them all. Use it when a paragraph does not follow its style: direct formatting is usually the reason.

## Related guides

- [Add a table of contents](/apps/wordcraft/add-a-table-of-contents/): built from the heading styles.
- [Set up pages, headers and footers](/apps/wordcraft/set-up-pages-headers-and-footers/)
- [Set up your default new document](/apps/wordcraft/default-new-document/): keep your styles for every new document.
- [Workflows](/apps/wordcraft/workflows/#format-with-styles): themes and style sets on the **Design** tab.
