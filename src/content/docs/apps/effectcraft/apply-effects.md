---
title: Apply and adjust effects
description: Add effects to a layer in EffectCraft, change and animate their settings in Effect Controls, stack several effects, and grade a whole composition with an adjustment layer.
sidebar:
  order: 15
type: guide
category: Effects and output
summary: Stack effects on one layer, or on everything below an adjustment layer.
cover: https://media.craft.wiki/effectcraft/effects-effect-controls-95a925a4e250.webp
parent: workflows
---

An effect changes how a layer looks: it can blur it, recolor it, make it glow or generate a picture from nothing. This guide adds a glow to one layer and a shadow to another, changes their settings, and then shifts the color of the whole composition with one adjustment layer. [Workflows](/apps/effectcraft/workflows/#add-effects) has the short version, with favorites and layer styles.

On a Mac, use **⌘** in place of **Ctrl**, and **Option** in place of **Alt**.

## Apply an effect

1. Select one or more layers.
2. Choose the effect from the **Effect** menu, for example **Effect › Stylize › Glow**. Or open **Window › Effects & Presets** (**Ctrl+5**), type in **Search effects and presets**, and double-click the effect.

The effect is added to every selected layer, and **Effect Controls** shows it for the layer you are working on. An **fx** mark appears in the layer's **Switches** column in the Timeline.

The **Effects & Presets** panel groups effects in folders:

| Folders | |
| --- | --- |
| Picture | **Blur & Sharpen**, **Color Correction**, **Distort**, **Noise & Grain**, **Stylize**, **Perspective**, **Channel**, **3D Channel** |
| Cutting out | **Keying**, **Matte** |
| Making pictures | **Generate**, **Simulation**, **Text**, **Paint** |
| Time and sound | **Time**, **Transition**, **Audio** |
| Other | **Expression Controls**, **Immersive Video**, **Utility**, **Obsolete** |

**Recently Used** and **Animation Presets** are at the top of the list.

## Change the settings

Open **Effect Controls** with **F3**. Its first line names the composition and the layer, and each effect on the layer has a block below it.

![The Launch Title composition with the Planet layer selected. Effect Controls on the left shows the Glow effect with Glow Threshold 40, Glow Radius 120, Glow Intensity 1, and its other settings, with Reset and About beside the effect's name. The orange circle in the Composition panel has a soft orange glow, and the Effects & Presets panel on the right lists the effect folders](https://media.craft.wiki/effectcraft/effects-effect-controls-95a925a4e250.webp)

- Change a number, a color or a menu to adjust the effect. The Composition panel updates as you go.
- Click the arrow beside the effect's name to fold its settings away.
- **Reset** puts every setting of that effect back to its default.
- The **fx** button at the left of the effect's name turns that one effect off and on, so you can compare.
- The **Effect** switch in the layer's **Switches** column, also at **Layer › Switches › Effect**, turns all of the layer's effects off and on.

Three effects used in this guide, and the settings that matter most:

| Effect | Category | Settings |
| --- | --- | --- |
| **Glow** | **Stylize** | **Glow Threshold**: how bright a pixel must be to glow. **Glow Radius**: how far the glow spreads. **Glow Intensity**: how strong it is. |
| **Drop Shadow** | **Perspective** | **Shadow Color**, **Opacity**, **Direction**, **Distance** and **Softness**. **Shadow Only** hides the layer and keeps the shadow. |
| **Gaussian Blur** | **Blur & Sharpen** | **Blurriness**, and **Blur Dimensions** to blur in one direction only. **Repeat Edge Pixels** keeps the edges of the layer from fading out. |

## Animate an effect

Every setting has a stopwatch. Click it to record a keyframe, move to another time and change the value, exactly as for **Position** or **Opacity**. Select the layer and press **E** to show its effects in the Timeline, where their keyframes are. See [Animate with keyframes and easing](/apps/effectcraft/animate-with-keyframes/).

## Stack and remove effects

A layer's effects are applied from the top of **Effect Controls** down, so the order changes the result: a glow followed by a blur is not the same as a blur followed by a glow.

- **Edit › Duplicate** (**Ctrl+D**) copies the effects selected in Effect Controls.
- **Effect › Last Effect** (**Ctrl+Alt+Shift+E**) applies the effect you used last to the selected layers.
- **Effect › Remove All** (**Ctrl+Shift+E**) removes every effect from the selected layers.

## Grade everything with an adjustment layer

An adjustment layer has no picture of its own. Its effects are applied to the combined picture of all the layers below it.

1. Choose **Layer › New › Adjustment Layer** (**Ctrl+Alt+Y**). It is added at the top of the stack.
2. With it selected, apply an effect, for example **Effect › Color Correction › Hue/Saturation**.
3. Change the effect in Effect Controls. In the picture above, a **Master Hue** of -25 on the **Color Grade** layer turns the dark blue background teal.

Move the adjustment layer down the stack to leave the layers above it untouched. Any layer can be made into an adjustment layer with the **Adjustment Layer** switch in the **Switches** column.

## Related

- [Use masks and track mattes](/apps/effectcraft/masks-and-track-mattes/)
- [Animate text](/apps/effectcraft/animate-text/)
- [Render a video](/apps/effectcraft/render-a-video/)
- [Workflows](/apps/effectcraft/workflows/#plug-ins): install more effects as plug-ins.
