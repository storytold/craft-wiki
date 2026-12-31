---
title: Morph shapes with a shape tween
description: Turn one shape into another with a shape tween in AniCraft, and use shape hints to control which point of the first shape becomes which point of the last.
sidebar:
  order: 11
type: guide
category: Tweens and easing
summary: Morph a square into a circle and fix a twisting morph with shape hints.
cover: https://media.craft.wiki/anicraft/shape-hints-15961ca78063.webp
parent: workflows
---

A shape tween morphs the shapes on one keyframe into the shapes on the next, for example a square into a circle or one blob into two. This guide shows how to create a shape tween, and how to add shape hints when the morph twists or folds in a way you do not want.

On macOS, use **⌘** for **Ctrl** in the shortcuts below.

## Choose the right tween

| Tween | Use it for | Span colour on the timeline |
|---|---|---|
| Classic tween | Moving, scaling, rotating and fading an object between two keyframes | Violet |
| Shape tween | Morphing one shape into another | Amber |
| Motion tween | Animating one object property by property, along a path you can bend | Sky blue |

A shape tween works on plain shapes, not on symbol instances. For symbols, use a classic tween ([Keyframe Animation](/apps/anicraft/keyframe-animation/)) or a motion tween ([Animate along a motion path](/apps/anicraft/animate-along-a-motion-path/)).

## Create a shape tween

1. Draw a shape on a keyframe. Do not convert it to a symbol.
2. Click a later frame on the same layer, at least two frames after the first keyframe (frame 15, for example), so that there are frames in between. Press **F7** to make a blank keyframe.
3. Draw a different shape on the blank keyframe.
4. Click a frame between the two keyframes and choose **Insert › Create Shape Tween**. You can also use the right-click menu on the frames, or the tween menu in the timeline header.
5. Press **Enter** to play the morph.

The span turns amber, with an arrow from the first keyframe to the second. Fills, strokes, gradients and stroke widths blend as the shape changes.

To switch a span between a classic tween and a shape tween, use the tween menu in the timeline header or **Properties › Frame › Kind**. The easing is kept. To take the tween away, choose **Insert › Remove Tween**. The frames keep the first keyframe's artwork.

## Add shape hints

A shape hint is a lettered marker that you place on the same spot of both shapes. AniCraft then moves that point of the first shape to that point of the last shape.

1. Put the playhead on the first keyframe of the shape tween.
2. Choose **Modify › Shape › Add Shape Hint** (**Ctrl+Shift+H**). A marker with the letter **a** appears at the centre of the shape.
3. Drag the marker onto an edge of the shape. It snaps to the nearest edge.
4. Go to the last keyframe of the tween and drag the marker with the same letter onto the matching edge there.
5. Add more hints in the same way, working round the shape in order. The letters go up to **z**.
6. Play the tween and check the morph.

![The first keyframe of a shape tween on the Morph layer. An orange square has hint a on its top left corner and hint b on its right edge in amber, and hint c in rose at its centre, not yet placed](https://media.craft.wiki/anicraft/shape-hints-15961ca78063.webp)

The colour of a hint tells you where it stands:

| Colour | Meaning |
|---|---|
| Rose | The hint is not placed yet. |
| Amber | The hint is placed on the first keyframe. |
| Mint | The hint is placed on the last keyframe. |

![The last keyframe of the same shape tween. The square has become an orange circle, hint a sits on the upper left of the circle in mint, and hint c is still rose at the centre](https://media.craft.wiki/anicraft/shape-hints-end-85a03bb5e67e.webp)

## Remove hints

- Right-click a hint to remove it.
- Choose **Modify › Shape › Remove All Hints** to remove every hint of the tween.
- **Ctrl+Z** undoes either.

## Limits in this release

- There is no View menu switch to hide the hints.
- Hints do not work inside a symbol that you are editing in place.

## Related guides

- [Ease a tween](/apps/anicraft/ease-a-tween/): make the morph speed up or slow down.
- [Combining and Cutting Shapes](/apps/anicraft/combining-and-cutting-shapes/): how plain shapes on one layer merge and cut each other.
- [Frame-by-Frame Animation](/apps/anicraft/frame-by-frame-animation/): draw every frame yourself when a morph is not enough.
