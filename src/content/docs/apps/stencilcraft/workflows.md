---
title: Workflows
description: Kerf compensation, sheet tiling, path editing, G-code export, CLI automation and AI assistants in StencilCraft.
sidebar:
  order: 3
---

On a Mac, use **⌘** in place of **Ctrl** in keyboard shortcuts.

## Guides

Each guide covers one job, step by step, with screenshots.

- [Combine and offset shapes](/apps/stencilcraft/combine-and-offset-shapes/): weld or subtract overlapping shapes and add offset outlines.
- [Replicate copies](/apps/stencilcraft/replicate-copies/): copy a shape into rows, mirrors, rings or a full page.
- [Add lettering](/apps/stencilcraft/add-lettering/): place text, style it and curve it.
- [Import and trace artwork](/apps/stencilcraft/import-and-trace-artwork/): import vector files and turn a picture into cut paths.
- [Compensate for kerf](/apps/stencilcraft/compensate-for-kerf/): set a kerf width, preview the offset and export with it applied.
- [Tile an oversized design](/apps/stencilcraft/tile-an-oversized-design/): split a large design into SVG sheets.
- [Add weed lines and bridges](/apps/stencilcraft/add-weed-lines-and-bridges/): make vinyl easier to weed and keep stencil islands in place.
- [Export cut files](/apps/stencilcraft/export-cut-files/): check the sheet in Make and export SVG, DXF or G-code.
- [Create a rosette and decorative label](/apps/stencilcraft/create-geometric-and-label-artwork/): two drawing exercises.

## Design and Make

Use **Design** to edit the artwork and **Make** to check the sheet and output. On the canvas, a shape can be visible without being assigned to a machine operation. Expand the rows in **Operations** to see what each pass contains.

For SVG or DXF without selecting a cutter, use **Design only** in **Make**. The [first project](/apps/stencilcraft/getting-started/#open-the-botanical-stencil) walks through an SVG export.

## Preview a cutter job

If you have the [CLI](/apps/stencilcraft/install-update/#standalone-downloads) on your PATH, you can preview the machine commands without sending a job:

```sh
stencilcraft-cli cut --in "my-stencil.stencilcraft"
```

Replace the example filename with your project. With no `--device` option this is a dry run. Check the selected model and the passes before proceeding.

## Kerf compensation

Cutters and lasers remove a thin strip of material (the kerf) along every path. StencilCraft offsets closed contours to compensate for that width while keeping corners predictable:

- **Miter** joins keep sharp outside corners up to a miter limit.
- **Round** joins roll smoothly around outside corners.
- **Bevel** joins clip sharp outside corners cleanly.

Choose **Preview Kerf** in the desktop app to inspect the compensated geometry before exporting, or apply kerf headlessly with `stencilcraft-cli run --apply-kerf <mm>`.

## Sheet tiling

When a design is wider or taller than your material sheet or cutting mat, StencilCraft can split it into numbered tiles:

- Choose **File › Export › Tiled SVG Sheets…** in the desktop app to set custom sheet dimensions (or pick a preset such as `300 × 300 mm`, A4, Letter, or `12 × 12 in`), edge overlap, registration marks, and whether to tile the **Page** or **Artwork** bounds.
- Enable **registration marks** to stamp corner alignment brackets and overlap guides onto each tile so pieces line up accurately during assembly.
- Generate a single overview SVG of every tile before cutting with `stencilcraft-cli tile-preview` (pass `--bounds artwork` to tile geometry extending past the page).

## Path editing and geometry tools

StencilCraft's engine supports a full set of cut-preparation operations (available in the app, via `stencilcraft-cli run --command`, and through MCP):

- **Boolean path operations**: union, difference, subtract-all, intersect, exclude (XOR), divide, trim, merge, crop, outline and minus-back.
- **Replicate, offset and layout**: side, array, fill, mirror and rotate copies, contour offsets, **Split Into Grid**, and **Create Trim Marks**.
- **Path operations**: break, join, average & join, close, add anchor points, reverse path direction, clean up stray points, average/merge/delete nodes, switch corner/smooth nodes and line/curve segments, simplify within a millimetre tolerance, and outline stroke.
- **Compound paths, masks and visibility**: make or release compound paths and clipping masks, lock shapes against edits, and hide shapes so they are excluded from exports and cuts.
- **Image tracing and text**: trace placed raster images into cut contours, remove backgrounds, add editable text or monograms, convert case or smart punctuation, find and replace across text objects, and check spelling with a custom dictionary.

## Export formats

| Format | Notes |
| --- | --- |
| SVG / SVGZ | Clean vector paths for cutters, plotters and other vector editors (including selection-only and tiled exports) |
| DXF | DXF R2000 ASCII output with per-operation layers for CAD tools, CNC routers and laser controllers |
| G-code | Configurable feed rate (mm/min), cut and engrave power (0–1000), passes, ramp, fill/raster strategies and `M3`/`M4` |
| PDF | Printable layout, cut/engrave paths, embedded placed raster images, and registration-mark sheets |
| PNG / JPEG | Configurable DPI raster previews with embedded DPI metadata preserved on reimport |

## Use it with an AI assistant

:::tip[New to this?]
[Connect an AI assistant](/apps/connect-ai/overview/) walks you through setting up an MCP server step by step.
:::

StencilCraft's command-line tool, `stencilcraft-cli`, includes an [MCP](https://modelcontextprotocol.io) server (`stencilcraft-cli mcp`) so Claude and other AI assistants can open documents, edit shapes, apply kerf, tile sheets, run machine dry-runs and export files.

Add it to Claude Code:

```bash
claude mcp add stencilcraft -- stencilcraft-cli mcp
```

### Drive the open desktop window

By default, `stencilcraft-cli mcp` runs in a private headless session. To let an assistant edit the document you have open on screen (with live repaints and undo support):

1. Start the desktop app with its local control socket enabled:

   ```bash
   stencilcraft --control 7979
   ```

2. Point the MCP server at that port:

   ```bash
   stencilcraft-cli mcp --control 7979
   ```

The control socket listens on `127.0.0.1` only and has no authentication, so only enable `--control` on a trusted machine.

## Command-line workflows

`stencilcraft-cli` also works directly in scripts and build pipelines. Run `stencilcraft-cli help` for the full list of flags.

| Command                                                | What it does                                                              |
|--------------------------------------------------------|---------------------------------------------------------------------------|
| `make-starter --out <file>`                            | Write the canonical starter `.stencilcraft` document                      |
| `import --in <file> --out <doc>`                       | Import SVG, DXF, PDF, EPS, AI vectors or place a raster image             |
| `trace --in <image-or-doc> --out <doc>`                | Trace a placed raster image into cut contours                             |
| `run --in <doc> ... --export <out>`                    | Apply kerf, tiling or `--command` edits and export SVG, DXF or G-code     |
| `tile-preview --in <doc> --sheet WxH --out <page.svg>` | Render all tiled sheets onto one labelled preview SVG                     |
| `cut --in <doc> [--model <id>] ...`                    | Run machine cut preparation and dry-run (without `--device`)              |
| `machines [--json]`                                    | List supported cutter profiles in the machine catalog                     |
| `mcp [--control <port>]`                               | Start the MCP / JSON-lines stdio server (headless or bridged to the app)  |

Example pipeline applying 0.15 mm kerf and exporting G-code:

```bash
stencilcraft-cli run \
  --in design.stencilcraft \
  --apply-kerf 0.15 \
  --export design.gcode
```
