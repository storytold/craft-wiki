---
title: Replicate copies
description: Make copies of a shape in StencilCraft with the Replicate panel - beside the original, mirrored, in rows and columns, around a centre, or across the whole page.
sidebar:
  order: 15
type: guide
category: Draw and edit
summary: Copy a shape into rows, mirrors, rings or a full page.
cover: https://media.craft.wiki/stencilcraft/replicate-fill-page-0d2af499e623.webp
parent: workflows
---

When you cut many of the same part, draw it once and let StencilCraft place the copies. In this guide you use the **Replicate** panel to put copies beside a shape, mirror it, make rows and columns, turn copies around a centre and fill a whole page with a fixed gap between the parts.

## Open the Replicate panel

Click the **Replicate** tab in the lower right dock, or choose **Object › Replicate › Replicate Options…**. Select the shape or shapes to copy first. With nothing selected, the buttons are greyed out and the panel shows **Select shapes to replicate.**

Type the gap between copies in **Spacing**, in millimetres. `0` places the copies edge to edge. The spacing is measured between the bounding boxes of the copies, not between their outlines.

## Copy, mirror and repeat

| Section | Control | What it does |
| --- | --- | --- |
| **Duplicate** | **Left**, **Right**, **Above**, **Below** | Adds one copy on that side of the selection |
| **Mirror** | **Left**, **Right**, **Above**, **Below** | Adds one flipped copy on that side. Left and right copies are flipped horizontally, above and below vertically |
| **Rows and columns** | **Copies**, then **Row** or **Column** | Makes a row or a column with that many items, the original included |
| **Rows and columns** | **Fill Page** | Fills the page with copies |
| **Rotate copies** | **Count**, then **Rotate** | Makes a ring of that many items, the original included, turned in equal steps around the centre of the selection |
| **Rotate copies** | **2**, **4**, **6**, **8** | Sets the count and makes the ring in one click |

Every button is one undo step. **Ctrl+Z** removes all copies the last button added.

Each copy is an independent shape in the same operation as the original. Changing the original later does not change the copies.

## Fill a page with copies

1. Set the page to the size of your material. The page size is in the status bar, for example `200.0 × 140.0 mm`.
2. Put the shape where one of the copies should be, and select it. The other copies line up with it.
3. Type the gap between parts in **Spacing**.
4. Choose **Fill Page**, or press **Ctrl+Shift+F**.

![A page filled with four rows of six five-pointed stars, all selected. The Replicate panel shows Spacing 4 mm and the Duplicate, Mirror, Rows and columns and Rotate copies sections, and the status bar shows page filled and 24 shapes.](https://media.craft.wiki/stencilcraft/replicate-fill-page-0d2af499e623.webp)

StencilCraft lays a grid over the whole page, lined up with the selection, and places a copy in every cell: to the left, to the right, above and below. A cell is the size of the selection plus the spacing. Only cells that lie completely on the page get a copy, so no part hangs over the edge. To fill only part of a page, delete the copies you do not need afterwards. The status bar shows `page filled` and the new number of shapes.

If the page would need more than 10,000 copies, nothing is added. Use a larger spacing or a larger shape.

## Use the menu

The **Object › Replicate** submenu has the same actions with fixed counts, for work without the panel:

- **Duplicate Left**, **Duplicate Right**, **Duplicate Above**, **Duplicate Below**
- **Mirror Left**, **Mirror Right**, **Mirror Above**, **Mirror Below**
- **Rotate One Copy**, **Rotate Two Copies**, **Rotate Three Copies**, **Rotate Five Copies**
- **Row of Three**, **Row of Four**, **Column of Three**, **Column of Four**
- **Fill Page**

The menu commands use the **Spacing** value from the panel.

**Edit › Duplicate** (**Ctrl+D**) makes a single copy without the panel.

## Check the sheet before cutting

- Leave enough spacing for your material. Parts that touch share a cut line, and thin strips between parts can tear.
- Open **Make** and check that the line **Export includes … of … visible paths** counts every copy.
- If the design is larger than one sheet, [tile it](/apps/stencilcraft/tile-an-oversized-design/) instead of making it smaller.

## Related guides

- [Combine and offset shapes](/apps/stencilcraft/combine-and-offset-shapes/)
- [Tile an oversized design](/apps/stencilcraft/tile-an-oversized-design/)
- [Export cut files](/apps/stencilcraft/export-cut-files/)
