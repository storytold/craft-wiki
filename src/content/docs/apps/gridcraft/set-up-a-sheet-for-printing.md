---
title: Set up a sheet for printing
description: Set margins, orientation, paper size, the print area, page breaks and a header before you print or make a PDF of a GridCraft sheet.
sidebar:
  order: 17
type: guide
category: Files and printing
summary: Margins, orientation, print area, page breaks and headers.
cover: https://media.craft.wiki/gridcraft/print-page-layout-553d8762fd3e.webp
parent: workflows
---

This guide gets a sheet ready for paper or PDF: you look at it as pages, choose the paper and margins, limit what is printed, and add a header. The steps to send it to a printer are in [Print](/apps/gridcraft/workflows/#print) on the Workflows page.

Page settings belong to one sheet. Set them on each sheet you want to print.

## See the sheet as pages

Choose **View › Page Layout**. The sheet is drawn on pages, with rulers along the top and left, the margins as white space, and the header at the top of each page.

![A list of orders in Page Layout view with the Page Layout tab open: the list sits on a landscape page under the centered header Quarterly orders, rulers run along the top and left, and the next page at the right reads Click to add data](https://media.craft.wiki/gridcraft/print-page-layout-553d8762fd3e.webp)

**View › Page Break Preview** shows the whole sheet with a line where each page ends. **View › Normal** goes back to the plain grid. The three buttons at the bottom right of the window, next to the zoom slider, switch between the same views.

## Set the paper, orientation and margins

On the **Page Layout** tab:

| Button | Choices |
| --- | --- |
| **Margins** | **Normal**, **Wide**, **Narrow**, or **Custom Margins…** to type your own |
| **Orientation** | **Portrait** or **Landscape** |
| **Size** | The paper size, such as **Letter**, **Legal**, **A4** or **A3** |

A wide list often fits on one page once you choose **Landscape**.

**Custom Margins…** opens **Page Setup**.

![The Page Setup dialog over a sheet in Page Layout view, with boxes for the left, right, top and bottom margins and the header and footer distances in inches, and under Page order the choices Down, then over and Over, then down beside a small diagram of four numbered pages](https://media.craft.wiki/gridcraft/print-page-setup-87491b5ad18e.webp)

| Setting | What it does |
| --- | --- |
| **Left margin (in)**, **Right margin (in)**, **Top margin (in)**, **Bottom margin (in)** | The white space at each edge of the page, in inches |
| **Header (in)**, **Footer (in)** | How far the header and footer are from the top and bottom edge |
| **Page order** | For a sheet that is both too wide and too long for one page: **Down, then over** prints the pages of the first columns first, **Over, then down** prints the pages of the first rows first |

The **Print Titles** button on the **Page Layout** tab opens the same dialog.

## Print only part of the sheet

1. Select the cells to print.
2. Choose **Page Layout › Print Area › Set Print Area**.

Only those cells are printed, until you choose **Page Layout › Print Area › Clear Print Area**.

## Choose where a new page starts

1. Click the cell where the next page should start.
2. Choose **Page Layout › Breaks › Insert Page Break**.

**Remove Page Break** takes out the break at the active cell, and **Reset All Page Breaks** removes every break you added. Check the result in **View › Page Break Preview**.

## Print gridlines and headings

The **Page Layout** tab has two pairs of check boxes, under **Gridlines** and **Headings**. **View** shows or hides them on screen. **Print** puts the gridlines, or the row numbers and column letters, on paper. Both **Print** boxes start cleared.

## Add a header or footer

Choose **Insert › Header & Footer**. GridCraft switches to Page Layout view, where you type the header and footer on the page itself.

## Print or make a PDF

- **File › Print** (**Ctrl+P**, or **⌘P** on a Mac) shows a preview of the pages. Select **Fit Sheet on One Page** there to shrink the sheet onto a single page. See [Print](/apps/gridcraft/workflows/#print).
- **File › Export › Create PDF** saves the sheet as a PDF with the same page layout.

## Related guides

- [Format cells and numbers](/apps/gridcraft/format-cells-and-numbers/)
- [Import and export CSV files](/apps/gridcraft/import-and-export-csv/)
- [Printing doesn't work as I expect](/apps/gridcraft/troubleshooting/#printing-doesnt-work-as-i-expect)
