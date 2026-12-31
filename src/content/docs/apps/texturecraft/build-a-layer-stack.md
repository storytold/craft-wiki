---
title: Build a layer stack
description: Add paint layers, fill layers and folders in TextureCraft's Layers panel, reorder and group them, and set a blend mode and opacity for each channel.
sidebar:
  order: 13
type: guide
category: Layers and painting
summary: Add, order and group layers, and blend them channel by channel.
cover: https://media.craft.wiki/texturecraft/layer-stack-511e03b714f1.webp
parent: workflows
---

A texture in TextureCraft is a stack of layers. Layers at the top cover the layers below them, and every layer holds all the material channels at once: base color, metallic, roughness, normal, height and any others the texture set has. This guide shows how to add and arrange layers and how to blend them. It documents TextureCraft 0.7.4.

Each texture set has its own stack. Click a texture set in the **Texture Sets** panel to see its layers. On a Mac, use **⌘** in place of **Ctrl**.

## Add layers

The toolbar at the top of the **Layers** panel adds layers above the selected one. From left to right it has:

| Button | What it does |
| --- | --- |
| The channel menu, which reads **Material** at first | Chooses the channel whose blending the rows show. See [Blend layers](#blend-layers) |
| **Add effect** | Adds an effect to the selected layer or its mask |
| **Add mask** | Adds a mask to the selected layer. See [Mask a layer](/apps/texturecraft/mask-a-layer/) |
| **Add paint layer** | Adds an empty layer for brush strokes |
| **Add fill layer** | Adds a layer that covers the whole texture set with one material |
| **Add smart material** | Adds a ready-made folder of layers. See [Add materials and smart materials](/apps/texturecraft/add-materials/) |
| **Add folder** | Adds an empty folder |
| **Remove layer** | Deletes the selected layers |

Point at a button to see its name.

| Kind of layer | Use it for |
| --- | --- |
| **Paint layer** | Strokes you paint by hand. It is empty until you paint |
| **Fill layer** | A material everywhere, which a mask can limit to some places. Its look comes from its **Properties**, so you can change it at any time |
| **Folder** | Keeping layers together. A mask on a folder acts on everything in it |

Under each layer's name the row says what kind it is, and how many effects it has.

![Painting mode with the 3D view only: the crate with a blue painted body and two white strokes on its front. The Layers panel lists the paint layer Markings at the top and the selected folder Painted wood below it, open, with the fill layer Blue paint and its mask inside. Each row shows an eye, a thumbnail, the blend mode and 100% opacity, and the Properties panel shows the folder's Contents section](https://media.craft.wiki/texturecraft/layer-stack-511e03b714f1.webp)

## Select, rename and reorder

| To | Do this |
| --- | --- |
| Select a layer | Click its row |
| Select several layers | **Ctrl**+click to add or remove one, **Shift**+click to select a range |
| Rename a layer | Double-click its name |
| Move a layer | Drag its row up or down. Drop it on the middle of a folder's row to put it inside |
| Show or hide a layer | Click the eye at the left of the row |
| See one layer alone | **Alt**+click the eye. **Alt**+**Shift**+click shows it without its mask. Do it again to see everything |
| Duplicate | **Ctrl+D** |
| Copy, cut, paste | **Ctrl+C**, **Ctrl+X**, **Ctrl+V**. You can paste into another texture set |
| Delete | **Delete** |

Seeing one layer alone changes only the view. It does not change the project or what is exported.

## Group layers in a folder

1. Select the layers that belong together.
2. Press **Ctrl+G**, or right-click and choose **Group layer(s)**. The new folder takes the place of the topmost selected layer.
3. Double-click the folder's name to rename it.

The arrow beside a folder's thumbnail opens and closes it.

A new folder has the blend mode **Passthrough**, shown as **Pass** in the row. With Passthrough, the layers inside blend with the layers below the folder as if the folder were not there. Any other mode first combines the folder's layers, then blends the result as one layer.

## Blend layers

Each layer has a blend mode and an opacity for every channel. A layer can, for example, replace the color below it and add to the height below it.

1. Open the channel menu at the left of the **Layers** toolbar and choose a channel, such as **Base color** or **Roughness**. Each row now shows the blend mode and the opacity of that channel.
2. On a layer's row, open the blend mode menu (it reads **Norm** for Normal) and choose a mode.
3. Drag the percentage below it, or type a value, to set the opacity.
4. Choose **Material** in the channel menu when you are done.

To give every channel of a layer the same blending, right-click the layer and choose **Blending options**, then **Apply blending mode to all channels**, **Apply opacity to all channels** or **Apply both to all channels**. The same submenu has **Copy channel blending settings** and **Paste channel blending settings**, to carry the blending of one layer to another.

TextureCraft 0.7.4 has these blend modes. The menu lists them in one list; they are grouped here by what they do:

| Group | Modes |
| --- | --- |
| Basic | **Normal**, **Passthrough**, **Disable**, **Replace** |
| Darken | **Multiply**, **Darken (Min)**, **Linear burn**, **Color burn** |
| Lighten | **Lighten (Max)**, **Screen**, **Linear dodge (Add)**, **Color dodge** |
| Contrast | **Overlay**, **Soft light**, **Hard light**, **Vivid light**, **Linear light**, **Pin light** |
| Arithmetic | **Divide**, **Inverse divide**, **Subtract**, **Inverse Subtract**, **Difference**, **Exclusion**, **Signed addition (AddSub)** |
| Color | **Tint**, **Saturation**, **Color**, **Value** |
| Normal maps | **Normal map combine**, **Normal map detail**, **Normal map inverse detail** |

## More in the right-click menu

Right-click a layer for these:

| Command | What it does |
| --- | --- |
| **Flatten layer**, **Flatten folder** | Makes one fill layer that holds the result as images. For a folder, the new layer goes above the folder and the folder is hidden |
| **Create smart material** | Saves the layer or folder for use on other models |
| **Paste layer as instance** | Pastes a linked copy of the copied layer: edit the original and the instance changes with it |
| **Instantiate across texture sets** | Puts a linked copy on every other texture set |
| **Copy to all texture sets** | Puts an independent copy on every other texture set |

The last two are available when the project has more than one texture set.

## Undo

**Ctrl+Z** undoes the last change and **Ctrl+Y** redoes it. The **History** panel (**Window › Views › History**) lists your steps.

## Related

- [Add materials and smart materials](/apps/texturecraft/add-materials/)
- [Mask a layer](/apps/texturecraft/mask-a-layer/)
- [Paint with brushes](/apps/texturecraft/paint-with-brushes/)
- [Workflows](/apps/texturecraft/workflows/)
