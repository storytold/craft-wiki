---
title: Add noises and patterns from the Library
description: Find noises, patterns and filters in MaterialCraft's Library panel, add them to a graph, and change their parameters and random seed.
sidebar:
  order: 11
type: guide
category: Build a graph
summary: Find a noise or pattern in the Library, add it and tune it.
cover: https://media.craft.wiki/materialcraft/library-noises-59929d70abc4.webp
parent: workflows
---

Most materials start from a noise or a pattern: clouds for uneven color, a tile or brick pattern for the layout, scratches or dirt for wear. In MaterialCraft these come from the **Library** panel. This guide shows how to find an entry, add it to the graph and change how it looks.

## Find an entry

The **Library** has a list of categories on the left and the entries of the selected category on the right. Each entry shows a small preview. The previews are computed the first time you open a category, so some appear a moment after the others.

- Click the arrow beside a category to show its subcategories, then click a subcategory to list its entries.
- Type in the **Search** field to find an entry by name.
- The two buttons at the right of the search row switch between **Icons** and **List**.
- Drag the edge between the **Explorer** and the **Library**, or the right edge of the left column, to give the Library more room.

![The Library panel, made wider, shows the Texture generators category open with Noises selected. Previews of 3D Perlin noise, 3D Voronoi, Anisotropic noise, BnW spots, Cells and other noises fill the right side. In the graph the Clouds 2 node is selected, the 2D View shows its cloudy gray image, and Properties lists its instance parameters: Scale, Disorder, Disorder speed, Disorder anisotropy, Disorder anisotropy angle, Tile offset and Non-square expansion](https://media.craft.wiki/materialcraft/library-noises-59929d70abc4.webp)

These are the categories you use most when you build a material:

| Category | What is in it |
| --- | --- |
| **Atomic nodes** | The basic nodes, such as **Blend**, **Blur**, **Levels**, **Gradient map**, **Normal**, **Warp** and **Uniform color** |
| **Texture generators › Noises** | Noises and grunge maps, for example **Perlin noise**, **Clouds 1** to **Clouds 3**, **Cells 1** to **Cells 4**, **Voronoi**, **White noise**, **Dirt 1** to **Dirt 5** and **Grunge map 001** to **Grunge map 015** |
| **Texture generators › Patterns** | Shapes and layouts, for example **Brick generator**, **Tile generator grayscale**, **Checker 1**, **Shape**, **Stripes**, **Polygon 1**, **Weave generator** and **Splatter** |
| **Filters** | Nodes that change an image, in the groups **Adjustments**, **Blending**, **Blurs**, **Channels**, **Effects**, **Normal map**, **Tiling** and **Transforms** |
| **Material filters** | Nodes that work on a whole material at once, such as **Material blend** and **Height blend** |
| **PBR materials** | Ready-made materials in the groups **Bricks**, **Concrete**, **Fabric**, **Ground**, **Metal**, **Paper**, **Tiles** and **Wood** |

## Add it to the graph

Do one of these:

- Double-click the entry. The node appears in the open graph.
- Drag the entry into the graph and drop it where you want the node.
- Right-click the entry and choose **Add to graph**.

The node search that opens with **Space** lists only the atomic nodes and the graph items. The noises, patterns and filters are in the Library.

To keep an entry close at hand, right-click it and choose **Add to Favorites**. It then also shows under **Favorites** at the top of the category list. **Remove from Favorites** takes it out again.

## Change how it looks

A noise or pattern from the Library is a node made from a graph of its own, called a graph instance. Select it to see its settings in **Properties**.

1. Select the node.
2. Under **Instance parameters**, drag a slider or type a value. The node's thumbnail updates. Double-click the node to see it larger in the **2D View**.

The parameters are different for each entry. Two examples:

| Node | Parameters |
| --- | --- |
| **Clouds 2** | **Scale**, **Disorder**, **Disorder speed**, **Disorder anisotropy**, **Disorder anisotropy angle**, **Tile offset** and **Non-square expansion** |
| **Tile generator grayscale** | **X amount** for the number of tiles across, with a matching setting for the number down, **Interstice X/Y** for the gap between them, and many more for the shape, size, rotation and random changes of the tiles |

The Glazed_tiles graph from [Build your first material graph](/apps/materialcraft/build-a-material-graph/) sets the number of tiles to 4 in both directions and gives **Interstice X/Y** a small value, so the tiles have a visible gap.

Each parameter has a **…** button at its right. Its menu has **Reset to default**, and **Expose as new graph input**, which is described in [Expose parameters and save presets](/apps/materialcraft/expose-parameters-and-presets/).

## Get a different random result

A noise uses a random seed. The same seed always gives the same image, so a material looks the same every time you open it.

- To change one node, select it, open **Base parameters** in **Properties** and drag **Random seed**, or choose **New random seed**.
- To change the whole graph, click the graph in the **Explorer** and drag **Random seed** under **Base parameters**.

## Look inside an entry

Select the node and choose **Open graph** under **Instance parameters**. MaterialCraft opens the entry's package beside yours in the **Explorer** and shows its graph, so you can see which nodes it is made of. Double-click your own graph in the Explorer to go back to it.

## Related

- [Build your first material graph](/apps/materialcraft/build-a-material-graph/)
- [Blend nodes with a mask](/apps/materialcraft/blend-with-a-mask/)
- [Reuse nodes as a graph instance](/apps/materialcraft/reuse-nodes-as-a-graph-instance/)
- [Workflows](/apps/materialcraft/workflows/)
