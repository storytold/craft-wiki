---
title: Mask a layer
description: Hide parts of a layer in PhotoCraft with a layer mask that you can paint, fade with a gradient, invert, switch off or remove at any time.
sidebar:
  order: 11
type: guide
category: Layers and masks
summary: Hide parts of a layer with a mask you can repaint or remove later.
cover: https://media.craft.wiki/photocraft/guide-mask-gradient-f13444d3fd0a.webp
parent: workflows
---

A layer mask hides parts of a layer without erasing anything. White areas of the mask show the layer, black areas hide it, and grays show it partly. This guide shows how to add a mask, paint on it, fade a layer or an adjustment with a gradient, and switch a mask off or remove it. Making a mask from a selection is covered in [Workflows](/apps/photocraft/workflows/#mask-a-layer).

In this guide, **Ctrl** is **⌘** on a Mac, and **Alt** is **Option**.

## Add a mask

Click the layer in the **Layers** panel, then choose a command from **Layer › Layer Mask**:

| Command | The mask starts as |
| --- | --- |
| **Reveal All** | White: the whole layer shows. Paint black to hide parts |
| **Hide All** | Black: the whole layer is hidden. Paint white to show parts |
| **Reveal Selection** | White inside the selection and black outside it |
| **Hide Selection** | Black inside the selection and white outside it |
| **From Transparency** | A mask made from the layer's transparent areas |

**Reveal Selection** and **Hide Selection** need a selection. See [Make and refine a selection](/apps/photocraft/make-and-refine-a-selection/).

The mask shows as a second thumbnail on the layer's row, with a link icon between the two thumbnails.

## Choose what you edit: the layer or its mask

A masked layer has two things you can paint on.

- Click the mask thumbnail to work on the mask. The document tab then reads **Layer Mask** after the layer's name, the foreground and background colors change to white and black, and the **Properties** panel shows a **Layer Mask** section.
- Click the layer thumbnail to work on the layer's pixels again.

Check the document tab before you paint. If it doesn't say **Layer Mask**, you are painting on the picture.

## Paint on a mask

1. Click the mask thumbnail.
2. Pick the **Brush Tool** (**B**).
3. Paint with black to hide, or with white to bring the layer back. Press **X** to switch between the foreground and background colors, and **D** to reset them.
4. Press **[** or **]** to make the brush smaller or larger.

A soft brush gives a gradual edge. Gray paint, or a brush with a lower **Opacity** in the options bar, hides the layer only partly.

To turn the whole mask around, click the mask thumbnail and choose **Image › Adjustments › Invert** (**Ctrl+I**). What was hidden shows, and what showed is hidden.

## Fade a layer with a gradient

A gradient on a mask makes a layer, or an adjustment, fade out smoothly.

1. Click the mask thumbnail.
2. Pick the **Gradient Tool** (**G**) and choose a black to white gradient.
3. Drag across the image. The layer is hidden where the gradient is black and shows where it is white.

![The harbor sample image with a Hue/Saturation 1 adjustment layer at the top of the Layers panel. Its mask thumbnail is a black to white gradient, so the left of the picture keeps its colors and the right fades to gray. The document tab reads Hue/Saturation 1, Layer Mask](https://media.craft.wiki/photocraft/guide-mask-gradient-f13444d3fd0a.webp)

In the picture, a **Hue/Saturation** layer takes all the color out of the image. Its mask is black on the left and white on the right, so the adjustment only reaches the right side.

## Mask an adjustment layer

Every adjustment layer comes with a white mask, so you don't need to add one.

- To limit a new adjustment to one area, make a selection first, then add the adjustment layer. The selection becomes its mask.
- To change the area later, click the mask thumbnail and paint with black or white.

See [Correct tone and color](/apps/photocraft/correct-tone-and-color/) for the adjustments.

## Switch off, unlink, apply or delete a mask

All of these are in **Layer › Layer Mask**.

| Command | What it does |
| --- | --- |
| **Disable Layer Mask** | Switches the mask off without deleting it. The command then reads **Enable Layer Mask** |
| **Unlink Layer Mask** | Lets you move the layer and the mask separately. **Link Layer Mask** joins them again |
| **Apply** | Erases the hidden pixels for good and removes the mask |
| **Delete** | Removes the mask. The whole layer shows again |

In the **Properties** panel, **Density** in the **Layer Mask** section sets how strongly the mask hides. At 100% black areas are fully hidden.

## Use a shape as a mask

A vector mask does the same job with a path, so its edge stays sharp at any size. The commands are in **Layer › Vector Mask**: **Reveal All**, **Hide All** and **Current Path**, which makes a mask from the path you have drawn with a Pen tool. **Delete** removes it.

To show a layer only inside the shape of the layer below it, use a clipping mask. See [Clip a layer to the layer below](/apps/photocraft/work-with-layers-and-blend-modes/#clip-a-layer-to-the-layer-below).

## Related guides

- [Work with layers and blend modes](/apps/photocraft/work-with-layers-and-blend-modes/)
- [Make and refine a selection](/apps/photocraft/make-and-refine-a-selection/)
- [Correct tone and color](/apps/photocraft/correct-tone-and-color/)
