---
title: Make height, normal and roughness maps
description: Turn one grayscale pattern into a height map, a normal map and a roughness map in MaterialCraft, and connect them to the right outputs.
sidebar:
  order: 13
type: guide
category: Build a graph
summary: Get height, normal and roughness from one grayscale pattern.
cover: https://media.craft.wiki/materialcraft/height-normal-aeaba4dc0c76.webp
parent: workflows
---

A material is more than its color. The height map says which parts stand out, the normal map tells the light how the surface tilts, and the roughness map says where it is glossy or dull. In MaterialCraft you usually make all three from the same grayscale image, so they always match. This guide does that for the Glazed_tiles graph from [Build your first material graph](/apps/materialcraft/build-a-material-graph/).

## Make the height map

A height map is a grayscale image. White is the highest point and black is the lowest.

1. Start from a grayscale pattern. Glazed_tiles uses a **Tile generator grayscale** node: white tiles with black gaps.
2. Add anything that should change the surface. Glazed_tiles blends a little cloud noise over the tiles with a **Blend** node, as described in [Blend nodes with a mask](/apps/materialcraft/blend-with-a-mask/#add-detail-to-a-height-map).
3. Connect the result to the **Output** node whose **Component Usage** is **Height**. In a graph made from the **Material outputs** template, that node is named Height.

Soft edges in the height map give rounded edges on the surface. A **Blur** node after the pattern softens them, and a **Levels** node sharpens them again.

## Make the normal map

The **Normal** node converts a height map to a tangent-space normal map.

1. Add a **Normal** node: point at the graph, press **Space**, type `normal` and press **Enter**.
2. Connect the height map to its input. Use the same image that feeds the Height output.
3. Connect its output to the **Output** node whose usage is **Normal**.
4. Select the Normal node and set **Intensity** in **Properties**. A higher value gives a stronger relief.

![The Normal node is selected in the Glazed_tiles graph. Properties shows its three settings: Intensity at 4, OpenGL normals unchecked and Height in alpha checked. The 2D View shows the normal map: sixteen blue-violet tiles with lighter and darker edges](https://media.craft.wiki/materialcraft/height-normal-aeaba4dc0c76.webp)

| Setting | What it does |
| --- | --- |
| **Intensity** | How strong the relief is |
| **OpenGL normals** | Off: the normal map uses the DirectX convention. On: it uses the OpenGL convention. The two differ in the direction of the green channel. |
| **Height in alpha** | Stores the height in the alpha channel of the normal map |

Choose the convention your game engine or 3D app expects. The 3D View has a matching setting, **Flip normal map Y (DirectX)**, in its material properties. Keep the two in step: if you turn **OpenGL normals** on, turn **Flip normal map Y (DirectX)** off, or the light in the 3D View falls on the wrong side of every edge. [Preview a material in the 3D View](/apps/materialcraft/preview-in-the-3d-view/#change-the-material-settings) shows where that setting is.

## Make the roughness map

In a roughness map, black is glossy and white is dull. The tile pattern already separates the glazed tiles from the gaps, so it only needs new gray values.

1. Add a **Levels** node and connect the tile pattern to it.
2. Select it. In the Levels editor in **Properties**, set the output range so that the white tiles become dark gray and the black gaps become light gray. Glazed_tiles uses 0.85 for **Level out low** and 0.2 for **Level out high**. A low value that is larger than the high value inverts the image.
3. Connect the Levels node to the **Output** node whose usage is **Roughness**.

The tiles are now glossy and the gaps are dull. [Adjust levels](/apps/materialcraft/workflows/#adjust-levels) describes the Levels editor.

## Use the filters in the Library

The atomic nodes above are enough for most materials. The **Library** has more nodes for the same jobs:

| Library category | Entries |
| --- | --- |
| **Filters › Normal map** | **Height to normal world units**, **Normal sobel**, **Normal blend**, **Normal combine**, **Normal intensity**, **Normal invert**, **Normal to height** and more |
| **Filters › Effects** | **Ambient occlusion (HBAO)**, **Curvature**, **Bevel**, **Edge detect** and more |
| **Filters › Adjustments** | **Invert grayscale**, **Histogram scan**, **Contrast/luminosity grayscale**, **Auto levels** and more |

Add them as described in [Add noises and patterns from the Library](/apps/materialcraft/add-noises-and-patterns/).

## Check the maps

- Double-click a node to see its image in the **2D View**.
- Look at the **3D View**. The base color, normal, roughness and height outputs all show on the shape. If the relief looks inside out, check the two normal settings above.
- Click the graph in the **Explorer**. The **Outputs** list in **Properties** shows each output's usage and identifier, so you can see that every map is connected to the right output.

## Related

- [Blend nodes with a mask](/apps/materialcraft/blend-with-a-mask/)
- [Preview a material in the 3D View](/apps/materialcraft/preview-in-the-3d-view/)
- [Export texture maps](/apps/materialcraft/export-texture-maps/)
- [Workflows](/apps/materialcraft/workflows/)
