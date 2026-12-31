---
title: Correct tone and color
description: Fix brightness, contrast and color in PhotoCraft with automatic corrections, Curves, Hue/Saturation and adjustment layers limited to one layer or one area.
sidebar:
  order: 14
type: guide
category: Adjust and finish
summary: Fix brightness, contrast and color, for the whole image or one layer.
cover: https://media.craft.wiki/photocraft/guide-adjustments-curves-4737ee6b1f71.webp
parent: workflows
---

This guide shows how to correct an image that is too dark, too flat or the wrong color. It starts with the one-click corrections, then covers Curves and Hue/Saturation, and ends with limiting an adjustment to one layer. How to add an adjustment layer, and the full list of adjustments, are in [Workflows](/apps/photocraft/workflows/#adjust-colors-without-changing-your-pixels).

In this guide, **Ctrl** is **⌘** on a Mac, and **Alt** is **Option**.

## Try the automatic corrections first

Three commands in the **Image** menu correct the active layer in one step:

| Command | Shortcut | What it corrects |
| --- | --- | --- |
| **Auto Tone** | **Ctrl+Shift+L** | Brightness and contrast |
| **Auto Contrast** | **Ctrl+Alt+Shift+L** | Contrast |
| **Auto Color** | **Ctrl+Shift+B** | Color |

They change the layer's pixels. If you don't like the result, press **Ctrl+Z**.

## Pick an adjustment

| Problem | Adjustment |
| --- | --- |
| Too dark or too bright | **Brightness/Contrast**, **Levels**, **Curves** or **Exposure** |
| Flat, with little contrast | **Levels** or **Curves** |
| Colors too dull or too strong | **Vibrance** or **Hue/Saturation** |
| A color cast, such as too blue | **Color Balance** or **Photo Filter** |
| One color is wrong | **Hue/Saturation** or **Selective Color** |
| Color photo to black and white | **Black & White** |

Each one exists in two forms:

- **Layer › New Adjustment Layer** adds it as a layer that you can change, hide or delete later. The **Adjustments** panel (**Window › Adjustments**), in the tab next to **Properties**, has a button for each adjustment.
- **Image › Adjustments** opens a dialog and changes the active layer's pixels when you click **OK**.

Use an adjustment layer unless you have a reason not to.

## Add contrast with Curves

The curve starts as a straight line from the bottom left (black) to the top right (white). The graph behind it is the histogram: it shows how many pixels the image has at each brightness.

1. Choose **Layer › New Adjustment Layer › Curves…**. The curve appears in the **Properties** panel. For the dialog, choose **Image › Adjustments › Curves…** (**Ctrl+M**) instead.
2. Click the line to add a point, and drag the point. Up makes that brightness lighter, and down makes it darker.
3. For more contrast, add one point in the lower left quarter and drag it down a little, then one in the upper right quarter and drag it up a little. The line becomes a gentle S.
4. To remove a point, drag it off the graph, or **Ctrl**-click it.

![The Curves dialog over the harbor sample image. The curve is a gentle S with one point below the diagonal in the shadows and one above it in the highlights, drawn over the histogram. Input reads 157 and Output 172, Channel is RGB and Preview is checked](https://media.craft.wiki/photocraft/guide-adjustments-curves-4737ee6b1f71.webp)

Other controls:

- **Channel** starts on **RGB**, which changes brightness. Choose **Red**, **Green** or **Blue** to change one color channel, for example to remove a color cast.
- The three **Eyedroppers** set the black point, the gray point and the white point. Pick one and click a part of the image that should be black, neutral gray or white.
- **Input** and **Output** show the brightness of the selected point before and after the curve.
- In the dialog, uncheck **Preview** to compare with the image before the change.

## Change colors with Hue/Saturation

1. Choose **Layer › New Adjustment Layer › Hue/Saturation…**.
2. In the **Properties** panel, drag **Hue** to shift every color around the color wheel, **Saturation** to make colors stronger or weaker, and **Lightness** to lighten or darken.
3. To change only one range of colors, click one of the colored buttons at the top of the panel first: reds, yellows, greens, cyans, blues or magentas. The first button goes back to all colors.

## Limit an adjustment to one layer

An adjustment layer changes every layer below it. To change only one layer:

1. Click the layer you want to change.
2. Add the adjustment layer. It goes directly above the active layer.
3. Choose **Layer › Create Clipping Mask** (**Ctrl+Alt+G**).

![The harbor sample image with a Curves 1 layer at the top of the Layers panel and a Hue/Saturation 1 layer clipped to the Boat layer below it, shown by an arrow on its row and the underlined Boat name. The Properties panel shows Hue at -150, and only the boat's colors have changed: its red sail is now blue](https://media.craft.wiki/photocraft/guide-adjustments-clipped-72166c54f33e.webp)

In the picture, **Curves 1** adds contrast to the whole image. **Hue/Saturation 1** is clipped to **Boat**, so it changes the color of the boat and nothing else.

To limit an adjustment to an area instead of a layer, use its mask. See [Mask an adjustment layer](/apps/photocraft/mask-a-layer/#mask-an-adjustment-layer).

## Change, weaken or remove an adjustment

- Click the adjustment layer and change its settings in the **Properties** panel.
- Lower the layer's **Opacity** in the **Layers** panel to weaken it.
- Click its eye icon to compare the image with and without it.
- Choose **Layer › Delete › Layer** to remove it. Your pixels are as they were.

## Related guides

- [Mask a layer](/apps/photocraft/mask-a-layer/)
- [Work with layers and blend modes](/apps/photocraft/work-with-layers-and-blend-modes/)
- [Retouch a photo](/apps/photocraft/retouch-a-photo/)
