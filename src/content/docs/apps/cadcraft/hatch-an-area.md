---
title: Hatch an area
description: Fill a closed area in CADCraft with a hatch pattern, a solid or a gradient, leave holes unfilled, and edit the hatch later.
sidebar:
  order: 15
type: guide
category: Annotate and lay out
summary: Fill an area with a pattern, keep islands clear, and edit the hatch.
cover: https://media.craft.wiki/cadcraft/guide-hatch-result-89c65abd21e2.webp
parent: workflows
---

A hatch fills a closed area with a line pattern, a solid color or a gradient. This guide hatches a gasket: a rectangle with three holes that must stay clear. You will pick the area, choose a pattern, and change the hatch afterward.

The hatch is drawn on the current layer, so make a layer for hatching and set it current first. See [Organize a drawing with layers](/apps/cadcraft/organize-with-layers/).

## Draw the gasket

Type these four commands, next to the plate or in a new metric drawing:

```text
rectang 190,20 240,60
circle 215,40 10
circle 198,40 3
circle 232,40 3
```

## Hatch an area

1. Choose **Draw › Hatch...**, click **Hatch** in the **Hatch** group of **Tool Sets**, or type `hatch` or `h`. The **Hatch and Gradient** dialog opens.
2. On the **Pattern** tab, click a pattern. **SOLID** fills the area completely.
3. Set the pattern's **Angle** and **Scale**.
4. Click **Add: Pick points**. The dialog closes so you can reach the drawing.
5. Click inside the area to fill, between the rectangle and the holes. The command line reports what it found, such as `4 loop(s)`: the outline and the three holes.
6. Click inside more areas if you want, then press **Enter** to return to the dialog. **Boundaries picked** now shows how many areas you chose.
7. Click **OK**.

![The Hatch and Gradient dialog next to the gasket outline. The Pattern tab shows the SOLID and ANSI31 to ANSI37 swatches with ANSI31 selected, Angle 0 and Scale 1. On the right are Add: Pick points, Add: Select objects, Boundaries picked: 1, and the Associative and Island detection options](https://media.craft.wiki/cadcraft/guide-hatch-dialog-d7b1befe3be6.webp)

![The gasket filled with diagonal hatch lines. The large center hole and the two small holes are left unfilled](https://media.craft.wiki/cadcraft/guide-hatch-result-89c65abd21e2.webp)

## Pick points or select objects

The two **Boundaries** buttons give different results.

| Button | How it finds the area | Result for the gasket |
| --- | --- | --- |
| **Add: Pick points** | You click inside an area. CADCraft finds the objects around the point, and the closed objects inside them | The rectangle is filled and the holes are left clear |
| **Add: Select objects** | You click closed objects, and each one is filled | Selecting only the rectangle fills all of it, across the holes |

**Clear** removes the areas you have picked so you can start again.

## Hatch options

| Option | What it does |
| --- | --- |
| **View** and **Filter** | **View** sets how the patterns are listed, such as **Medium Icons**. **Filter** narrows the list |
| **Associative** | Keeps the hatch attached to its boundary. When the boundary changes size, the hatch follows it |
| **Create separate hatches** | Makes one hatch for each area you picked, instead of one hatch for all of them |
| **Island detection** | How closed objects inside the area are treated: **Normal**, **Outer** or **Ignore** |
| **Hatch origin** | Where the pattern starts: **Use current origin**, or **Specified origin** with a point you click or a corner of the boundary |

## Fill with a gradient

Choose **Draw › Gradient...**, or open the **Gradient** tab of the dialog. Set **Color 1** and **Color 2**, pick a **Shape** such as **Linear**, and set **Inverted**, **Centered** and **Angle**. Then pick the area and click **OK** as for a pattern.

## Edit a hatch

1. Choose **Modify › Object › Hatch...**, or type `hatchedit` or `he`.
2. Click one of the hatch's lines. The **Hatch Edit** dialog opens with the hatch's settings.
3. Change the pattern, **Angle**, **Scale** or the other options. **Add: Pick points** and **Add: Select objects** add areas to the hatch, and the list of boundaries under them lets you select boundaries to remove.
4. Click **OK**.

If hatches cover other objects, **Tools › Draw Order › Send Hatches to Back** puts them behind everything else.

## Related

- [Workflows](/apps/cadcraft/workflows/)
- [Organize a drawing with layers](/apps/cadcraft/organize-with-layers/)
- [Add dimensions](/apps/cadcraft/add-dimensions/)
- [Set up a layout with a viewport](/apps/cadcraft/set-up-a-layout/)
