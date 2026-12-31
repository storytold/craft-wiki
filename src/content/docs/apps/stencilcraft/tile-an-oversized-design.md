---
title: Tile an oversized design
description: Split a StencilCraft design that is larger than your sheet or cutting mat into numbered SVG sheets with overlap and registration marks.
sidebar:
  order: 12
type: guide
category: Prepare for cutting
summary: Split a large design into SVG sheets that fit your machine.
cover: https://media.craft.wiki/stencilcraft/tiled-svg-dialog-84eb2ea85006.webp
parent: workflows
---

A design that is wider or taller than your material sheet or cutting mat can still be cut in pieces. In this guide you split a design into sheets of a size your machine takes, with an overlap between neighbours and marks for lining the pieces up again. Each sheet is saved as its own SVG file.

## Before you start

- Decide the sheet size. Use the area your machine can really cut, which is usually smaller than the material.
- Set the [kerf width](/apps/stencilcraft/compensate-for-kerf/) first. Tiled sheets are exported with the document's kerf applied.
- Check that every shape you want is in an operation. Expand the rows in **Operations** to see them.

## Export tiled sheets

1. Choose **File › Export › Tiled SVG Sheets…**. The **Export Tiled SVG Sheets** dialog opens.
2. Click a preset, or type your own sheet size. The first field is the sheet width, the second is the sheet height.
3. Type the overlap in the third field. This is how far each sheet repeats the edge of its neighbour.
4. Choose **Page** or **Artwork** as the area to tile.
5. Leave **Include registration marks** ticked unless your material must stay free of extra marks.
6. Choose **Export…**, then pick a folder.

![The Export Tiled SVG Sheets dialog over a 500 by 350 mm design with a large star and two circles. The A4 preset has filled in 210 and 297 mm, the overlap is 10 mm, Page is selected and Include registration marks is ticked.](https://media.craft.wiki/stencilcraft/tiled-svg-dialog-84eb2ea85006.webp)

StencilCraft writes one file per sheet into the folder: `sheet_01.svg`, `sheet_02.svg` and so on. Files with these names that are already in the folder are replaced, so use an empty folder for each job.

| Setting | What it does |
| --- | --- |
| **300 × 300 mm**, **A4**, **Letter**, **12 × 12 in** | Fill in the sheet width and height for a common size |
| Sheet width and height | The size of one sheet. The fields use the document's unit |
| Overlap | The strip that two neighbouring sheets share. It must be smaller than the sheet |
| **Page** | Tiles the page. Shapes outside the page are left out |
| **Artwork** | Tiles the bounds of the visible artwork, including shapes that reach past the page edge |
| **Include registration marks** | Adds corner brackets and overlap guides to every sheet |

If shapes reach past the page while **Page** is selected, the dialog says how many and suggests **Artwork**.

**Export…** is not available while the document has no shapes.

## Choose an overlap

The overlap gives you material to join the pieces. With no overlap, the sheets meet edge to edge and any small error in feeding the material shows as a gap. An overlap of 5 to 10 mm is a common start for vinyl and card. A larger overlap means more sheets.

With registration marks on, each sheet carries brackets at its corners and guides along the overlap. Lay the overlap guides of one piece on those of its neighbour to line the pieces up.

## Look at all sheets before you cut

The command-line tool can draw every sheet of a tiling on one page, so you can check the split before you use any material. If you installed the Flatpak, `stencilcraft-cli` is not on your `PATH`: write `flatpak run --command=stencilcraft-cli ai.storyteller.stencilcraft` in its place. [Install and update](/apps/stencilcraft/install-update/) lists the other ways to get the tool.

```bash
stencilcraft-cli tile-preview --in poster.stencilcraft --sheet 210x297 --overlap 10 --marks --out preview.svg
```

The command prints how many sheets it drew. Open `preview.svg` in an SVG viewer or in [VectorCraft](/apps/vectorcraft/overview/).

To write the sheets themselves from a script, use `run` with `--tile-sheet`. The command does not create the output folder, so make it first:

```bash
mkdir -p out
stencilcraft-cli run --in poster.stencilcraft --tile-sheet 210x297 --overlap 10 --tile-marks --tile-prefix out/sheet --export out/poster.svg
```

| Option | Meaning |
| --- | --- |
| `--tile-sheet WxH` | Sheet size in millimetres |
| `--overlap <mm>` | Overlap between neighbouring sheets |
| `--tile-marks` (`--marks` for `tile-preview`) | Add registration brackets and overlap guides |
| `--tile-bounds page\|artwork` (`--bounds` for `tile-preview`) | Tile the page or the artwork |
| `--tile-prefix <prefix>` | Start of the file names. The sheets are numbered from `-00` |

`run` always needs `--export`, but with `--tile-sheet` it writes only the sheets, not the whole design. The command lists each sheet with its size and the number of shapes on it. The command-line files are numbered from `00`, and the files from the desktop dialog from `01`.

## Cut and assemble

1. Cut the sheets in order and number each piece on its backing as it comes off the machine.
2. Lay the pieces out in rows. Sheets are numbered row by row. A sheet with no shapes on it is not written, and the numbers of the following sheets close up. If your design has empty areas, two files with neighbouring numbers are then not always neighbours on the material, so check what each sheet shows before you place it.
3. Line up the registration marks of neighbouring pieces, then fix the pieces in place.

Alignment is done by hand. Check the first two pieces against each other before you cut the rest.

## Related guides

- [Compensate for kerf](/apps/stencilcraft/compensate-for-kerf/)
- [Export cut files](/apps/stencilcraft/export-cut-files/)
- [Replicate copies](/apps/stencilcraft/replicate-copies/), to fill one sheet instead of splitting a design
