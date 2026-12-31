---
title: Crop and straighten
description: Crop a photo to an aspect ratio in LightCraft, level a tilted horizon, rotate and flip, choose a composition overlay, and fix leaning verticals with Perspective Correction.
sidebar:
  order: 14
type: guide
category: Edit
summary: Crop to a ratio, level the horizon and fix leaning verticals.
cover: https://media.craft.wiki/lightcraft/crop-straighten-1cda6ef12d61.webp
parent: workflows
---

This guide shows how to reframe a photo. You open the **Crop** panel, pick an aspect ratio, drag the frame, level the horizon, and correct perspective if the photo needs it. A crop is an edit like any other: the whole photo is kept, and you can change or remove the crop at any time.

## Open the Crop panel

1. Open the photo in the **Detail View** (**D**).
2. Press **C**, or choose **Window › Crop & Geometry**.

A frame with eight handles appears on the photo, and the area outside it is dimmed. The panel shows the size of the cropped photo in pixels beside **Aspect Ratio**.

## Crop to a shape

1. Choose a shape from the **Aspect Ratio** menu.

   | Choice | What you get |
   | --- | --- |
   | **Free** | Any shape. |
   | **Original** | The photo's own shape. |
   | **1 × 1** | A square. |
   | **4 × 5 / 8 × 10**, **8.5 × 11**, **5 × 7**, **2 × 3 / 4 × 6** | Common print sizes. |
   | **4 × 3**, **16 × 9**, **16 × 10** | Common screen shapes. |

2. Drag a corner or an edge of the frame to resize it. With a ratio chosen, the frame keeps its shape.
3. Drag inside the frame to choose which part of the photo it holds. **Dragging moves** sets what that drag does: **Photo** or **Frame**.
4. Press **Enter** when you're done.

The two buttons beside the menu change how the ratio is used. The lock (**A**) switches between a locked shape and a free one. The button after it (**X**) turns the ratio on its side, so a landscape **4 × 5** becomes a portrait one.

![The Crop panel on a photo of trees reflected in a lake at dusk. A 4 by 5 crop frame, turned 2 degrees, covers the middle of the photo with a rule-of-thirds overlay, and the area outside it is dimmed. The panel shows Aspect Ratio 4 × 5 / 8 × 10, Straighten -2.00°, the Thirds overlay, three crop suggestions and the Geometry section](https://media.craft.wiki/lightcraft/crop-straighten-1cda6ef12d61.webp)

### Let LightCraft suggest a crop

**Crop Suggestions** shows up to three thumbnails, **Crop 1** to **Crop 3**, each a different framing in the current shape. Click one to use it, then adjust it by hand.

## Level the horizon

- Drag **Straighten**, or type an angle from -45 to 45 degrees in its field.
- Click **Auto** to let LightCraft level the horizon for you.
- Click **Straighten Tool** to set the angle on the photo itself.

When you turn the photo, the frame shrinks if it has to, so that it never shows the empty corners.

## Rotate and flip

The four buttons under **Straighten** turn the photo a quarter turn left or right, and flip it horizontally or vertically. The same commands are in the **Photo** menu: **Rotate Left** (**Ctrl+[**, or **⌘[** on a Mac), **Rotate Right** (**Ctrl+]**, or **⌘]**), **Flip Horizontal** and **Flip Vertical**. From the menu they also work on several selected photos in the grid.

## Choose an overlay

**Overlay** draws guide lines inside the frame to help you place the subject. The choices are **Thirds**, **Grid**, **Golden Ratio**, **Diagonal**, **Triangle**, **Spiral** and **None**. Press **Shift+O** to step through them without leaving the photo.

## Fix leaning verticals

The **Geometry** section corrects perspective, for example a building that leans back because the camera pointed up.

1. Choose a **Perspective Correction**: **Off**, **Auto**, **Guided**, **Level**, **Vertical** or **Full**. **Auto**, **Level**, **Vertical** and **Full** work from the lines LightCraft finds in the photo, so try them in turn and keep the one that looks right. **Guided** (**Shift+G**) uses lines you draw yourself, up to four, along edges that should be straight.
2. Turn on **Constrain Crop** to keep the frame inside the corrected photo.
3. Open **Manual Adjustments** for sliders such as **Vertical**, **Horizontal**, **Rotate** and **Aspect**, if the result needs a nudge.

## Change or remove a crop

- Open the **Crop** panel again on a cropped photo to see the whole photo and move the frame.
- Click **Reset** at the top of the panel, or press **Ctrl+Alt+R** (**⌘⌥R** on a Mac), to remove the crop.
- **Crop** is left out when you copy edit settings to other photos, unless you check it. See [Use presets and copy edits](/apps/lightcraft/use-presets-and-copy-edits/#copy-edits-to-other-photos).

## Keyboard shortcuts

| Action | Windows and Linux | Mac |
| --- | --- | --- |
| Open the Crop panel | **C** | **C** |
| Lock or free the aspect ratio | **A** | **A** |
| Turn the ratio on its side | **X** | **X** |
| Step through the overlays | **Shift+O** | **Shift+O** |
| Guided perspective | **Shift+G** | **Shift+G** |
| Finish | **Enter** | **Enter** |
| Reset the crop | **Ctrl+Alt+R** | **⌘⌥R** |
| Rotate left, rotate right | **Ctrl+[**, **Ctrl+]** | **⌘[**, **⌘]** |

## Related

- [Workflows](/apps/lightcraft/workflows/)
- [Adjust light and color](/apps/lightcraft/adjust-light-and-color/)
- [Edit part of a photo with masks](/apps/lightcraft/edit-part-of-a-photo-with-masks/)
- [Export photos](/apps/lightcraft/export-photos/)
