---
title: Build your first material graph
description: Start a graph from the Material outputs template, add nodes with the node search, wire them to the outputs and check the result in MaterialCraft.
sidebar:
  order: 10
type: guide
category: Build a graph
summary: Start from the template, add nodes, wire them to the outputs.
cover: https://media.craft.wiki/materialcraft/first-graph-finished-2aabf92bb399.webp
parent: workflows
---

This guide builds one small material from start to finish: glazed tiles with a base color, a roughness map, a height map and a normal map. You start a graph from a template, add nodes, connect them to the graph's outputs and check the result. The other guides in this section use the same graph, named **Glazed_tiles**.

On a Mac, use **⌘** in place of **Ctrl**.

## Start from the Material outputs template

1. Choose **File › New › Graph...** (**Ctrl+N**).
2. Type a **Graph name**, pick the **Material outputs** template and a **Size**, then choose **Create**. [Getting started](/apps/materialcraft/getting-started/#3-start-a-graph) describes this window.

The template gives you six **Uniform color** nodes, each wired to an **Output** node: Basecolor, Normal, Roughness, Metallic, Height and Ambientocclusion. A Uniform color node fills its image with one color, so the material starts as a flat gray surface. The **Explorer** lists the six outputs under the graph.

You build the material by replacing those flat colors, one output at a time, with nodes that make an image.

## Add nodes

There are three ways to add a node. All of them put the node in the open graph.

| Way | How | What it offers |
| --- | --- | --- |
| Node search | Point at an empty part of the graph and press **Space** or **Tab**. Type part of a name and press **Enter** to add the highlighted row, or click another row. | The atomic nodes, such as **Blend**, **Blur**, **Levels**, **Normal** and **Uniform color**, and the graph items: **Input color**, **Input grayscale**, **Input value**, **Output** and **Dot** |
| Quick nodes toolbar | Click a button in the second row of buttons above the graph. | One button for each atomic node and graph item |
| **Library** panel | Double-click an entry, or drag it into the graph. | Everything in the node search, plus the noises, patterns, filters and ready-made materials |

![The node search is open over the Glazed_tiles graph with "bl" typed in its field. It lists Blend, Blur and Directional blur, each marked Atomic nodes, and Blend is highlighted](https://media.craft.wiki/materialcraft/first-graph-node-search-28d7b23676e0.webp)

The node search does not list the noises and patterns. Add those from the **Library**, as described in [Add noises and patterns from the Library](/apps/materialcraft/add-noises-and-patterns/).

## Connect the nodes

Drag from a node's output port, on its right edge, to an input port on the left edge of another node. An output can feed any number of inputs. An input takes one wire, so a new wire replaces the old one.

The Glazed_tiles graph uses these nodes:

| Node | Where it comes from | What it feeds |
| --- | --- | --- |
| **Clouds 2** | Library, **Texture generators › Noises** | A **Gradient map** that colors the noise, and the height **Blend** |
| **Tile generator grayscale** | Library, **Texture generators › Patterns** | The mask of the color **Blend**, the height **Blend** and a **Levels** node |
| **Gradient map** | Node search | The foreground of the color **Blend** |
| **Uniform color** | Already in the template | The background of the color **Blend**: the dark color between the tiles |
| **Blend** (color) | Node search | The **Basecolor** output |
| **Blend** (height) | Node search | The **Height** output and a **Normal** node |
| **Normal** | Node search | The **Normal** output |
| **Levels** | Node search | The **Roughness** output |

When a new node takes over the Normal, Roughness or Height output, select the **Uniform color** node that fed it before and press **Delete**. Keep the Uniform color node that fed Basecolor: it becomes the background of the color Blend. Select it and set its **Color** to a dark gray such as `#3a3632`, the color of the gaps between the tiles. The Metallic and Ambientocclusion outputs keep their flat colors in this material.

[Blend nodes with a mask](/apps/materialcraft/blend-with-a-mask/) and [Make height, normal and roughness maps](/apps/materialcraft/make-height-normal-and-roughness-maps/) explain these connections.

## Check the result

Every node shows a thumbnail of its image, so you can follow the material from left to right.

- Double-click a node to show it in the **2D View**. The tab of the view shows the node's name.
- The **3D View** shows the graph's outputs on a shape. It updates as you work. See [Preview a material in the 3D View](/apps/materialcraft/preview-in-the-3d-view/).
- Click the graph in the **Explorer** to show the graph's own settings in **Properties**. The **Outputs** list at the bottom names each output as its usage and its identifier, for example **Base color | basecolor**. Click in the graph again to go back to the properties of the selected node.

![The finished Glazed_tiles graph: Clouds 2 and Tile generator nodes on the left feed a Gradient map, two Blend nodes, a Normal node and a Levels node, which feed the Basecolor, Normal, Roughness and Height outputs. The 3D View shows teal tiles on a rounded cube, the 2D View shows the tiled base color, and Properties lists the graph's six outputs](https://media.craft.wiki/materialcraft/first-graph-finished-2aabf92bb399.webp)

## Set what an output is

Select an **Output** node to see its two settings in **Properties**, under **Specific parameters**:

| Setting | What it does |
| --- | --- |
| **Identifier** | The output's name. The export uses it in file names, for example `Glazed_tiles_basecolor.png`. |
| **Component Usage** | What the image is for: **Base color**, **Normal**, **Roughness**, **Metallic**, **Height**, **Ambient occlusion**, **Emissive**, **Opacity** and more. The 3D View uses it to decide where the image goes on the material. **Any** is an image with no set use. |

To add an output, add an **Output** node, connect an image to it and set its **Component Usage**.

## Related

- [Add noises and patterns from the Library](/apps/materialcraft/add-noises-and-patterns/)
- [Blend nodes with a mask](/apps/materialcraft/blend-with-a-mask/)
- [Make height, normal and roughness maps](/apps/materialcraft/make-height-normal-and-roughness-maps/)
- [Export texture maps](/apps/materialcraft/export-texture-maps/)
- [Workflows](/apps/materialcraft/workflows/)
