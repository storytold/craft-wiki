---
title: Combining and Cutting Shapes
description: Learn how AniCraft uses automatic boolean operations to sculpt shapes.
---

"Boolean" is a computer graphics term that refers to shapes or objects combining with, intersecting, or excluding each other.

AniCraft performs automatic boolean operations based on certain rules.

## Rule #1: Same colours combine.

![](https://media.craft.wiki/anicraft/combine1-27a65a309f32.png)

![](https://media.craft.wiki/anicraft/combine2-27893c015f90.png)

When two fill shapes with the same colour overlap, they combine to form one shape.

## Rule #2: Different colours subtract.

![](https://media.craft.wiki/anicraft/subtract1-efb71d8338c5.png)

![](https://media.craft.wiki/anicraft/subtract2-09e993501f2e.png)

![](https://media.craft.wiki/anicraft/subtract2-5-d4f061f51b41.png)

Deselect the red square by clicking anywhere on the Stage. That triggers the boolean operation.

![](https://media.craft.wiki/anicraft/subtract3-00103579fbe6.png)

Then, click and drag the red square away.

When a fill shape with one colour overlaps a fill shape with a different colour, it "takes a bite" out of the other shape.

## Rule #3: Strokes cut fills.

![](https://media.craft.wiki/anicraft/cutshapes1-9b9faad6ed06.png)

![](https://media.craft.wiki/anicraft/cutshapes2-c34b4136192e.png)

![](https://media.craft.wiki/anicraft/cutshapes3-022cafc25e0f.png)

A stroke line will carve, or cut, a fill into separate pieces.

The first two rules hold true with strokes: same-coloured strokes combine, while differently-coloured strokes cut each other.

## Protecting Shapes

Sometimes you want your artwork to be "protected" so that your shapes don't interfere with each other. There are several different ways to accomplish this:

- Drawing Objects
- Groups
- Symbols
- Layers

Next: [Symbols](/apps/anicraft/symbols/)
