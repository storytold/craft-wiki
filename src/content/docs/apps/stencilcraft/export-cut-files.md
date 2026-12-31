---
title: Export cut files
description: Export a StencilCraft design as SVG, DXF, G-code, PDF or an image, from the Make view, the File menu or the command line, without connecting a cutter.
sidebar:
  order: 18
type: guide
category: Files and formats
summary: Check the sheet in Make and export SVG, DXF or G-code.
cover: https://media.craft.wiki/stencilcraft/make-design-only-8e3d12a806d6.webp
parent: workflows
---

StencilCraft does not need a connected machine to produce a cut file. In this guide you check a design in **Make** with **Design only**, export it as SVG or DXF, and use the **File › Export** menu and the command-line tool for the other formats. [Getting started](/apps/stencilcraft/getting-started/#export-an-svg) has the shortest version of the SVG export.

## Check what will be exported

A cut file contains the shapes that are assigned to an operation, such as **cut** or **engrave**. A shape that is on the canvas but in no operation is drawn in grey and is left out of the SVG and DXF exports in **Make** and of **Export As SVG…**. **Export Artwork SVG…** is the exception: it includes shapes that are in no operation.

1. In **Operations**, expand each row and check that it lists the shapes you expect.
2. Hide what must not be cut. Select it and choose **Object › Hide › Selection** (**Ctrl+3**). Hidden shapes are left out of every export. **Object › Show All** (**Ctrl+Alt+3**) brings them back.
3. Set the [kerf width](/apps/stencilcraft/compensate-for-kerf/). SVG, DXF and tiled exports apply it.

## Export SVG or DXF from Make

1. Choose **Make →** at the top right of the window. The **Properties** panel changes to **Make**.
2. Choose **Design only** in the list at the top of the panel. This mode needs no machine.
3. Check **Sheet size**. **Width** and **Length** start with the size of the page.
4. Read the line **Export includes … of … visible paths**. If the first number is smaller than the second, some visible shapes are in no operation.
5. Choose **Export SVG…** or **Export DXF…**, then pick a name and a folder.
6. Choose **← Design** at the top right, or **← Back to canvas** in the panel, to go on editing.

![The Make view with Design only selected. The panel shows Sheet size with Width 200 mm and Length 140 mm, the line Export includes 4 of 4 visible paths, and the buttons Export SVG, Export DXF and Back to canvas. The canvas shows a rounded frame, a star and two circles in red.](https://media.craft.wiki/stencilcraft/make-design-only-8e3d12a806d6.webp)

The status bar confirms the export with the path of the file.

Choose a machine in the list only when you want to prepare a job for that machine. This guide does not need one.

## Export from the File menu

**File › Export** holds every format.

![The File menu with the Export submenu open. The submenu lists Export As SVG, Export Artwork SVG, Export As PNG, Export As JPEG, Export As PDF, Print & Cut SVG, DXF (R2000 ASCII), G-code (Grbl) and Tiled SVG Sheets.](https://media.craft.wiki/stencilcraft/export-menu-1dea84edaf9e.webp)

| Command | Use it for |
| --- | --- |
| **Export As SVG…** | Cut paths for a cutter, a plotter or another vector program. Sizes are in millimetres and each operation is a group |
| **Export Artwork SVG…** | A page-sized picture of the artwork with its line widths, including shapes that are in no operation |
| **Export As PNG…**, **Export As JPEG…** | A picture of the page, for a preview or a mock-up |
| **Export As PDF…** | One page the size of the board |
| **Print & Cut SVG…** | The artwork with registration marks, for printing first and cutting after |
| **DXF (R2000 ASCII)…** | CAD programs, routers and laser software |
| **G-code (Grbl)…** | A laser or another machine with a Grbl controller |
| **Tiled SVG Sheets…** | A design larger than one sheet. See [Tile an oversized design](/apps/stencilcraft/tile-an-oversized-design/) |

**File › Export Selection…** exports only the selected shapes as SVG, PDF, PNG, JPEG or DXF. It is greyed out while nothing is selected.

## Export G-code

**File › Export › G-code (Grbl)…** writes a `.gcode` file with the default cut profile. The file uses millimetres and absolute coordinates, and it starts with the laser off.

To set the feed rate, the power or the number of passes, export from the command line. If you installed the Flatpak, `stencilcraft-cli` is not on your `PATH`: write `flatpak run --command=stencilcraft-cli ai.storyteller.stencilcraft` in its place. [Install and update](/apps/stencilcraft/install-update/) lists the other ways to get the tool.

```bash
stencilcraft-cli run --in sign.stencilcraft --feed 900 --power 600 --passes 2 --preview --export sign.gcode
```

| Option | Meaning |
| --- | --- |
| `--feed <mm/min>` | Feed rate |
| `--power <0-1000>` | Power for cut operations |
| `--engrave-power <0-1000>` | Power for engrave operations |
| `--passes <1-10>` | Number of passes |
| `--ramp` | Raises the power pass by pass up to the last one |
| `--laser-mode dynamic\|constant` | `dynamic` writes `M4`, `constant` writes `M3` |
| `--preview` | Prints one line per operation with its power, feed, passes and number of paths |

Read the preview lines and open the file in your machine's software before you run it. Always test on scrap material first.

## Export other formats from the command line

`run` chooses the format from the extension of the `--export` file: `.svg`, `.svgz`, `.dxf`, `.gcode`, `.pdf`, `.png` or `.jpg`. `--dpi` sets the resolution of a picture; the default is 300.

```bash
stencilcraft-cli run --in sign.stencilcraft --export sign.dxf
stencilcraft-cli run --in sign.stencilcraft --dpi 150 --export sign.png
```

Each command prints the file it wrote and the kerf width it used.

## Check the file before you cut

- Open the exported file in the program that drives your machine and measure one known part.
- Check that the number of paths matches the line in **Make**.
- Keep the `.stencilcraft` document. An exported file does not keep editable text or the operations.

## Related guides

- [Compensate for kerf](/apps/stencilcraft/compensate-for-kerf/)
- [Tile an oversized design](/apps/stencilcraft/tile-an-oversized-design/)
- [Workflows](/apps/stencilcraft/workflows/#command-line-workflows), for the other commands of `stencilcraft-cli`
