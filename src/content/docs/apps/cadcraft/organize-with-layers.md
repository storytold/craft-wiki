---
title: Organize a drawing with layers
description: Create layers in CADCraft, give them a color, linetype and lineweight, move objects between them, and hide or lock them.
sidebar:
  order: 12
type: guide
category: Organize
summary: Create layers, set their color and linetype, and put objects on them.
cover: https://media.craft.wiki/cadcraft/guide-layer-manager-26035e0b9a6b.webp
parent: workflows
---

This guide sets up layers for a part drawing: one for the outline, one for holes, one for center lines and others for dimensions, hatching and notes. You will create the layers, give each a color and linetype, move objects onto them and switch them on and off.

Objects take their color, linetype and lineweight from their layer unless you set them on the object. A new drawing has two layers: `0`, which can't be renamed, and `Defpoints`, which is set not to plot.

## Create layers

1. Open the **Layer Properties Manager** in any of these ways: choose **Format › Layers**, type `la`, or click **Layer Properties** at the top of the **Layers** palette.
2. Click **New Layer** (the **+** at the top left). A layer named `Layer1` is added with its name ready to edit.
3. Type a name, such as `OUTLINE`, and press **Enter**.
4. Repeat for the other layers.

![The Layer Properties Manager listing the layers 0, CENTER, Defpoints, DIMS, HATCH, HOLES, NOTES and OUTLINE with their On, Freeze, Lock and Plot icons, colors, linetypes and lineweights. CENTER is red with the CENTER linetype, OUTLINE has a 0.50 mm lineweight and a green check mark as the current layer](https://media.craft.wiki/cadcraft/guide-layer-manager-26035e0b9a6b.webp)

To rename a layer later, double-click its name. Right-click a name for **Set Current**, **Rename Layer** and **Delete Layer**. The buttons next to **New Layer** are **Delete Layer** and **Set Current**.

## Set a layer's properties

Each row of the Layer Properties Manager has these columns. Click a value to change it.

| Column | What it does |
| --- | --- |
| **Status** | A green check mark shows the current layer. Double-click another layer's status to make it current |
| **On** | Turns the layer on or off. The objects on a layer that is off are hidden |
| **Freeze** | Freezes or thaws the layer in all viewports |
| **Lock** | Objects on a locked layer stay visible, but commands such as **Move** leave them unchanged |
| **Plot** | Whether the layer is plotted |
| **Color** | Opens a palette with **Index Color** and **True Color** tabs |
| **Linetype** | Lists the **Loaded linetypes**. **Load...** adds one, such as `CENTER`, `DASHED` or `DOT`, or **Load all** |
| **Lineweight** | The line width, such as `0.50 mm`, or **Default** |
| **Transparency** | The transparency of the layer's objects. 0 is solid |
| **New VP Freeze** | Freezes the layer in new layout viewports |
| **Description** | A note about the layer. Double-click to edit it |

For the plate, set `CENTER` to red with the `CENTER` linetype, `HOLES` to cyan, `DIMS` to green and `OUTLINE` to a lineweight of 0.50 mm.

Use **Search for layer** at the top right to find a layer by name, and **All Used Layers** on the left to list only the layers that have objects on them. To save and restore which layers are on, frozen or locked, see [Use layers and properties](/apps/cadcraft/workflows/#use-layers-and-properties).

## Draw on a layer

New objects go on the current layer. To change it, open the list at the top of the **Layers** palette and click a layer. Then draw as usual.

To finish the plate's geometry on its layers:

1. Make `HOLES` the current layer. Type `circle 105,15 d 10`, `circle 15,65 d 10` and `circle 75,65 d 10` for three more holes, and `circle 55,40 14` for the center bore.
2. Make `CENTER` the current layer. Type `line 35,40 75,40` and press **Enter** twice, then `line 55,20 55,60` and **Enter** twice, for the center lines of the bore.
3. Type `ltscale 0.3` so that the dashes of the center lines are short enough to show at this size.
4. Make `OUTLINE` the current layer again.

The first hole and the outline were drawn before the layers existed, so they are still on layer `0`. Move them as described next: the hole to `HOLES`, and the lines and arcs of the outline to `OUTLINE`.

The row of buttons above the list has **Layer Properties**, **Make Object's Layer Current**, **Match Layer**, **Previous Layer**, **Isolate**, **Turn Off Layer**, **Freeze Layer**, **Lock Layer** and **Unlock Layer**. Apart from the first, the same commands are in **Format › Layer Tools**.

## Move objects to another layer

1. Select the objects.
2. In the **Properties** palette (**Ctrl+1**), click the value next to **Layer**.
3. Choose the layer from the list.

The objects take the new layer's color and linetype when their own **Color** and **Linetype** are **ByLayer**, which is how new objects start.

![The plate with a white outline, cyan holes and red dash-dot center lines. The Layers palette shows OUTLINE as the current layer and the open layer list, each layer with its on, freeze and lock icons and color swatch](https://media.craft.wiki/cadcraft/guide-layers-palette-b37013cc4980.webp)

## Show, hide and lock layers from the palette

Click **Show Layer List** in the **Layers** palette to list every layer under the current one. Each row has icons to turn the layer on or off, freeze or thaw it, and lock or unlock it, and shows its color. Click **Hide Layer List** to fold the list away again.

## Related

- [Workflows](/apps/cadcraft/workflows/)
- [Make and insert blocks](/apps/cadcraft/make-and-insert-blocks/)
- [Add dimensions](/apps/cadcraft/add-dimensions/)
- [Set up a layout with a viewport](/apps/cadcraft/set-up-a-layout/)
