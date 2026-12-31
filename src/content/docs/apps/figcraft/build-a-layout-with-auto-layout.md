---
title: Build a layout with auto layout
description: Add auto layout to a frame, set its direction, gap, padding and alignment, and choose how the frame and its children resize with Fixed, Hug contents and Fill container.
sidebar:
  order: 11
type: guide
category: Layout
summary: Stack layers in rows and columns that resize with their contents.
cover: https://media.craft.wiki/figcraft/guide-auto-layout-f7820c577552.webp
parent: workflows
---

Auto layout lines up the layers in a frame as a column, a row or a grid, and keeps the spacing even when the contents change. This guide shows how to add it, set the spacing and alignment, and choose how the frame and each child resize. The **Mobile app** template on the home screen is built with auto layout, so you can open it to follow along.

## Add auto layout

1. Select a frame, or the layers you want to lay out together.
2. Press **Shift+A**, choose **Object › Add auto layout**, or click **+** in the **Layout** section of the Design panel.

Several layers are wrapped in a new frame. The section's title changes from **Layout** to **Auto layout**.

**Object › Suggest auto layout** (**Ctrl+Alt+Shift+A**) works out rows and columns from where a frame's layers already are, and wraps each row or column in a frame of its own.

To take auto layout off again, press **Alt+Shift+A** (**Object › Remove auto layout**), or click **−** in the section's header. To take it off a frame and every frame inside it, press **Ctrl+K** and run **Remove all auto layout**.

## Set the direction, gap and padding

Select the auto layout frame and use the **Auto layout** section.

![The Welcome screen's Content frame is selected on the canvas, with pink padding and gap handles and a Fill × Fill size label. The Auto layout section of the Design panel shows the vertical direction chosen, W 390 and H 404, both set to Fill, a 3 by 3 alignment box, an Auto gap set to Space between, and padding fields](https://media.craft.wiki/figcraft/guide-auto-layout-f7820c577552.webp)

| Control | What it sets |
| --- | --- |
| **Vertical**, **Horizontal**, **Grid** | The direction: a column, a row or a grid of cells. |
| **Wrap** | Moves the children that don't fit to a new line. |
| The 3 by 3 box | Where the children sit in the frame: left, center or right, and top, middle or bottom. |
| Gap field (**Gap between items**) | The space between children. |
| The menu under the gap field | **Fixed** uses the gap you typed. **Auto (space between)**, **Auto (space evenly)** and **Auto (space around)** spread the children over the frame instead. |
| **Horizontal padding**, **Vertical padding** | The space between the frame's edges and its children. |
| **Individual padding** | Shows a field for each side: **Left padding**, **Top padding**, **Right padding** and **Bottom padding**. |
| **Clip content** | Hides anything that reaches past the frame's edge. |

On the canvas, drag the pink handles inside the selected frame to change the padding and the gap.

The **…** button (**Advanced**) opens two more settings:

- **Strokes**: **Included** counts the frame's stroke in the layout, **Excluded** leaves it out.
- **Canvas stacking**: **Last on top** or **First on top**, for children that overlap.

A horizontal layout also has **Align text baselines**, which lines the children up on their text baselines.

## Choose how layers resize

Each auto layout frame, and each child in one, has a sizing menu under its **W** and **H** fields.

![The same Content frame with the width sizing menu open under the W field. The menu lists Fixed, Hug contents and Fill container, then Add min width and Add max width](https://media.craft.wiki/figcraft/guide-auto-layout-sizing-1aeac4209775.webp)

| Sizing | What it does |
| --- | --- |
| **Fixed** | Keeps the size you set. |
| **Hug contents** | Makes the frame as large as its children plus the padding. |
| **Fill container** | Stretches the layer to take the space left in its parent. |

The label under a selected layer on the canvas shows both settings, for example **Fill × Hug**. A fixed side shows its size in pixels.

**Add min width** and **Add max width** in the same menu set limits on the width. The height menu has the same items for height. **Remove min and max** takes the limits off.

A common setup for a button is **Hug contents** in both directions, so it grows with its label. For a text block in a card, use **Fill container** for the width and **Hug contents** for the height, so the text wraps at the card's width.

## Move children and take one out of the flow

- Select a child and press an arrow key to move it one place along the layout.
- To place one child freely, for example a badge on the corner of a card, select it and click **Ignore auto layout (absolute position)** next to the **X** and **Y** fields. The layer is then placed by its **X** and **Y**, and the layout no longer moves it. Click the button again (**Use auto layout**) to put it back.

## Lay out a grid

Choose **Grid** as the direction to place the children in cells.

- **Columns** and **Rows** set how many cells the grid has, with a **Column gap** and a **Row gap**.
- Each column and row has its own size: **Fixed**, **Hug contents** or **Fill (fr)**. A fill size shares the space left between the columns that fill.
- Select a child to set its **Column** and **Row**, its **Column span** and **Row span**, and its **Horizontal align** and **Vertical align** inside the cell.

## Keyboard shortcuts

On a Mac, use **⌘** in place of **Ctrl** and **⌥** in place of **Alt**.

| Shortcut | What it does |
| --- | --- |
| **Shift+A** | Add auto layout |
| **Alt+Shift+A** | Remove auto layout |
| **Ctrl+Alt+Shift+A** | Suggest auto layout |
| Arrow keys | Move the selected child along the layout |
| **Ctrl+K** | Actions: find any command |

## Related

- [Workflows](/apps/figcraft/workflows/)
- [Set up frames and layout grids](/apps/figcraft/set-up-frames-and-layout-grids/)
- [Create components and variants](/apps/figcraft/create-components-and-variants/)
- [Use styles and variables](/apps/figcraft/use-styles-and-variables/)
