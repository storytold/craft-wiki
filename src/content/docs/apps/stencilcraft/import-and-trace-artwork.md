---
title: Import and trace artwork
description: Bring vector files and pictures into StencilCraft, and trace a picture into closed cut paths with the Trace panel.
sidebar:
  order: 17
type: guide
category: Files and formats
summary: Import vector files and turn a picture into cut paths.
cover: https://media.craft.wiki/stencilcraft/trace-area-preview-aa6a835f9535.webp
parent: workflows
---

Artwork from another program comes into StencilCraft in two ways. A vector file is imported as paths that are ready to cut. A picture is placed on the page and traced: StencilCraft finds the dark areas and draws closed outlines around them. In this guide you import both kinds and trace a silhouette.

## Import a vector file

Choose one of the commands in the table and pick the file. The paths are added to the open document at their real size and selected.

| Command | Files |
| --- | --- |
| **File › Merge…** (**Ctrl+Shift+O**) or **File › Import › SVG…** | SVG and SVGZ |
| **File › Import › DXF…** | DXF |
| **File › Import › PDF…** | PDF |
| **File › Import › AI / EPS…** | Illustrator, EPS and PostScript files |

Only the path geometry is read. Fills, text, embedded pictures and effects in the file are left out, so convert text to outlines in the program that made the file.

After the import, check **Operations**. Expand a row to see which shapes it will cut.

## Place a picture

Choose **File › Place…** or **File › Import › Image…** and pick a PNG, JPEG, BMP, GIF, TIFF or WebP file. The picture appears on the page and in the **Geometry** panel under its file name. With the picture selected, **Object › Fit Image to Board** centres it and makes it as large as the page allows.

A picture is not cut. It is the source for tracing.

For a clean trace, use a picture with strong contrast: a dark shape on a light, even background. Crop away everything you do not need before you place it.

## Trace the picture

1. Choose **Effect › Trace Image…**. The **Trace** panel opens. **Object › Image Trace › Image Trace…** and **Window › Image Trace** open the same panel.
2. Choose **Select Trace Area**. The status bar and the panel ask you to drag a box.
3. Drag a box over the part of the picture to trace. Everything the trace will pick up is shown in yellow.
4. Adjust **Threshold** and the other filters until the yellow area matches the shape you want.
5. Choose **Trace**. The status bar shows `traced`.

![A black leaf silhouette with a round hole, covered by the yellow trace preview inside a blue trace area box. The Trace panel shows Select Trace Area, Solid Fill preview, Quality 3, the Threshold slider, Despeckle, High Pass, Low Pass, and the Trace, Trace Outer Edge and Trace and Detach buttons.](https://media.craft.wiki/stencilcraft/trace-area-preview-aa6a835f9535.webp)

| Control | What it does |
| --- | --- |
| **Select Trace Area** / **Clear Area** | Starts or removes the box that limits the trace |
| **Solid Fill** / **Outline** | Shows the preview as a filled area or as its edge only |
| **Quality** | Five steps from **Low** to **Max** for how closely the outline follows the picture |
| **Threshold** | How dark a pixel must be to count as part of the shape |
| **Despeckle** | Drops specks and pinholes smaller than this area in pixels |
| **High Pass** | Traces the edges of large dark areas instead of the whole area |
| **Low Pass** | Blurs the picture slightly before tracing, which smooths noisy edges |

The three trace buttons differ in what they keep:

| Button | Result |
| --- | --- |
| **Trace** | Outlines and the holes inside them |
| **Trace Outer Edge** | The outer outlines only, without holes |
| **Trace and Detach** | The same as **Trace**, and the traced part is removed from the picture |

## Clean up after tracing

The traced paths are added as one shape in the cut operation, on top of the picture. The picture stays in the document.

1. Click the picture where no path covers it and press **Delete**.
2. Zoom in and look at the outline. A trace follows the pixels, so curves can be slightly uneven.
3. To smooth the outline, select the shape and choose **Object › Path › Simplify…** (**Ctrl+J**).

![The traced leaf as a red cut outline with its round hole, after the picture was removed. The Geometry panel lists one shape with a cut badge and the status bar shows 1 shapes.](https://media.craft.wiki/stencilcraft/trace-result-58650a2376d0.webp)

## Trace a picture by colour

For a picture with a few flat colours, the **Trace by Colour** section makes one filled layer per colour.

1. Set the trace area as above.
2. Type the number of **Colours** and choose **Find Colours**.
3. Tick the colours to keep. Leave the background unticked.
4. Choose **Trace by Colour**.

## Trace from the command line

The command-line tool traces without the window. If you installed the Flatpak, `stencilcraft-cli` is not on your `PATH`: write `flatpak run --command=stencilcraft-cli ai.storyteller.stencilcraft` in its place. [Install and update](/apps/stencilcraft/install-update/) lists the other ways to get the tool.

```bash
stencilcraft-cli trace --in leaf.png --out leaf.stencilcraft --threshold 50 --despeckle 4
```

It prints the number of closed contours it found. `--mode all|outer|detach` matches the three trace buttons. Run `stencilcraft-cli help` for the other options.

## Related guides

- [Combine and offset shapes](/apps/stencilcraft/combine-and-offset-shapes/)
- [Compensate for kerf](/apps/stencilcraft/compensate-for-kerf/)
- [Troubleshooting](/apps/stencilcraft/troubleshooting/#an-imported-svg-looks-incomplete), if an imported SVG looks incomplete
