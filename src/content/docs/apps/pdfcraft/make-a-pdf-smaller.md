---
title: Make a PDF smaller
description: See what takes up the space in a PDF, make a smaller copy with Reduce file size, and choose exactly what to shrink or discard with the PDF Optimizer.
sidebar:
  order: 16
type: guide
category: Convert and compress
summary: Audit what fills the file, then reduce it in one step or tune the optimizer.
cover: https://media.craft.wiki/pdfcraft/space-audit-1c30e182c692.webp
parent: workflows
---

Large PDFs are usually large because of their pictures. This guide first checks what fills the file, then makes a smaller copy in one step, and then goes through the **PDF Optimizer** for when you want to choose what is shrunk or thrown away. All three are under **Compress a PDF** in the **All tools** panel.

Both ways of compressing write a new file. The PDF you have open is not changed.

## See what takes up the space

1. Choose **Compress a PDF**, then **Audit space usage**.
2. The **Space Audit** window lists the kinds of content in the file with the bytes each one uses and its share of the total.
3. Press **OK** to close it.

![The Space Audit window over a sample handbook. A table lists Content Streams, Bookmarks and Document Overhead with their bytes and percentages, and a Total row. The Compress a PDF panel on the left lists Reduce file size, Advanced optimization and Audit space usage](https://media.craft.wiki/pdfcraft/space-audit-1c30e182c692.webp)

The rows depend on what the document holds. The sample file has only text, so most of it is **Content Streams**, the instructions that draw each page. The same table is on the **Space Audit** tab of **File › Document properties…**.

Compressing gains the most on files with large pictures. For a file with few pictures, look at the **Discard** options of the optimizer instead.

## Reduce the file size in one step

1. Choose **Compress a PDF › Reduce file size**, or **File › Reduce file size…**.
2. PdfCraft asks where to save the smaller copy. Choose a name and a folder.

Reduce file size uses fixed settings. Color and grayscale pictures above 225 ppi are downsampled to 150 ppi and stored as medium-quality JPEG, black-and-white pictures above 450 ppi are brought down to 300 ppi, embedded page thumbnails are dropped, and identical or unused objects are merged or removed.

## Choose what to shrink

1. Choose **Compress a PDF › Advanced optimization**, or **File › Optimize PDF…**. The **PDF Optimizer** window opens.
2. Pick a starting point under **Settings**: **Standard**, which matches Reduce file size, **Mobile**, which makes pictures smaller still, or **Custom**.
3. Go through the four tabs described below.
4. Press **OK**, then choose where to save the optimized copy.

**Compatibility** sets the PDF version of the copy: **Retain existing**, or **PDF 1.4** to **PDF 2.0**.

| Tab | What it holds |
| --- | --- |
| **Images** | **Merge image fragments**, then one group each for **Color Images**, **Grayscale Images** and **Monochrome Images**. Each group has a downsampling switch, the target **Resolution (ppi)**, the **For images above (ppi)** limit, and the **Compression**. Color and grayscale pictures also have a **Quality**. |
| **Discard Objects** | Switches to discard links, actions and JavaScript, alternate images, embedded page thumbnails, document tags, the embedded search index, embedded print settings, form actions, bookmarks and hidden layer content, and to flatten form fields. |
| **Discard User Data** | Switches to discard comments, forms and multimedia, document information and metadata, file attachments, external cross-references, private data of other applications, and hidden text. |
| **Clean Up** | Switches for how the file is stored: Flate encoding for streams, removing invalid links and bookmarks, removing unreferenced named destinations, compressing the document structure, and removing unused objects and merging identical ones. |

A picture is only downsampled when its resolution is above the **For images above (ppi)** limit. As the note at the bottom of the window says, a picture is replaced only if the result is smaller.

:::caution
The **Discard** tabs remove things for good from the copy: discarding document tags makes it less accessible, and discarding comments or bookmarks removes other people's work. Check what a switch does before you turn it on.
:::

**Audit space usage…** at the bottom of the optimizer opens the same table as in the first section.

## Related guides

- [Export pages as images or text](/apps/pdfcraft/export-pages-as-images-or-text/)
- [Redact text from a PDF](/apps/pdfcraft/redact-text/): removing hidden information.
- [Workflows](/apps/pdfcraft/workflows/#convert)
