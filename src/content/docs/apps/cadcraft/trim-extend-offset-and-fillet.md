---
title: Trim, extend, offset and fillet
description: Shape geometry in CADCraft with Offset, Trim, Extend, Fillet and Chamfer, shown on a plate outline.
sidebar:
  order: 11
type: guide
category: Draw and edit
summary: Cut a notch, round a corner and bevel another with five Modify commands.
cover: https://media.craft.wiki/cadcraft/guide-trim-after-687db81d390f.webp
parent: workflows
---

This guide turns a plain rectangle into a plate with a notch, a rounded corner and a beveled corner. It uses five commands from the **Modify** menu: **Offset**, **Trim**, **Extend**, **Fillet** and **Chamfer**. Start from the 120 × 80 outline made of four lines in [Draw with coordinates and object snaps](/apps/cadcraft/draw-with-coordinates-and-snaps/).

| Command | Type | Menu | What it does |
| --- | --- | --- | --- |
| **Offset** | `offset` or `o` | **Modify › Offset** | Makes a parallel copy at a set distance |
| **Trim** | `trim` or `tr` | **Modify › Trim** | Cuts an object back to where it meets another |
| **Extend** | `extend` or `ex` | **Modify › Extend** | Lengthens an object until it meets another |
| **Fillet** | `fillet` or `f` | **Modify › Fillet** | Joins two objects with an arc |
| **Chamfer** | `chamfer` or `cha` | **Modify › Chamfer** | Joins two lines with a bevel |

The same commands are buttons in the **Modify** group of **Tool Sets**. Offset, Trim and Extend stay active so you can repeat them on more objects: press **Enter** to finish. **Esc** cancels a command, and **Ctrl+Z** undoes the last step.

## Offset lines to mark the notch

1. Type `offset`, then `20` for the distance.
2. Click the top line of the outline. The prompt asks **Specify point on side to offset**.
3. Click anywhere below the line. A copy appears 20 units below it.
4. Press **Enter** to finish.
5. Repeat with a distance of `30`: click the right line, then click to its left.

The two new lines cross near the upper right corner.

The first prompt also has these options. Type the capital letter of one, or click it in the prompt. The command line shows the current choices when the command starts, such as `Erase source=No  Layer=Source`.

| Option | What it does |
| --- | --- |
| **Erase** | Removes the original after it is copied |
| **Layer** | Puts the copy on the source object's layer or on the current layer |

## Trim away what you don't need

Trim starts in Quick mode: every object in the drawing acts as a cutting edge, so you only click the pieces to remove.

1. Type `trim`.
2. Move the crosshairs over a piece. CADCraft highlights the part that a click would remove.
3. Click the long part of each new line, then the two short pieces of the outline at the corner.
4. Press **Enter** to finish.

![The plate outline with two offset lines crossing near its upper right corner. The TRIM command is active, and the part of the horizontal line to the left of the crossing is highlighted under the crosshairs](https://media.craft.wiki/cadcraft/guide-trim-before-782c2bd9b067.webp)

The prompt offers **cuTting edges** to pick the cutting objects yourself, **Fence** and **Crossing** to trim several objects with one line or window, and **mOde** to switch between Quick and Standard. As the prompt says, hold **Shift** while you click to extend an object instead.

## Extend a line to meet another

1. Draw a short line inside the plate, for example `line 40,20 40,50` and **Enter**.
2. Type `extend`.
3. Click the line near the end you want to lengthen. It grows until it meets the next object in that direction, here the top of the plate.
4. Press **Enter** to finish.

Like Trim, Extend uses every object as a boundary in Quick mode, and has **Boundary edges**, **Fence**, **Crossing** and **mOde** options.

## Round a corner with Fillet

1. Type `fillet`. The command line shows the current settings, such as `Mode = TRIM, Radius = 0.0000`.
2. Type `r`, then the radius, for example `8`.
3. Click the two lines that meet at the corner, each near the corner.

4. Type `fillet` again and click the two lines that meet at the inner corner of the notch.

CADCraft draws an arc of that radius and shortens both lines to meet it. The radius is kept, so the second `fillet` only needs the two clicks. On the plate, the first corner is the lower left one, and the chamfer below goes on the lower right one.

Two of the other options are **Polyline**, to round the corners of a polyline in one step, and **Trim**, to choose whether the lines are shortened.

## Bevel a corner with Chamfer

1. Type `chamfer`.
2. Type `d`, then the first distance and the second distance, for example `5` and `5`.
3. Click the two lines that meet at the corner.

CADCraft cuts each line back by its distance and joins the ends with a straight line. Instead of two distances, the **Angle** option takes a length and an angle.

![The finished plate outline: a square notch cut from the upper right corner with a rounded inner corner, a rounded lower left corner, a beveled lower right corner, and the extended vertical line reaching the top edge](https://media.craft.wiki/cadcraft/guide-trim-after-687db81d390f.webp)

## Related

- [Workflows](/apps/cadcraft/workflows/)
- [Draw with coordinates and object snaps](/apps/cadcraft/draw-with-coordinates-and-snaps/)
- [Organize a drawing with layers](/apps/cadcraft/organize-with-layers/)
- [Add dimensions](/apps/cadcraft/add-dimensions/)
