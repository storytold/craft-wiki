---
title: Use masks and track mattes
description: Hide part of a layer in EffectCraft with a mask, soften and combine masks, and use one layer's shape or brightness as a track matte for another.
sidebar:
  order: 14
type: guide
category: Effects and output
summary: Cut a layer to a shape with a mask, or to another layer with a track matte.
cover: https://media.craft.wiki/effectcraft/masks-track-matte-adc9833628a9.webp
parent: workflows
---

Masks and track mattes both hide part of a layer. A mask is a path that belongs to the layer it cuts. A track matte uses a second layer, such as text or a shape, to decide where the first one shows. This guide makes a soft spotlight with a feathered mask, then fills a word with a gradient by using the word as a matte.

On a Mac, use **⌘** in place of **Ctrl**, and **Option** in place of **Alt**.

## Choose a mask or a track matte

| | Mask | Track matte |
| --- | --- | --- |
| **What does the cutting** | A path on the layer itself | Another layer in the same composition |
| **Moves with** | The layer it is on | The matte layer, which you animate separately |
| **Soft edges** | **Mask Feather** | Whatever the matte layer looks like |
| **Use it for** | Vignettes, spotlights, cutting out part of a picture | Filling text or shapes with a picture, wipes and reveals |

## Add a mask

1. Select the layer.
2. Choose **Layer › Mask › New Mask** (**Ctrl+Shift+N**).
3. Press **M** to show the mask in the Timeline. Twirl **Mask 1** open for its properties.

The mask's outline is drawn over the layer in the Composition panel, with a point you can drag at each vertex. The **Toggle Mask and Shape Path Visibility** button under the Composition panel hides and shows the outlines.

To draw a mask on a shape layer with a shape tool, turn on **Tool Creates Mask** in the toolbar first. Otherwise the tool adds a shape.

| Property | What it does |
| --- | --- |
| **Mask Path** | The outline. **Layer › Mask › Mask Shape...** (**Ctrl+Shift+M**) sets it by numbers, as a rectangle or an ellipse inside a box you give. |
| **Mask Feather** | Softens the edge, in pixels across and down. Press **F** to show only this property. |
| **Mask Opacity** | How strongly the mask applies. |
| **Mask Expansion** | Grows or shrinks the mask from its path. |

Each property has a stopwatch, so a mask can change shape, soften or fade over time.

## Combine masks

A layer can have several masks. The menu beside each mask's name sets how it combines with the masks above it:

| Mode | Result |
| --- | --- |
| **None** | The mask hides nothing. Its path stays on the layer. |
| **Add** | The area inside the mask shows. This is the default. |
| **Subtract** | The area inside the mask is cut out of what the masks above show. |
| **Intersect** | Only the area inside both this mask and the masks above shows. |
| **Lighten**, **Darken**, **Difference** | Other ways to mix overlapping masks. |

Check **Inverted** (**Ctrl+Shift+I**) to swap inside and outside for one mask.

The **Layer › Mask** menu also has **Reset Mask**, **Remove Mask**, **Remove All Masks**, **Locked**, **Lock Other Masks**, **Unlock All Masks**, **Hide Locked Masks**, and a **Feather Falloff** of **Smooth** or **Linear**.

## Use a layer as a track matte

1. Put the layer you want to see, the fill, and the layer that gives the shape, the matte, in the same composition.
2. Click **Toggle Switches / Modes** at the bottom left of the Timeline. The **Mode**, **T** and **Track Matte** columns appear.
3. In the fill layer's row, open the **Track Matte** menu and choose the matte layer. You can also drag the pick whip beside the menu onto the matte layer.
4. Open the menu again to pick the kind of matte.

| Kind | The fill layer shows where the matte layer is |
| --- | --- |
| **Alpha Matte** | Opaque |
| **Alpha Inverted Matte** | Transparent |
| **Luma Matte** | Bright |
| **Luma Inverted Matte** | Dark |

When you set a matte, EffectCraft turns off the matte layer's **Video** switch, so the matte itself is not drawn.

The **Layer › Track Matte** menu has the same four kinds, plus **No Track Matte**, **Matte with Layer Above** and **Matte with Layer Below**.

![The Matte Demo composition with three layers. Gradient Fill has 1 CUTOUT in its Track Matte column, and the CUTOUT text layer above it has its Video switch off. Backdrop is twirled open to Mask 1, set to Add, with a Mask Feather of 160, Mask Opacity of 100 percent and Mask Expansion of 0. The Composition panel shows the word CUTOUT filled with an orange to red gradient on a soft-edged blue ellipse, with the mask's outline around it](https://media.craft.wiki/effectcraft/masks-track-matte-adc9833628a9.webp)

In the picture, **Gradient Fill** is a solid with the **Gradient Ramp** effect, and the **CUTOUT** text layer is its alpha matte, so the gradient shows only inside the letters. **Backdrop** is a blue solid with one elliptical mask and a feather of 160 pixels.

The **T** column is **Preserve Transparency**. It is also at **Layer › Preserve Transparency**.

## Related

- [Draw and animate shape layers](/apps/effectcraft/draw-shape-layers/)
- [Animate text](/apps/effectcraft/animate-text/)
- [Apply and adjust effects](/apps/effectcraft/apply-effects/)
- [Workflows](/apps/effectcraft/workflows/#tracking-and-roto-brush): track a mask to footage, and Roto Brush.
