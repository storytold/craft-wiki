---
title: Export layers and frames
description: Add export settings to a layer, choose the size, suffix and format, check the preview, and export one layer, every layer with settings, or the whole page from the Export window.
sidebar:
  order: 17
type: guide
category: Prototype and export
summary: Give layers export settings and save them as PNG, JPG, WebP, SVG or PDF.
cover: https://media.craft.wiki/figcraft/guide-export-settings-599af47be079.webp
parent: workflows
---

FigCraft exports any layer or frame as an image, a vector file or a PDF. This guide shows how to give a layer export settings, so it exports the same way every time, and how to use the **Export** window for everything else.

## Add export settings to a layer

1. Select a layer, a frame or a component.
2. At the bottom of the Design panel, click **+** in the **Export** section.
3. Set the row's size, suffix and format.

Click **+** again for another row. Each row makes one file, so a layer with a 1x row and a 2x row exports two files. The first row is 1x. The next one is a step larger and gets a suffix such as `@2x`.

![The Welcome screen of the Mobile app template is selected. The Export section of the Design panel has two rows, 2x with the suffix @2x as PNG, and one as SVG. Below them the Preview shows the screen on a checkered background, and a button reads Export Welcome](https://media.craft.wiki/figcraft/guide-export-settings-599af47be079.webp)

| Part of the row | What it sets |
| --- | --- |
| Size | The scale of the exported file, such as **1x** or **2x**. |
| **Suffix** | Text added to the end of the file name, before the extension. |
| Format | **PNG**, **JPG**, **SVG**, **PDF**, **WebP** or **XML** (an Android vector drawable). |
| **…** | More settings for the row. See below. |
| **−** | Removes the row. |

The file name is the layer's name, the suffix and the extension. A frame named Welcome with the rows in the picture exports `Welcome@2x.png` and `Welcome.svg`.

Open **Preview** to see what the row will export. With more than one row, the menu next to **Preview** chooses which one to show.

## Choose the settings for a format

Click **…** on a row. The settings depend on the format.

| Setting | What it does |
| --- | --- |
| **Ignore overlapping layers** | Leaves out other layers that overlap the one you export. |
| **Include bounding box** | Exports the layer's whole bounding box. |
| **Color profile** | For PNG, JPG and WebP: **Same as file**, **sRGB** or **Display P3**. |
| **Quality** | For JPG: from 1 to 100. A lower number makes a smaller file. |
| **Outline text**, **Include id attribute**, **Simplify stroke** | For SVG: turn text into paths, add an `id` attribute to the elements, and simplify strokes. |
| **Bleed**, **Crop marks**, **Bleed marks**, **CMYK colour** | For PDF: print settings. Bleed marks need a bleed. |

## Export the layer

1. Select the layer.
2. Click the button under the preview. It is named after the layer, for example **Export Welcome**.
3. Choose where to save the files in the file dialog.

With nothing selected, the **Export** section has an **Export page as PNG** button instead.

## Export from the Export window

Choose **File › Export…**, or press **Ctrl+Shift+E** (**⇧⌘E** on a Mac). The **Export** window works on the selection, or on the whole page when nothing is selected. It has up to four parts.

| Part | What it exports |
| --- | --- |
| **With the layers' export settings** | Lists the files that the export settings will make. The button under the list exports all of them at once. |
| Layers as one file | Exports the layers together as one file, in the format you click: **PNG** at 1x, 2x or 3x, **JPG**, **WebP**, **SVG**, **PDF** or **XML**. **PDF print options** below the list set the bleed, crop marks, bleed marks and CMYK colour for a PDF. |
| Layers as PNGs in an app project's folders | Writes each layer at several sizes, in the folders and with the names that a mobile app project expects. |
| **The whole file** | Saves the file as .fig. This is experimental: other apps may not open every .fig file it makes. |

Click a row to choose where to save. If there is nothing to export, FigCraft says **Nothing to export**.

## Other ways to export

- **File › Export selection as SVG** saves the selection as one SVG file.
- **File › Export frames to PDF…** puts every frame on its own page of one PDF.
- **Edit › Copy as** copies the selection as text, CSS, SVG or PNG, to paste into another app.
- The **Slice** tool (**S**) marks an area of the canvas to export that isn't a layer.

## Related

- [Workflows](/apps/figcraft/workflows/#export): color profiles and soft proofing.
- [Set up frames and layout grids](/apps/figcraft/set-up-frames-and-layout-grids/)
- [Draw and combine vector shapes](/apps/figcraft/draw-and-combine-vector-shapes/)
- [Link screens into a prototype](/apps/figcraft/link-screens-into-a-prototype/)
