---
title: Add a watermark
description: Stamp a word such as DRAFT across the pages of a PDF, set its size, angle, color and opacity, put it behind or on top of the page, and update or remove it.
sidebar:
  order: 13
type: guide
category: Edit pages
summary: Put a word such as DRAFT across every page, and change or remove it later.
cover: https://media.craft.wiki/pdfcraft/watermark-result-8bb632390a91.webp
parent: workflows
---

A watermark is text or a picture printed across a page, often a word such as DRAFT or CONFIDENTIAL. This guide adds a text watermark to every page, goes through the settings, and shows how to change or remove it.

## Add a text watermark

1. Choose **Edit a PDF** in the **All tools** panel.
2. Under **Add content**, click **Watermark**, then **Add watermark…**. The **Add Watermark** window opens.
3. Leave **Source** on **Text** and type the word in the **Text** box.
4. Check the preview at the bottom left. The arrows next to it step through the pages.
5. Press **OK**.

With the settings as they come, the word is gray, half transparent, turned 45 degrees, and sized to fill the page.

![The Add Watermark window with DRAFT typed in the Text box. Fit to page is ticked, the rotation is 45, the opacity is 50%, and Appear on top of page is selected. A small preview at the bottom left shows the word across page 3](https://media.craft.wiki/pdfcraft/watermark-dialog-6d9fc431457e.webp)

## Adjust the watermark

| Setting | What it does |
| --- | --- |
| **Fit to page** | Sizes the text to fill the page. Clear it to set **Size** yourself, in points. |
| **Colour** | The color of the text. It starts as gray. |
| **Rotation** | The angle, with the dial or the number box. 45 runs from the bottom left to the top right, and 0 is level. |
| **Opacity** | How solid the watermark is. 100% hides what is under it, and lower values let the page show through. |
| **Appear behind page**, **Appear on top of page** | Puts the watermark under the page content or over it. |
| **Horizontal offset from centre**, **Vertical offset from centre** | Moves the watermark away from the middle of the page, in points. |
| **All pages**, **Pages from … to …** | Which pages get the watermark. |
| **Subset** | **All pages in range**, **Even pages only** or **Odd pages only**. |

The line under the preview, such as **Applies to 6 pages**, confirms the page range. Clear **Preview** if you don't need the small picture.

![A page of the sample handbook with the word DRAFT in large pale gray letters running diagonally across it, over the text](https://media.craft.wiki/pdfcraft/watermark-result-8bb632390a91.webp)

## Use a picture instead of text

Set **Source** to **File**. A **File** box with a **Browse…** button appears, along with **Scale relative to target page**, which sets how large the picture is compared with the page and starts at 50%. Choose the file, then set the rotation, opacity and position in the same way as for text.

## Change or remove a watermark

Click **Watermark** in the **Edit a PDF** panel again:

- **Update watermark…** opens the window again, so you can change the text or the settings.
- **Remove watermark** takes it off every page.

**Ctrl+Z** (**⌘Z** on a Mac) also undoes the watermark you just added. Save the PDF to keep the change.

A watermark only marks the pages. It doesn't stop anyone from copying or editing the PDF. For that, see [Protect a PDF with a password](/apps/pdfcraft/protect-a-pdf-with-a-password/).

## Related guides

- [Add headers, footers and page numbers](/apps/pdfcraft/add-headers-footers-and-page-numbers/)
- [Protect a PDF with a password](/apps/pdfcraft/protect-a-pdf-with-a-password/)
- [Workflows](/apps/pdfcraft/workflows/#edit): backgrounds and the other tools under Edit a PDF.
