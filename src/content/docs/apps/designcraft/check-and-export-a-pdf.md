---
title: Check and export a PDF
description: Find and fix problems with the DesignCraft Preflight panel, then export a PDF with the right preset, marks and bleed.
sidebar:
  order: 16
type: guide
category: Check and export
summary: Fix what Preflight finds, then export a PDF with the right preset, marks and bleed.
cover: https://media.craft.wiki/designcraft/preflight-567615e9a30c.webp
parent: workflows
---

Before a document goes to a printer or a reader, check it. DesignCraft looks for problems as you work and lists them in the **Preflight** panel. This page shows how to read that list, fix the two most common problems, and export a PDF.

Shortcuts on this page use **Ctrl**. On a Mac, use **⌘** in place of **Ctrl**, and **Option** in place of **Alt**.

## Read the status bar

The status bar at the bottom of the window always shows the state of the document.

- A green light and **No errors** mean Preflight found nothing that stops an export from being complete.
- A red light and a count, such as **1 error**, mean something needs your attention.

Click the count and choose **Preflight Panel…** to open the panel. It is also at **Window › Output › Preflight**.

## Read the Preflight panel

The top line of the panel counts the errors and the warnings. Below it, each problem has its own line with the page it is on.

![A newsletter spread with the Preflight panel open at the bottom right. The panel reads 1 errors, 1 warnings, then Overset text: 93 characters on page 4 and spring-cover.png: effective 88 ppi, under 150, on page 3. The status bar shows a red light and 1 error](https://media.craft.wiki/designcraft/preflight-567615e9a30c.webp)

- An **error** is marked with a round symbol. Errors mean the export would be missing something or look wrong, such as text that doesn't fit its frame.
- A **warning** is marked with a triangle. Warnings are worth a look but may be fine for your job, such as a picture with a low resolution in a document for the screen.

Click a line to go to the page and select the object. The other checks Preflight makes are listed in [Workflows](/apps/designcraft/workflows/#check-before-you-print).

## Fix overset text

`Overset text: 93 characters` means a story has 93 characters more than its frames can show. That text would be missing from the PDF.

1. Click the line in the **Preflight** panel. DesignCraft goes to the page and selects the frame, which has a red **+** in its out port.
2. Give the text room: make the frame larger, thread it into another frame, or cut the text.

The line disappears from the panel as soon as the text fits. See [Thread text across frames](/apps/designcraft/thread-text-across-frames/).

## Fix a low-resolution picture

`spring-cover.png: effective 88 ppi (< 150)` means the picture has been scaled up until it has only 88 pixels per inch on the page. Preflight warns below 150 ppi.

1. Click the line to select the picture.
2. Make the picture smaller on the page, or place a version of the file with more pixels.

See [Place and fit pictures](/apps/designcraft/place-and-fit-pictures/#check-the-resolution).

## Export the PDF

1. Choose **File › Export PDF…**. The **Export PDF** dialog opens.
2. Pick a **Preset** for the job. The presets are compared in [Workflows](/apps/designcraft/workflows/#export-a-pdf).
3. Leave **Page Range** at `all`, or type the pages you want, such as `1-3,5`.
4. Change any other setting you need. The table below lists the sections.
5. Click **OK**, then choose where to save the file.

![The Export PDF dialog over the spread. Its General section has Preset set to Desktop Printing, Page Range all and a Spreads checkbox. The Compression section below starts with Color Images: Downsampling Bicubic, Resolution 300 ppi, For images above 450 ppi, Compression Automatic and Image Quality Maximum, followed by Grayscale Images](https://media.craft.wiki/designcraft/export-pdf-2e92ac501b1f.webp)

The dialog is one list of sections. Scroll down to reach the later ones.

| Section | Settings |
| --- | --- |
| **General** | **Preset**, **Page Range**, and **Spreads**, which puts facing pages side by side on one PDF page. |
| **Compression** | For **Color Images**, **Grayscale Images** and **Monochrome Images**: **Downsampling**, **Resolution (ppi)** and **For images above (ppi)**. Color and grayscale images also have **Compression** and **Image Quality**. |
| **Marks and Bleeds** | **Include document bleed**, **Crop Marks**, **Bleed Marks** and **Page Information**, with the **Weight** and **Offset** of the marks. |
| **Output** | **Color Conversion** and its **Destination**. |
| **Advanced** | **Standard**, for a PDF/X or PDF/A file. |
| **Transparency Flattener** | A flattener **Preset**, and **Tagged PDF**. |

Downsampling lowers the resolution of pictures that have more pixels than the job needs. With the settings in the picture, a color picture above 450 ppi is brought down to 300 ppi, and pictures below that are left alone.

## Settings for a print shop

A print shop usually wants bleed and crop marks, and often a PDF standard. Ask the shop what it needs, then:

1. Make sure the document has a bleed. Set it in **File › Document Setup…** under **Bleed and Slug**, and extend any picture or color that touches the page edge out to the bleed line.
2. In **Export PDF**, pick the preset the shop asks for.
3. Under **Marks and Bleeds**, check that **Include document bleed** and **Crop Marks** are on.
4. Under **Advanced**, check that **Standard** matches what the shop asked for.

Before you export, **View › Overprint Preview** (**Ctrl+Alt+Shift+Y**) and **View › Separations Preview** show the page as its inks will print.

To send the layout itself instead of a PDF, use **File › Package…** (**Ctrl+Alt+Shift+P**), which copies the document, its linked pictures and its fonts into one folder.

## Related guides

- [Set up a document](/apps/designcraft/set-up-a-document/)
- [Thread text across frames](/apps/designcraft/thread-text-across-frames/)
- [Place and fit pictures](/apps/designcraft/place-and-fit-pictures/)
- [Workflows](/apps/designcraft/workflows/#other-exports)
