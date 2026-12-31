---
title: Reuse nodes as a graph instance
description: Move a group of nodes into a graph of their own in MaterialCraft, use that graph as a single node, add it to other graphs and give it parameters.
sidebar:
  order: 17
type: guide
category: Reuse and share
summary: Turn a group of nodes into one node you can use again.
cover: https://media.craft.wiki/materialcraft/graph-instance-d2ed57108517.webp
parent: workflows
---

When a group of nodes does one job, you can move it into a graph of its own and use that graph as a single node. The main graph gets easier to read, and you can use the same node again in other graphs. A node that stands for a whole graph is called a graph instance. The noises and patterns in the Library are graph instances too. This guide makes one from two nodes of the Glazed_tiles graph in [Build your first material graph](/apps/materialcraft/build-a-material-graph/).

## Make a graph from selected nodes

1. Select the nodes that belong together. This example selects the **Blend** node that makes the height map and the **Normal** node after it.
2. Choose **Tools › Create graph from selection**. You can also right-click one of the selected nodes and choose **Create graph from selection**.

MaterialCraft does three things:

- It adds a new graph to the package. The **Explorer** lists it under your other graphs.
- It moves the selected nodes into that graph. Every wire that came into the selection becomes an **Input** node there, and every wire that left it becomes an **Output** node.
- It puts one node in place of the selection, the instance, and connects it to the same nodes as before. The material looks the same as it did.

![The Glazed_tiles graph after Create graph from selection. One node named Tile_relief stands where the height Blend and the Normal node were. It takes the Clouds 2 and Tile generator nodes as inputs and feeds the Normal and Height outputs. The Explorer lists the new Tile_relief graph with Input 1, Input 2, Output 1 and Output 2 under it, and Properties shows the instance with an Open graph button and the note "This graph exposes no inputs"](https://media.craft.wiki/materialcraft/graph-instance-d2ed57108517.webp)

## Open and edit the new graph

Do one of these to open the graph:

- Double-click it in the **Explorer**.
- Select the instance and choose **Open graph** in **Properties**, under **Instance parameters**.
- Right-click the instance and choose **Open reference**.

![The Tile_relief graph is open. Two purple Input nodes, Input 1 and Input 2, feed a Blend node, which feeds a Normal node and the Output 2 node, and the Normal node feeds Output 1. Properties shows the graph's settings, with an Input previews section that lists input_1 and input_2, and an Outputs list with "Any | output_1" and "Any | output_2"](https://media.craft.wiki/materialcraft/graph-instance-inside-0815c846396f.webp)

Inside, the graph is an ordinary graph. A change you make here shows in every instance of it. Double-click your main graph in the Explorer to go back.

Things to check in a graph made this way:

| What | Why |
| --- | --- |
| The names of the inputs and outputs | They start as `input_1`, `output_1` and so on. Select an **Input** or **Output** node and change its **Identifier** in **Properties** to give the ports of the instance clearer names. |
| The usage of the outputs | The outputs start with the usage **Any**, so the 3D View shows nothing for this graph on its own. That is fine for a helper graph. Set a **Component Usage** if the graph is a material in its own right. |
| **Output format** | Click the graph in the Explorer and look under **Base parameters**. In this version a graph made from a selection starts at **8 bits per channel**, even when the graph it came from uses 16. Set it to **16 bits per channel** for height maps. |
| **Input previews** | While the graph is open by itself, its inputs have no image, so the thumbnails are flat gray. The **Input previews** section in the graph's Properties lets you pick an image of the package for each input, to see a real result while you edit. |

## Give the instance parameters

A new graph has no inputs of its own, so the instance shows **This graph exposes no inputs**. To change it from outside:

1. Open the graph.
2. Select a node inside it, click the **…** button of a parameter and choose **Expose as new graph input**, as described in [Expose parameters and save presets](/apps/materialcraft/expose-parameters-and-presets/).
3. Go back to the main graph and select the instance. The input now shows under **Instance parameters**.

Each instance has its own values, so two instances of one graph can look different.

## Use the graph again

To add another instance, drag the graph from the **Explorer** into an open graph and drop it where you want the node.

- The graph you drag must have at least one output.
- A graph cannot hold an instance of itself, directly or through another graph.
- The instance is a link to the graph, not a copy, so a change to the graph shows in every instance.

## Related

- [Expose parameters and save presets](/apps/materialcraft/expose-parameters-and-presets/)
- [Add noises and patterns from the Library](/apps/materialcraft/add-noises-and-patterns/)
- [Packages and graphs](/apps/materialcraft/workflows/#packages-and-graphs)
- [Workflows](/apps/materialcraft/workflows/)
