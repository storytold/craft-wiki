---
title: Blend nodes with a mask
description: Combine two images in MaterialCraft with a Blend node, choose a blending mode and opacity, and use a grayscale mask to decide where each image shows.
sidebar:
  order: 12
type: guide
category: Build a graph
summary: Combine two images with a Blend node, a mode and a mask.
cover: https://media.craft.wiki/materialcraft/blend-mask-modes-87f4ec92fc43.webp
parent: workflows
---

The **Blend** node puts one image over another. It is the node you use most: to lay a color over a base, to add detail to a height map, or to show one image in some places and another image elsewhere. This guide covers its three inputs, its blending modes and the use of a mask. The examples come from the Glazed_tiles graph in [Build your first material graph](/apps/materialcraft/build-a-material-graph/).

## Connect a Blend node

1. Point at the graph, press **Space**, type `blend` and press **Enter**. You can also click **Blend** in the row of node buttons above the graph.
2. Connect the two images and, if you want one, a mask. The node has three input ports, from top to bottom:

| Input | What to connect |
| --- | --- |
| **Foreground** | The image on top |
| **Background** | The image underneath |
| **Opacity** | A grayscale image used as a mask. Leave it empty to blend the whole image evenly. |

3. Connect the node's output to the next node, or to an **Output** node.

## Show an image only where a mask is white

With the **Copy** mode and a mask, the Blend node works as a stencil. Where the mask is white you see the foreground. Where it is black you see the background. Grays mix the two.

In Glazed_tiles, the base color is made this way:

1. A **Gradient map** that colors a cloud noise in teal goes into **Foreground**.
2. A dark **Uniform color** goes into **Background**.
3. A **Tile generator grayscale** node goes into **Opacity**. Its tiles are white and the gaps between them are black.

The result is teal tiles with dark gaps. Change the tile pattern and the base color follows, because the mask is the same image that later shapes the height and the roughness.

To make a mask from a noise, put a **Levels** node after it and pull the input handles together, so that the grays turn into black and white. [Adjust levels](/apps/materialcraft/workflows/#adjust-levels) describes the Levels editor.

## Choose a blending mode and opacity

Select the Blend node. Its settings are in **Properties**, under **Specific parameters**. If the long **Base parameters** section is in the way, click the arrow at the left of its header to fold it.

![The Blend node that feeds the Basecolor output is selected in the Glazed_tiles graph. In Properties, the Blending mode list is open below the Opacity slider and shows Copy, checked, then Add (Linear dodge), Subtract, Multiply, Add Sub, Max (Lighten), Min (Darken), Switch, Divide, Overlay, Screen, Soft light and Difference. The 2D View shows the teal tiles with dark gaps](https://media.craft.wiki/materialcraft/blend-mask-modes-87f4ec92fc43.webp)

| Setting | What it does |
| --- | --- |
| **Opacity** | How much of the foreground is used, from 0 to 1. With a mask connected, the mask is weighted by this value. |
| **Blending mode** | How the foreground is combined with the background. See the table below. |

**Alpha blending** and **Alpha interpretation** (**Source alpha**, **Ignore alpha**, **Straight** or **Premultiplied**) set how the alpha channels of the images are treated.

The **Blending mode** list has 16 modes. These are the ones you reach for first:

| Mode | Result |
| --- | --- |
| **Copy** | The foreground replaces the background. This is the default, and the mode to use with a mask. |
| **Add (Linear dodge)** | Adds the foreground to the background. The result gets lighter. |
| **Subtract** | Takes the foreground away from the background. The result gets darker. |
| **Multiply** | Multiplies the two. White in the foreground changes nothing, and darker values darken the background. |
| **Max (Lighten)** | Keeps the lighter of the two at each pixel |
| **Min (Darken)** | Keeps the darker of the two at each pixel |
| **Screen** | The opposite of Multiply. Black in the foreground changes nothing, and lighter values lighten the background. |
| **Overlay** | Raises the contrast: light parts get lighter and dark parts get darker |
| **Difference** | The difference between the two images |

The list also has **Add Sub**, **Switch**, **Divide**, **Soft light**, **Color dodge**, **Color burn** and **Hard light**.

## Add detail to a height map

A low opacity lets you add a little of one image to another. In Glazed_tiles, the height map is the tile pattern with a small amount of cloud noise on it, so the tiles are not perfectly flat:

1. The cloud noise goes into **Foreground** and the tile pattern into **Background**. Nothing is connected to **Opacity**.
2. **Blending mode** is **Multiply**, so the noise darkens the white tiles and leaves the black gaps black.
3. **Opacity** is 0.3, so the effect is slight.

## Swap the foreground and the background

If the result is the wrong way round, you do not have to reconnect the wires by hand. Click the wire into **Foreground**, **Shift**+click the wire into **Background**, and press **X**. The two wires swap where they come from.

## Related

- [Build your first material graph](/apps/materialcraft/build-a-material-graph/)
- [Add noises and patterns from the Library](/apps/materialcraft/add-noises-and-patterns/)
- [Make height, normal and roughness maps](/apps/materialcraft/make-height-normal-and-roughness-maps/)
- [Edit wires](/apps/materialcraft/workflows/#edit-wires)
