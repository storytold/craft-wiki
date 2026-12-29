---
title: Troubleshooting
description: Fix common problems in StencilCraft and check current development limitations.
sidebar:
  order: 4
---

## StencilCraft doesn't open

If the window fails to open, check that your graphics driver is up to date. On Linux Wayland sessions, if a window fails to initialize or file dialogs misbehave, try launching under XWayland:

```bash
WAYLAND_DISPLAY= stencilcraft
```

If you are running on a headless machine or virtual machine without a GPU, you can still use `stencilcraft-cli` for imports, kerf compensation, tiling, dry-runs and exports.

## An imported SVG looks incomplete

StencilCraft handles common SVG paths, basic shapes, groups, transforms, local `<use>`/`<symbol>`, embedded CSS selectors, local `<clipPath>` geometry clips, and presentation styles. Some advanced SVG features are still in progress:

- External `<use>` references and external stylesheets
- Automatic `<text>`-to-outline conversion on import
- Masks and SVG filters

As a workaround, convert text to paths and flatten masks or filters in your vector editor (such as [VectorCraft](/apps/vectorcraft/overview/)) before importing the SVG into StencilCraft.

## Unexpected lines in a cut

Save a copy, then expand **Operations** and look for duplicates, open paths, or paths assigned to the wrong pass. An **Engrave** label doesn't change the tool loaded in a cutter. Remove unwanted paths from the copy and check the output again before retrying.

## Cutters and hardware transport

Choose **Design only** in **Make** to export an SVG or DXF without connecting a device. Direct USB, serial and Bluetooth support depends on the build, operating system and machine. Check the [machine and transport notes](https://github.com/storytold/stencilcraft/blob/main/docs/machine.md) for your exact model.

If a connection drops during a job, check the cutter and material before retrying. A missing reply does not establish how much of the job the cutter received. Retrying the entire job can repeat completed cuts.

## Current limitations

The editor supports on-canvas node editing, and a browser preview exists. Some editing gestures and browser file workflows are still in development. Check small enclosed areas manually for bridges and plan for manual alignment when using registration marks.

See [ROADMAP.md](https://github.com/storytold/stencilcraft/blob/main/ROADMAP.md) and [docs/gaps.md](https://github.com/storytold/stencilcraft/blob/main/docs/gaps.md) in the repository for current progress.

## Locked or hidden shapes won't edit or export

- **Locked** shapes reject all editing commands and are skipped by selections until unlocked.
- **Hidden** shapes are excluded from SVG, DXF, G-code, tiling and cut output until made visible again.

## Still stuck?

- Ask in the [ArtCraft Discord](https://discord.gg/artcraft).
- [Report a bug on GitHub](https://github.com/storytold/stencilcraft/issues). Include your operating system, build version (or commit hash if built from source) and, if possible, a minimal `.stencilcraft` or SVG file that reproduces the issue.
