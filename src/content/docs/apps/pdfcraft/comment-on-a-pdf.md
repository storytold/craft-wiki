---
title: Comment on a PDF
description: Add sticky notes and highlights to a PDF, write a note on a highlight, reply to comments, tick them off and set their status in the Comments panel.
sidebar:
  order: 11
type: guide
category: Read and review
summary: Add notes and highlights, then reply, tick off and filter them in the Comments panel.
cover: https://media.craft.wiki/pdfcraft/comments-panel-635190f11ed5.webp
parent: workflows
---

This guide walks through a review: you add a sticky note and a highlight, write a note on the highlight, then work through the comments in the **Comments** panel by replying, ticking them off and setting a status. Comments sit on top of the page and don't change its content.

## Open the comment tools

Choose **Add comments** in the **All tools** panel. The panel lists the tools in three groups.

| Group | Tools |
| --- | --- |
| **Markup** | **Sticky note**, **Highlight text**, **Underline**, **Strikethrough**, **Squiggly underline**, **Text box** |
| **Drawing** | **Draw freehand**, **Rectangle**, **Oval**, **Line**, **Arrow** |
| **Review** | **Comment list**, **Flatten comments** |

Each tool has a **Ready** badge. A tool with a milestone badge instead, such as **M5**, isn't finished in this release.

The small toolbar beside the page also has the sticky note, highlight and freehand tools. While a comment tool is selected, the toolbar grows a **Keep tool selected** pin, which keeps the tool on for several comments in a row, and a swatch that sets the color.

## Add a sticky note

1. Choose **Sticky note**.
2. Click the page where the note belongs. A box opens with your name and a text field.
3. Type the note.
4. Press **Post**. A note icon stays on the page, and the note joins the Comments panel.

![The Add comments tools on the left of a sample handbook page. A Sticky note box is open on the page with the author Reviewer, a typed note about checking the float amount, and Post and Cancel buttons](https://media.craft.wiki/pdfcraft/comments-sticky-note-230895d8cfde.webp)

The name on your comments comes from **Name on new comments** in **Edit › Preferences…**. Set it before you start a review.

## Highlight text

1. With the **Select** tool, the arrow at the top of the small toolbar, drag across the words.
2. Choose **Highlight text**. The words are marked in yellow.
3. The highlight opens in the Comments panel with an empty text field. Type a note and press **Save**, or press **Cancel** to leave the highlight without one.

**Underline**, **Strikethrough** and **Squiggly underline** mark the selected text in the same way.

## Review comments in the Comments panel

Open the panel with the **Comments** button at the top of the column on the right edge, or press **Ctrl+M** (**⌘M** on a Mac). Comments are grouped by page, and the number next to the title counts them.

1. Click a comment to select it. PdfCraft selects its mark on the page as well.
2. To answer, type in **Add a reply** and press **Post**. The reply is listed under the comment.
3. To tick a comment off, click **Mark with checkmark**, the tick at the top right of the comment.
4. For anything else, open the comment's menu (**⋯**).

![The Comments panel with two comments on page 2. The first is a highlight on the words "deck oven" with the note "Name the oven model here", a reply under it and its checkmark ticked. The second is a sticky note about the float amount. The highlight and the note icon show on the page](https://media.craft.wiki/pdfcraft/comments-panel-635190f11ed5.webp)

### The comment menu

| Command | What it does |
| --- | --- |
| **Edit** | Changes the comment's text. |
| **Set status** | Sets **Accepted**, **Rejected**, **Cancelled** or **Completed**, or **None** to clear it. |
| **Delete** | Removes the comment and its mark. |
| **Mark with checkmark** | Ticks the comment, the same as the tick button. |
| **Copy text**, **Copy comment** | Copy the note's text, or the whole comment. Paste a copied comment with **Edit › Paste comments**. |
| **Properties…** | Opens the comment's appearance settings. **Make Current Properties Default** uses them for new comments of that kind. |

### Sort, filter and hide

The **⋯** button next to the panel's title arranges the list by **Page**, **Author**, **Date**, **Type** or **Color**, and has **Collapse all pages** and **Expand all pages**. The same menu holds:

- **Hide all comments**, which hides every comment on the pages without deleting it.
- **Create PDF comment summary…**, **Export all to data file…** and **Import comments…**, for passing comments to someone else.
- **Flatten comments**, which makes the comments part of the page so they can no longer be changed.

The filter button next to it narrows the list by **Type**, **Author**, **Status**, **Color** or **Checkmark**.

## Keep your comments

Comments are saved in the PDF. Press **Ctrl+S** (**⌘S** on a Mac) to save. A dot next to the file's name in its tab means there are unsaved changes.

To undo the last comment or change, press **Ctrl+Z**.

## Related guides

- [Find text and move around a PDF](/apps/pdfcraft/find-text-and-move-around/)
- [Redact text from a PDF](/apps/pdfcraft/redact-text/)
- [Workflows](/apps/pdfcraft/workflows/#comment): an overview of the comment tools.
