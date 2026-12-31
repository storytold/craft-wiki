---
title: Paint with brushes
description: Paint on a model in TextureCraft with the Paint tool, set the brush size, flow and material, pick a brush preset, and use the eraser, fill, clone and other painting tools.
sidebar:
  order: 15
type: guide
category: Layers and painting
summary: Set up a brush, choose what it paints, and paint on the model.
cover: https://media.craft.wiki/texturecraft/paint-strokes-d99cbb919ce4.webp
parent: workflows
---

This guide shows how to paint by hand: where strokes go, how to set up the brush and the material it lays down, and what the other tools in the tool bar do. It documents TextureCraft 0.7.4.

On a Mac, use **⌘** in place of **Ctrl**.

## Paint a stroke

1. In the **Layers** panel, choose **Add paint layer**. A paint layer keeps your strokes apart from the materials below, so you can hide, mask or delete them later.
2. Choose the **Paint** tool at the top of the tool bar on the left, or press **1**.
3. Set **Size**, **Flow** and **Stroke opacity** in the bar above the views.
4. Drag on the model in the 3D view, or on the UV layout in the 2D view.

**Ctrl+Z** undoes a stroke.

![Painting mode with the 3D view only: two off-white strokes painted across the front of the blue crate. The Paint tool is selected in the tool bar, the bar above the view shows Size 6, Flow 100 and Stroke opacity 100, the Assets panel shows the brush presets from Airbrush to Stars, the paint layer Markings is selected at the top of the Layers panel, and the Properties panel of the Paint tool shows the Brush tab with a stroke preview, Size, Minimum Size, Spacing, Flow and Stroke opacity](https://media.craft.wiki/texturecraft/paint-strokes-d99cbb919ce4.webp)

## Set up the brush

The bar above the views has the settings you change most. The **Properties** panel of the tool has all of them, on four tabs: **Brush**, **Alpha**, **Stencil** and **Material**.

| Setting | What it does |
| --- | --- |
| **Size** | The width of the brush |
| **Minimum Size (%)** | The smallest size that light pen pressure gives, as a share of **Size**. It applies while pen pressure on size is on |
| **Spacing** | The distance between the stamps that make up a stroke. Low values give a smooth line, high values give separate dabs |
| **Flow** | How much each stamp lays down. Stamps add up where they overlap |
| **Stroke opacity** | The most a whole stroke can lay down, however often it crosses itself |

The **Brush** tab also has sections for the orientation of the brush, jitter (random changes of size, angle, flow and position) and projection, with **Backface culling**, which keeps paint off surfaces that face away from you.

The **Alpha** tab sets the shape of the brush tip. The **Stencil** tab sets the image stencil that the **Projection** tool paints through.

The top of the **Brush** tab shows a sample stroke and a ball painted with the current material.

### Pick a brush preset

1. In the **Assets** panel, choose **Filter by type › Brushes**.
2. Click a preset. It changes the shape and behavior of the brush and keeps your size.

TextureCraft 0.7.4 has 17 built-in presets: Basic hard, Basic soft, Airbrush, Square, Dots, Dry brush, Chalk, Spray, Grunge, Splatter, Scratches, Chips, Cracks, Stars, Stitches, Rivets and Fur.

## Choose what the brush paints

A stroke writes to several channels at once. With the default template these are base color, metallic, roughness, normal and height.

Open the **Material** tab of the tool's **Properties** to set them:

- Set the color and the value of each channel.
- Click a channel's button to turn that channel on or off. **Alt**+click turns on that channel only. To change the color of a surface without changing how rough it is, paint with only base color on.

To paint with a ready-made material, choose **Filter by type › Materials** in the **Assets** panel and click a material. The brush then lays down that material's pattern in the channels that are on. Smart materials cannot be painted with a brush: [drag them onto the model](/apps/texturecraft/add-materials/) instead.

To take the material from the model, choose the **Material picker** tool (**P**) and click the mesh.

## Other painting tools

| Tool | Key | What it does |
| --- | --- | --- |
| **Paint** | **1** | Paints with the brush |
| **Eraser** | **2** | Removes paint from the layer |
| **Projection** | **3** | Paints an image through a stencil that lies over the view |
| **Polygon fill** | **4** | Fills parts of the mesh. The bar above the views has four modes: **Triangle fill**, **Polygon fill**, **UV island fill** and **Mesh fill** |
| **Smudge** | **5** | Smears the paint that is already on the layer |
| **Clone** | **6** | Copies paint from another place. Hold **V** and click the mesh to set the source. **Ctrl+6** selects the tool with a source that stays where you set it for every stroke |
| **Material picker** | **P** | Picks the material under the pointer into the brush |
| **Path** | | Draws a curve on the model, which **Apply** then paints with the current brush. Turn on **Closed path** and the fill option in the bar to fill the shape instead |
| **Geometry mask** | | Shows or hides the selected layer on the mesh parts you click |

The key is the default shortcut in 0.7.4. **Path** and **Geometry mask** have none. To change shortcuts, choose **Help › Shortcuts List**.

## Paint a mask

The same tools paint masks. Click a layer's mask thumbnail, add a **Paint** effect, and paint: white shows the layer and black hides it. See [Mask a layer](/apps/texturecraft/mask-a-layer/#paint-a-mask).

## Pen tablets

The button beside **Size** in the **Brush** tab turns pen pressure on size on or off. Pen support differs by system: see [My pen's pressure doesn't work](/apps/texturecraft/troubleshooting/#my-pens-pressure-doesnt-work).

## Related

- [Build a layer stack](/apps/texturecraft/build-a-layer-stack/)
- [Mask a layer](/apps/texturecraft/mask-a-layer/)
- [Add materials and smart materials](/apps/texturecraft/add-materials/)
- [Workflows](/apps/texturecraft/workflows/)
