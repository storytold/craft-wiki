---
title: Mask a layer
description: Add a mask to a TextureCraft layer, build it from generators, smart masks, fills and paint, look at the mask on the model, and invert, copy or remove it.
sidebar:
  order: 14
type: guide
category: Layers and painting
summary: Show a layer only where you want it, with generators, smart masks and paint.
cover: https://media.craft.wiki/texturecraft/mask-generator-4d99a46de531.webp
parent: workflows
---

A mask decides where a layer shows. White parts of the mask show the layer, black parts hide it, and grays show it partly. This guide shows how to add a mask, how to fill it with a generator that follows the shape of the model, and how to check and change it. It documents TextureCraft 0.7.4.

The example puts blue paint over a wooden crate and wears the paint off along the edges.

## Add a mask

1. Select the layer in the **Layers** panel.
2. Choose **Add mask** in the panel's toolbar and pick the kind of mask:

| Mask | What you get |
| --- | --- |
| **White** | A mask that shows the whole layer. Add effects to hide parts |
| **Black** | A mask that hides the whole layer. Add effects to show parts |
| **Bitmap** | A mask made from an image in the project or from a brush alpha |
| **Color selection** | A mask that shows the layer on the colors you pick from the baked ID map |
| **Height combination** | A mask that shows the layer where its height is above the layers below |

The mask appears as a second thumbnail on the layer's row, to the right of the layer's own thumbnail.

| To | Do this |
| --- | --- |
| Work on the mask | Click the mask thumbnail |
| Work on the layer again | Click the layer's thumbnail |
| See the mask on the model | **Alt**+click the mask thumbnail |
| Turn the mask off or on | **Shift**+click the mask thumbnail |

## Add a generator

A generator makes a mask from the baked mesh maps, so it follows the edges and cavities of your model. [Bake the mesh maps](/apps/texturecraft/bake-mesh-maps/) first.

1. Click the mask thumbnail to select the mask.
2. Choose **Add effect** in the toolbar, then **Generator**.
3. In **Properties**, click the generator's name under **Generator** and pick one from the list.
4. Adjust its **Parameters**.

![Painting mode with the 3D view only: the crate's blue paint is worn off along the edges, where the oak shows through. In the Layers panel the fill layer Blue paint is open and shows its two mask effects, Invert above Edge wear, with Edge wear selected. The Properties panel shows the generator Worn Metal Edges with Seed, Invert, Wear Coverage, Wear Definition, Pattern Influence, Pattern Repeats, Edge Falloff and Keep Recesses Clean, and the Assets panel shows smart masks](https://media.craft.wiki/texturecraft/mask-generator-4d99a46de531.webp)

TextureCraft 0.7.4 has these generators:

| Generator | What it selects |
| --- | --- |
| **Worn Metal Edges** | Convex edges, from the curvature map |
| **Exposed Glass Fibers** | Worn edges that fade into a pattern, like a fiberglass coating |
| **Dirt** | Crevices, from the ambient occlusion map |
| **Rust Runoff** | Rust in the hidden areas, running down the mesh in drips |
| **Thin areas** | Thin parts, from the thickness map |
| **Curvature**, **Ambient Occlusion** | The baked map of that name, as it is |
| **Position** | A gradient along an axis, from bottom to top at first |
| **World Space Normals** | The axes of the world space normal, combined into one gray |
| **Light** | Surfaces that face a direction, such as up for dust |
| **3D Distance** | White around a point, fading with the distance from it |
| **3D Linear Gradient** | A gradient from a start point to an end point |
| **UV Border Distance** | White at the borders of the UV islands, fading towards their insides |
| **Grayscale Conversion** | An image turned gray |
| **UV Random Color** | One random value for each UV island |
| **UV Checker** | A checker over each UV tile, for checking a layout |

If a generator needs a mesh map that is not baked, its **Properties** say which one and offer a **Bake** button.

In the picture, the **Worn Metal Edges** generator is white on the edges, which would show the blue paint only there. The **Invert** effect above it turns the mask around, so the paint shows everywhere except on the edges.

## Stack effects in a mask

A mask can hold several effects. They are listed under the layer, and each one works on the result of the effects below it.

| Effect | What it does in a mask |
| --- | --- |
| **Generator** | Makes values from the mesh maps |
| **Paint** | Holds strokes you paint into the mask |
| **Fill** | Fills the mask with a gray value, an image or a procedural pattern |
| **Levels** | Remaps the dark and light values, for a harder or softer mask |
| **Compare mask** | Compares a channel of this layer, such as height, with the layers below |
| **Filter** | Changes the mask with a filter from the **Filters** in **Assets** |
| **Color selection** | Selects colors of the ID map |
| **Anchor point** | Records the mask at this point, so effects in other layers can read it |

Each effect row has an eye to turn it off, a blend mode, an opacity, and an **×** to remove it. Drag a row to change the order. The arrow on the mask thumbnail opens and closes the list.

## Use a smart mask

A smart mask is a ready-made set of mask effects. TextureCraft 0.7.4 has 24 of them, such as **Edges Worn**, **Dirt in Cavities**, **Dust from Top** and **Rust Leaks**.

1. In the **Assets** panel, choose **Filter by type › Smart masks**.
2. Select a layer, then click a smart mask. You can also drag the smart mask onto a layer in the **Layers** panel.

To keep a mask you built, right-click the layer and choose **Create smart mask**.

## Paint a mask

1. Click the mask thumbnail, then choose **Add effect › Paint**.
2. Choose the **Paint** tool (**1**) and paint on the model. The **Properties** of the tool have a **Grayscale** tab in place of **Material**, where you set the gray you paint with.
3. Press **X** to switch the gray to its opposite, to paint the layer in and out.

## Look at the mask

**Alt**+click the mask thumbnail. Both views show the mask in black and white, and a label at the bottom names the layer it belongs to. Press **M** to see the material again.

![Painting mode with the 3D and 2D views side by side, both set to Layer mask: the crate body is white with black streaks along its edges, the six UV islands on the right show the same mask flat, and both views are labeled MASK: Blue paint. The Blue paint layer's mask thumbnail is selected in the Layers panel](https://media.craft.wiki/texturecraft/mask-view-49407a807afe.webp)

## Invert, copy and remove a mask

Right-click the layer for the mask commands:

| Command | What it does |
| --- | --- |
| **Toggle mask** | Turns the mask off or on without deleting it |
| **Invert mask** | Inverts the mask. On a mask with effects it adds an **Invert** effect at the top |
| **Invert mask background** | Switches the mask's starting value between white and black, under the effects |
| **Clear mask** | Empties the mask |
| **Remove mask** | Deletes the mask |
| **Copy mask**, **Paste mask** | Copies the mask to another layer. Pasting replaces that layer's mask |
| **Export mask to file...** | Saves the mask as a 16-bit grayscale PNG |
| **Copy mask to clipboard** | Copies the mask as an image, to paste into another app |

## Hide a layer on parts of the mesh

To limit a layer to some parts of the model without painting, choose the **Geometry mask** tool in the tool bar on the left, then click a mesh part to show or hide the selected layer on it.

## Related

- [Bake mesh maps](/apps/texturecraft/bake-mesh-maps/)
- [Build a layer stack](/apps/texturecraft/build-a-layer-stack/)
- [Paint with brushes](/apps/texturecraft/paint-with-brushes/)
- [Workflows](/apps/texturecraft/workflows/)
