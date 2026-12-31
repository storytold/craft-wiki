---
title: Retouch a photo
description: Remove spots, marks and unwanted objects in PhotoCraft with the Spot Healing Brush, Healing Brush, Clone Stamp, Patch and Remove tools and Content-Aware Fill.
sidebar:
  order: 13
type: guide
category: Select and retouch
summary: Remove spots and unwanted objects, and lighten or darken small areas.
cover: https://media.craft.wiki/photocraft/guide-retouch-after-0d5cfd3424ee.webp
parent: workflows
---

This guide shows how to clean up a photo: remove small marks with one click, copy good pixels over bad ones, fill a larger area from its surroundings, and lighten or darken small areas by hand.

In this guide, **Ctrl** is **⌘** on a Mac, and **Alt** is **Option**.

## Before you start

Retouching tools change pixels. Protect the original first:

- Click the photo's layer and press **Ctrl+J** (**Layer › New › Layer Via Copy**). Retouch the copy, and hide it to compare with the original.
- Or add an empty layer above the photo with **Layer › New › Layer…** and turn on **Sample All Layers** in the tool's options bar. The repairs then go on the empty layer. The **Spot Healing Brush Tool** has this checkbox. For the **Healing Brush Tool** and the **Clone Stamp Tool**, use the **Sample** menu, which starts on **Current Layer**.

## Choose a tool

The healing tools share the **J** key, and the stamps share **S**. Press **Shift** with the key to step through a group.

| Tool | What it does | How you use it |
| --- | --- | --- |
| **Spot Healing Brush Tool** | Removes a small mark and blends the repair in | Click the mark, or paint over it |
| **Healing Brush Tool** | Copies texture from a place you choose and matches it to the new place | **Alt**-click to set the source, then paint |
| **Clone Stamp Tool** | Copies pixels exactly from a place you choose | **Alt**-click to set the source, then paint |
| **Patch Tool** | Repairs a whole area from another area | Lasso around the area, then drag the selection |
| **Content-Aware Move Tool** | Moves part of the picture and fills the hole | Lasso around the area, then drag the selection |
| **Remove Tool** | Removes an object you paint over | Paint over the object |
| **Red Eye Tool** | Darkens red pupils from a flash | Click the red pupil |

## Remove small marks

1. Pick the **Spot Healing Brush Tool**.
2. Press **[** or **]** until the brush is a little larger than the mark. The size shows at the left of the options bar.
3. Click the mark. For a scratch or a wire, paint along it.

![The harbor sample image, flattened to one Background layer, with three dark round specks: one in the sky, one on the water at the right and one at the lower left. The Spot Healing Brush Tool is active, and the options bar shows Type set to Content-Aware](https://media.craft.wiki/photocraft/guide-retouch-before-bb4a25894810.webp)

![The same image after one click of the Spot Healing Brush Tool on each speck. The three specks are gone, and the sky and water continue smoothly where they were](https://media.craft.wiki/photocraft/guide-retouch-after-0d5cfd3424ee.webp)

**Type** in the options bar sets how the repair is made: **Content-Aware** (the default), **Create Texture** or **Proximity Match**. If one leaves a smudge, press **Ctrl+Z** and try another, or try a smaller brush.

## Copy from a place you choose

Use the **Healing Brush Tool** or the **Clone Stamp Tool** when the automatic repair picks the wrong pixels, for example next to an edge.

1. Pick the tool.
2. Hold **Alt** and click a clean area close to the damage. This is the source.
3. Paint over the damage.

| Option | Tool | What it does |
| --- | --- | --- |
| **Aligned** | Both | When on, the source follows the brush from stroke to stroke. When off, every stroke starts again from the place you **Alt**-clicked |
| **Sample** | Both | Which layers the source is read from |
| **Mode** | Both | The blend mode of the repair |
| **Opacity**, **Flow** | Clone Stamp | How strongly the copy covers what is below. Lower them to blend a repair in gradually |

The **Clone Stamp Tool** copies exactly, which is what you want on a hard edge or a pattern. The **Healing Brush Tool** also matches the brightness and color around the brush, which suits skin, sky and other smooth areas.

## Repair or remove a larger area

- **Patch Tool**: draw around the damaged area, then drag the selection to a clean area of similar texture. With **Source** chosen in the options bar, the area you drew is repaired from the place you drag to. **Destination** does the opposite.
- **Remove Tool**: paint over the whole object. With **Remove after each stroke** on, the object is removed when you finish the stroke. **Create new layer** puts the result on a new layer.
- **Edit › Content-Aware Fill…**: make a selection around the object first. A workspace opens with the image on the left, the settings in the middle and a **Preview** on the right. **Sampling Area Options** (**Auto**, **Rectangular** or **Custom**) sets where the fill is taken from, and **Output To** starts on **New Layer**, which keeps your photo untouched. Click **OK** to finish.

See [Make and refine a selection](/apps/photocraft/make-and-refine-a-selection/) for ways to select the object.

## Lighten, darken and change color strength by hand

The **Dodge Tool**, **Burn Tool** and **Sponge Tool** share the **O** key. Paint with them over the area you want to change.

| Tool | What it does | Options |
| --- | --- | --- |
| **Dodge Tool** | Lightens | **Range** (**Shadows**, **Midtones** or **Highlights**), **Exposure**, **Protect Tones** |
| **Burn Tool** | Darkens | The same as Dodge |
| **Sponge Tool** | Makes colors weaker or stronger | **Mode** (**Desaturate** or **Saturate**), **Flow**, **Vibrance** |

Start with a low **Exposure** or **Flow** and build the effect up with several strokes.

The **Blur Tool**, **Sharpen Tool** and **Smudge Tool** are in the toolbox too. They have no key.

## Related guides

- [Make and refine a selection](/apps/photocraft/make-and-refine-a-selection/)
- [Correct tone and color](/apps/photocraft/correct-tone-and-color/)
- [Crop and resize an image](/apps/photocraft/crop-and-resize-an-image/)
