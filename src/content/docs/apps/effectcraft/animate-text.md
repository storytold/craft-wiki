---
title: Animate text
description: Add a text layer in EffectCraft, style it in the Properties panel, apply a text animation preset, and build your own reveal with a text animator and its Range Selector.
sidebar:
  order: 13
type: guide
category: Animation
summary: Reveal text letter by letter with a preset or your own animator.
cover: https://media.craft.wiki/effectcraft/text-animator-c86608fc281f.webp
parent: workflows
---

Text layers can be animated as a whole, like any layer, and also letter by letter. This guide adds a line of text, applies a ready-made preset, and then builds the same kind of reveal by hand with a text animator, so you can change what it does.

On a Mac, use **⌘** in place of **Ctrl**, and **Option** in place of **Alt**.

## Add and style the text

1. Choose **Layer › New › Text** (**Ctrl+Alt+Shift+T**) and type. You can also use the **Horizontal Type Tool** in the toolbar.
2. Select the layer. The **Properties** panel shows a **Text** section under the layer's transform.

| In the Properties panel | What it sets |
| --- | --- |
| The two menus at the top of **Text** | The font family and the font style. |
| The four numbers below them | Size, leading, tracking and stroke width. |
| **Fill**, **Stroke** | Whether the letters have a fill and a stroke, and their colors. |
| **Paragraph** | Left, center or right alignment, and the justified options. |
| **More** | Further settings for the section it is in. |

The same settings are in **Window › Character** (**Ctrl+6**) and **Window › Paragraph** (**Ctrl+7**).

The layer is named after its text until you rename it.

## Apply a preset

Select the text layer and choose one from **Animation › Text Animation Presets**. The **Text Animation** section of the Properties panel also has a **Presets** button, beside **Add Animator**.

| Preset | What it does |
| --- | --- |
| **Typewriter** | Characters appear one at a time, hard-edged. |
| **Fade Up Characters** | Characters fade in while rising into place, left to right. |
| **Bounce In Words** | Words scale up from nothing with an overshoot, one after another. |
| **Tracking In** | Widely spaced text tightens up while fading in. |
| **Scramble** | Letters cycle through random characters before settling, left to right. |
| **Blur In** | Characters come into focus and fade in, left to right. |
| **Jitter** | Characters wobble randomly in position and rotation, continuously. |
| **Drop In Lines** | Lines drop from above with a slight rotation, one after another. |

A preset is not a black box. It adds an ordinary animator to the layer, named after the preset, with keyframes you can move. **Typewriter**, for example, adds an animator with **Opacity** at 0 and two keyframes on its Range Selector's **Start**.

## Build a reveal with an animator

An animator has two parts. Its properties say what changes, for example "opacity 0, 90 pixels lower". Its selector says which characters that change applies to. Animating the selector moves the effect across the text.

Start with a text layer that has no animators. A preset you applied earlier keeps running under your own animator: **Jitter**, for example, would go on moving the characters. Either add a new text layer, or select the layer and choose **Animation › Remove All Text Animators**.

1. Twirl the text layer open, then **Text**.
2. Click **Animate:** on the **Text** row and choose **Opacity**. The same list is in **Animation › Animate Text**. **Animator 1** appears under **Animators**, with **Range Selector 1** and an **Opacity** property.
3. Set the animator's **Opacity** to 0. The whole line disappears, because the selector covers all of it.
4. To make the letters rise as well, click **Add:** on the **Animator 1** row, add **Position** to the same animator, and set it to 0, 90.
5. Twirl **Range Selector 1** open. Go to the first frame, leave **Start** at 0, and click its stopwatch.
6. Move to 0:00:02:00 and set **Start** to 100.

As **Start** moves from 0 to 100, the selected range shrinks from the left, and the letters it leaves behind return to their normal opacity and position.

![The Title Card composition at 0:00:01:00. The text layer is twirled open to Animator 1, whose Range Selector 1 has Start animated at 50 percent between two keyframes, End at 100 and Offset at 0, with Position 0, 90 and Opacity 0 below. The Composition panel shows MOTION MA, the first half of the line MOTION MADE SIMPLE, and the Properties panel shows the Text, Paragraph and Text Animation sections](https://media.craft.wiki/effectcraft/text-animator-c86608fc281f.webp)

### What an animator can change

![The Animate menu open over the Timeline. It lists Enable Per-character 3D, then Anchor Point, Position, Scale, Skew, Rotation, Opacity and All Transform Properties, then Line Anchor, Line Spacing, Character Offset, Character Value and Blur, then the Fill Color and Stroke Color options, Stroke Width and Tracking, and the Front, Bevel, Side and Back colors](https://media.craft.wiki/effectcraft/text-animate-menu-35bb575b1235.webp)

| Group | Properties |
| --- | --- |
| Transform | **Anchor Point**, **Position**, **Scale**, **Skew**, **Rotation**, **Opacity**, or **All Transform Properties** at once |
| Spacing and characters | **Tracking**, **Line Anchor**, **Line Spacing**, **Character Offset**, **Character Value**, **Blur** |
| Color | **Fill Color** and **Stroke Color**, each as **RGB**, **Hue**, **Saturation**, **Brightness** or **Opacity**, and **Stroke Width** |

### Tune the selector

Twirl **Advanced** open under the Range Selector:

| Setting | Options |
| --- | --- |
| **Units** | **Percentage** or **Index** |
| **Based On** | **Characters**, **Characters Excluding Spaces**, **Words** or **Lines** |
| **Mode** | **Add**, **Subtract**, **Intersect**, **Min**, **Max** or **Difference** |
| **Shape** | **Square**, **Ramp Up**, **Ramp Down**, **Triangle**, **Round** or **Smooth** |
| **Amount**, **Smoothness**, **Ease High**, **Ease Low** | Numbers |
| **Randomize Order**, **Random Seed** | A switch and a number |

Set **Based On** to **Words** to reveal a word at a time. With **Shape** at **Square**, each character switches at once. The other shapes spread the change over neighboring characters, for a softer edge.

**Animation › Add Text Selector** adds a second selector to an animator: **Range**, **Wiggly** or **Expression**.

## Remove the animation

Choose **Animation › Remove All Text Animators** to take every animator off the selected text layer. The text and its styling stay.

## Related

- [Animate with keyframes and easing](/apps/effectcraft/animate-with-keyframes/)
- [Draw and animate shape layers](/apps/effectcraft/draw-shape-layers/): turn text into shapes.
- [Apply and adjust effects](/apps/effectcraft/apply-effects/)
- [Workflows](/apps/effectcraft/workflows/#presets-templates-and-essential-graphics): save your own animation presets.
