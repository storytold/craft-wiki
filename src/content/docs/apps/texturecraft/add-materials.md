---
title: Add materials and smart materials
description: Find materials in TextureCraft's Assets panel, drop them on a model as fill layers, add smart materials that bring their own wear and dirt, and adjust the result.
sidebar:
  order: 12
type: guide
category: Layers and painting
summary: Drag a material or a smart material onto the model and adjust it.
cover: https://media.craft.wiki/texturecraft/smart-material-8dc3a0ed570a.webp
parent: workflows
---

This guide shows how to cover a model with ready-made materials: how to find them in the **Assets** panel, how to add one as a fill layer, what a smart material adds on top, and how to adjust either afterwards. It documents TextureCraft 0.7.4.

Smart materials use mesh maps to place their wear and dirt. [Bake the mesh maps](/apps/texturecraft/bake-mesh-maps/) before you add one.

## Find a material

The **Assets** panel on the left holds everything you can put on a model.

1. Choose the **Filter by type** button under the search box and pick a type. On a wide panel the types are shown as a row of icons instead.
2. Type in **Search** to narrow the list by name.
3. To see every type again, choose **Filter by type › Show all**, or choose the selected type once more.

| Type | What it holds |
| --- | --- |
| **Materials** | Simple materials: one surface, such as Oak, Brass or Concrete |
| **Smart materials** | Materials made of several layers with masks, such as Steel Painted Worn |
| **Smart masks** | Ready-made masks, such as Edges Worn or Dirt in Cavities |
| **Filters** | Filters for layers and masks |
| **Brushes** | Brush presets |
| **Alphas** | Brush shapes |
| **Textures** | Procedural patterns and the images in your project |
| **Environments** | Lighting for the 3D view |

TextureCraft 0.7.4 comes with 72 materials and 21 smart materials.

## Add a material

1. In the **Texture Sets** panel, click the texture set you want to cover.
2. Drag a material from **Assets** onto the model in the 3D view. It becomes a new fill layer at the top of the layer stack.

To put the material at a certain place in the stack, drop it on a layer in the **Layers** panel instead.

Clicking a simple material does something different: it loads the material into the brush, so the **Paint** tool paints with it. No layer is added. See [Paint with brushes](/apps/texturecraft/paint-with-brushes/).

## Add a smart material

A smart material arrives as a folder of fill layers, each with its own mask. Drag it from **Assets** onto the model or onto the **Layers** panel, as you do with a simple material.

You can also add one from the **Layers** panel: choose **Add smart material** in the panel's toolbar (the stack icon with a small arrow) and pick one from the list. It goes above the selected layer.

In the picture below the lid has the smart material **Steel Painted Worn**. Its folder holds a **Dirt** layer and a **Paint** layer over the steel, and the masks on those layers show the steel through the paint along the edges. The crate body has the simple material **Oak** and the handle has **Brass**.

![Painting mode with the 3D view only: a crate with an oak body, a brass handle and a red painted steel lid that is worn along its edges. The Assets panel shows smart materials, the Lid texture set is selected, the Layers panel shows the Steel Painted Worn folder open with the fill layers Dirt and Paint and their masks, and the Properties panel of the folder shows Scale, Rotation and Randomize seeds](https://media.craft.wiki/texturecraft/smart-material-8dc3a0ed570a.webp)

## Adjust a material

Select the fill layer in the **Layers** panel. Its **Properties** have three tabs:

| Tab | What you set there |
| --- | --- |
| **Fill** | The **Projection**, the **Tiling** (how often the pattern repeats), the **Rotation**, and the **Filtering** |
| **Symmetry** | Mirroring of the fill. It is not available with UV projection |
| **Material** | What the fill puts in each channel: a plain value, a procedural pattern or an image |

The **Projection** decides how the pattern is wrapped onto the model:

| Projection | Use it when |
| --- | --- |
| **UV projection** | The pattern should follow the UV layout |
| **Tri-planar projection** | The pattern should run over the model without showing UV seams. The built-in materials use it |
| **Planar projection**, **Spherical projection**, **Cylindrical projection** | The pattern should be projected from one side, from a sphere or from a cylinder around the model |
| **Warp projection** | You want to place the pattern with a frame you can bend |

With a 3D projection, a manipulator appears on the model in the 3D view while the fill layer is selected. Drag it to move, turn and scale the projection.

## Adjust a smart material

Select the folder of the smart material. Its **Properties** show the **Contents** section:

- **Scale** and **Rotation** change the patterns of every layer in the folder together.
- **Randomize seeds** gives the patterns a new random look, so two objects with the same smart material do not look identical.

To change one part only, open the folder with the arrow beside its thumbnail and select a layer inside it. Each layer is an ordinary fill layer with an ordinary mask, so everything in [Build a layer stack](/apps/texturecraft/build-a-layer-stack/) and [Mask a layer](/apps/texturecraft/mask-a-layer/) applies.

## Save your own smart material

Right-click a layer or a folder and choose **Create smart material**. TextureCraft saves it as a `.tcmat` file named after the layer, shows a notice with the place it was saved to, and lists it in **Assets** with the other smart materials.

## Related

- [Bake mesh maps](/apps/texturecraft/bake-mesh-maps/)
- [Build a layer stack](/apps/texturecraft/build-a-layer-stack/)
- [Mask a layer](/apps/texturecraft/mask-a-layer/)
- [Workflows](/apps/texturecraft/workflows/)
