---
title: Add dimensions
description: Dimension lengths, diameters and radii in CADCraft, continue a row of dimensions, add a leader note and change the dimension style.
sidebar:
  order: 14
type: guide
category: Annotate and lay out
summary: Dimension a part, add a leader note and set the dimension style.
cover: https://media.craft.wiki/cadcraft/guide-dimensions-519652b02a2a.webp
parent: workflows
---

This guide dimensions the plate from the earlier guides: its width and height, the notch, the center bore and a rounded corner, with a leader note for the holes. Then it changes how the dimensions look with the dimension style.

Make a layer for dimensions first and set it current, so that you can hide or recolor them all at once. See [Organize a drawing with layers](/apps/cadcraft/organize-with-layers/).

![The plate with green dimensions: 90 and 30 in a row along the top, 80 down the left side, 120 along the bottom, a diameter of 28 across the center bore, R8 at the rounded corner, and a leader with the note 4 HOLES DIA 10 pointing at a hole](https://media.craft.wiki/cadcraft/guide-dimensions-519652b02a2a.webp)

## Dimension a length

1. Choose **Dimension › Linear**, click **Linear** in the **Dimension** group of **Tool Sets**, or type `dimlinear` or `dli`.
2. At **Specify first extension line origin**, click one end of the length. Object snaps make this exact: see [Draw with coordinates and object snaps](/apps/cadcraft/draw-with-coordinates-and-snaps/).
3. At **Specify second extension line origin**, click the other end.
4. Move the crosshairs to where the dimension line should be, and click. Move sideways for a vertical dimension, or up or down for a horizontal one.

The command line reports the value, such as `Dimension text = 90`.

The plate's lower corners were rounded and beveled, so its bottom line is shorter than the plate. For the overall width, type the corner points instead of clicking: `0,0`, then `120,0`, then a point below the plate such as `60,-14`. The height works the same way with `0,0`, `0,80` and `-14,40`.

To dimension the full length of a line in one step, press **Enter** at the first prompt, then click the line.

To write your own text, type `t` before you place the dimension line, then the text. Type `<>` where the measured value should go, such as `<> REF`. The prompt also offers **Mtext**, **Angle**, **Horizontal**, **Vertical** and **Rotated**.

**Dimension › Aligned** (`dimaligned` or `dal`) asks for the same two points and measures the distance between them, parallel to the line through them. Use it for sloping edges, such as a chamfer.

## Continue a row of dimensions

1. Place a linear dimension.
2. Choose **Dimension › Continue**, or type `dimcontinue` or `dco`.
3. Click the next point. A new dimension starts where the last one ended, on the same line.
4. Click more points, or press **Enter** to finish.

**Dimension › Baseline** (`dimbaseline` or `dba`) works the same way, but measures every dimension from the first point of the last one.

## Dimension circles and arcs

1. Choose **Dimension › Diameter** (`dimdiameter` or `ddi`) or **Dimension › Radius** (`dimradius` or `dra`).
2. Click the circle or arc.
3. Click where the text should go.

Diameters are marked with `Ø` and radii with `R`.

## Add a leader note

1. Choose **Dimension › Multileader**, or type `mleader` or `mld`.
2. Click where the arrowhead points.
3. Click where the text starts.
4. Type the text and press **Enter**.

## Change a dimension

A dimension stays attached to the objects it was snapped to. When you move a line that a dimension measures to, that end of the dimension moves with it.

To replace a dimension's text, choose **Modify › Object › Edit Text...**, or type `ed`, and click the dimension. The **Dimension › Align Text** submenu places the text: **Home**, **Left**, **Center**, **Right** and **Angle**.

## Set the dimension style

A dimension style holds the sizes and formats that dimensions use. A new metric drawing uses the `ISO-25` style, and a new drawing in inches uses `Standard`.

1. Choose **Format › Dimension Style...**, or type `d`. The **Dimension Style Manager** lists the styles and previews the selected one.
2. Select a style and click **Modify...**. Or click **New...** to make another style, and **Set Current** to use a style for new dimensions.
3. Change the values on the tabs, then click **OK**.

![The Modify Dimension Style dialog for ISO-25 with its Lines, Symbols and Arrows, Text, Fit, Primary Units, Alternate Units and Tolerances tabs. The Text tab is open, with Text color, Text height 2.5, Text offset, Text style and a preview of sample dimensions](https://media.craft.wiki/cadcraft/guide-dimension-style-c51e693cc46c.webp)

| Tab | Some of what you can set |
| --- | --- |
| **Lines** | The color, linetype and lineweight of dimension and extension lines, **Ext line ext** and **Ext line offset** |
| **Symbols and Arrows** | **Arrow 1**, **Arrow 2**, **Arrow size**, **Center mark size** and **Leader arrow** |
| **Text** | **Text color**, **Text height**, **Text offset**, **Text style** and where the text sits |
| **Primary Units** | **Dim units**, **Precision**, **Decimal separator**, **Dim prefix**, **Dim suffix** and **Zero suppression** |

The manager also has **Override...**, **Compare...** and **Delete**. The **Properties** palette shows the current dimension style when nothing is selected.

## Related

- [Workflows](/apps/cadcraft/workflows/)
- [Draw with coordinates and object snaps](/apps/cadcraft/draw-with-coordinates-and-snaps/)
- [Hatch an area](/apps/cadcraft/hatch-an-area/)
- [Set up a layout with a viewport](/apps/cadcraft/set-up-a-layout/)
