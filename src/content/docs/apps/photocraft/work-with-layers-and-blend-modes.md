---
title: Work with layers and blend modes
description: Add, arrange, group, clip and merge layers in PhotoCraft, and change how a layer mixes with the layers below it.
sidebar:
  order: 10
type: guide
category: Layers and masks
summary: Add, arrange, group and merge layers, and set blend modes and opacity.
cover: https://media.craft.wiki/photocraft/guide-layers-blend-mode-b016b5c5eb5b.webp
parent: workflows
---

This guide shows how to build an image from layers: add and name them, change their order, keep related layers in a group, and set how each one mixes with what is below it. It ends with clipping one layer to another and merging layers when you are done.

In this guide, **Ctrl** is **⌘** on a Mac, and **Alt** is **Option**.

## Find your way around the Layers panel

The **Layers** panel is on the right (**Window › Layers**, or **F7**). The top layer in the list is in front of the others on the canvas.

- Click a layer's row to make it the active layer. Menu commands and tools work on the active layer.
- Click the eye icon at the left of a row to hide the layer. Click again to show it.
- The blend mode menu and **Opacity** are at the top of the panel, above the **Lock** row.
- A new image has one layer called **Background**. It is locked, and it stays at the bottom. To turn it into a normal layer, choose **Layer › New › Layer from Background…**.

## Add, copy, rename and delete layers

| To do this | Choose |
| --- | --- |
| Add an empty layer above the active one | **Layer › New › Layer…** (**Ctrl+Shift+N**) |
| Copy the active layer, or the selected area of it, to a new layer | **Layer › New › Layer Via Copy** (**Ctrl+J**) |
| Move the selected area to a new layer | **Layer › New › Layer Via Cut** (**Ctrl+Shift+J**) |
| Copy a layer and name the copy | **Layer › Duplicate Layer…** |
| Rename the active layer | **Layer › Rename Layer…** |
| Delete the active layer | **Layer › Delete › Layer** |

The **New Layer** dialog asks for a **Name**, a **Color** label for the row, a blend **Mode** and an **Opacity**. **Use Previous Layer to Create Clipping Mask** clips the new layer to the one below it (see [Clip a layer to the layer below](#clip-a-layer-to-the-layer-below)).

## Change the order

1. Click the layer in the **Layers** panel.
2. Choose a command from **Layer › Arrange**.

| Command | Shortcut | What it does |
| --- | --- | --- |
| **Bring Forward** | **Ctrl+]** | Moves the layer up one place |
| **Send Backward** | **Ctrl+[** | Moves the layer down one place |
| **Bring to Front** | **Ctrl+Shift+]** | Moves the layer to the top |
| **Send to Back** | **Ctrl+Shift+[** | Moves the layer to the bottom |

## Keep layers together in a group

1. Click the first layer. Hold **Ctrl** and click each other layer you want, or hold **Shift** and click to select a run of layers.
2. Choose **Layer › Group Layers** (**Ctrl+G**).

The layers move into a folder row. Click the triangle next to the folder to open or close it. Hiding the group hides every layer in it. **Layer › Ungroup Layers** (**Ctrl+Shift+G**) takes the layers out again. To start with an empty group, choose **Layer › New › Group…**.

A new group uses the **Pass Through** blend mode. With it, the layers in the group mix with the rest of the image as if they were not grouped.

## Set a blend mode and opacity

A blend mode decides how a layer's colors mix with the layers below it. **Normal** covers what is below.

1. Click the layer.
2. Open the blend mode menu at the top of the **Layers** panel and pick a mode.
3. Lower **Opacity** to make the layer more see-through.

![The harbor sample image with an orange glow around the sun. In the Layers panel the Sun glow layer is selected inside an open group called Sky, the blend mode menu reads Screen, Opacity is 80%, and the word Screen shows at the right of the layer's row](https://media.craft.wiki/photocraft/guide-layers-blend-mode-b016b5c5eb5b.webp)

A layer with a mode other than **Normal** shows the mode's name at the right of its row. The menu lists the modes in groups:

| Group | Modes | Use it to |
| --- | --- | --- |
| Darken | **Darken**, **Multiply**, **Color Burn**, **Linear Burn**, **Darker Color** | Add shadows or darken. White on the layer has no effect |
| Lighten | **Lighten**, **Screen**, **Color Dodge**, **Linear Dodge (Add)**, **Lighter Color** | Add light or glow. Black on the layer has no effect |
| Contrast | **Overlay**, **Soft Light**, **Hard Light**, **Vivid Light**, **Linear Light**, **Pin Light**, **Hard Mix** | Add contrast or texture. Middle gray has no effect |
| Compare | **Difference**, **Exclusion**, **Subtract**, **Divide** | Compare two layers, or invert colors through a layer |
| Color | **Hue**, **Saturation**, **Color**, **Luminosity** | Change only the color of what is below, or only its brightness |

In the picture, the **Sun glow** layer is a soft orange circle. With **Screen** it lightens the sky without hiding it. The **Water** layer is above the group and covers the lower part of the glow.

## Clip a layer to the layer below

A clipped layer shows only where the layer below it has pixels. Use it to put a texture or a color inside a shape or a piece of text.

1. Put the layer you want to clip directly above the layer that gives the shape.
2. Click the upper layer and choose **Layer › Create Clipping Mask** (**Ctrl+Alt+G**).

The clipped layer's row moves to the right with a small arrow, and the name of the layer below is underlined. To undo the clipping, click the clipped layer and choose **Layer › Release Clipping Mask**.

## Merge and flatten

Merging turns several layers into one. You can't edit the merged layers separately afterwards, so keep a layered copy of your file.

- **Layer › Merge Layers** (**Ctrl+E**) merges the selected layers.
- **Layer › Merge Visible** (**Ctrl+Shift+E**) merges every layer that is not hidden.
- **Layer › Flatten Image** merges everything into one **Background** layer.

To protect layers instead, select them and choose **Layer › Lock Layers…** (**Ctrl+/**).

## Related guides

- [Mask a layer](/apps/photocraft/mask-a-layer/)
- [Correct tone and color](/apps/photocraft/correct-tone-and-color/)
- [Add and style text](/apps/photocraft/add-and-style-text/)
