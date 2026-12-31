---
title: Place and fit pictures
description: Place a picture in a frame in DesignCraft, choose how it fits the frame, and keep its link and resolution in order.
sidebar:
  order: 15
type: guide
category: Pictures
summary: Place a picture in a frame, choose how it fits, and check its link and resolution.
cover: https://media.craft.wiki/designcraft/picture-placed-403990653873.webp
parent: workflows
---

A picture on a page sits inside a frame. The frame decides where the picture is and how much of it shows, and the picture can be scaled and moved inside the frame. This page shows how to place a picture into a frame, fit it, and check its link and resolution before you print.

Shortcuts on this page use **Ctrl**. On a Mac, use **⌘** in place of **Ctrl**, and **Option** in place of **Alt**.

## Place a picture into a frame

1. Choose the **Rectangle Frame Tool** (**F**) and drag a frame where the picture belongs. Use the margin and column guides to line it up.
2. With the frame selected, choose **File › Place…** (**Ctrl+D**) and pick the picture file.

The picture goes into the frame and is scaled to fill it. Where the shape of the picture differs from the shape of the frame, the frame crops the part that doesn't fit.

If no frame is selected, click the page to place the picture at its own size, or drag to draw its frame. The list of file types DesignCraft places is in [Workflows](/apps/designcraft/workflows/#place-pictures-and-other-files).

![A newsletter spread with a selected picture frame across the top of page 3. A sunset over purple hills fills the frame, and its lower edge crops the picture. The frame has a small link badge at its top left corner, the Properties panel shows Image with its position and size, and the Layers panel highlights spring-cover.png](https://media.craft.wiki/designcraft/picture-placed-403990653873.webp)

With the picture selected, the **Properties** panel is headed **Image**. Its **Transform** section has the position and size of the frame, and its **Appearance** section has **Fill**, **Stroke**, **Corner** and **Opacity**.

## Choose how the picture fits

Select the frame, then choose a command from **Object › Fitting**.

| Command | Shortcut | What it does |
| --- | --- | --- |
| **Fill Frame Proportionally** | **Ctrl+Alt+Shift+C** | Scales the picture to cover the whole frame and keeps its shape. The frame crops what sticks out. |
| **Fit Content Proportionally** | **Ctrl+Alt+Shift+E** | Scales the picture so all of it shows and keeps its shape. Part of the frame may stay empty. |
| **Fit Frame to Content** | **Ctrl+Alt+C** | Resizes the frame to the picture. |
| **Fit Content to Frame** | **Ctrl+Alt+E** | Stretches the picture to the frame. This changes its shape if the two don't match. |
| **Center Content** | **Ctrl+Shift+E** | Moves the picture to the middle of the frame at its current size. |

The picture below shows **Fit Content Proportionally** on the same frame. The whole picture is visible, and the frame is empty on both sides of it.

![The same spread after Fit Content Proportionally. The whole portrait picture, a magazine cover titled The Quiet Art of Layout, now stands in the middle of the wide frame with empty space to its left and right](https://media.craft.wiki/designcraft/picture-fit-35856f5733cb.webp)

## Keep the fit when the frame changes

A fitting command works once. To make a frame fit its picture again each time you resize it, set the frame's fitting options.

1. Select the frame.
2. Choose **Object › Fitting › Frame Fitting Options…**.
3. Choose a fit under **Fitting**.
4. Turn on **Auto-Fit**.
5. Click **OK**.

![The Frame Fitting Options dialog over the spread. It has an Auto-Fit checkbox, a Content Fitting section with Fitting set to None and a nine-point Align From grid with the center point selected, and a Crop Amount section with Top, Left, Bottom and Right all at 0p0](https://media.craft.wiki/designcraft/frame-fitting-options-6e054f250388.webp)

| Setting | What it does |
| --- | --- |
| **Auto-Fit** | Fits the picture again whenever the frame is resized. |
| **Fitting** | The fit to use. **None** leaves the picture as it is. |
| **Align From** | The point of the frame the picture is lined up with. Pick the center to keep the middle of the picture in view, or a corner or side to keep that part. |
| **Crop Amount** | How much to trim from the **Top**, **Left**, **Bottom** and **Right** of the picture. |

**Object › Fitting › Clear Frame Fitting Options** removes these settings from the frame.

## Check the link

A placed picture is linked: the document remembers where the file is and doesn't keep its own copy. The small badge at the top left corner of the frame marks a linked picture.

The **Links** panel is a tab next to **Properties** and **Pages**, and is also at **Window › Links**. It lists every placed picture with its **Name**, its **Status**, and the page it is on with its resolution in ppi. Below the list is the folder of the selected file. Select a picture in the list to use these buttons:

| Button | What it does |
| --- | --- |
| **Relink…** | Points the link to another file. |
| **Relink to Folder…** | Looks for the file in a folder you pick. |
| **Go To** | Goes to the picture on its page. |
| **Update** | Reloads a picture whose file changed. **Update All** does this for every link. |
| **Embed** | Stores a copy of the picture in the document, so it no longer depends on the file. |

Keep linked files where the document can find them. To hand a document to someone else with its pictures, use **File › Package…** (**Ctrl+Alt+Shift+P**), which copies the document and its linked files into one folder.

## Check the resolution

When you scale a picture up, its resolution on the page goes down. The **Links** panel shows this effective resolution for each picture. The same file was 191 ppi when fitted inside the frame above, and 88 ppi when scaled up to fill it.

The **Preflight** panel warns about any picture under 150 ppi at its placed size, with a line such as `spring-cover.png: effective 88 ppi (< 150)`. To fix it, make the picture smaller on the page or place a larger version of the file. See [Check and export a PDF](/apps/designcraft/check-and-export-a-pdf/).

## Related guides

- [Set up a document](/apps/designcraft/set-up-a-document/)
- [Add a table](/apps/designcraft/add-a-table/)
- [Check and export a PDF](/apps/designcraft/check-and-export-a-pdf/)
