---
title: Set up a layout with a viewport
description: Prepare a sheet in CADCraft with a paper size, a viewport onto model space at an exact scale, and a title in paper space.
sidebar:
  order: 16
type: guide
category: Annotate and lay out
summary: Put a drawing on a sheet at an exact scale, ready to plot.
cover: https://media.craft.wiki/cadcraft/guide-layout-sheet-0250d524751d.webp
parent: workflows
---

You draw at full size in model space. A layout is a sheet of paper, and a viewport is a window in that sheet that shows model space at a scale. This guide sets up an A4 sheet for the plate, adds a viewport at 1:1, locks it and adds a title. Plotting the sheet is covered in [Print](/apps/cadcraft/workflows/#print).

## Open a layout and set the paper

1. Click a layout tab on the status bar, such as **Layout1**. The white sheet appears, with a dashed line around the printable area.
2. To rename the layout, type `layout`, then `r`. Press **Enter** to accept the current layout, and type the new name.
3. Choose **File › Page Setup Manager...**, or right-click the tab and choose **Page Setup Manager...**.
4. Select the layout in the **Layouts** list.
5. Choose a **Paper size** and an **Orientation**, **Portrait** or **Landscape**. Set **Paper units** to **Millimeters** or **Inches**. For this example, choose an A4 size, **Landscape** and **Millimeters**: the viewport corners below are in millimeters on that sheet.
6. Close the dialog. The sheet in the drawing area changes to the new size.

`Layout1` and `Layout2` in a new drawing use ANSI A paper and have no viewport. **Insert › Layout › New Layout** asks for a name and adds a layout. In a metric drawing, that layout uses ISO A4 paper and already has one viewport. The **+** next to the tabs also adds a layout.

The tab's right-click menu has **New Layout**, **New Layout from Area...**, **From Template...**, **Delete Layout**, **Rename Layout**, **Copy Layout**, **New Viewport**, **Page Setup Manager...** and **Print...**.

## Add a viewport

1. Type `mview` or `mv`.
2. Click two opposite corners of the viewport on the sheet, or type them, such as `15,15` and `282,190`. Press **Enter** at the first prompt instead to fit the viewport to the printable area.

The viewport shows the whole model, and the command line reports `1 viewport(s) created, zoomed to the model extents.`

The first prompt also has **2**, **3** and **4** to make several viewports at once, **Polygonal** and **Object** for viewports that aren't rectangles, and **Lock**.

## Set the viewport's scale

1. Select the viewport by its border. A scale appears on the status bar, next to the **PAPER** button. Right after `mview` it is an odd value such as `1.006:1`, because the view was fitted to the model.
2. Click the scale and choose one from the list, such as **1:1** or **1:50**. In a metric drawing the list runs from **1:1** to **1:1000**, followed by enlargements such as **2:1**.
3. Click the lock next to the scale to lock the viewport. Click it again to unlock it.

![A layout with a selected viewport showing the dimensioned plate and the hatched gasket. The viewport scale list is open on the status bar, from 1:1 to 1:500, next to the lock and the PAPER button](https://media.craft.wiki/cadcraft/guide-viewport-scale-90a3f12121a5.webp)

A scale of 1:50 means 1 unit on paper for 50 units in the model. Dimensions and text drawn in model space shrink with it, so choose their sizes for the scale you plan to plot at.

## Work in model space or paper space

| To | Do this |
| --- | --- |
| Work on the model through a viewport | Double-click inside the viewport, or type `mspace` or `ms`. The status bar button reads **MODEL** |
| Go back to the sheet | Double-click outside the viewport, or type `pspace` or `ps`. The button reads **PAPER** |
| Go to full model space | Click the **Model** tab |

While the button reads **MODEL**, what you draw goes into the model. While it reads **PAPER**, it goes on the sheet.

## Add a title on the sheet

Text and lines that belong to the sheet, such as a title block or a border, are drawn in paper space, where one unit is one millimeter or inch of paper.

1. Make sure the status bar button reads **PAPER**.
2. Choose **Draw › Text › Single Line Text**, or type `text`.
3. Answer the prompts for the start point on the sheet, the height, such as `5`, and the rotation. Then type the text.

![The finished A4 sheet: the plate and the gasket in a viewport at 1:1, and the title MOUNTING PLATE SCALE 1:1 in yellow at the lower left of the sheet](https://media.craft.wiki/cadcraft/guide-layout-sheet-0250d524751d.webp)

## Plot the sheet

Choose **File › Print...** (**Ctrl+P**, **⌘P** on a Mac) for the Plot dialog, or **File › Export to PDF...** to save a PDF with the layout's page setup. See [Print](/apps/cadcraft/workflows/#print) for the options.

## Related

- [Workflows](/apps/cadcraft/workflows/)
- [Add dimensions](/apps/cadcraft/add-dimensions/)
- [Hatch an area](/apps/cadcraft/hatch-an-area/)
- [DWG and DXF files](/apps/cadcraft/files/)
