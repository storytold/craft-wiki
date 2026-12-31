---
title: Draw with coordinates and object snaps
description: Place points exactly in CADCraft by typing coordinates, snapping to existing geometry and using the drafting aids.
sidebar:
  order: 10
type: guide
category: Draw and edit
summary: Type exact coordinates and snap new points to existing geometry.
cover: https://media.craft.wiki/cadcraft/guide-snap-endpoint-82b7d3a88255.webp
parent: workflows
---

This guide draws the outline of a 120 × 80 mm plate with typed coordinates, then shows how to start new geometry exactly on what is already there with object snaps. The same plate is used in the other CADCraft guides.

## Type the points of a shape

New drawings use inches. The plate is in millimeters, so start a metric drawing first: on the **Start** tab, choose **New (metric)**.

Every prompt that asks for a point accepts typed coordinates. Press **Enter** after each line.

1. Type `line`. The command line asks **Specify first point**.
2. Type `0,0` for the lower left corner.
3. Type `@120,0`. The `@` makes the point relative to the last one, so this draws 120 units to the right.
4. Type `@0,80`, then `@-120,0`.
5. Type `c` to close the shape and end the command. **Close** appears in the prompt's options once you have drawn two segments.

| You type | The point it gives |
| --- | --- |
| `30,20` | X 30, Y 20, measured from the origin |
| `@30,20` | 30 along X and 20 along Y from the last point |
| `@80<90` | 80 units from the last point, at 90 degrees |
| `50` | 50 units from the last point, in the direction the crosshairs are from it |

Angles are measured counterclockwise from the positive X axis, so `@80<90` goes straight up.

A circle works the same way. Type `circle`, then `15,15` for the center. The prompt asks for a radius: type `d` to give a diameter instead, then `10`.

The status bar shows the coordinates of the crosshairs as you move them.

## Snap to existing geometry

An object snap puts the point you click exactly on a feature of an object, such as the end of a line or the center of a circle. While a command asks for a point, move the crosshairs near the feature. A green marker and the name of the snap appear, and a click lands on that point.

![The LINE command asks for its first point. The crosshairs are near the lower right corner of the plate outline, where a green square marker and an Endpoint label show the snap, and the prompt at the crosshairs reads X 120](https://media.craft.wiki/cadcraft/guide-snap-endpoint-82b7d3a88255.webp)

**F3** turns object snaps on or off. So does the **Object Snap (F3)** button on the status bar.

### Choose the snaps that stay on

1. Choose **Tools › Drafting Settings...**, or click **Drafting Settings** at the right end of the status bar. You can also type `ds`.
2. Under **Object Snap**, select the snaps you want. A new drawing starts with **Endpoint**, **Center**, **Intersection** and **Extension**.
3. Close the dialog. Your choices apply at once.

![The Drafting Settings dialog with its Snap and Grid, Polar Tracking and Object Snap sections. Under Object Snap, Endpoint, Center, Intersection and Extension are selected. Below are the Dynamic Input options and Ortho](https://media.craft.wiki/cadcraft/guide-drafting-settings-5f1528e4c01b.webp)

The dialog lists these snaps: **Endpoint**, **Midpoint**, **Center**, **Geometric Center**, **Node**, **Quadrant**, **Intersection**, **Extension**, **Insertion**, **Perpendicular**, **Tangent**, **Nearest**, **Apparent Intersection** and **Parallel**.

### Use a snap for one point

To use a snap that isn't on, or to make sure you get one particular snap, ask for it at the prompt. It applies to the next point only.

- Hold **Shift** and right-click in the drawing, then choose the snap from the menu.
- Or type its short name and press **Enter**. The prompt changes, for example to **Midpoint of**. Then click the object.

![The object snap menu open over the drawing during the LINE command. It lists Temporary track point, From, Mid Between 2 Points, Point Filters, the snap modes from Endpoint to Nearest, None and Osnap Settings](https://media.craft.wiki/cadcraft/guide-snap-menu-09f508fbd398.webp)

| Type | Snap |
| --- | --- |
| `end` | Endpoint |
| `mid` | Midpoint |
| `cen` | Center |
| `gcen` | Geometric Center |
| `qua` | Quadrant |
| `int` | Intersection |
| `app` | Apparent Intersection |
| `ext` | Extension |
| `per` | Perpendicular |
| `tan` | Tangent |
| `par` | Parallel |
| `nod` | Node |
| `ins` | Insertion |
| `nea` | Nearest |
| `non` | None: ignore the snaps for this point |

The menu also has **From**, which asks for a base point first, and **Mid Between 2 Points**, which asks for two points and gives the point halfway between them. **Osnap Settings...** at the bottom opens the Drafting Settings dialog.

## Keep lines straight and on angle

These aids are buttons on the status bar, and each has a function key. Their settings are in the Drafting Settings dialog.

| Aid | Key | What it does | Settings |
| --- | --- | --- | --- |
| **Ortho** | **F8** | Keeps new segments horizontal or vertical | None |
| **Polar Tracking** | **F10** | Guides the crosshairs along set angles | **Increment angle**, 90 degrees to start with, and **Additional angles** |
| **Object Snap Tracking** | **F11** | Tracks along lines through snap points | **Track orthogonally only** or **Track using all polar angle settings** |
| **Snap** | **F9** | Moves the crosshairs in fixed steps | **Snap X spacing** and **Y** |
| **Grid** | **F7** | Shows the grid | **Grid spacing** and **Major line every** |
| **Dynamic Input** | **F12** | Shows the prompt and the fields for the point next to the crosshairs | **Polar (distance < angle)** or **Cartesian (x, y)**, and **Relative** or **Absolute**, for the second and next points |

Ortho and polar tracking work well with the last row of the first table: point the crosshairs along the direction you want, type a distance and press **Enter**.

## Related

- [Workflows](/apps/cadcraft/workflows/)
- [Trim, extend, offset and fillet](/apps/cadcraft/trim-extend-offset-and-fillet/)
- [Add dimensions](/apps/cadcraft/add-dimensions/)
- [Getting started](/apps/cadcraft/getting-started/)
