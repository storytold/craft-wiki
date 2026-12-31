---
title: Combine and offset shapes
description: Weld, subtract and intersect overlapping shapes in StencilCraft with the Modify panel, and add an outline at a fixed distance with the Offset panel.
sidebar:
  order: 14
type: guide
category: Draw and edit
summary: Weld or subtract overlapping shapes and add offset outlines.
cover: https://media.craft.wiki/stencilcraft/offset-preview-f31cb480f600.webp
parent: workflows
---

A cutter follows every outline, including the ones hidden under another shape. Before you cut overlapping shapes, combine them into the outline you really want. In this guide you weld two shapes into one, learn what the other combine commands keep, and add an offset outline around the result, for example as a border or a backing layer.

## Open the Modify panel

Choose **Object › Modify › Modify Panel…**. The **Modify** panel opens as a tab beside **Transform**, **Replicate** and **Offset**. The same commands are in the **Object › Modify** submenu.

The combine buttons need two or more selected shapes. With fewer, they are greyed out and the panel shows **Select two or more shapes to weld, subtract or intersect.**

## Weld two shapes into one outline

1. Draw two shapes that overlap, or move two shapes over each other.
2. Select both. Drag a box around them with the selection tool, or press **Ctrl+A** to select everything.
3. Choose **Weld** in the **Combine** section, or press **Ctrl+Shift+W**.

The two shapes become one shape with a single outline. The lines inside the overlap are gone, so the cutter does not cut through the middle of the part. The **Geometry** panel now lists one shape.

![A circle and a five-pointed star welded into one outline, selected on the canvas. The Modify panel shows the Combine, Pathfinder, Compound paths and Outline stroke sections, and the Geometry panel lists a single shape with a cut badge.](https://media.craft.wiki/stencilcraft/modify-weld-2af1ef2b36b0.webp)

## Choose a combine command

The result depends on the stacking order, not on the order in which you select the shapes. The shape you drew first is at the back.

| Command | What is left |
| --- | --- |
| **Weld** | One outline around all selected shapes |
| **Subtract** | The back shape, with the area of the front shape cut away |
| **Subtract All** | The back shape, with every other selected shape cut away |
| **Intersect** | Only the area where the shapes overlap |
| **Minus Back** | The front shape, with the area of the back shape cut away |

The panel also has **Crop**, **Divide** and **Exclude** in the **Combine** section, and **Trim**, **Merge** and **Outline** in the **Pathfinder** section. Try them on a copy of your shapes and press **Ctrl+Z** if the result is not what you want. Each command is one undo step.

To change which shape is at the back, select it and use **Object › Arrange › Send to Back** (**Ctrl+Shift+[**) or **Bring to Front** (**Ctrl+Shift+]**).

## Add an offset outline

An offset is a new outline at a fixed distance from a shape. The original shape stays.

1. Select one or more shapes.
2. Click the **Offset** tab, or choose **Object › Path › Offset Path…**.
3. Choose **Offset** for an outline outside the shape, or **Internal Offset** for one inside it.
4. Type the **Distance** in millimetres. The canvas previews the new outline in blue.
5. Choose a **Corner** style: sharp (miter), round or clipped (bevel).
6. Choose **Apply**. **Cancel** leaves the document as it was.

![The welded circle and star with a second, larger outline around it at a distance of 4 mm and with rounded corners. The Offset panel shows Offset selected, Distance 4 mm, the round Corner button, Weld overlapping offsets, Cancel and Apply.](https://media.craft.wiki/stencilcraft/offset-preview-f31cb480f600.webp)

| Option | What it does |
| --- | --- |
| **Offset** / **Internal Offset** | Outline outside the shape, or inside it. An internal offset makes outlines smaller and holes larger |
| **Distance** | The gap between the shape and the new outline |
| **Corner** | Miter keeps outside corners sharp, round rolls around them, bevel clips them |
| **Weld overlapping offsets** | Joins the new outlines of several shapes into one where they overlap |

**Effect › Path › Offset…** and **Effect › Path › Internal Offset…** open the same panel with that kind already chosen.

The new outline is made of straight segments that follow the curve closely. It is added to the same operation as the original, so it is cut too. If you want it as a guide only, hide it or delete it before you export.

:::note
An offset outline is a shape in your document. [Kerf compensation](/apps/stencilcraft/compensate-for-kerf/) is different: it is applied only when you export and does not add shapes.
:::

## Related guides

- [Replicate copies](/apps/stencilcraft/replicate-copies/)
- [Add weed lines and bridges](/apps/stencilcraft/add-weed-lines-and-bridges/)
- [Create a rosette and decorative label](/apps/stencilcraft/create-geometric-and-label-artwork/)
