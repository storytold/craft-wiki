---
title: Make and refine a selection
description: Select part of an image in PhotoCraft with the marquee, lasso and Magic Wand tools, add to or subtract from the selection, soften its edge and save it for later.
sidebar:
  order: 12
type: guide
category: Select and retouch
summary: Pick an area, add to it, soften its edge and save it.
cover: https://media.craft.wiki/photocraft/guide-selection-magic-wand-2e08ddf6f7a7.webp
parent: workflows
---

A selection limits what you do next to one part of the image. Painting, filters, adjustments and **Edit › Fill…** only change the selected area. This guide shows how to choose a selection tool, build a selection from several pieces, change its size and edge, and save it. The short list of tools is in [Workflows](/apps/photocraft/workflows/#select-part-of-an-image).

In this guide, **Ctrl** is **⌘** on a Mac, and **Alt** is **Option**.

## Choose a tool

| Tool | Key | Good for | Options in the options bar |
| --- | --- | --- | --- |
| **Rectangular Marquee Tool**, **Elliptical Marquee Tool** | **M** | Boxes and circles | **Feather**, **Anti-alias**, **Style** |
| **Lasso Tool** | **L** | A shape you draw by hand. Hold **Alt** while you draw for straight segments | **Feather**, **Anti-alias** |
| **Polygonal Lasso Tool** | **L** | Shapes with straight sides | **Feather**, **Anti-alias** |
| **Magnetic Lasso Tool** | **L** | An edge with good contrast, which the line snaps to | **Width**, **Contrast**, **Frequency** |
| **Quick Selection Tool** | **W** | Painting over an object to select it. Hold **Alt** to subtract | Brush size, **Sample All Layers**, **Enhance Edge** |
| **Object Selection Tool** | **W** | One object that stands out from what is around it | **Sample All Layers**, **Hard Edge** |
| **Magic Wand Tool** | **W** | An area of one color | **Sample Size**, **Tolerance**, **Anti-alias**, **Contiguous**, **Sample All Layers** |

Tools that share a key are in one group in the toolbox. Press **Shift** with the key to step through the group.

The **Magic Wand Tool** and the **Quick Selection Tool** look at the active layer. Click the layer that holds what you want to select first, or turn on **Sample All Layers**.

## Select an area of one color

1. Click the layer in the **Layers** panel.
2. Pick the **Magic Wand Tool**.
3. Click the color you want. A moving dashed line shows the selection.

**Tolerance** sets how different a color may be and still be selected. A low number selects only colors very close to the one you clicked. With **Contiguous** on, only the area that touches the place you clicked is selected. Turn it off to select that color everywhere on the layer.

**Select › Grow** widens the selection to nearby pixels of similar color, and **Select › Similar** adds pixels of similar color from the whole image.

## Add to a selection, or take some away

The first four buttons in the options bar of the marquee, lasso, Object Selection and Magic Wand tools set what the next selection does:

| Button | What the next selection does |
| --- | --- |
| New | Replaces the selection you have |
| Add | Joins the selection you have |
| Subtract | Is removed from the selection you have |
| Intersect | Keeps only the area that both selections cover |

1. Make the first selection.
2. Click the Add button.
3. Select the next area. Both are now selected.

![The harbor sample image with the Magic Wand Tool active. The Add button is highlighted in the options bar, Tolerance is 32, and a dashed selection line runs around both sails of the boat](https://media.craft.wiki/photocraft/guide-selection-magic-wand-2e08ddf6f7a7.webp)

In the picture, one click selected the white sail, and a second click with Add selected the red one.

## Let PhotoCraft find the area

- **Select › Subject** selects the main subject. The **Select Subject** button in the options bar of the **Quick Selection**, **Object Selection** and **Magic Wand** tools does the same.
- **Select › Sky** selects the sky.
- **Select › Focus Area…** selects the parts of a photo that are in focus.
- **Select › Color Range…** selects a color wherever it appears. In the **Color Range** dialog, click the color in the image and raise **Fuzziness** to take in more shades of it. The **Select** menu in the dialog starts on **Sampled Colors**, and **Invert** swaps the result.

## Change the size and the edge

The commands in **Select › Modify** change a selection you have made. Each opens a small dialog for the amount in pixels.

| Command | What it does |
| --- | --- |
| **Expand…** | Makes the selection larger on every side |
| **Contract…** | Makes it smaller on every side |
| **Smooth…** | Rounds corners and removes stray pixels |
| **Border…** | Selects a band along the edge in place of the area |
| **Feather…** (**Shift+F6**) | Makes the edge fade out, so that an edit blends into the image around it |

![The Feather dialog over the harbor sample image, with a Radius field and slider set to 1 px and an Apply At Canvas Bounds checkbox. Behind it, the selection around the sails has been made larger with Expand](https://media.craft.wiki/photocraft/guide-selection-feather-7380211a47e2.webp)

In the **Feather** dialog, a larger **Radius** gives a softer edge. You can also set **Feather** in the options bar of the marquee and lasso tools before you make the selection.

Other commands:

- **Select › Transform Selection** moves, scales or turns the selection line. The pixels inside don't move.
- **Select › Select and Mask…** (**Ctrl+Alt+R**) refines a difficult edge, such as hair.
- **Select › Edit in Quick Mask Mode** (**Q**) shows the selection as a mask that you can paint on with the brush tools. Press **Q** again to go back to the selection.

## Keep a selection for later

1. Choose **Select › Save Selection…**.
2. Type a name and click **OK**.

To get it back, choose **Select › Load Selection…** and pick it. Saved selections are listed in the **Channels** panel.

| Command | Shortcut |
| --- | --- |
| **Select › All** | **Ctrl+A** |
| **Select › Deselect** | **Ctrl+D** |
| **Select › Reselect** | **Ctrl+Shift+D** |
| **Select › Inverse** | **Ctrl+Shift+I** |

## Related guides

- [Mask a layer](/apps/photocraft/mask-a-layer/)
- [Retouch a photo](/apps/photocraft/retouch-a-photo/)
- [Crop and resize an image](/apps/photocraft/crop-and-resize-an-image/)
