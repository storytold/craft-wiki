---
title: Animate along a motion path
description: Create a motion tween in AniCraft, bend its motion path on the stage, pin points to frames, and shape each property's curve in the Motion Editor.
sidebar:
  order: 12
type: guide
category: Tweens and easing
summary: Make a motion tween, bend the path the object travels, and edit its curves.
cover: https://media.craft.wiki/anicraft/motion-path-19660869eda1.webp
parent: workflows
---

A motion tween animates one object and gives every property its own timing. The object travels along a motion path that you bend directly on the stage. This guide shows how to create a motion tween, add property keyframes, reshape the path, and edit the curves in the **Motion Editor**.

On macOS, use **⌘** for **Ctrl** and **⌥** for **Alt**.

## Create a motion tween

1. Place an object on a keyframe.
2. With the playhead on that span, choose **Insert › Create Motion Tween**.
3. Move the playhead to a later frame inside the span and move the object. A straight motion path appears on the stage, with a dot for every frame.
4. Press **Enter** to play.

The span turns sky blue. If the keyframe holds several objects, they become one graphic symbol first. If the span is only one frame long, it grows to one second of frames.

## Add property keyframes

A motion tween has no ordinary keyframes in the middle of its span. Instead, each property (X, Y, scale, rotation, skew, alpha and the colour effects) has its own property keyframes.

- Move the playhead to a frame inside the span and move, scale, rotate or fade the object. AniCraft keys only the properties you changed, at that frame. A diamond on the span marks each frame that has property keyframes.
- Press **F6** inside the span to key every property at once.

## Bend the path

Select the object, or a frame of its span, to see the path.

![The Star layer has a sky-blue motion tween span. On the stage, a dotted motion path curves from the star up and over to the sun, with diamonds labelled 1 and 48 at its two ends](https://media.craft.wiki/anicraft/motion-path-19660869eda1.webp)

| To do this | Tool | Action |
|---|---|---|
| Bend the path | **Selection** (**V**) | Drag the path |
| Change where the motion starts or ends | **Selection** (**V**) | Drag an end of the path |
| Move a point or its handles | **Subselection** (**A**) | Drag the point or a handle. Hold **Alt** to move one handle on its own |
| Add a point | **Subselection** (**A**) | Double-click the path |
| Add a point | **Pen** (**P**) | **Alt**-click the path |
| Remove points | **Subselection** (**A**) | **Shift**-click the points, then press **Delete** |
| Make a point smooth or a corner | **Subselection** (**A**) | Right-click the point and choose **Make Smooth** or **Make Corner** |
| Move the whole path | Any of these | **Ctrl**-drag the path or its object |

The two ends of the path always stay, because the motion starts and ends there. The object follows the path at the pace its X and Y curves set, so your eases carry over when you bend the path.

![The Subselection tool is active and a point in the middle of the star's motion path is selected, showing its two handles. The Star layer's span is selected on the timeline](https://media.craft.wiki/anicraft/motion-path-points-277375cc83b9.webp)

In **Properties › Frame**:

- **Orient to path** makes the object turn as the path turns.
- **Straighten** goes back to a straight path.
- **Path start** moves the whole path to a position you type.

## Pin a point to a frame

A pinned point makes the object pass exactly through that point on that frame, however else you reshape the path. Pinned points show on the stage as diamonds with their frame number, and the two ends of the path are always pinned.

- Move the object at a frame in the middle of the span, or press **F6** there: the path gets a pinned point where the object is.
- With the **Subselection** tool, right-click a point and choose **Pin to Frame** or **Unpin from Frame**.
- In **Properties › Frame**, use **Pin Here** and **Unpin** for the playhead's frame.

## Shape the curves in the Motion Editor

1. Open the **Motion Editor**: click its tab beside **Timeline**, choose **Window › Motion Editor**, or double-click a motion span.
2. Click a property in the list on the left. Its curve shows on the right.
3. Edit the curve:
   - drag a key up or down to change its value;
   - drag a key sideways to move it to another frame;
   - drag the two handles of a segment to shape its ease;
   - double-click to add a key;
   - click to move the playhead.
4. To add or remove a key at the playhead without the curve, click the diamond (**◇**) next to the property.

![The Motion Editor tab shows the Star's properties X, Y, Scale X, Scale Y, Rotation and Skew with their values at frame 7. The Y curve is selected and shows three keys with ease handles, and the bottom row has the Y ease menu, Same for all, Add Colour Effect, Keep area and Remove Tween](https://media.craft.wiki/anicraft/motion-editor-1283dd441fd7.webp)

Under the curve, the ease menu sets a preset or saved ease for the segment at the playhead, and **✎** opens the **Custom Ease** window. **Same for all** gives every property's segment there the same ease. **Add Colour Effect** lists a colour effect's properties so that you can key them. **Remove Tween** takes the motion tween away and leaves the object as it is on the span's first frame.

To move several keys together, **Shift**-click or **Ctrl**-click them, or click a diamond in the **All** lane under the frame numbers to pick every property's keys on that frame. Then drag, or press **Left** and **Right** with the curve focused.

## Limits in this release

- You cannot select path points with a marquee, or nudge or transform a whole path.
- Motion tweens and their paths are not read from imported `.fla` and `.xfl` documents.

## Related guides

- [Ease a tween](/apps/anicraft/ease-a-tween/): the ease presets and the Custom Ease window.
- [Use mask and guide layers](/apps/anicraft/use-mask-and-guide-layers/): includes motion guides, which make a classic tween follow a drawn path.
- [Pan and zoom with the camera](/apps/anicraft/pan-and-zoom-with-the-camera/): the camera animates with motion tweens too.
