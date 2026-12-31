---
title: Keyframe Animation
description: Learn the basics of keyframe animation and interpolation
---

In classical animation, an animation Director draws a character in a series of poses, called "key" poses:

![](https://media.craft.wiki/anicraft/keys1-061ae6c9c798.png)

A junior animator then fills in the drawings between each pose. These drawings are called "in-betweens."

![](https://media.craft.wiki/anicraft/keys2-5619bc950e5f.png)

In-betweening is seen as lower-skilled work. Often, in-betweening tasks were [offshored](https://en.wikipedia.org/wiki/Outsourcing_of_animation) from the United States to other countries, where labour was less expensive.

Sometimes this approach to animation is called "pose-to-pose."

## Keyframes

Computer animation has borrowed these concepts from classical animation.

If we have a Symbol Instance on the Stage, AniCraft is remembering a number of different things about it:

- position
- rotation
- scale
- colour effect

On a different Frame on the timeline, we can change one or all of these parameters. But that will change them across the whole span of frames.

![](https://media.craft.wiki/anicraft/sameframes-6ba395abc773.png)

We need to specifically tell the computer to remember our changed parameters. We do this by creating a _Keyframe_.

## Creating a Keyframe

With our Symbol instance on the Stage, click on a frame cell in the Timeline. To create a Keyframe, either:

- press F6
- right-click and choose Keyframe from the context menu
- click the Keyframe button at the top of the Timeline

The frame visual on the timeline changes to a filled dot.

![](https://media.craft.wiki/anicraft/filleddot-447b55cc1860.png)

_Note:_ This can be very misleading! Any time the Stage has _stuff_ on it, we see this filled dot. But AniCraft can't animate raw artwork that we haven't converted into a Symbol, because it doesn't know anything about that artwork's position/rotation/scale/colour effect. AniCraft doesn't store those values unless 1) the artwork is converted to a Symbol, and 2) we have an Instance of that Symbol on the Stage.

## Adding a Classic Tween

Let's start with an Instance of our [red box symbol](/apps/anicraft/symbols/) on the Stage on Frame 1.

![](https://media.craft.wiki/anicraft/keyframeanimation1-04f4e0b2be15.png)

Click on Frame 12 and add a Keyframe.

![](https://media.craft.wiki/anicraft/keyframeanimation2-b7476b6edaf0.png)

Then, click and drag to move the box across the Stage.

_Note:_ it's important to add the Keyframe _first_, and THEN change the parameter! Otherwise, you'll be changing the parameters on the _previous_ keyframe.

Next, press Enter or click the play button to preview the animation.

![](/assets/uploads/keyframejump.gif)

The box jumps from one side of the stage to the other. This is because, like the classical animation director, we've only "drawn" the key poses. We need to hand the work off to an in-betweener to draw all the positions between those keys!

AniCraft can be our lower-paid, offshored in-between artist.

The software can calculate the differences between the two Keyframes, and then fill in the blanks from pose to pose to create automatic motion or visual changes. This is called _interpolation_.

To get AniCraft to interpolate between our keyframes, we have to select the first keyframe, or any frame in the range in between the two keyframes. Then either:

- right-click and choose Create Classic Tween
- select Insert > Create Classic Tween from the menu
- choose Create tween > Classic tween from the drop-down at the top of the Timeline

Now, the first Keyframe changes colour, and we see an arrow extend all the way to the next Keyframe.

![](https://media.craft.wiki/anicraft/classictween1-cce2b2a57edc.png)

If we scrub the Timeline by clicking and dragging the Playhead, or if we play our animation by pressing Enter or clicking the Play button, we see the red box Symbol Instance move between the first keyframe position and the next.

![](/assets/uploads/keyframeSmooth2.gif)

Hooray! We've offshored our in-betweening work to AniCraft!

Try experimenting with the Symbol Instance's position, rotation, scale, and colour effect (check the Properties panel) to see the different parameters AniCraft can interpolate between.

## Deleting Keyframes

To delete a Keyframe, select it and press SHIFT + F6.

Next: [Frame-by-frame Animation](/apps/anicraft/frame-by-frame-animation/)
