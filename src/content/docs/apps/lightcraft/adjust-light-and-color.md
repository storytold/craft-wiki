---
title: Adjust light and color
description: Use the Light and Color sections of LightCraft's Edit panel to set exposure, contrast, highlights, shadows, white balance, vibrance and saturation, then compare with the original and reset what you don't like.
sidebar:
  order: 13
type: guide
category: Edit
summary: Set exposure, tone and white balance with the Light and Color sliders.
cover: https://media.craft.wiki/lightcraft/adjust-light-e25f94512dff.webp
parent: workflows
---

This guide walks through a basic edit of one photo. You open the **Edit** panel, set the brightness and tone in **Light**, set the white balance and color strength in **Color**, check the result against the original, and reset anything that went too far. Your original file is never changed, so you can come back and move any slider later.

## Open the Edit panel

1. Double-click a photo in the grid, or select it and press **D**, to open it in the **Detail View**.
2. Press **E**, or choose **Window › Edit Panel**.

The panel has a histogram at the top, then the **Auto**, **B&W**, **HDR** and **Reset** buttons, the **Profile** menu, and one section per kind of adjustment. Click a section's name to open or close it.

| Section | Shortcut | Mac |
| --- | --- | --- |
| **Light** | **Ctrl+1** | **⌘1** |
| **Color** | **Ctrl+2** | **⌘2** |
| **Effects** | **Ctrl+3** | **⌘3** |
| **Detail** | **Ctrl+4** | **⌘4** |
| **Optics** | **Ctrl+5** | **⌘5** |
| **Lens Blur** | **Ctrl+6** | **⌘6** |

The same commands are in **Window › Edit Sections**.

## Set the light

Start in **Light**. A good order is exposure first, then the bright and dark ends, then contrast.

1. Drag **Exposure** until the photo as a whole is as bright as you want. It runs from -5 to +5 stops.
2. Drag **Highlights** to the left to bring back detail in bright areas such as a sky.
3. Drag **Shadows** to the right to open up dark areas.
4. Set **Whites** and **Blacks** to place the brightest and darkest points.
5. Add **Contrast** last, if the photo still looks flat.

Watch the histogram while you drag. Press **J** to mark clipped highlights and shadows on the photo itself.

![The Detail View with a photo of a lavender field at sunset. The Light section of the Edit panel is open with Exposure 0.4, Contrast 18, Highlights -45, Shadows 35, Whites 10 and Blacks -8, and a blue dot beside the Light heading](https://media.craft.wiki/lightcraft/adjust-light-e25f94512dff.webp)

A blue dot beside a section's name means the section holds a change. In the picture, **Light** has one and **Color** does not.

**Curve**, at the bottom of **Light**, opens the tone curve for finer control over the same range.

If you would rather not start from zero, click **Auto** (**Shift+A**) first and adjust from there.

## Set the color

Open **Color**.

1. Choose a **White Balance**. The menu offers **As Shot**, **Auto**, **Daylight**, **Cloudy**, **Shade**, **Tungsten**, **Fluorescent** and **Flash**.
2. Or pick it from the photo: press **W** for the **White Balance Selector**, the eyedropper beside the menu, and click something that should be neutral gray or white.
3. Fine-tune with **Temp**, toward blue or yellow, and **Tint**, toward green or magenta. The menu changes to **Custom** as soon as you move either one.
4. Raise **Vibrance** or **Saturation** for stronger color, or lower them for a quieter look.

![The same photo with the Light section closed and the Color section open. White Balance reads Custom, with Temp 23, Tint 8, Vibrance 25 and Saturation 5, above the Color Mixer and Color Grading rows](https://media.craft.wiki/lightcraft/adjust-color-98da9b8d2fff.webp)

**Color Mixer** and **Color Grading**, below the sliders, open controls for single color ranges and for tinting shadows, midtones and highlights.

## Work the sliders faster

| To do this | Do this |
| --- | --- |
| Reset one slider | Double-click its name |
| Move to the next or previous slider | Press **.** or **,** |
| Change the focused slider by five steps | Press **Shift+=** or **Shift+-** |
| Turn the photo black and white | Click **B&W**, or press **V** |

## Compare with the original

| View | Shortcut |
| --- | --- |
| Switch to the original and back | **\\** |
| Before and after side by side | **Y** |
| Before and after split across one photo | **Shift+Y** |
| Before above, after below | **Alt+Y** (**⌥Y** on a Mac) |

All of them are in **View › Before/After**.

## Undo, reset and keep versions

- **Edit › Undo** (**Ctrl+Z**, or **⌘Z** on a Mac) takes back the last change.
- **Reset** at the top of the panel, or **Photo › Reset Edits** (**Ctrl+Shift+R**, or **⌘⇧R**), removes every edit from the photo.
- **Window › History** lists each step of the edit so you can go back to an earlier one.
- **Photo › Create Version** (**Ctrl+Shift+S**, or **⌘⇧S**) keeps the current settings under a name. **Window › Versions** (**Shift+V**) lists them.

## Related

- [Workflows](/apps/lightcraft/workflows/)
- [Crop and straighten](/apps/lightcraft/crop-and-straighten/)
- [Use presets and copy edits](/apps/lightcraft/use-presets-and-copy-edits/)
- [Edit part of a photo with masks](/apps/lightcraft/edit-part-of-a-photo-with-masks/)
- [Export photos](/apps/lightcraft/export-photos/)
