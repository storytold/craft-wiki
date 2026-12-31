---
title: Rig a character with bones
description: Join symbol instances into an armature with the Bone tool in AniCraft, pose it by dragging, animate the poses, limit joints, add springs, and put bones inside a single shape.
sidebar:
  order: 15
type: guide
category: Rigging
summary: Build an armature, pose and animate it, and bend a shape with bones.
cover: https://media.craft.wiki/anicraft/bones-0840fccf0b59.webp
parent: workflows
---

Bones join artwork into a jointed armature, such as an arm, a leg or a tail. You pose the whole chain by dragging its end, and the joints above it turn to follow. This guide shows how to build an armature from symbol instances, pose and animate it, set joint limits and springs, and put bones inside one shape so that the shape itself bends.

On macOS, use **⌘** for **Ctrl**.

## Build an armature from symbols

1. Make each body part a symbol instance: select it and press **F8**. [Symbols](/apps/anicraft/symbols/) explains instances.
2. Pick the **Bone** tool (**M**).
3. Drag from one instance (for example, the upper arm) to the next (the forearm). A bone joins them, and both move to a new armature layer, which has a bone icon in the timeline.
4. To continue the chain, drag from the last instance (the forearm) to the next one (the hand). The new bone always starts at the end of the bone before it.
5. To branch, drag from any instance of the armature to another instance. A branch from the first instance (the root, such as a torso) starts where you begin the drag. A branch from any other instance starts at its joint.

Bones show on the stage as wedges, from a round joint to their end, in the armature layer's colour. Click a bone to select it.

![An armature of three orange limb instances joined by two bones on the stage. The Armature_1 layer is at the top of the timeline, and Properties › Bone shows Angle 65.5°, Constrain rotation ticked with Limits min −30° and max 120°, Pin, X translation, Y translation and Spring](https://media.craft.wiki/anicraft/bones-0840fccf0b59.webp)

## Pose the armature

With the **Selection** tool (**V**):

| To do this | Do this |
|---|---|
| Pose a chain | Drag a bone or an instance. The bones above it turn so that the point you grabbed follows the pointer. |
| Pull the end of a bone | Drag the bone's end. |
| Move the whole armature | Drag the root instance, or the joint its first bone starts at. |

If the point is out of reach, the chain stretches straight towards it. Each drag is one undo step.

## Animate poses

1. Move the playhead to another frame of the armature layer.
2. Pose the armature. AniCraft keys the pose on that frame.
3. Repeat on other frames, then press **Enter** to play.

The poses in between are tweened with the span's easing, and each pose is exact on its own frame. Test Movie and every export show the poses.

## Set bone properties

Select a bone to see **Properties › Bone**.

| Setting | What it does |
|---|---|
| **Angle** | The joint's turn at the playhead. Changing it keys the pose. |
| **Constrain rotation** and **Limits** | How far the joint may turn (min and max), in every pose. |
| **Pin** | The bone, and the bones it hangs from, stay put while you drag the bones below it. Use it to keep a shoulder in place while you pose a hand. |
| **X translation**, **Y translation** | **Enable** lets the joint slide along that axis, so that the bone can stretch away, like a piston. **Constrain** limits how far, in pixels. |
| **Spring** (0 to 100) | The bone lags behind when the bones it hangs from move, swings past its pose and settles back, like a tail. A higher value is stiffer. 0 is no spring. |
| **Damping** (0 to 100) | How quickly the swing dies down. 0 swings on for a while, 100 absorbs it all. |
| **Springs: Enable** | Turns every spring of the armature on or off. Turn springs off while you pose, to see exactly the poses you key. |
| **Remove Bone** | Removes the bone and the bones below it. What they moved stays where it is, on a layer of its own. **Delete** does the same. |

Springs never change your poses. AniCraft works out the swing from how the armature moves up to each frame, so jumping to a frame shows what playing to it shows.

## Put bones inside a shape

A shape can have bones of its own, so the shape bends like a tail or a strand of hair, with no symbols.

1. Draw the shape. A shape with points along its length bends more smoothly.
2. With the **Bone** tool (**M**), drag from inside the shape to where the first bone should end. The shape moves to a new armature layer and becomes a drawing object, so shapes you draw later do not cut into it.
3. Drag from the end of the last bone to add the next one, or from inside the shape to start a branch.
4. Pose and animate it as you would any armature.

Every point of the outline follows the bones nearest to it. Points near a joint are shared by the bones that meet there, so the shape bends smoothly.

![An orange tail shape on the Armature_1 layer bends along a chain of three bones from the ball to the star. Properties › Bone shows Angle, Constrain rotation, Pin, X and Y translation, Spring, Damping, Springs Enable, and Points 2 / 7](https://media.craft.wiki/anicraft/shape-bones-a68f34efb52b.webp)

## Change which points follow a bone

The **Bind** tool (**Shift+M**) shows the shape's points as small squares, or as triangles where several bones share a point.

1. Pick the **Bind** tool and click a bone. The points it moves fill in.
2. Change the binding:
   - click a point, or drag a box around several, to make it follow only that bone;
   - **Shift**-click a point to share the bone with the bones the point already follows;
   - **Ctrl**-click a point to take it away from the bone.

**Properties › Bone** shows how many of the shape's points the bone moves. **Rebind All** goes back to the automatic binding.

For a softer bend, turn on **Paint Weights** in **Properties › Bone** and drag over the shape. **Add** gives the bone more of the points under the brush, **Subtract** gives it less, and **Smooth** evens out its share. **Size** is the brush radius and **Strength** is how much one pass changes the weights.

## Limits in this release

- You cannot join two armatures into one.
- To reshape the outline of a shape that has bones, go to the rest pose first (every bone as drawn), then use the **Subselection** tool.
- A document with an armature that holds both symbols and shapes does not open in earlier versions of AniCraft.

## Related guides

- [Symbols](/apps/anicraft/symbols/): make the body parts that bones join.
- [Ease a tween](/apps/anicraft/ease-a-tween/): the easing that poses are tweened with.
- [Use mask and guide layers](/apps/anicraft/use-mask-and-guide-layers/): the other special layer types.
