---
title: Draw and animate shape layers
description: Draw rectangles, ellipses, stars and pen paths on shape layers in EffectCraft, set their fill and stroke, and animate them with Trim Paths and Repeater.
sidebar:
  order: 12
type: guide
category: Compositions and layers
summary: Draw vector shapes, then draw a line on over time or repeat a shape in a row.
cover: https://media.craft.wiki/effectcraft/shape-layers-trim-paths-6b242f106515.webp
parent: workflows
---

A shape layer holds vector shapes: paths with a fill, a stroke, or both. Shapes stay sharp at any size, and every part of one can be animated. This guide draws shapes with the shape tools and the Pen tool, shows how a shape layer is put together, and uses two operators: **Trim Paths** to draw a line on over time, and **Repeater** to make a row of copies.

On a Mac, use **⌘** in place of **Ctrl**, and **Option** in place of **Alt**.

## Draw a shape

1. Choose **Edit › Deselect All** (**Ctrl+Shift+A**), so no layer is selected. Then the tool makes a new shape layer.
2. Right-click the shape tool in the toolbar and pick **Rectangle Tool**, **Rounded Rectangle Tool**, **Ellipse Tool**, **Polygon Tool** or **Star Tool**.
3. Set the **Fill** and **Stroke** colors and the stroke width, which appear in the toolbar while a shape tool is active.
4. Drag in the Composition panel.

For a freeform shape, use the **Pen Tool** and click to place each point.

What the tool does depends on the selection:

| Selected | Result |
| --- | --- |
| No layer | A new shape layer. |
| A shape layer, with **Tool Creates Shape** on in the toolbar | A new shape group inside that layer. |
| A shape layer, with **Tool Creates Mask** on in the toolbar | A mask on that layer. See [Use masks and track mattes](/apps/effectcraft/masks-and-track-mattes/). |

**Layer › New › Shape Layer** also adds a shape layer.

## How a shape layer is built

Twirl the layer open in the Timeline. Under **Contents**, each shape you drew is a group such as **Shape 1** or **Ellipse 1**. A group holds:

- a path, for example **Path 1**, or a rectangle, ellipse or polystar,
- paint, for example **Stroke 1**,
- its own **Transform**, with **Anchor Point**, **Position**, **Scale**, **Skew**, **Skew Axis**, **Rotation** and **Opacity**. This moves the group inside the layer and is separate from the layer's own **Transform**.

Select several groups and choose **Layer › Group Shapes** (**Ctrl+G**) to put them in one group, or **Layer › Ungroup Shapes** (**Ctrl+Shift+G**) to take a group apart.

## Add paths, paint and operators

Click **Add:** on the **Contents** row to add an item to the layer. A group has a **Contents** list of its own for its path and paint.

![The Add menu open over the Timeline of the Shapes composition. It lists Group (empty), then Rectangle, Ellipse, Polystar and Path, then Fill, Stroke, Gradient Fill and Gradient Stroke, then Front, Bevel, Side and Back colors, then Merge Paths, Offset Paths, Pucker & Bloat, Repeater, Round Corners, Trim Paths, Twist, Wiggle Paths, Wiggle Transform and Zig Zag](https://media.craft.wiki/effectcraft/shape-layers-add-menu-818bc2f9483f.webp)

| Part of the menu | Items |
| --- | --- |
| Paths | **Rectangle**, **Ellipse**, **Polystar**, **Path** |
| Paint | **Fill**, **Stroke**, **Gradient Fill**, **Gradient Stroke** |
| Operators | **Merge Paths**, **Offset Paths**, **Pucker & Bloat**, **Repeater**, **Round Corners**, **Trim Paths**, **Twist**, **Wiggle Paths**, **Wiggle Transform**, **Zig Zag** |

**Group (empty)** adds an empty group. **Front: Color**, **Bevel: Color**, **Side: Color** and **Back: Color** color the surfaces of extruded shapes in 3D.

## Draw a line on with Trim Paths

Trim Paths shows only part of a path. Animating it makes a line draw itself.

1. Draw an open path with the **Pen Tool**, with a stroke and no fill.
2. Twirl the layer open, click **Add:** beside **Contents**, and choose **Trim Paths**.
3. Twirl **Trim Paths 1** open. Go to the first frame, set **End** to 0, and click the stopwatch beside **End**.
4. Move to a later time, for example 0:00:02:00, and set **End** to 100.

| Property | What it does |
| --- | --- |
| **Start**, **End** | The part of the path that is drawn, in percent of its length. |
| **Offset** | Shifts that part along the path, as an angle. |
| **Trim Multiple Shapes** | **Simultaneously** trims every path at once. **Individually** trims them one after another. |

![The Shapes composition at 0:00:01:12. The Route layer is twirled open to Trim Paths 1, with Start at 0, End animated at 70 between two keyframes, Offset at 0 and Trim Multiple Shapes set to Simultaneously. In the Composition panel the light blue zigzag line is drawn about two thirds of the way along its path, beside an orange star and a row of red dots that fade out](https://media.craft.wiki/effectcraft/shape-layers-trim-paths-6b242f106515.webp)

## Make a row of copies with Repeater

1. Choose **Edit › Deselect All** (**Ctrl+Shift+A**). With a shape layer still selected, the tool would add the dot to that layer instead of making a new one.
2. Draw one small shape, for example a dot with the **Ellipse Tool**.
3. Twirl the new layer open, click **Add:** beside **Contents** and choose **Repeater**.
4. Twirl **Repeater 1** open and set **Copies**.
5. Twirl its **Transform** open and set **Position** to the step between one copy and the next, for example 100 across and 0 down.

Each copy is moved, scaled and rotated by the Repeater's **Transform** once more than the copy before it. **Start Opacity** and **End Opacity** fade across the row: the dots in the picture above go from 100 to 10. **Offset** shifts where the row starts, and **Composite** sets whether later copies are drawn **Below** or **Above** earlier ones.

## Turn text into shapes

Select a text layer and choose **Layer › Create › Create Shapes from Text** to get a shape layer with the outline of each letter, which you can then trim, repeat or reshape.

## Related

- [Create a composition and add layers](/apps/effectcraft/create-a-composition/)
- [Animate with keyframes and easing](/apps/effectcraft/animate-with-keyframes/)
- [Use masks and track mattes](/apps/effectcraft/masks-and-track-mattes/)
- [Workflows](/apps/effectcraft/workflows/)
