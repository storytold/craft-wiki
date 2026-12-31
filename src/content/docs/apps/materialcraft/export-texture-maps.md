---
title: Export texture maps
description: Write the outputs of a MaterialCraft graph as image files, choose the format, bit depth, file names and color space, and export from the command line.
sidebar:
  order: 15
type: guide
category: Preview and export
summary: Write a graph's outputs as image files, with the format and names you need.
cover: https://media.craft.wiki/materialcraft/export-outputs-7cb8880d6033.webp
parent: workflows
---

When the material looks right, you export its maps as image files for your game engine or 3D app. This guide covers the **Export** window: where the files go, which format and bit depth to use, how the files are named, and which outputs are written. It ends with the same export from the command line.

On a Mac, use **⌘** in place of **Ctrl**.

## Export the outputs of a graph

1. Open the graph you want to export.
2. Choose **File › Export outputs...** (**Ctrl+Shift+E**), or click **Export outputs...** in the toolbar. The **Export** window opens on its **From graph** tab.
3. Set the **Destination**: type the path of a folder, or click the folder button beside the field to pick one.
4. Choose a **Format**, a **Bit depth** and a **Pattern** for the file names. The tables below describe them.
5. Under **Outputs**, clear the checkbox of any output you do not need.
6. Choose **Export outputs**.

![The Export window on its From graph tab. Destination holds a folder path, Format is PNG, Bit depth is Output's format, Pattern is $(graph)_$(identifier), and the Preview line reads Glazed_tiles_basecolor.png. The Outputs list shows the Glazed_tiles graph with basecolor, normal, roughness, metallic, height and ambientocclusion all checked, each with Automatic as its exported color space. Below are the All and None buttons, the Automatic export when outputs change checkbox, and the Save settings, Close and Export outputs buttons](https://media.craft.wiki/materialcraft/export-outputs-7cb8880d6033.webp)

MaterialCraft writes one file for each checked output. With the settings in the picture, the Glazed_tiles graph gives six files, from `Glazed_tiles_basecolor.png` to `Glazed_tiles_ambientocclusion.png`.

The maps are computed at the full size of the graph, not at the smaller preview size you see while editing. To change the size, click the graph in the **Explorer** and set **Width** and **Height** under **Base parameters** in **Properties** before you export.

## Choose the format and bit depth

| Format | File type |
| --- | --- |
| **PNG (\*.png)** | The default. Keeps every pixel exactly, at 8 or 16 bits. |
| **JPEG (\*.jpg)** | Small files, with some loss of detail |
| **TGA (\*.tga)**, **BMP (\*.bmp)**, **WEBP (\*.webp)** | Other common image types |
| **OpenEXR (\*.exr)**, **Radiance HDR (\*.hdr)** | High dynamic range images |

The list also shows **DirectDraw Surface (\*.dds)**, marked as not available yet.

| Bit depth | What you get |
| --- | --- |
| **Output's format** | The depth the graph works in. A graph set to **16 bits per channel** gives 16-bit files. This is the default. |
| **8 bits** | The smallest files. Good for color maps. |
| **16 bits** | Smoother gradients. Use it for height maps, which show steps at 8 bits. |
| **32 bits float** | For the high dynamic range formats |

## Name the files

The **Pattern** sets the file names. It can hold three placeholders:

| Placeholder | Replaced by | Example |
| --- | --- | --- |
| `$(graph)` | The name of the graph | `Glazed_tiles` |
| `$(identifier)` | The identifier of the output | `basecolor` |
| `$(usage)` | The usage of the output | `baseColor` |

The list offers `$(graph)_$(identifier)`, `$(identifier)` and `$(graph)_$(usage)`. The **Preview** line under the field shows the name of the first file, so you can check the pattern before you export.

The identifier comes from the **Output** node. To change it, select the node and edit **Identifier** in **Properties**.

## Choose the outputs and their color space

The **Outputs** list shows the graph and each of its outputs.

- Clear a checkbox to leave an output out. **All** and **None** check or clear every output.
- **Exported color space** is **Automatic** for each output: color maps such as the base color are written as sRGB, and data maps such as the normal, roughness and height are written unchanged. To override it for one output, choose **sRGB**, **Linear** or **Raw**.

Two more controls sit at the bottom of the window:

| Control | What it does |
| --- | --- |
| **Automatic export when outputs change** | Writes the files again each time the outputs change, so another app that reads them stays up to date |
| **Save settings** | Keeps the settings of the window for the next time, without exporting |

## The other tabs

| Tab | What it exports |
| --- | --- |
| **Batch** | The outputs of several graphs of the package in one go. It lists every graph, has an **Output size** of its own and a **Start export** button. |
| **MaterialX** | A MaterialX material with its textures. Choose the **Root graph**, the **Destination**, the **Resolution**, the **Textures** depth, the **Source normals** convention and the **Displacement scale**. |
| **MCMAT** | A portable .mcmat material file, with the maps and the graph together. Choose the **Root graph** and the **Destination**. |

## Export from the command line

`materialcraft-cli export` writes the same files without opening the app. Give it the package and the folder:

```bash
materialcraft-cli export my-material.sbs textures --format png --depth 16
```

| Option | What it does |
| --- | --- |
| `--format <ext>` | The file type, such as `png` or `exr` |
| `--depth 8`, `16` or `32` | The bit depth |
| `--size <px>` | The size of the maps, for example `--size 2048` |
| `--pattern <pattern>` | The file names, for example `--pattern '$(identifier)'` |
| `--graph <path or index>` | The graph to export, by its path in the package or its index, when the package has several |
| `--set <input>=<value>` | Gives an exposed input a value first, for example `--set glaze_amount=0.6` |
| `--preset <name>` | Applies a saved preset first |
| `--profile materialx` | Writes a MaterialX material with its textures instead |

[Expose parameters and save presets](/apps/materialcraft/expose-parameters-and-presets/) explains inputs and presets, and [Use it with an AI assistant](/apps/materialcraft/workflows/#use-it-with-an-ai-assistant) lists the other commands.

## Related

- [Build your first material graph](/apps/materialcraft/build-a-material-graph/)
- [Preview a material in the 3D View](/apps/materialcraft/preview-in-the-3d-view/)
- [Expose parameters and save presets](/apps/materialcraft/expose-parameters-and-presets/)
- [Troubleshooting](/apps/materialcraft/troubleshooting/)
