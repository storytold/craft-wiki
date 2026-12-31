---
title: Make and insert blocks
description: Turn objects into a reusable block in CADCraft, place copies from the Blocks palette, add an attribute, and edit the block in the Block Editor.
sidebar:
  order: 13
type: guide
category: Organize
summary: Define a block once, place it many times, and edit every copy at once.
cover: https://media.craft.wiki/cadcraft/guide-blocks-palette-ebd464a687e6.webp
parent: workflows
---

A block is a set of objects saved under a name. Each copy you place is a block reference, and all references change together when you edit the block. This guide makes a bolt head into a block, places it in each hole of the plate, adds an attribute and edits the block.

## Make a block

1. Make layer `0` the current layer, and draw the objects. For the bolt, type `polygon 6 15,15 i 4` for a hexagon and `circle 15,15 2`.
2. Choose **Draw › Block › Make...**, click **Create Block** in the **Block** group of **Tool Sets**, or type `block`.
3. At **Enter block name**, type a name such as `BOLT`.
4. At **Specify insertion base point**, click or type the point the block is placed by. Here it is the center, `15,15`.
5. At **Select objects**, click each object, then press **Enter**.

The command line confirms with `Block "BOLT" defined with 2 object(s).` The objects you selected are replaced by a reference to the new block, in the same place.

The reference is on the layer that was current, here `0`. To put it with the holes, select it and choose `HOLES` next to **Layer** in the **Properties** palette. Then make `HOLES` the current layer, so that the bolts you insert next go on it too.

:::tip
Draw a block's objects on layer `0`. In this example they then take the color of the layer each reference is on, so the bolts on the `HOLES` layer are cyan.
:::

## Insert a block

### From the Blocks palette

1. Choose **Window › Blocks**, or click **Blocks** on the toolbar. The palette opens on the **Current Drawing** tab, with a picture of each block.
2. Set the options at the bottom of the palette if you need them.
3. Click a block, then click its insertion point in the drawing, or type coordinates.

![The plate with a bolt head block placed in each of its four holes. The Blocks palette on the right shows the Current Drawing tab with the BOLT block, and the Scale, Rotation Angle, Explode and Repeat Placement options below](https://media.craft.wiki/cadcraft/guide-blocks-palette-ebd464a687e6.webp)

| Option | What it does |
| --- | --- |
| **Scale** | When selected, the scale is asked for in the drawing as you place the block. When cleared, the **X**, **Y** and **Z** values are used |
| **Rotation Angle** | When selected, the rotation is asked for as you place the block. When cleared, the angle in the box is used |
| **Explode** | Places the block's objects instead of a reference |
| **Repeat Placement** | Starts placing the same block again after each one, until you press **Esc** |

**Filter** narrows the list by name, and **View** changes the size of the pictures or shows a list. The **Libraries** tab is for blocks kept in other drawings and folders.

### From the command line

1. Choose **Insert › Block...**, or type `insert` or `i`.
2. Type the block's name. Type `?` to list the names.
3. Click or type the insertion point.
4. Answer the prompts for the X scale factor, the Y scale factor and the rotation angle. Press **Enter** at each to accept `1`, the same as X, and `0`.

## Add an attribute

An attribute is a text field that belongs to a block. Each reference can hold its own value, such as a size or a part number.

1. Before you make the block, choose **Draw › Block › Define Attributes...**, or type `attdef`.
2. Press **Enter** at the list of modes to keep them as they are.
3. Type the tag (a short name without spaces, such as `SIZE`), the prompt (such as `Bolt size`) and the default value (such as `M6`).
4. Click where the text starts, then give its height and rotation.
5. Make the block as above, and select the attribute together with the other objects.

When you insert the block, the **Edit Attributes** dialog asks for the value under the prompt you gave. Type it and click **OK**. You can also type the value at the command line.

To change a value later, choose **Modify › Object › Attribute › Single...** and pick the block reference.

## Edit a block

1. Choose **Tools › Block Editor**, or type `bedit`.
2. In **Edit Block Definition**, pick the block from the list. A preview appears next to it. Click **OK**.
3. The Block Editor shows only the block's objects, around its base point. Draw and modify them as usual.
4. Click **Save Block** in the bar at the top, then **Close Block Editor**. You can also type `bsave` and `bclose`.

![The Block Editor with the BOLT block open: a hexagon and a circle around the base point. A bar at the top reads Block Editor BOLT and has Save Block, Save Block As and Close Block Editor buttons](https://media.craft.wiki/cadcraft/guide-block-editor-551e97e337b6.webp)

If you close the editor with unsaved changes, CADCraft asks **Save changes to block?** Answer **Yes** or **No**. **Save Block As** saves the edited objects under another name.

## Turn a reference back into objects

Choose **Modify › Explode**, or type `explode`, select the block reference and press **Enter**. The reference is replaced by the block's objects, and an attribute becomes its definition again. The block itself stays in the drawing for the other references.

To count how many references of each block a drawing has, use **Tools › Count**.

## Related

- [Workflows](/apps/cadcraft/workflows/)
- [Organize a drawing with layers](/apps/cadcraft/organize-with-layers/)
- [Hatch an area](/apps/cadcraft/hatch-an-area/)
- [Reference other drawings](/apps/cadcraft/workflows/#reference-other-drawings)
