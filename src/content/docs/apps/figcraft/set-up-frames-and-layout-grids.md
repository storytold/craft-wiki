---
title: Set up frames and layout grids
description: Make frames from device sizes or from a selection, resize them to their contents, pin layers with constraints, and add column, row and square layout grids.
sidebar:
  order: 10
type: guide
category: Layout
summary: Make frames, pin layers with constraints and add column grids.
cover: https://media.craft.wiki/figcraft/guide-layout-grid-de73b76fd787.webp
parent: workflows
---

A frame is the container for a screen, a card or any other part of a design. This guide shows how to make frames, change them later, keep the layers inside them in place when a frame is resized, and add layout grids to line things up. For frames that arrange their own contents, see [Build a layout with auto layout](/apps/figcraft/build-a-layout-with-auto-layout/).

## Make a frame

1. Press **F** to choose the **Frame** tool. The Design panel on the right now shows a **Frame** list of sizes in groups: **Phone**, **Tablet**, **Desktop**, **Presentation**, **Watch**, **Paper** and **Social media**.
2. Do one of these:
   - Drag on the canvas to draw a frame of any size.
   - Click a group to open it, then click a size. FigCraft adds a frame of that size to the right of the frames already on the page, zooms to it and goes back to the **Move** tool.

To put layers you already have into a frame, select them and choose **Object › Frame selection** (**Ctrl+Alt+G**). **New from selection** at the top of the **Frame** list also makes a frame from the selected layers while the Frame tool is active. **Object › Remove frame** takes the frame away and keeps its layers.

A frame shows its name above its top left corner. To rename it, select it and press **Ctrl+R** or **F2**.

## Change a frame

Select a frame. The top row of the Design panel has the frame's type and a few buttons.

| Control | What it does |
| --- | --- |
| **Frame** menu | Turns the frame into a **Group**, or a group into a **Frame**. |
| **Swap orientation** | Trades the frame's width and height, portrait to landscape and back. |
| **Fit to contents** | Shrinks or grows the frame to fit its layers. It is also **Object › Resize to fit** (**Ctrl+Alt+Shift+R**). |
| **Clip content** | In the **Layout** section. When it is on, anything that reaches past the frame's edge is hidden. |

Type a size in **W** and **H** under **Dimensions**, or drag the frame's handles on the canvas. The link button next to the fields keeps the proportions.

## Keep layers in place with constraints

Constraints say what a layer does when its frame is resized. They apply to layers in a frame without auto layout.

1. Select a layer inside a frame.
2. In the **Position** section, find **Constraints**.
3. Choose a horizontal setting in the first menu and a vertical setting in the second.

| Horizontal | Vertical | What the layer does |
| --- | --- | --- |
| **Left** | **Top** | Keeps its distance to that edge. |
| **Right** | **Bottom** | Keeps its distance to that edge. |
| **Left & right** | **Top & bottom** | Keeps its distance to both edges, so it stretches with the frame. |
| **Center** | **Center** | Stays the same distance from the middle. |
| **Scale** | **Scale** | Keeps its share of the frame's size. |

The small diagram next to the menus shows the edges the layer is pinned to.

## Add a layout grid

A layout grid draws columns, rows or squares over a frame, so you can line layers up with them.

1. Select a frame.
2. In the Design panel, scroll to **Layout grid** and click **+** (**Add layout grid**).
3. Click the grid icon at the start of the new row (**Layout grid settings**) to open its settings below the row.
4. In the row's menu, choose **Grid**, **Columns** or **Rows**.
5. Set the grid's values.

![The Explore screen of the Mobile app template with four pale red columns over it. In the Design panel the Layout grid section shows a row named 4 columns, with Count 4, Type Stretch, Width Auto, Margin 16, Gutter 16 and the color FF0000 at 10%](https://media.craft.wiki/figcraft/guide-layout-grid-de73b76fd787.webp)

| Setting | Applies to | What it sets |
| --- | --- | --- |
| **Size** | Grid | The size of each square. |
| **Count** | Columns, rows | How many columns or rows. |
| **Type** | Columns, rows | **Stretch** fits the columns to the frame's width. **Left**, **Center** and **Right** (**Top**, **Center** and **Bottom** for rows) keep columns of a fixed size at that side. |
| **Width** or **Height** | Columns, rows | The size of each column or row. It is **Auto** when the type is **Stretch**. |
| **Margin** | Stretch | The space between the frame's edges and the first and last column. |
| **Offset** | Other types | How far the columns start from the side they are fixed to. |
| **Gutter** | Columns, rows | The space between columns or rows. |
| **Color** | All | The grid's color and opacity. |

A frame can have several grids, for example columns and rows together. Click **+** again to add one. The eye button on a row hides that grid, and **−** removes it.

**View › Layout grids** (**Shift+G**) shows or hides the layout grids of every frame at once.

To use the same grid on other frames, save it as a grid style with the styles button in the **Layout grid** header. See [Use styles and variables](/apps/figcraft/use-styles-and-variables/).

## Keyboard shortcuts

On a Mac, use **⌘** in place of **Ctrl** and **⌥** in place of **Alt**.

| Shortcut | What it does |
| --- | --- |
| **F** | Frame tool |
| **Ctrl+Alt+G** | Frame selection |
| **Ctrl+G**, **Ctrl+Shift+G** | Group selection, ungroup selection |
| **Ctrl+Alt+Shift+R** | Resize to fit |
| **Ctrl+R** or **F2** | Rename |
| **Shift+G** | Show or hide layout grids |
| **Shift+R** | Show or hide rulers |

## Related

- [Workflows](/apps/figcraft/workflows/)
- [Build a layout with auto layout](/apps/figcraft/build-a-layout-with-auto-layout/)
- [Use styles and variables](/apps/figcraft/use-styles-and-variables/)
- [Export layers and frames](/apps/figcraft/export-layers-and-frames/)
