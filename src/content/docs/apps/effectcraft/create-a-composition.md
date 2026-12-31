---
title: Create a composition and add layers
description: Set up a composition's size, frame rate and duration in EffectCraft, add solid, shape, text, null and adjustment layers, and arrange them in the Timeline.
sidebar:
  order: 10
type: guide
category: Compositions and layers
summary: Set the frame size and length, then stack the layers that make the picture.
cover: https://media.craft.wiki/effectcraft/create-composition-layers-19bdc742dcb9.webp
parent: workflows
---

A composition is one piece of animation with its own frame size, frame rate and length. This guide shows how to make one, change its settings, add the common kinds of layer, and put the layers in order. It builds a small title, a text layer and a circle on a dark background, which the other guides animate.

On a Mac, use **⌘** in place of **Ctrl**, and **Option** in place of **Alt**.

## Make the composition

1. Choose **Composition › New Composition...** (**Ctrl+N**). When no composition is open, the Composition panel also shows a **New Composition** button.
2. Type a **Composition Name**.
3. Pick a **Preset**, or set the values yourself as in the table below.
4. Choose **OK**.

The composition opens in the Composition panel and gets its own tab in the Timeline. It is also listed in the Project panel, with its size, duration and frame rate at the top of the panel when you select it.

| Setting | What it does |
| --- | --- |
| **Preset** | Fills in the size and frame rate for a common format, for example **Social Media Landscape HD · 1920x1080 · 30 fps**. |
| **Width**, **Height** | The frame size in pixels. **Lock Aspect Ratio** keeps the shape of the frame when you change one of them. |
| **Pixel Aspect Ratio** | **Square Pixels** is right for almost all video made today. |
| **Frame Rate** | Frames per second. The button beside it lists common rates. |
| **Resolution** | How much of the full size the Composition panel draws while you work. |
| **Start Timecode** | The time shown at the first frame. |
| **Duration** | The length of the composition. |
| **Background Color** | The color shown where no layer covers the frame. |

To change any of these later, choose **Composition › Composition Settings...** (**Ctrl+K**). The window has three tabs: **Basic**, **Advanced** and **3D Renderer**.

![The Composition Settings window over the Launch Title composition, on its Basic tab, with the preset Social Media Landscape HD 1920x1080 30 fps, a width of 1920 px, a height of 1080 px, square pixels, a frame rate of 30, a duration of 0:00:05:00 and a black background color](https://media.craft.wiki/effectcraft/create-composition-settings-904db4c80a08.webp)

## Add layers

Every layer command is in **Layer › New**. A new layer goes to the top of the stack and lasts for the whole composition.

| Command | Shortcut | What you get |
| --- | --- | --- |
| **Text** | **Ctrl+Alt+Shift+T** | A text layer. See [Animate text](/apps/effectcraft/animate-text/). |
| **Solid...** | **Ctrl+Y** | A rectangle of one color, the size of the composition unless you change it. Use it for backgrounds and as a surface for effects. |
| **Shape Layer** | | A layer for vector shapes. See [Draw and animate shape layers](/apps/effectcraft/draw-shape-layers/). |
| **Null Object** | **Ctrl+Alt+Shift+Y** | An invisible layer that other layers can follow. See [Parent and pre-compose layers](/apps/effectcraft/parent-and-precompose-layers/). |
| **Adjustment Layer** | **Ctrl+Alt+Y** | A layer whose effects change every layer below it. See [Apply and adjust effects](/apps/effectcraft/apply-effects/). |
| **Light...**, **Camera...** | **Ctrl+Alt+Shift+L**, **Ctrl+Alt+Shift+C** | A light or a camera for 3D layers. |

The solids you make are kept in a **Solids** folder in the Project panel.

### Build the example

The other guides use these five layers. Make them in this order, so they stack as in the picture below.

1. Choose **Layer › New › Solid...**, pick a dark blue color, and name the layer `Background`.
2. Choose **Edit › Deselect All** (**Ctrl+Shift+A**), then draw a circle in the upper right of the frame with the **Ellipse Tool** and an orange fill. Rename the new shape layer `Planet`. [Draw and animate shape layers](/apps/effectcraft/draw-shape-layers/) explains the tool.
3. Choose **Layer › New › Text** and type `ORBIT`. Make it large and white in the Properties panel, and place it below the center of the frame.
4. Choose **Layer › New › Null Object** and rename it `Controller`.
5. Choose **Layer › New › Adjustment Layer** and rename it `Color Grade`.

To rename a layer, select it and press **Enter**.

![The Launch Title composition with five layers in the Timeline, from top to bottom Color Grade, Controller, ORBIT, Planet and Background. The Composition panel shows the white word ORBIT and an orange circle on a dark blue background, and the Properties panel shows the selected ORBIT layer's transform, font, size and paragraph settings](https://media.craft.wiki/effectcraft/create-composition-layers-19bdc742dcb9.webp)

## Read a layer's row in the Timeline

Each layer has one row. From left to right, the default columns are:

| Column | What it holds |
| --- | --- |
| **A/V Features** | The **Video**, **Audio**, **Solo** and **Lock** switches. Turning **Video** off hides the layer. |
| **#** | The layer's place in the stack. Layer 1 is in front. |
| **Layer Name** | The name. Select the layer and press **Enter** to rename it. |
| **Switches** | Per-layer switches such as **Shy**, **Effect**, **Motion Blur**, **Adjustment Layer** and **3D Layer**. |
| **Parent & Link** | The layer this one follows, if any. |

Right-click the column headings to show or hide columns. **Toggle Switches / Modes** at the bottom left of the Timeline adds the **Mode** and **Track Matte** columns.

Click the arrow at the left of a layer's name to twirl it open and see its properties. The **Properties** panel on the right shows the selected layer's **Anchor Point**, **Position**, **Scale**, **Rotation** and **Opacity** as well, with a **Reset** button.

## Arrange and edit layers

- **Layer › Arrange** changes the stacking order: **Bring Layer to Front** (**Ctrl+Shift+]**), **Bring Layer Forward** (**Ctrl+]**), **Send Layer Backward** (**Ctrl+[**) and **Send Layer to Back** (**Ctrl+Shift+[**).
- **Edit › Duplicate** (**Ctrl+D**) copies the selected layers.
- **Edit › Split Layer** (**Ctrl+Shift+D**) cuts the selected layer in two at the current time.
- **Layer › Transform** has **Center In View** (**Ctrl+Home**), **Fit to Comp** (**Ctrl+Alt+F**), **Fit to Comp Width**, **Fit to Comp Height**, **Flip Horizontal**, **Flip Vertical** and **Reset**.
- **Layer › Blending Mode** sets how a layer mixes with the layers below it. **Shift+=** and **Shift+-** step through the modes.

## Related

- [Getting started](/apps/effectcraft/getting-started/)
- [Animate with keyframes and easing](/apps/effectcraft/animate-with-keyframes/)
- [Draw and animate shape layers](/apps/effectcraft/draw-shape-layers/)
- [Parent and pre-compose layers](/apps/effectcraft/parent-and-precompose-layers/)
- [Workflows](/apps/effectcraft/workflows/)
