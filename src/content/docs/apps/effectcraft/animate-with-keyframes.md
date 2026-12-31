---
title: Animate with keyframes and easing
description: Record keyframes on a layer's properties in EffectCraft, move between them, ease them so motion starts and stops smoothly, and shape the timing in the Graph Editor.
sidebar:
  order: 11
type: guide
category: Animation
summary: Set keyframes, ease them, and shape the motion in the Graph Editor.
cover: https://media.craft.wiki/effectcraft/keyframes-graph-editor-04281586c714.webp
parent: workflows
---

A keyframe stores a property's value at one moment. With two or more keyframes on a property, EffectCraft works out the values in between. This guide moves a circle across the frame and makes it pulse, then eases the keyframes so the motion looks natural. It uses the composition from [Create a composition and add layers](/apps/effectcraft/create-a-composition/), but any layer works.

On a Mac, use **⌘** in place of **Ctrl**, and **Option** in place of **Alt**.

## Set the first keyframes

1. Select the layer in the Timeline and press **P** to show its **Position**. The other property keys are in [Workflows](/apps/effectcraft/workflows/#show-one-property-in-the-timeline).
2. Move the current-time indicator to where the move should start. **Home** goes to the first frame.
3. Set the starting value, for example a position outside the left edge of the frame.
4. Click the stopwatch beside **Position**. The stopwatch turns blue and a keyframe appears at the current time.
5. Move the current-time indicator later, for example to 0:00:01:15.
6. Change the value. Drag the layer in the Composition panel, or drag or type the numbers in the Timeline. A second keyframe appears by itself.
7. Press **Space** to play, and **Space** again to stop.

While a property has its stopwatch on, every change you make to it records a keyframe at the current time. Clicking the stopwatch again turns animation off for that property.

The Composition panel draws the layer's path as a line with a dot for each frame. Dots close together mean slow motion, and dots far apart mean fast motion.

![The Planet layer selected in the Timeline with two Position keyframes and three Scale keyframes, all eased. The current time is 0:00:00:27, and the Composition panel shows the orange circle partway along its motion path, a dotted horizontal line](https://media.craft.wiki/effectcraft/keyframes-timeline-b5ec22be733f.webp)

## Add the pulse

The circle grows and shrinks once after it arrives. That takes three keyframes on **Scale**.

1. With the layer selected, press **S** to show **Scale**.
2. Go to 0:00:01:15, the time of the second Position keyframe, and click the stopwatch beside **Scale**. It records 100%.
3. Go to 0:00:02:00 and set **Scale** to 130%.
4. Go to 0:00:02:15 and set **Scale** back to 100%.

Press **U** to see **Position** and **Scale** together, as in the picture above.

## Move between keyframes

To the left of an animated property, the Timeline shows two arrows with a diamond between them. The arrows jump to the previous and next keyframe of that property. The diamond adds a keyframe at the current time without changing the value, or removes the one that is there.

| Action | Key |
| --- | --- |
| Go to the previous keyframe or marker | **J** |
| Go to the next keyframe or marker | **K** |
| Step one frame back or forward | **Page Up**, **Page Down** |
| Go to the first or last frame | **Home**, **End** |
| Show every property that has keyframes on the selected layers | **U** |
| Select all keyframes of the selected layers | **Ctrl+Alt+A** |
| Go to a time you type | **Alt+Shift+J** (**View › Go to Time...**) |

## Ease the keyframes

A new keyframe is linear: the value changes at a constant rate and stops dead. Easing makes it speed up and slow down.

1. Select the keyframes in the Timeline.
2. Choose a command from **Animation › Keyframe Assistant**.

| Command | Shortcut | Result |
| --- | --- | --- |
| **Easy Ease** | **F9** | Slows the motion into and out of the keyframe. |
| **Easy Ease In** | **Shift+F9** | Slows the motion only as it arrives. |
| **Easy Ease Out** | **Ctrl+Shift+F9** | Slows the motion only as it leaves. |
| **Time-Reverse Keyframes** | | Puts the selected keyframes in the opposite order. |

A linear keyframe is drawn as a diamond. An eased keyframe is drawn as an hourglass shape, as in the picture above.

Two more commands on the **Animation** menu change how a keyframe behaves:

- **Toggle Hold Keyframe** (**Ctrl+Alt+H**) keeps the value fixed until the next keyframe, so the property jumps.
- **Keyframe Interpolation...** (**Ctrl+Alt+K**) and **Keyframe Velocity...** (**Ctrl+Shift+K**) set the kind of curve and its speed and influence in numbers.

## Shape the timing in the Graph Editor

The Graph Editor replaces the layer bars with a graph of the selected properties over time.

1. Select the properties you want to see, for example **Position** and **Scale**.
2. Click the **Graph Editor** button at the top of the Timeline, to the right of the search field.
3. Select a keyframe on a curve and drag its handles to change how fast the value changes around it.
4. Click the **Graph Editor** button again to go back to the layer bars.

![The Graph Editor showing the Planet layer's Position and Scale curves. The red X position curve rises in an S shape from below 0 to above 1200 between two eased keyframes, and the Scale curves bump up and back between three keyframes. The buttons Auto, Value, Speed, Selected, Auto-zoom, Fit, Fit Selection and Snap are along the bottom](https://media.craft.wiki/effectcraft/keyframes-graph-editor-04281586c714.webp)

**Value** plots the property's value over time, and **Speed** plots how fast it changes. **Auto** picks one for you. The other buttons, **Selected**, **Auto-zoom**, **Fit**, **Fit Selection** and **Snap**, set which properties are drawn, how the graph is zoomed, and snapping.

A steep part of a value curve is fast motion, and a flat part is no motion. An S-shaped curve, like the red one in the picture, starts slowly, moves fast in the middle and settles slowly.

## Animate the two axes separately

**Position** holds X and Y in one property, so both share the same keyframes. Select the layer and choose **Animation › Separate Dimensions** to split it into one property per axis. Each then has its own keyframes and its own curve in the Graph Editor.

## Related

- [Create a composition and add layers](/apps/effectcraft/create-a-composition/)
- [Animate text](/apps/effectcraft/animate-text/)
- [Parent and pre-compose layers](/apps/effectcraft/parent-and-precompose-layers/)
- [Workflows](/apps/effectcraft/workflows/#animate): expressions and the keyframe commands in brief.
