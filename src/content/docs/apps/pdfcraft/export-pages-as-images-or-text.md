---
title: Export pages as images or text
description: Save the pages of a PDF as PNG, JPEG or TIFF pictures at a chosen resolution, save every picture inside the PDF, or save its text as a plain text file.
sidebar:
  order: 17
type: guide
category: Convert and compress
summary: Turn pages into PNG, JPEG or TIFF files, pull out the pictures, or save the text.
cover: https://media.craft.wiki/pdfcraft/export-image-dialog-0ce46165d1bf.webp
parent: workflows
---

This guide covers three exports that leave the PDF as it is and write new files: a picture of each page, the pictures that are inside the document, and the document's text. They are under **Export a PDF** in the **All tools** panel and under **File › Export**.

## What Export a PDF offers

| Item in the panel | Writes |
| --- | --- |
| **Microsoft Word (.docx)** | A Word document |
| **Presentation (.pptx)** | A PowerPoint presentation |
| **Image (PNG)** | One picture per page: PNG, JPEG or TIFF |
| **Export all images** | Every picture that is inside the PDF |
| **HTML web page** | A web page |
| **Rich Text Format (.rtf)** | An RTF document |
| **Text (plain)** | A plain text file |

Items with a milestone badge instead of **Ready**, such as **Spreadsheet (.xlsx)** and **PostScript / EPS**, are not finished in this release. For the limits of the Word export, see [Convert](/apps/pdfcraft/workflows/#convert).

## Save each page as a picture

1. Choose **Export a PDF**, then **Image (PNG)**, or **File › Export › Export to image…**. The **Export to Image** window opens.
2. Choose the **Resolution**: 72, 96, 150, 300 or 600 pixels per inch. It starts at 150.
3. Choose the **Format**: **PNG**, **JPEG** or **TIFF**. For JPEG, a **Quality** slider appears. It starts at 85.
4. Under **Pages**, keep **All pages** or set **Pages from … to …**. **Subset** can limit the range to even or odd pages.
5. Press **Export** and choose the folder for the files.

PdfCraft writes one file per page, named after the document.

![The Export to Image window with the resolution at 150 pixels/inch, the format set to JPEG, a Quality slider at 85, All pages selected and the note "One JPEG file per page, named after the document". The Export a PDF panel on the left lists the export formats](https://media.craft.wiki/pdfcraft/export-image-dialog-0ce46165d1bf.webp)

| For | Use |
| --- | --- |
| A picture for a web page or a message | **PNG** or **JPEG** at 96 or 150 pixels per inch |
| Pages that are mostly text or line drawings | **PNG**, which keeps edges sharp |
| Pages that are mostly photographs | **JPEG**, which makes smaller files. Lower the quality for smaller files still. |
| Printing | 300 pixels per inch or more |

The size of each picture in pixels is the page size in inches times the resolution. A US Letter page at 150 pixels per inch is 1275 by 1650 pixels.

## Save the pictures inside a PDF

**Export all images** saves the pictures that are placed on the pages, not the pages themselves.

1. Choose **Export a PDF › Export all images**, or **File › Export › Export all images…**.
2. To leave out small pictures such as icons and rules, choose a size under **Exclude images smaller than**. It starts at **No limit**.
3. Choose the pages, then press **Export** and choose the folder for the files.

Each picture is saved once, named after the document and its page. JPEG pictures are saved unchanged, and all others are saved as PNG.

## Save the text

1. Choose **Export a PDF › Text (plain)**, or **File › Export › Export to text…**.
2. Choose the pages, then press **Export** and choose where to save.

The file holds the text in reading order, without fonts, pictures or layout. Pages are separated by form feed characters. A scanned page has no text to export until you [recognize it](/apps/pdfcraft/workflows/#recognize-scanned-text).

## Related guides

- [Make a PDF smaller](/apps/pdfcraft/make-a-pdf-smaller/)
- [Find text and move around a PDF](/apps/pdfcraft/find-text-and-move-around/)
- [Workflows](/apps/pdfcraft/workflows/#convert): Word, PowerPoint, HTML and RTF.
