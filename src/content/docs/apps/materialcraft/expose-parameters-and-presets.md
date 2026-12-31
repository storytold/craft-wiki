---
title: Expose parameters and save presets
description: Turn a node parameter into an input of the whole MaterialCraft graph, set its name, range and default, and save sets of input values as presets.
sidebar:
  order: 16
type: guide
category: Reuse and share
summary: Put a node's parameter on the graph itself, then save variations as presets.
cover: https://media.craft.wiki/materialcraft/expose-input-parameters-65801c97f3e4.webp
parent: workflows
---

A finished graph can have dozens of nodes, but only a few settings matter when you use the material: how worn it is, how deep the relief is, which color it has. Exposing a parameter puts it on the graph itself, as an input. You can then change the material in one place, save variations as presets, and set the inputs when you export. This guide exposes two parameters of the Glazed_tiles graph from [Build your first material graph](/apps/materialcraft/build-a-material-graph/).

## Expose a parameter

1. Select the node. This example uses the **Blend** node that feeds the base color.
2. In **Properties**, find the parameter under **Specific parameters**, here **Opacity**. For a node from the Library, look under **Instance parameters**.
3. Click the **…** button at the right of the parameter and choose **Expose as new graph input**.
4. Fill in the **Expose Parameter** window and choose **OK**.

![The Expose Parameter window over the Glazed_tiles graph. Identifier holds glaze_amount and Label holds Glaze amount. Below are an empty Group list and Description field, the Type, which is Float, the Editor, set to Slider, a Default slider at 1.00, Min 0, Max 1, an unchecked Clamp box and Step 0.01, then the note "Changes take effect when the graph input is created" and the Cancel and OK buttons](https://media.craft.wiki/materialcraft/expose-parameter-dialog-a7ff8ff4c333.webp)

| Field | What it is for |
| --- | --- |
| **Identifier** | The input's name in commands and files, for example `glaze_amount` |
| **Label** | The name shown in Properties, for example **Glaze amount** |
| **Group** | An optional group to sort the input under |
| **Description** | An optional note about what the input does |
| **Type** | The kind of value, taken from the parameter. You cannot change it. |
| **Editor** | The control used for the input, for example **Slider** |
| **Default** | The value the input starts with. It starts as the parameter's current value. |
| **Min**, **Max** | The ends of the slider |
| **Clamp** | Limits typed values to Min and Max |
| **Step** | How far the value moves at a time |

After you choose **OK**, the parameter's name in Properties changes color and a row with a link icon shows the identifier of the input that now drives it. The parameter no longer has a slider of its own on the node.

The **…** menu has these items:

| Menu item | What it does |
| --- | --- |
| **Expose as new graph input** | Makes a new input from this parameter |
| **Bind to input** | Connects this parameter to an input that already exists. It appears when the graph has an input of the same type, so one input can drive several nodes. |
| **Edit exposed input** | Shows the graph's inputs in Properties. It appears on a parameter that an input drives. |
| **Reset to default** | Puts the parameter back to its default value and removes what drives it |
| **Empty function**, **Constant value** | Drive the parameter with a function instead. See [Write a function](/apps/materialcraft/workflows/#write-a-function). |

## Expose a second parameter

The rest of this guide uses a second input, **Relief strength**, which sets how deep the tiles look. Make it the same way:

1. Select the **Normal** node.
2. Click the **…** button of **Intensity** and choose **Expose as new graph input**.
3. Type `relief_strength` in **Identifier** and `Relief strength` in **Label**.
4. Set **Min** to 0 and **Max** to 8, so the slider covers a useful range.
5. Choose **OK**.

## Change the inputs of the graph

1. Click the graph in the **Explorer**. **Properties** shows the graph's own settings.
2. Under **Input parameters**, drag the slider of an input. Every node the input drives updates, and so do the 2D View and the 3D View.

![Properties, made wider, shows the settings of the Glazed_tiles graph. Under Input parameters are the Presets list, the Preset name field with its save and delete buttons, and two inputs with sliders: Glaze amount at 0.60 and Relief strength at 7.00, each with an x at its right. Below them the Outputs list names the six outputs. The 2D View shows the base color with the tiles partly faded into the dark gaps](https://media.craft.wiki/materialcraft/expose-input-parameters-65801c97f3e4.webp)

In the picture, **Glaze amount** drives the **Opacity** of the color Blend node, and **Relief strength** drives the **Intensity** of the Normal node. Lowering **Glaze amount** fades the tiles toward the dark background color.

To remove an input, click the **x** at its right.

## Save and apply presets

A preset stores the current value of every input under a name.

1. Set the inputs the way you want them.
2. Type a name in the **Preset name** field, for example `Worn glaze`.
3. Click the save button beside the field (**Save preset**).

To use a preset, open the **Presets** list and choose it. Every input takes the value stored in the preset. Saving under a name that already exists replaces that preset.

To delete a preset, type its name in **Preset name** and click the **x** beside the save button (**Delete preset**).

Presets are stored in the graph, so they are saved with the package.

## Use the inputs elsewhere

- **In another graph.** When you use the graph as a node in another graph, its inputs show on that node under **Instance parameters**. This is how the noises and patterns in the Library get their settings. See [Reuse nodes as a graph instance](/apps/materialcraft/reuse-nodes-as-a-graph-instance/).
- **From the command line.** `cook`, `export` and `render` take `--set` to give an input a value, and `--preset` to apply a preset:

```bash
materialcraft-cli export my-material.sbs textures --set glaze_amount=0.6 --set relief_strength=7
materialcraft-cli export my-material.sbs textures --preset "Worn glaze"
```

The name before the `=` is the input's **Identifier**, not its label.

## Related

- [Reuse nodes as a graph instance](/apps/materialcraft/reuse-nodes-as-a-graph-instance/)
- [Export texture maps](/apps/materialcraft/export-texture-maps/)
- [Add noises and patterns from the Library](/apps/materialcraft/add-noises-and-patterns/)
- [Use graph inputs and outputs](/apps/materialcraft/workflows/#use-graph-inputs-and-outputs)
