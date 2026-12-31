---
title: Parent and pre-compose layers
description: Make layers follow a parent or a null object in EffectCraft, and group layers into a nested composition with Pre-compose so they act as one layer.
sidebar:
  order: 16
type: guide
category: Compositions and layers
summary: Move layers together with a parent, or wrap them into one nested composition.
cover: https://media.craft.wiki/effectcraft/parent-layers-fb2395ddb786.webp
parent: workflows
---

Two tools keep a busy composition manageable. Parenting makes layers follow another layer, so one set of keyframes moves a whole group. Pre-composing moves layers into a composition of their own, which then sits in the Timeline as a single layer. This guide parents a title and a circle to a null object, then pre-composes all three.

On a Mac, use **⌘** in place of **Ctrl**, and **Option** in place of **Alt**.

## Choose parenting or pre-composing

| | Parenting | Pre-composing |
| --- | --- | --- |
| **The layers** | Stay in the composition, each on its own row | Move into a new composition and are replaced by one layer |
| **What is shared** | Movement, scale and rotation of the parent | Everything: one transform, one set of effects and masks, one opacity |
| **Use it for** | Moving parts together while still animating each one | Applying one effect or mask to a group, tidying the Timeline, reusing a piece in several places |

## Parent layers to a null object

A null object is a layer that draws nothing in the finished video. It is a handle for other layers to follow.

1. Choose **Layer › New › Null Object** (**Ctrl+Alt+Shift+Y**). The null appears as a small square outline in the Composition panel.
2. In the **Parent & Link** column of each layer that should follow, open the menu and choose the null. Or drag the pick whip, the spiral icon beside the menu, onto the null's row.
3. Animate the null. Here it has two **Rotation** keyframes, at -8° and 8°, so the title and the circle swing together around the null.

The menu shows the parent's number and name, for example **2. Controller**. Choose **None** to let a layer go.

![The Launch Title composition with the Controller null selected and its Rotation shown with two keyframes. The ORBIT and Planet layers both show 2. Controller in the Parent & Link column, and the null is drawn as a small red square at the center of the Composition panel](https://media.craft.wiki/effectcraft/parent-layers-fb2395ddb786.webp)

A child keeps its own keyframes and effects. Its **Position**, **Scale** and **Rotation** are measured from the parent instead of from the composition, so the child can still be animated on top of the parent's motion. Any layer can be a parent, not only a null.

## Pre-compose layers

1. Select the layers to group.
2. Choose **Layer › Pre-compose...** (**Ctrl+Shift+C**).
3. Type a **New composition name**.
4. Choose **Move all attributes into the new composition**, check **Open New Composition** if you want to go straight into it, and choose **OK**.

| Option | What it does |
| --- | --- |
| **Leave all attributes in** the layer | For one layer only. Its source moves into the new composition, and its transform, masks and effects stay on the new layer. |
| **Move all attributes into the new composition** | The layers move into the new composition as they are, with their keyframes, effects and parenting. |
| **Adjust composition duration to the time span of the selected layers** | Makes the new composition only as long as the selected layers. |
| **Open New Composition** | Opens the new composition when you choose **OK**. |

The selected layers are replaced by one layer named after the new composition, and the new composition is added to the Project panel.

![The Launch Title composition after pre-composing. The Timeline has three layers, Color Grade, Title Group and Background, and the Project panel lists a new Title Group composition. Above the picture, the Composition panel's navigator reads Launch Title, then Title Group](https://media.craft.wiki/effectcraft/precompose-layers-bc356a4e43b4.webp)

## Work inside a nested composition

To open the nested composition, do any of these:

- Double-click its layer bar in the Timeline.
- Select the layer and choose **Layer › Open Layer Source**.
- Double-click the composition in the Project panel.
- Click its name in the navigator at the top of the Composition panel, which lists the compositions around the one you are in.

Each open composition has a tab in the Timeline, so you can switch back and forth. Changes inside the nested composition show at once in the outer one.

**Composition › Composition Mini-Flowchart** (**Tab**) pops up the compositions nested in the current one, and **Composition › Composition Flowchart** shows the whole project.

The nested composition is an ordinary layer in the outer one. You can give it effects, a mask or a track matte, animate it, and use it more than once: drag the composition from the Project panel into another composition.

To undo the grouping later, select the layer and choose **Layer › Un-precompose**. If the layer carries something that would change the picture, such as effects, masks or a parent, EffectCraft refuses and lists the reasons.

## Related

- [Create a composition and add layers](/apps/effectcraft/create-a-composition/)
- [Animate with keyframes and easing](/apps/effectcraft/animate-with-keyframes/)
- [Use masks and track mattes](/apps/effectcraft/masks-and-track-mattes/)
- [Workflows](/apps/effectcraft/workflows/#composition-and-layer-tools): the Pre-compose options in brief, and more layer tools.
