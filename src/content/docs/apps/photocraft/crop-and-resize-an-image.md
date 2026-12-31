---
title: Crop and resize an image
description: Crop an image with the Crop tool or a selection in PhotoCraft, trim empty edges, rotate it, and change its pixel size or its canvas size.
sidebar:
  order: 15
type: guide
category: Adjust and finish
summary: Crop, trim, rotate, and change the image size or the canvas size.
cover: https://media.craft.wiki/photocraft/guide-crop-frame-a539d1d72978.webp
parent: workflows
---

This guide shows how to cut an image down to the part you want, turn it, and change its size. Cropping removes the edges. **Image Size** scales the whole picture. **Canvas Size** adds or removes space around it without scaling.

In this guide, **Ctrl** is **⌘** on a Mac, and **Alt** is **Option**.

## Crop with the Crop tool

1. Pick the **Crop Tool** (**C**). A frame with handles appears around the whole image.
2. Drag a handle to set the area to keep.
3. Drag inside the frame to move the image under it. Drag outside the frame to turn the image.
4. Press **Enter** to crop.

While you set the frame, a small bar under it has **Cancel** and **Done** buttons as well.

| Option in the options bar | What it does |
| --- | --- |
| The menu at the left, which starts on **Ratio** | Chooses a preset. The two fields next to it hold the proportions, and the arrows between them swap width and height |
| **Clear** | Empties the two fields |
| **Straighten** | Levels a tilted photo |
| **Delete Cropped Pixels** | When on, everything outside the frame is removed. When off, it is kept outside the canvas, and the **Background** layer becomes a normal layer called **Layer 0** |
| **Fill** | What goes into empty corners when you turn the frame or make it larger than the image: **Background (default)** or a content-aware fill made from the surrounding pixels |

Press **O** while the frame shows to step through the overlays, such as the rule of thirds, a grid and the golden ratio.

With **Delete Cropped Pixels** off, **Image › Reveal All** makes the canvas large enough to show the kept pixels again.

## Crop to a selection

1. Select the area to keep, for example with the **Rectangular Marquee Tool** (**M**).
2. Choose **Image › Crop**.

If you pick the **Crop Tool** while there is a selection, the frame starts on the selection and the preset menu reads **Selection**. Adjust the frame if you need to, then press **Enter**.

![The harbor sample image with the Crop Tool active. A dashed crop frame with handles surrounds the boat and the sun, the preset menu in the options bar reads Selection, and Delete Cropped Pixels is checked](https://media.craft.wiki/photocraft/guide-crop-frame-a539d1d72978.webp)

## Trim empty edges

**Image › Trim…** removes edges that hold nothing. In the **Trim** dialog, **Based On** sets what counts as empty, starting with **Transparent**, and the **Top**, **Bottom**, **Left** and **Right** checkboxes set which sides are trimmed.

## Rotate or flip the whole image

**Image › Image Rotation** has **180°**, **90° Clockwise**, **90° Counter Clockwise**, **Arbitrary…** for an angle you type, **Flip Canvas Horizontal** and **Flip Canvas Vertical**. These turn every layer. To turn one layer, use **Edit › Free Transform** (**Ctrl+T**).

## Change the pixel size

1. Choose **Image › Image Size…** (**Ctrl+Alt+I**).
2. Type a new **Width** or **Height**. With the link button on, the other value follows, so the picture keeps its proportions.
3. Click **OK**.

![The Image Size dialog over the harbor sample image. It shows Image Size 4.6 MB, Dimensions 1600 px × 1000 px, Width 1600 and Height 1000 in Pixels with the link button on, Resolution 72 Pixels/Inch, Resample checked and set to Automatic, and Scale Styles checked](https://media.craft.wiki/photocraft/guide-image-size-94330bd4c584.webp)

| Setting | What it does |
| --- | --- |
| The unit menus | Switch **Width** and **Height** from **Pixels** to other units |
| **Resolution** | The pixels per inch used for printing |
| **Resample** | When on, the number of pixels changes. The menu next to it sets the method and starts on **Automatic**. When off, only **Resolution** changes, and the pixels stay as they are |
| **Scale Styles** | Scales layer styles, such as a drop shadow, with the image |

Making an image larger can't add detail, so it gets softer. Making it smaller is safe, but keep a copy of the original.

## Add or remove space around the image

1. Choose **Image › Canvas Size…** (**Ctrl+Alt+C**).
2. Type the new **Width** and **Height**. With **Relative** on, type how much to add instead. A negative number removes space.
3. In **Anchor**, click the square where the picture should stay. The new space is added on the other sides.
4. Pick a **Canvas extension color** for the new space, and click **OK**.

## Straighten a surface photographed at an angle

The **Perspective Crop Tool** shares the **C** key with the **Crop Tool**. Mark the four corners of something photographed at an angle, such as a painting or a page, and the crop makes it a rectangle. Its options bar has **Width**, **Height** and **Resolution** for the result, and **Show Grid**.

## Related guides

- [Make and refine a selection](/apps/photocraft/make-and-refine-a-selection/)
- [Retouch a photo](/apps/photocraft/retouch-a-photo/)
- [Workflows: Export an image](/apps/photocraft/workflows/#export-an-image)
