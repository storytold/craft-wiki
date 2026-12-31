---
title: Compensate for kerf
description: Set the kerf width of your blade or laser in StencilCraft, preview the compensated outlines on the canvas and export files that already include the offset.
sidebar:
  order: 11
type: guide
category: Prepare for cutting
summary: Set a kerf width, preview the offset and export with it applied.
cover: https://media.craft.wiki/stencilcraft/kerf-preview-0a0190cd13a0.webp
parent: workflows
---

A blade or a laser beam removes a thin strip of material along every path. That strip is the kerf, and it makes each cut part slightly smaller than the drawing. In this guide you set the kerf width for a document, look at the compensated outlines on the canvas, and export a file that already contains the offset. The short description of kerf joins is in [Workflows](/apps/stencilcraft/workflows/#kerf-compensation).

## Set the kerf width

The kerf width belongs to the document. It is saved in the `.stencilcraft` file and shown in the status bar at the bottom of the window, for example `kerf 0.300 mm`.

1. Click an empty part of the canvas so that nothing is selected. The options bar above the canvas then shows **Kerf:** and a number field.
2. Type the width of your cut in millimetres and press **Enter**. Use the value you measured for your material, or the one your machine's manual gives.

You can also drag the **Kerf** slider under **Cut settings** in the **Properties** panel. The slider and the number field change the same value.

| Control | Where it is | What it does |
| --- | --- | --- |
| **Kerf:** field | Options bar, with nothing selected | Sets the kerf width in millimetres |
| **Kerf** slider | **Properties** panel, **Cut settings** | Sets the same width by dragging |
| **Preview Kerf** | Options bar, with nothing selected | Turns the preview on or off |
| **Preview kerf compensation** | **Properties** panel, **Cut settings** | The same switch as a checkbox |

A kerf of `0` turns compensation off.

## Preview the compensated outlines

1. Choose **Preview Kerf** in the options bar. **View › Preview Kerf Compensation** and **Effect › Kerf Compensation…** switch the same preview.
2. Zoom in on a corner or a small shape. At the size of a whole sheet, a few tenths of a millimetre are thinner than the line on screen.

With the preview off, the canvas shows your paths in the colour of their operation, as you drew them.

![A rounded rectangle, a star and a circle drawn in red on a 30 by 20 mm page at high zoom. The Properties panel shows Kerf 0.000 mm and Preview kerf compensation is not ticked.](https://media.craft.wiki/stencilcraft/kerf-off-5a997c459d56.webp)

With the preview on, the canvas shows the compensated outlines in blue. Each closed outline in a cut operation is moved outward by half the kerf width, so the part that remains after the cut has the size you drew.

![The same three shapes with Kerf set to 0.3 and Preview Kerf on. The outlines are blue and slightly larger than before, and the status bar shows kerf 0.300 mm.](https://media.craft.wiki/stencilcraft/kerf-preview-0a0190cd13a0.webp)

The preview does not change your shapes. Turn it off again and the original paths are still there.

## What the offset does

- A closed outline in a cut operation grows by half the kerf on every side. A square of 50 × 50 mm with a kerf of 1 mm is exported as 51 × 51 mm.
- A hole inside a shape moves the other way and becomes smaller by the same amount, so the opening that is cut has the size you drew. A hole too narrow to shrink, such as a slot thinner than the kerf, is cut on its drawn line and comes out wider than drawn.
- Shapes in an engrave operation are exported unchanged, closed or not.
- An open path, such as a single score line, is exported unchanged.
- The offset is made when you export or tile. Your document keeps the paths as you drew them, so you can change the kerf at any time.

## Export with the kerf applied

You do not need a separate step to apply the kerf. These exports use the document's kerf width:

- **Export SVG…** and **Export DXF…** in **Make**
- **File › Export › Export As SVG…** and **File › Export › DXF (R2000 ASCII)…**
- **File › Export › Tiled SVG Sheets…**

Open the exported file in your cutter's software and measure one part before you cut a whole sheet. If the cut part is too small, raise the kerf. If it is too large, lower it.

:::caution
If the program that sends the job to your machine also compensates for kerf or tool width, turn one of the two off. Otherwise the offset is applied twice.
:::

## Choose the corner style from the command line

The desktop app offsets corners with a miter join. The [command-line tool](/apps/stencilcraft/workflows/#command-line-workflows) lets you choose the join. If you installed the Flatpak, `stencilcraft-cli` is not on your `PATH`: write `flatpak run --command=stencilcraft-cli ai.storyteller.stencilcraft` in its place. [Install and update](/apps/stencilcraft/install-update/) lists the other ways to get the tool.

```bash
stencilcraft-cli run --in sign.stencilcraft --apply-kerf 0.3 --kerf-join round --export sign.svg
```

| Option | Meaning |
| --- | --- |
| `--apply-kerf <mm>` | Use this kerf width for the export instead of the document's kerf width |
| `--kerf-join miter\|round\|bevel` | Keep outside corners sharp, round them, or clip them |
| `--kerf-limit <n>` | The miter limit; the default is 4 |

Without `--apply-kerf`, the command uses the kerf width saved in the document. A cut operation that stores a kerf width of its own keeps that width in both cases; `--apply-kerf` replaces only the document's width. The command prints the width it used, for example `(kerf 0.300 mm)`.

## Related guides

- [Export cut files](/apps/stencilcraft/export-cut-files/)
- [Tile an oversized design](/apps/stencilcraft/tile-an-oversized-design/)
- [Combine and offset shapes](/apps/stencilcraft/combine-and-offset-shapes/), for an offset outline that stays in the document as a shape
