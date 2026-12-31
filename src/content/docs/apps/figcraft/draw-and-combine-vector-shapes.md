---
title: Draw and combine vector shapes
description: Draw shapes, combine them with boolean groups such as Union and Subtract, edit a path's points in vector edit mode, and turn the result into one flat path.
sidebar:
  order: 14
type: guide
category: Draw and text
summary: Build icons from simple shapes with boolean groups and point editing.
cover: https://media.craft.wiki/figcraft/guide-vector-boolean-0bf4290ee846.webp
parent: workflows
---

Most icons and illustrations start as a few simple shapes. This guide shows how to draw shapes, combine them with boolean groups, edit the points of a path, and flatten the result. The examples are a crescent moon made from two circles and a speech bubble made from a rounded rectangle and a triangle.

## Draw the shapes

Choose a shape tool from the toolbar at the bottom, then drag on the canvas.

| Tool | Key | Notes |
| --- | --- | --- |
| **Rectangle** | **R** | Set **Corner radius** in the **Appearance** section to round the corners. |
| **Ellipse** | **O** | The **Arc** section has **Start**, **Sweep** and **Ratio**, to make a pie slice or a ring. |
| **Line**, **Arrow** | **L**, **Shift+L** | |
| **Polygon**, **Star** | None | They are in the shape tools' menu in the toolbar. |
| **Pen** | **P** | Click to place points one by one. |
| **Pencil** | **Shift+P** | Drag to draw freehand. |

Set a shape's color in the **Fill** section of the Design panel, and its outline in **Stroke**.

## Combine shapes with a boolean group

A boolean group combines the shapes inside it into one outline. The shapes stay in the group, so you can still move and resize each of them.

1. Place the shapes so they overlap. The order in the Layers panel matters for **Subtract**: the layers on top are cut out of the bottom one.
2. Select the shapes.
3. Choose an operation from **Object › Boolean groups**.

| Command | Shortcut | Result |
| --- | --- | --- |
| **Union selection** | **Alt+Shift+U** | The shapes joined into one. |
| **Subtract selection** | **Alt+Shift+S** | The bottom shape with the shapes above it cut out. |
| **Intersect selection** | **Alt+Shift+I** | Only the area where the shapes overlap. |
| **Exclude selection** | **Alt+Shift+E** | Everything except the area where the shapes overlap. |

The new layer is named after its operation, such as **Union** or **Subtract**, and holds the shapes.

![A new file with an Icons frame. On the left an orange crescent moon, made by a Subtract group: its Cutout ellipse is selected and shows as a thin circle outline over the moon. On the right a green speech bubble made by a Union group. The Layers panel shows the Subtract group open with the Cutout and Moon ellipses inside it](https://media.craft.wiki/figcraft/guide-vector-boolean-0bf4290ee846.webp)

To change the result later:

- Open the group in the Layers panel and select a shape inside it. Move it, resize it or change its corner radius, and the outline updates.
- Select the group and choose another command from **Object › Boolean groups** to change its operation.
- With two or more layers selected, **Subtract top layer from each** and **Intersect each with top layer** use the top layer to cut every other layer, each in a boolean group of its own.

## Edit the points of a path

1. Double-click a shape or a path to enter vector edit mode. The toolbar changes to the editing tools.
2. Click a point to select it.
3. Drag the points, or use the **Point** section of the Design panel.
4. Click **Done**, or press **Esc**, to leave vector edit mode.

![The Ridge path is in vector edit mode, with a point on each corner and one point selected. The toolbar at the bottom shows the editing tools and a Done button. The Point section of the Design panel shows the point's X 150 and Y 310, a Corner radius of 0, Mirroring set to No mirroring, and End point and Join menus](https://media.craft.wiki/figcraft/guide-vector-edit-309fc30aa54d.webp)

| Editing tool | Key | Use it to |
| --- | --- | --- |
| **Move** | **V** | Select and drag points and segments. |
| **Pen** | **P** | Add points and draw more of the path. |
| **Bend** | Hold **Ctrl** | Bend a segment into a curve. |
| **Paint bucket** | **Shift+B** | Fill a closed region of the path. |
| **Lasso** | **Q** | Select points by drawing around them. |
| **Cut** | **X** | Cut the path. |
| **Eraser** | **Shift+E** | Erase parts of the path. |
| **Variable width** | **Shift+W** | Add width points, so a stroke gets thicker and thinner along the path. |

With a point selected, the **Point** section has its **Position**, a **Corner radius** for that corner only, and **Mirroring** for its curve handles: **No mirroring**, **Mirror angle** or **Mirror angle and length**.

The **Vector** menu has more commands for the selected points: **Join selection** (**Ctrl+J**), **Smooth join selection** (**Ctrl+Shift+J**) and **Delete and heal selection** (**Shift+Delete**), which removes a point and closes the gap. **Simplify vector**, **Reverse path direction** and **Offset path** are there too.

## Merge regions with the shape builder

The **Shape builder** (**Shift+M**) works on overlapping shapes directly. Select the shapes and choose the tool. Click or drag across the regions you want to join. The toolbar has two modes, **Merge regions** and **Remove regions**. Hold **Alt** to use the other one for a moment. Press **Enter**, or click **Done**, to finish.

## Flatten the result

A boolean group stays editable, which is what you want while you design. When you need one plain path, for example before you export an icon, select the layers and use one of these:

- **Object › Boolean groups › Flatten boolean** turns a boolean group into one path.
- **Object › Flatten** turns the selected layers into plain paths.
- **Object › Outline stroke** (**Ctrl+Alt+O**) turns a stroke into a filled shape.

These commands replace the editable shapes, so keep a copy if you may want to change them.

## Related

- [Workflows](/apps/figcraft/workflows/)
- [Add and format text](/apps/figcraft/add-and-format-text/)
- [Create components and variants](/apps/figcraft/create-components-and-variants/)
- [Export layers and frames](/apps/figcraft/export-layers-and-frames/)
