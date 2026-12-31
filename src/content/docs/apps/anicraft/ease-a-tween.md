---
title: Ease a tween
description: Make a classic or shape tween speed up, slow down, bounce or overshoot with ease presets, the Custom Ease window and saved eases in AniCraft.
sidebar:
  order: 10
type: guide
category: Tweens and easing
summary: Pick an ease preset, shape your own curve, and reuse it on other tweens.
cover: https://media.craft.wiki/anicraft/custom-ease-d6345359ad0c.webp
parent: workflows
---

A tween without an ease moves at one steady pace. This guide shows how to pick an ease preset for a classic or shape tween, shape your own curve in the **Custom Ease** window, ease position and rotation separately, and save an ease to use again. It assumes you already have a tween on the timeline; [Keyframe Animation](/apps/anicraft/keyframe-animation/) shows how to make one.

On macOS, use **⌘** for **Ctrl** in the shortcuts below.

## Pick an ease preset

1. Click a frame inside the tween span on the timeline.
2. Open the ease menu. It is in two places:
   - in the timeline header, to the left of the tween menu (it appears while the playhead is in a tween);
   - in **Properties › Frame › Ease**, which also shows a small picture of the curve.
3. Choose an ease.
4. Press **Enter** to play the result.

| Ease | What it does |
|---|---|
| **No Ease** | A steady pace. |
| **Classic Ease** | One **Strength** value, from −100 (starts slowly) to +100 (ends slowly). |
| **Quad**, **Cubic**, **Quart**, **Quint** | Each one is steeper than the one before. |
| **Sine**, **Circ** | Two more curve shapes. The menu draws each ease as a small curve. |
| **Back** | Overshoots a little and comes back. |
| **Bounce** | Lands like a dropped ball. |
| **Elastic** | Springs past the end and settles. |

Each of the named eases from **Quad** to **Elastic** comes as **In** (starts slowly), **Out** (ends slowly) and **In Out** (both). The menu also lists the eases you saved in this document, and **Edit Ease…**.

## Shape your own curve

1. Open the **Custom Ease** window: choose **Edit Ease…** in the ease menu, click the **✎** button in **Properties**, or right-click the span and choose **Edit Ease…**.
2. Read the graph: time goes across, and progress goes up from 0 % (the first keyframe) to 100 % (the next keyframe). The straight grey line is a steady pace.
3. Click the curve to add a point. The shape does not change until you move the point.
4. Drag a point, or the handles of the selected point, to shape the curve. The curve may go above 100 % for an overshoot, or below 0 % for a wind-up.
5. Close the window and play the tween.

![The Custom Ease window over the sample animation. A curve with four points rises above the 100 % line and settles back, the selected point shows Time 38.0 % and Value 125.0 %, and a saved ease named Overshoot is listed at the bottom](https://media.craft.wiki/anicraft/custom-ease-d6345359ad0c.webp)

| To do this | Do this |
|---|---|
| Make a point smooth or a corner | Double-click it, or tick **Smooth** below the graph |
| Delete a point | Right-click it, or click **Delete Point** |
| Set a point exactly | Type its **Time** and **Value** below the graph |
| Start again | Click **Reset**, which goes back to **No Ease** |

A point cannot pass its neighbours, and the two end points stay where they are. Each drag is one undo step (**Ctrl+Z**).

With the graph focused, the keyboard does the same work: **[** and **]** pick a point, the arrow keys move it (**Shift** moves it ten times further), **S** makes it smooth or a corner, **+** adds a point after it, and **Delete** removes it.

Picking a preset and then dragging its curve turns it into a custom ease.

## Ease each property separately

A classic tween can use a different ease for each kind of change, for example a ball that moves with a bounce while it turns at a steady pace.

1. In the **Custom Ease** window, tick **Ease each property separately**.
2. Click **Position**, **Rotation**, **Scale**, **Colour** or **Filters** at the top of the window.
3. Pick an ease from the **Ease** menu, or shape the curve, for that property.
4. Untick the box to go back to one ease for everything.

Shape tweens have one ease.

![The Custom Ease window with Ease each property separately ticked. The Position tab is selected, the Ease menu shows Elastic Out, and the curve swings past 100 % several times before it settles](https://media.craft.wiki/anicraft/ease-menu-fe7fd8008139.webp)

## Save and reuse an ease

1. In the **Custom Ease** window, type a name beside **Save as** and click **Save**.
2. The ease now appears under **Saved** in the window and in every ease menu of this document.
3. To edit, rename or delete a saved ease, click its name under the buttons.

A tween that is given a saved ease gets a copy of the curve. Changing or deleting the saved ease later does not change tweens that already use it.

To carry an ease from one tween to another without saving it, use **Copy Ease** and **Paste Ease**. Both are in the window and on the span's right-click menu.

## Related guides

- [Keyframe Animation](/apps/anicraft/keyframe-animation/): create the classic tween that you ease here.
- [Morph shapes with a shape tween](/apps/anicraft/morph-shapes-with-a-shape-tween/): the other kind of tween that takes these eases.
- [Animate along a motion path](/apps/anicraft/animate-along-a-motion-path/): motion tweens ease each property in the Motion Editor.
