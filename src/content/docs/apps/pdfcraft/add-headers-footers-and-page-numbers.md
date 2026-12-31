---
title: Add headers, footers and page numbers
description: Put a title, page numbers and the date at the top or bottom of every page of a PDF, choose which pages get them, and update or remove them later.
sidebar:
  order: 12
type: guide
category: Edit pages
summary: Add a running title, page numbers and the date, then update or remove them.
cover: https://media.craft.wiki/pdfcraft/header-footer-dialog-28b4e3648abf.webp
parent: workflows
---

This guide adds a running title to the top of each page and a page number and date to the bottom. You will fill in the **Add Header and Footer** window, check the preview, apply it, and see how to change or remove the result later.

## Open the header and footer window

1. Choose **Edit a PDF** in the **All tools** panel.
2. Under **Add content**, click **Header and footer**, then **Add header & footer…**.

You can also press **Ctrl+K** (**⌘K** on a Mac) and type `header`.

## Fill in the boxes

The six boxes in the middle of the window are the three header positions (left, center, right) over the three footer positions.

1. Click a box and type its text. In the example, the left header box holds the document's title.
2. For a page number, click the box where it should go, type any words that come before it, such as `Page `, and press **Insert Page Number**. A placeholder such as `<<1>>` appears. PdfCraft replaces it with each page's number.
3. For the date, click a box and press **Insert Date**. The placeholder shows the date format, such as `<<m/d/yyyy>>`.
4. Look at the preview at the bottom left. The arrows next to **Preview: page 2 of 6** step through the pages.
5. Press **OK**.

![The Add Header and Footer window. The left header box holds "Harbor Lane Bakery staff handbook", the center footer box holds "Page" followed by a page number placeholder, and the right footer box holds a date placeholder. Below are the page number format, date format, page range options and a small preview of page 2](https://media.craft.wiki/pdfcraft/header-footer-dialog-28b4e3648abf.webp)

**Page number format** and **Date format** set how the numbers and dates are written.

| Setting | Choices |
| --- | --- |
| **Page number format** | `1`, `1 of n`, `1/n`, `Page 1`, `Page 1 of n` |
| **Date format** | `m/d/yyyy`, `mm/dd/yyyy`, `d/m/yyyy`, `yyyy-mm-dd`, `m/d/yy`, `mmmm d, yyyy`, `yyyy/mm/dd`, `yyyy/m/d`, `dd.mm.yyyy`, `d.m.yyyy`, `dd.mm.yy` |
| **Start page number** | The number the first page gets. Use it when the PDF is one part of a longer document. |

## Set the look and the pages

| Setting | What it does |
| --- | --- |
| **Font**, **Size** | **Helvetica**, **Times** or **Courier**, and the text size in points. The size starts at 8. |
| **Underline**, **Colour** | Underlines the text, and sets its color. |
| **Top margin**, **Bottom margin** | How far the header and footer sit from the top and bottom edges of the page. |
| **Left margin**, **Right margin** | How far the left and right boxes sit from the sides. |
| **Shrink the page content to make room for the header and footer** | Scales the page content down so the header and footer don't cover it. |
| **All pages**, **Pages from … to …** | Which pages get the header and footer. |
| **Subset** | **All pages in range**, **Even pages only** or **Odd pages only**. |

The margins use the unit set under **Units** in **Edit › Preferences…**. The line under the preview, such as **Applies to 6 pages**, confirms the page range.

![A page of the sample handbook shown whole. The handbook's title is printed in small type at the top left, "Page 2" at the bottom center and the date at the bottom right](https://media.craft.wiki/pdfcraft/header-footer-result-b265aa95dfbd.webp)

## Change or remove a header and footer

Click **Header and footer** in the **Edit a PDF** panel again. After you have added one, two more commands are available:

- **Update header & footer…** opens the window again, so you can change the text or the settings.
- **Remove header & footer** takes it off every page.

**Ctrl+Z** (**⌘Z** on a Mac) also undoes the header and footer you just added.

Save the PDF to keep the change.

## Related guides

- [Add a watermark](/apps/pdfcraft/add-a-watermark/)
- [Organize pages](/apps/pdfcraft/organize-pages/)
- [Workflows](/apps/pdfcraft/workflows/#edit): the other tools under Edit a PDF.
