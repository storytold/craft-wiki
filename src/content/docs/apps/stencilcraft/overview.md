---
title: StencilCraft
description: An open-source vinyl, stencil and laser cut preparation studio. Design cut-ready vector paths, apply kerf compensation, tile oversized sheets and export to SVG, DXF or G-code.
sidebar:
  order: 0
---

StencilCraft is a desktop studio for preparing vinyl, stencil and laser cut jobs. You import or draw vector shapes, preview kerf compensation, tile designs that are larger than your cutting bed, inspect a live dry-run in the **Make** view, and export clean SVG, DXF or G-code files. It runs offline with no account or cloud dependency on Windows, macOS, Linux and FreeBSD. It is free and open source (MIT or Apache-2.0), and made by the ArtCraft team.

:::note[Early release]
StencilCraft's first stable release (`v0.1.0`) is available through ArtCraft Launcher, [getartcraft.com/apps/stencilcraft](https://getartcraft.com/apps/stencilcraft), and [GitHub Releases](https://github.com/storytold/stencilcraft/releases), alongside nightly Developer Builds. It is still in active development — keep backups of your projects and report bugs on [GitHub](https://github.com/storytold/stencilcraft/issues) or [Discord](https://discord.gg/artcraft).
:::

![Three flowers and six diamonds in the dark StencilCraft workspace. The right dock shows Geometry, Operations and Transform.](/assets/uploads/stencilcraft/hero.webp)

[Try your first SVG export](/apps/stencilcraft/getting-started/#open-the-botanical-stencil), no cutter required.

## What it does

- **Design → Make workflow**: lay out and edit shapes on the canvas, then switch to **Make** to review cut operations and run a live machine dry-run before cutting.
- **Kerf compensation**: offset closed contours for blade or beam width with miter, round or bevel joins, and preview the compensated path directly on the canvas.
- **Sheet tiling**: split oversized designs across multiple sheets with configurable sheet size, overlap, **Page** or **Artwork** bounds, and corner registration marks, or render a single labelled tiling preview page.
- **Vector editing and layout**: boolean path operations, offsets, compound paths, clipping masks, path simplification, stroke outlining, split into grid, trim marks, replicate (side, array, fill, mirror and rotate copies), editable text with Find & Replace, spell check and monograms, and raster image tracing.
- **Headless CLI and AI automation**: `stencilcraft-cli` runs batch exports, tiling, dry-runs and an MCP server, either headlessly or bridged to the open desktop window.

## Your files

StencilCraft saves your work in plain-JSON **.stencilcraft** documents (format v2), which are easy to inspect, version-control and share.

It imports SVG, SVGZ, DXF, PDF, EPS, AI and raster images (PNG, JPEG, BMP, GIF, TIFF, WebP), and exports **SVG / SVGZ**, **DXF (R2000 ASCII)**, **G-code (Grbl)**, **PDF** (with embedded placed raster images), and **PNG / JPEG** (preserving DPI metadata). Copy and paste also exchanges vector shapes with other Craft apps through the shared Craft Objects clipboard format.

## What you need

- Windows (64-bit Intel/AMD or ARM64), macOS (Apple silicon or Intel), Linux (`x86_64`, `aarch64`, or `riscv64`), or FreeBSD 15.1 or later (`amd64` or `arm64`).
- No account or internet connection required to run.

## Guides

- [Getting started](/apps/stencilcraft/getting-started/): install StencilCraft, open a starter project, preview kerf and export your first cut file.
- [Install and update](/apps/stencilcraft/install-update/): install StencilCraft through ArtCraft Launcher, download standalone packages for Windows, macOS, Linux or FreeBSD, or build from source.
- [Create a rosette and decorative label](/apps/stencilcraft/create-geometric-and-label-artwork/): two step-by-step artwork exercises.
- [Workflows](/apps/stencilcraft/workflows/): kerf compensation, tiling, path tools, exports, the CLI and AI assistants.
- [Troubleshooting](/apps/stencilcraft/troubleshooting/): fix common problems and check current limitations.

[StencilCraft on GitHub](https://github.com/storytold/stencilcraft) · [Product page](https://getartcraft.com/apps/stencilcraft)
