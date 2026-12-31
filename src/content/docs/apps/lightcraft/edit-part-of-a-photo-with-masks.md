---
title: Edit part of a photo with masks
description: Make a mask in LightCraft's Masking panel, draw a linear gradient over a sky, check it with the overlay, adjust only the masked area, and combine, invert, rename and delete masks.
sidebar:
  order: 16
type: guide
category: Edit
summary: Darken a sky with a linear gradient, then combine and manage masks.
cover: https://media.craft.wiki/lightcraft/mask-linear-overlay-69ff78799cb9.webp
parent: workflows
---

This guide shows how to change one part of a photo and leave the rest alone. A mask marks an area, and the sliders under it change only that area. You will draw a linear gradient over a sky, check where it reaches with the overlay, darken the sky, and then see how to combine and manage masks. The list of mask types and the notes on the optional AI model are in [Workflows](/apps/lightcraft/workflows/#edit-part-of-a-photo-with-masks).

## Open the Masking panel

1. Open the photo in the **Detail View** (**D**).
2. Press **M**, or choose **Window › Masking**.

On a photo with no masks, the panel shows the mask types and the line **No masks yet. Choose a mask type above.**

![The Masks panel on a photo of a lavender field at sunset, with ten mask type buttons in a grid: Object, Describe, Subject, Sky, Background, Brush, Linear, Radial, Luminance and Color. Below them is the line No masks yet. Choose a mask type above](https://media.craft.wiki/lightcraft/mask-types-e395de0ae2b2.webp)

| Type | How it selects |
| --- | --- |
| **Brush** (**B**) | Where you paint |
| **Linear** (**L**) | A gradient between two lines you drag out |
| **Radial** (**R**) | An ellipse you drag out |
| **Luminance** | A range of brightness |
| **Color** | A range of color |
| **Subject**, **Sky**, **Background** | An area LightCraft finds for you |
| **Object**, **Describe** | What you click, or what you describe in words. These need the optional AI model. |

## Darken a sky with a linear gradient

1. Click **Linear**, or press **L**.
2. Press the mouse button near the top of the sky and drag down to the horizon, then release.

   Two lines appear, each with a handle. The mask is at full strength on the side where you started, fades between the two lines, and ends at the second one.
3. Check **Show Overlay**, or press **O**. The masked area is tinted, so you can see exactly where the change will go.
4. Drag a line's handle to move it, if the fade starts or ends in the wrong place.
5. Drag the sliders under **Light**. For a deeper sky, lower **Exposure**.
6. Turn the overlay off again (**O**) to judge the result.

![A linear gradient mask named Sky on the lavender field photo. The overlay tints the sky red from the top of the photo, fading out between two horizontal lines above the horizon. In the Masks panel the Sky mask is selected with a Linear Gradient row under it, Show Overlay is checked, Amount reads 100 and Exposure reads -0.6](https://media.craft.wiki/lightcraft/mask-linear-overlay-69ff78799cb9.webp)

The new mask is listed in the panel, with a row under it for each shape it is made of. A mask starts with a name such as **Mask 1**.

The sliders are grouped like the **Edit** panel, in **Light**, **Color**, **Effects** and more. A blue dot marks a group you have changed. **Amount**, above them, scales every change in the mask together, so you can back the whole effect off without touching each slider.

## Combine masks

The four buttons under the mask list change the selected mask's area.

| Button | What it does |
| --- | --- |
| **Add** | Adds another shape to the mask. A menu lets you pick its type. |
| **Subtract** | Takes a shape away from the mask |
| **Intersect** | Keeps only where the mask and the new shape overlap |
| **Invert** | Swaps the masked and unmasked areas |

For example, to darken a sky without darkening a tree that crosses the horizon, select the sky mask, click **Subtract**, choose **Brush**, and paint over the tree.

**Refine Edges** makes the mask's edge follow the edges in the photo.

To make a second, separate mask with its own sliders, click **New Mask** at the top of the panel.

## Change the overlay

**View › Mask Overlay** sets how the overlay looks.

| Setting | Choices |
| --- | --- |
| Mode | **Color Overlay**, **Color Overlay on B&W**, **Image on Black**, **Image on White**, **White on Black** |
| Color | **Red**, **Green**, **Blue**, **Yellow**, **White** |

The menu beside **Show Overlay** in the panel changes the overlay too. **All Mask Overlays** (**Ctrl+Shift+O**, or **⌘⇧O** on a Mac) shows every mask's overlay at once, and **Mask Pins** shows or hides the pins on the photo.

## Rename, hide and delete masks

Each mask row has an eye to hide the mask, a trash can to delete it, and a **…** menu:

| Command | What it does |
| --- | --- |
| **Duplicate Mask** | Makes a copy with the same area and sliders |
| **Duplicate and Invert Mask** | Makes a copy that covers everything the mask does not. Use it to treat a subject and its surroundings differently. |
| **Invert Mask** | Swaps the masked and unmasked areas |
| **Hide Mask** | Turns the mask's changes off without deleting it |
| **Move Up**, **Move Down** | Changes the mask's place in the list |
| **Rename…** | Gives the mask a name, such as **Sky** |
| **Delete Mask**, **Delete All Masks** | Removes this mask, or every mask on the photo |

## Reuse a mask's settings

The **Effect** menu above **Amount** reads **Custom** while you set the sliders yourself. Open it to **Reset Sliders**, or choose **Save Current Settings as New Preset…** to keep the sliders as an effect preset you can pick for other masks. **Manage Presets…** and **Import Presets…** are in the same menu.

Masks are left out when you copy edit settings to other photos, unless you check **Masking**. See [Use presets and copy edits](/apps/lightcraft/use-presets-and-copy-edits/#copy-edits-to-other-photos).

## Keyboard shortcuts

| Action | Windows and Linux | Mac |
| --- | --- | --- |
| Masking panel | **M** | **M** |
| Brush, linear gradient, radial gradient | **B**, **L**, **R** | **B**, **L**, **R** |
| Smaller or larger brush | **[**, **]** | **[**, **]** |
| Less or more brush feather | **Shift+[**, **Shift+]** | **Shift+[**, **Shift+]** |
| Show or hide the overlay | **O** | **O** |
| Show all mask overlays | **Ctrl+Shift+O** | **⌘⇧O** |
| Finish | **Enter** | **Enter** |

## Related

- [Workflows](/apps/lightcraft/workflows/)
- [Adjust light and color](/apps/lightcraft/adjust-light-and-color/)
- [Use presets and copy edits](/apps/lightcraft/use-presets-and-copy-edits/)
- [Troubleshooting](/apps/lightcraft/troubleshooting/)
