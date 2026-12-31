---
title: Add weed lines and bridges
description: Add a weeding border and weed lines around a vinyl design in StencilCraft, and add bridges that keep the inner parts of letters attached to a stencil.
sidebar:
  order: 13
type: guide
category: Prepare for cutting
summary: Make vinyl easier to weed and keep stencil islands in place.
cover: https://media.craft.wiki/stencilcraft/stencil-bridges-ae2673b9ef71.webp
parent: workflows
---

Two effects prepare a design for the material it is cut from. For vinyl, a border and weed lines cut the waste into small strips that are easy to peel off. For a stencil, bridges keep the inner parts of shapes such as the middle of an **O** joined to the sheet, so that they do not fall out. In this guide you add both. They are in the **Effect** menu and open in the **Effects** panel.

## Add a weeding border and weed lines

1. Select the shapes or lettering to weed around.
2. Choose **Effect › Weed Lines and Border…**. The **Effects** panel opens with **Weed Lines and Border** chosen, and the canvas shows a preview in blue.
3. Set the options in the table below. The preview follows each change.
4. Choose **Apply**.

| Option | Default | What it does |
| --- | --- | --- |
| **Border margin** | 3 mm | The distance from the design to the weeding box around it |
| **Weed line spacing** | 0 mm | The distance between weed lines. `0` adds the box only |
| **Direction** | **Vertical** | **Vertical**, **Horizontal** or **Both** |
| **Clearance** | 1 mm | How far the weed lines stop short of the design |

![The word BOOK in outline letters with a weeding box around it and vertical weed lines every 12 mm. The lines stop short of each letter and continue inside the letter openings. The Effects panel shows Border margin 3, Weed line spacing 12, Direction Vertical and Clearance 1.](https://media.craft.wiki/stencilcraft/weed-lines-20f628bf0d4e.webp)

The effect adds the box and the lines as two new shapes in the cut operation. The lines are broken where they would cross the design, so they never cut into it. The status bar shows `Weed Lines and Border applied`.

The new shapes are ordinary paths. They do not follow the design when you move or resize it later. If you change the design, delete the box and the lines and apply the effect again. **Ctrl+Z** removes them straight after you apply.

:::tip
Use a spacing that gives strips you can hold. Close lines waste little material but take longer to cut.
:::

## Add bridges to a stencil

In a stencil, the material inside a closed shape is removed. A shape inside that shape, such as the middle of **O**, **B** or **A**, is then no longer joined to anything. StencilCraft calls such a part an island. A bridge is a thin strip of material that is left uncut and joins the island to the rest of the sheet.

1. Select the shapes or lettering that have islands.
2. Choose **Effect › Bridges…**. The canvas previews the bridges in blue.
3. Set **Bridge width**. The default is 1.5 mm. Use a wider bridge for soft or thin material.
4. Choose where the bridges go in the **Bridges** list.
5. Choose **Apply**. The status bar shows `Bridges applied`.

| **Bridges** | Where each island is joined |
| --- | --- |
| **Above and below** | At the top and the bottom |
| **Left and right** | At both sides |
| **All four sides** | At the top, bottom and both sides |

The bridges run through the centre of each island. If the selection has no islands, the panel says so and adds nothing.

![The word BOOK after Bridges with a width of 1.5 mm and Above and below. The letters are split by narrow vertical gaps at the top and bottom of their openings, and all outlines are red. The Geometry panel lists the new pieces with a cut badge.](https://media.craft.wiki/stencilcraft/stencil-bridges-ae2673b9ef71.webp)

### Put the pieces back in the cut operation

Bridges split each shape into several pieces. In this version, only the first piece stays in its operation. The other pieces are drawn in grey and are left out of every export until you assign them again.

1. Keep the pieces selected after **Apply**, or select them all.
2. Choose **Object › Line Style › Cut**.
3. Check that each piece has a **cut** badge in the **Geometry** panel and that the outlines have the colour of the operation.

Lettering that has been bridged is no longer editable text. Finish the wording, the font and the size before you add bridges.

## Check the result

- Open **Make** and read the line **Export includes … of … visible paths**. Both numbers must be the same.
- Zoom in on small letters. A bridge that is wider than the stroke of a letter can remove a part of it. Lower **Bridge width** or use a larger size.
- Bridges finds islands inside one shape, such as the openings of a letter. A separate shape drawn inside another shape is not treated as an island, so the panel reports that there are no islands to bridge.

## Related guides

- [Add lettering](/apps/stencilcraft/add-lettering/)
- [Combine and offset shapes](/apps/stencilcraft/combine-and-offset-shapes/)
- [Export cut files](/apps/stencilcraft/export-cut-files/)
