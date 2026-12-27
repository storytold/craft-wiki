---
title: Correct color
description: Fix a clip's white balance, exposure and contrast in the Color Grading panel, check the result on the Video Scopes, and add a look or a vignette.
sidebar:
  order: 14
type: guide
category: Color and sound
summary: Balance a clip with Basic Correction and check it on the scopes.
parent: workflows
---

This guide shows how to correct one clip: set its white balance and exposure in **Basic Correction**, read the **Video Scopes** while you do it, then add a look or a vignette on top. For HDR and log footage, set up the sequence first: see [Workflows](/apps/filmcraft/workflows/#hdr-and-log-footage).

## Open the Color workspace

1. Choose **Window › Workspaces › Color** (**Alt+Shift+3**, or **Option+Shift+3** on a Mac).
2. Move the playhead onto the clip you want to correct.
3. Click the clip on the timeline to select it.

The workspace puts **Video Scopes** at the top left, the **Program** monitor in the middle and the **Color Grading** panel at the right. The top of **Color Grading** names the clip it is working on, for example **Master · Desert_Dunes.mp4**. You can open the two panels in any workspace with **Window › Color Grading** and **Window › Video Scopes**.

## Balance the clip with Basic Correction

Click **Basic Correction** to open the section. Drag a slider to change a value. The number beside it shows the setting.

| Group | Control | What it does |
| --- | --- | --- |
| | **Input LUT** | Applies a lookup table before the other controls |
| **Color** | **Temperature** | Makes the picture warmer or cooler |
| **Color** | **Tint** | Moves the picture toward green or magenta |
| **Color** | **Saturation** | Makes colors stronger or weaker. 100 is unchanged. |
| **Light** | **Exposure** | Makes the whole picture brighter or darker |
| **Light** | **Contrast** | Widens or narrows the difference between dark and bright |
| **Light** | **Highlights** | Changes the bright areas |
| **Light** | **Shadows** | Changes the dark areas |
| **Light** | **Whites** | Sets the brightest point |
| **Light** | **Blacks** | Sets the darkest point |

A good order to work in:

1. Set **Exposure** so that the picture is neither too dark nor too bright overall.
2. Set **Blacks** and **Whites** so that the darkest and brightest parts sit where you want them.
3. Add **Contrast**, then recover detail with **Highlights** and **Shadows**.
4. Set **Temperature** and **Tint** so that something that should be white or gray looks neutral.
5. Adjust **Saturation** last.

In the demo project, **Desert_Dunes.mp4** already has a warmer **Temperature** and some added **Contrast**, so you can see what a corrected clip looks like in the panel.

## Read the Video Scopes

The scopes measure the picture, so they don't depend on your screen or the light in your room. In the **Color** workspace the panel shows an RGB parade: the red, green and blue parts of the picture side by side, with dark values at the bottom and bright values at the top.

- If the traces are squashed against the top, the picture is clipping to white. Lower **Exposure**, **Whites** or **Highlights**.
- If they are squashed against the bottom, the shadows are crushed. Raise **Blacks** or **Shadows**.
- If one color sits clearly higher than the others in an area that should be neutral, the picture has a color cast. Correct it with **Temperature** and **Tint**.

The bottom of the panel shows the color space, such as **Rec. 709**, and has a **Clamp Signal** checkbox and a bit depth menu.

## Compare with the original

Every section of **Color Grading** has a switch at the right of its name. Turn a section's switch off to see the clip without that section, then on again.

## Add a look or a vignette

The other sections work on top of **Basic Correction**:

| Section | Controls |
| --- | --- |
| **Creative** | **Look** and **Look LUT** with an **Intensity** slider, then **Faded Film**, **Sharpen**, **Vibrance** and **Saturation** under **Adjustments** |
| **Curves** | An RGB curve, and hue and saturation curves |
| **Color Wheels & Match** | Shadow, midtone and highlight wheels |
| **HSL Secondary** | A correction for one range of color |
| **Vignette** | **Amount**, **Midpoint**, **Roundness** and **Feather** |

The **Effects** panel also has a **Color Grading Presets** folder with ready-made grades in four groups: **Cinematic**, **Film Emulation**, **Monochrome** and **Technical**.

## Related guides

- [Set audio levels](/apps/filmcraft/set-audio-levels/)
- [Export a video](/apps/filmcraft/export-video/)
- [Workflows](/apps/filmcraft/workflows/#color): the Color section, with HDR and log footage
