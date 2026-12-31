---
title: Pan and zoom with the camera
description: Add a camera layer in AniCraft, pan, zoom and turn the view, animate the camera with tweens, give layers depth for parallax, and keep titles fixed to the screen.
sidebar:
  order: 14
type: guide
category: Layers and camera
summary: Add a camera, animate pans and zooms, and set layer depth for parallax.
cover: https://media.craft.wiki/anicraft/camera-1776426eb88a.webp
parent: workflows
---

The camera lets you pan, zoom and turn the view of the scene without moving your artwork. This guide shows how to add a camera, move and animate it, give layers a depth so that distant layers move less, attach a layer to the camera, and preview the result.

## Add a camera

Do one of these:

- Click the camera button in the timeline header.
- Choose **Insert › Timeline › Add Camera**.
- Pick the **Camera** tool (**C**). If the scene has no camera yet, the tool adds one.

A **Camera** layer appears at the top of the timeline. On the stage, an orange outline shows the part of the scene the movie will show. The Camera layer holds only the camera. Draw your artwork on other layers.

## Move the camera

With the **Camera** tool:

| To do this | Do this |
|---|---|
| Pan | Drag on the stage |
| Turn the camera | Drag the round handle above the frame |
| Zoom | Use the mouse wheel |

For exact values, use **Properties › Camera**:

| Setting | Values |
|---|---|
| **Position** | The x and y of the camera's centre, in pixels |
| **Zoom** | 5 to 2,000 % |
| **Rotation** | Degrees |
| **Colour effect** | **Brightness**, **Tint** or **Advanced**, applied over the whole view |
| **Reset** | Puts the camera back to the plain stage: centred, 100 %, no turn and no colour effect |

![The Camera layer is at the top of the timeline with a classic tween. On the stage, an orange camera frame is zoomed in and turned slightly, with a round handle above it. Properties › Camera shows Position, Zoom 131 %, Rotation −4.2°, Colour effect, Preview through camera and Reset](https://media.craft.wiki/anicraft/camera-1776426eb88a.webp)

## Animate the camera

The camera animates like any object.

1. Click a later frame on the **Camera** layer, at least two frames after its first keyframe, and press **F6** to add a keyframe.
2. Change the camera on that keyframe: pan, zoom or turn it.
3. Click a frame between the two keyframes and choose **Insert › Create Classic Tween** or **Insert › Create Motion Tween**.
4. Press **Enter** to play.

Colour effects tween with the camera. In the **Motion Editor**, the camera's zoom is **Scale X**.

## Preview through the camera

While you edit, the stage stays in stage space, so your artwork does not jump around as the camera moves. To see the stage as the movie will look, choose **View › Preview Through Camera**. The same switch is in the Camera layer's right-click menu and in **Properties › Camera**.

![Preview through camera is ticked in Properties › Camera. The stage is labelled Camera view and shows the scene zoomed in and tilted, as the movie will show it](https://media.craft.wiki/anicraft/camera-preview-1c8f7b5e6684.webp)

While you preview, the **Selection** tool still works: click artwork where you see it to select it, and drag it to move it. The drawing tools pause. Turn the preview off to draw.

Test Movie and every export always see through the camera.

## Give layers depth

Once the scene has a camera, each layer can have a depth: how far behind the stage it sits, in pixels. When the camera pans, a deeper layer moves less. When it zooms in, a deeper layer grows less. This gives a parallax effect.

1. Choose **Window › Layer Depth**. The panel lists the layers by depth, nearest first.
2. Drag a layer's handle along its track (left is nearer, right is farther), or type its depth.
3. Turn on **View › Preview Through Camera**, then play or scrub a camera that pans or zooms. The layers move at different rates. With the preview off, or with the camera at rest, every layer looks as you drew it.

| Depth | Result |
|---|---|
| 0 | The layer behaves as it does without depth. |
| Positive | The layer sits behind the stage and moves and grows less. |
| Negative, down to −500 | The layer sits in front of the stage. |

Deeper layers are drawn behind nearer ones. Layers at the same depth keep their timeline order. With the camera at rest, every layer looks as you drew it. The **Depth** row in **Properties › Frame** sets the active layer's depth too.

To animate a depth, click the diamond beside it in the panel to key it on the current frame. The depth tweens evenly between keys. Click a filled diamond to remove that key.

![The Layer Depth panel is open beside Library and Movie Explorer. It lists the Ball and Star layers with a depth of 0 px, a diamond and an Attach button each, and a handle on a track between Nearer and Farther. Attach is turned on for the Star layer](https://media.craft.wiki/anicraft/layer-depth-32cea2a887dd.webp)

## Keep a layer fixed to the screen

Titles and captions should stay put while the camera moves.

1. Draw the layer as it should look in the frame, with the camera at rest.
2. Click the camera icon on the layer's row in the timeline, or click **Attach** in the **Layer Depth** panel.

The layer then stays where you drew it on screen, whatever the camera does.

## Turn the camera off or remove it

- Hide the **Camera** layer with its eye to turn the camera off. The movie then shows the stage as it is.
- To remove the camera, click the camera button in the timeline header again, or choose **Modify › Timeline › Remove Camera**. If the camera is animated, AniCraft asks first. Undo brings it back.

## Limits in this release

- Only the **Selection** tool works while you preview through the camera.
- Layer depth does not work inside symbols, and depth keys do not move with inserted frames.

## Related guides

- [Use mask and guide layers](/apps/anicraft/use-mask-and-guide-layers/): the other special layer types.
- [Animate along a motion path](/apps/anicraft/animate-along-a-motion-path/): motion tweens and the Motion Editor.
- [Export and publish your animation](/apps/anicraft/export-and-publish/): every export sees through the camera.
