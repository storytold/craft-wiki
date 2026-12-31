---
title: Export textures
description: Export a TextureCraft project as texture files, choose the output template for your engine, set the file type, size and padding, and check the list of files before you write them.
sidebar:
  order: 16
type: guide
category: Export and delivery
summary: Pick a template for your engine, check the file list, and export.
cover: https://media.craft.wiki/texturecraft/export-settings-c71fc2fab7c4.webp
parent: workflows
---

This guide shows how to turn a painted project into texture files for a game engine or another 3D app: the settings in the **Export textures** window, how to see which files will be written, and what the extra options add. It documents TextureCraft 0.7.4.

On a Mac, use **⌘** in place of **Ctrl**.

## Open the Export textures window

Choose **File › Export Textures** (**Ctrl+Shift+E**). The window has three tabs: **Settings**, **Output templates** and **List of exports**.

![The Export textures window on its Settings tab: Global settings and the ticked texture sets Crate, Lid and Handle on the left, and the General Export Parameters on the right with the Output directory, the Output template Document channels + Normal + AO (No Alpha), File type Based on output template, Size Based on each Texture Set's size, Padding Dilation infinite at 16, Normal map format From template / project, Color space Default, and the check boxes Export USD asset, Export MaterialX and Export shader settings. The bottom row reads 18 textures selected for export beside Cancel, Save settings and Export](https://media.craft.wiki/texturecraft/export-settings-c71fc2fab7c4.webp)

## Choose what and where

1. On the **Settings** tab, tick the texture sets to export in the list on the left. **Include all** selects every texture set and every output map again.
2. Set the **Output directory**. Type a folder, or choose the **...** button to pick one. At first it is the `export` folder inside TextureCraft's data folder.
3. Choose an **Output template**. See [Pick an output template](#pick-an-output-template).
4. Change the other settings if you need to:

| Setting | What it does |
| --- | --- |
| **File type** | **Based on output template** uses the file format and bit depth the template gives each map. Choose a format to write every map in it, and a bit depth in the box beside it |
| **Size** | **Based on each Texture Set's size** exports at the size you paint at. Choose a size to export every set at that size |
| **Padding** | How the empty space around the UV islands is filled, so that no seams show when the texture is scaled down. With a dilation mode, the box beside it sets the width in pixels |
| **Normal map format** | **From template / project** keeps the format of the project. Choose OpenGL or DirectX to override it |
| **Color space** | The color space of the color maps. Normal, roughness, metallic and other data maps always stay linear |

These settings are the **Global settings**. To give one texture set its own, select that set in the list on the left: it can then override the **Output template**, **File type**, **Size** and **Padding**, and an override wins over the global setting. A set with overrides is marked with `*`. **Clear all overrides**, in the menu beside **General Export Parameters**, goes back to the global settings.

The file types are BMP, JPEG, JNG, PGM, PNG, Targa, TIFF, HDR, EXR, WebP and PSD. With PSD, the maps of a texture set become the layers of one file.

The line at the bottom of the window says how many textures are selected.

## Pick an output template

An output template says which files are written and which channels go into each. Some engines want roughness, metallic and ambient occlusion packed into one image, and the templates for those engines do that for you.

| Template | Use it for |
| --- | --- |
| **Document channels + Normal + AO (No Alpha)** | One file for each channel of the project, plus the normal map and ambient occlusion. It is selected at first |
| **Separate maps**, **OpenPBR (separate maps)** | One file for each map |
| **Unreal Engine (Packed)** | Unreal Engine |
| **Unity HDRP (Mask Map)**, **Unity URP Lit (Metallic Smoothness)**, **Unity Standard (Metallic Smoothness)** | Unity, for each of its render pipelines |
| **Godot 4 (ORM)** | Godot 4 |
| **Blender (Principled BSDF)** | Blender |
| **USD Preview Surface (separate maps)** | USD |
| **Mesh maps** | The baked mesh maps |

The list in the window has more. Open the **Output templates** tab to see what a template writes:

![The Output templates tab: the Presets list on the left with templates such as Blender (Principled BSDF), Godot 4 (ORM), Unity HDRP (Mask Map) and Unreal Engine (Packed); the Output maps of the current preset in the middle, each with a file name built from variables, RGB or Gr channel boxes, the format png and a bit depth; and the Input maps, Mesh maps and Converted maps on the right. Buttons after Create add Gray, RGB, R+G+B, RGB+A and R+G+B+A outputs](https://media.craft.wiki/texturecraft/export-templates-850d790884e9.webp)

- **Presets** lists the templates. The lock beside **Current preset** marks a built-in template, which is read-only: duplicate it to edit it.
- **Output maps** lists the files of the template. Each has a file name, its channels, a format and a bit depth.
- **Input maps**, **Mesh maps** and **Converted maps** are what you can put into a channel. Drop one onto a channel to assign it.

[Make your own output template](/apps/texturecraft/workflows/#make-your-own-output-template) has the steps for editing one.

## Check the list of files

Open the **List of exports** tab before you export. It lists every file that will be written, grouped by texture set, with its size, format and bit depth.

![The List of exports tab: under Crate, Lid and Handle, six files each, named like crate_Crate_baseColor.png, crate_Crate_metallic.png, crate_Crate_roughness.png, crate_Crate_height.png, crate_Crate_normal.png and crate_Crate_ambientOcclusion.png, all 1024x1024 PNG at 8 bits except the height maps at 16 bits, with an empty Console on the right and an Open output directory button](https://media.craft.wiki/texturecraft/export-list-0faceedd99a3.webp)

With the default template, a file is named after the mesh, the texture set and the channel: `crate_Lid_roughness.png` is the roughness of the texture set Lid of the mesh crate.

If a texture set uses UV tiles, each tile gets its own file.

## Export

1. Choose **Export**. TextureCraft writes the selected textures and shows its progress in the **Console** on the **List of exports** tab.
2. Choose **Open output directory** to see the files.

In the web version there is no output directory: the exported textures download as one zip file.

The other buttons at the bottom:

| Button | What it does |
| --- | --- |
| **Save settings** | Keeps these settings for the next export and closes the window, without exporting |
| **Cancel** | Closes the window and goes back to the settings it opened with |
| **Reset all** | Restores the default export settings and selects every texture |

## Extra files

Three check boxes on the **Settings** tab add files beside the textures:

| Option | What it writes |
| --- | --- |
| **Export USD asset** | A `.usd` file named after the mesh. It holds the whole mesh, with a material for each texture set that reads the exported textures. Maps written as PSD are not bound to the material, and the export shows a warning |
| **Export MaterialX** | An OpenPBR `.mtlx` file for each texture set, which names the exported maps |
| **Export shader settings** | A JSON file with the settings of each shader |

To export the model itself, choose **File › Export Mesh**.

## Export without the window

The command-line tool exports a project with one command, which is useful for scripts:

```bash
texturecraft-cli export model.tcraft textures --preset "Unreal Engine (Packed)" --format png
```

See [AI agents](/apps/texturecraft/ai-agents/#use-it-without-an-assistant) for more.

## Related

- [Bake mesh maps](/apps/texturecraft/bake-mesh-maps/)
- [Build a layer stack](/apps/texturecraft/build-a-layer-stack/)
- [Workflows](/apps/texturecraft/workflows/)
- [AI agents](/apps/texturecraft/ai-agents/)
