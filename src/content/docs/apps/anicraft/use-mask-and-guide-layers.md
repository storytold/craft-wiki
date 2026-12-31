---
title: Use mask and guide layers
description: Reveal artwork through a mask layer in AniCraft, soften the mask with Alpha or Luminance, keep reference art on a guide layer, and make a classic tween follow a motion guide.
sidebar:
  order: 13
type: guide
category: Layers and camera
summary: Reveal art through a mask, keep sketches on guide layers, and follow a drawn path.
cover: https://media.craft.wiki/anicraft/soft-mask-e079fdbfce1b.webp
parent: workflows
---

Some layers do a special job. A mask layer shows the layers under it only where the mask reveals them: by default, where the mask has fills. A guide layer holds reference artwork that never appears in the movie. A motion guide is a guide layer with a path that a classic tween follows. This guide shows how to set up each one.

## Make a mask

1. Put the artwork you want to reveal on a layer.
2. Make a new layer directly above it and draw the mask shape there, with a fill.
3. Right-click the mask layer and choose **Mask**, or choose **Modify › Timeline › Mask**.

The layer below becomes masked: it is indented under the mask layer, which gets a stencil icon. The new mask layer is locked, so you see the result on the stage at once.

| To do this | Do this |
|---|---|
| Move or reshape the mask | Click the mask layer's padlock to unlock it. The edges of its shapes show on the stage in the layer colour while it is unlocked. |
| Mask another layer with the same mask | Right-click a layer directly under the group and choose **Masked**, or move the layer in under the mask with the up and down buttons under the layer list. |
| Take a layer out of the mask | Move it out of the group. |
| Turn the mask off | Hide the mask layer with its eye. |

## How masks behave

- With the default **Shape** mask type, only the fills of the mask count. Strokes are ignored, and so are the colour and opacity of the fills. The **Alpha** and **Luminance** types work differently: see [Soften a mask](#soften-a-mask).
- The mask always applies, on the stage and in every export. You do not need to lock layers to preview it.
- Hidden parts of the masked artwork cannot be picked on the stage.
- The mask layer can have keyframes and tweens like any other layer. Use them for a moving spotlight or a wipe.
- A mask moves with its whole group when you reorder layers. Masks also work inside folders and inside symbols.

## Soften a mask

A mask can fade the artwork instead of cutting it with a hard edge.

1. Double-click the mask layer's icon, or right-click the layer and choose **Properties…**. The **Layer Properties** window opens.
2. Under **Mask type**, pick one of the three types.
3. Click **OK**.

| Mask type | What reveals the artwork |
|---|---|
| **Shape** | The fills of the mask, fully, whatever their colour or opacity. This is the default. |
| **Alpha** | The opacity of the mask. A gradient that goes to transparent fades the artwork out with it, and a shape at 50 % opacity shows the artwork at half strength. Strokes, bitmaps and colour effects on the mask count too. |
| **Luminance** | The brightness of the mask. White shows, black hides, and greys show partly. |

![The Layer Properties window for a layer named Soft mask. Type is set to Mask and Mask type is set to Alpha, next to Shape and Luminance. The layer list shows the Soft mask layer with the Bands layer indented under it](https://media.craft.wiki/anicraft/soft-mask-e079fdbfce1b.webp)

Soft masks show on the stage and in Test Movie. They export to SVG, Lottie and HTML canvas.

## Keep reference art on a guide layer

A guide layer holds artwork that helps you draw, such as a layout sketch or safe areas. It shows on the stage but never in Test Movie or an export.

1. Right-click a layer and choose **Guide**.
2. Choose **Guide** again to turn it back into a normal layer.

You can also set the type in the **Layer Properties** window, which lists **Normal**, **Guide**, **Guided**, **Mask** and **Masked**.

## Make a classic tween follow a path

1. Make a classic tween on a layer. [Keyframe Animation](/apps/anicraft/keyframe-animation/) shows how.
2. Right-click that layer and choose **Add Classic Motion Guide**, or choose **Insert › Timeline › Add Classic Motion Guide**. A guide layer appears above it, and your layer becomes guided.
3. On the guide layer, draw the path with the **Pen**, **Pencil** or **Line** tool.
4. Play the animation.

The tweened artwork travels along the line, from the point nearest its start keyframe to the point nearest its end keyframe. The path shows on the stage while you work and never appears in exports.

- To make the artwork turn as the path bends, click a frame of the tween and turn on **Orient to path** in **Properties › Frame**.
- To guide another layer by the same path, right-click a layer directly under the guide and choose **Guided**.

Motion tweens do not need a guide layer. They have their own path, which you bend on the stage: see [Animate along a motion path](/apps/anicraft/animate-along-a-motion-path/).

## Related guides

- [Pan and zoom with the camera](/apps/anicraft/pan-and-zoom-with-the-camera/): the camera layer and layer depth.
- [Rig a character with bones](/apps/anicraft/rig-a-character-with-bones/): armature layers.
- [Symbols](/apps/anicraft/symbols/): masks work inside symbols too.
