---
title: Start a project from a mesh
description: Create a TextureCraft project from a 3D model, choose its template, texture size, normal map format and UV tile options, and find your way around the texture sets it makes.
sidebar:
  order: 10
type: guide
category: Projects and baking
summary: Pick a mesh, a template and a texture size, then check the texture sets.
cover: https://media.craft.wiki/texturecraft/new-project-dd783671167c.webp
parent: workflows
---

This guide shows how to start a project from a 3D model: what each option in the **New Project** window does, which mesh files TextureCraft reads, and what you get when you choose **Create**. It documents TextureCraft 0.7.4.

On a Mac, use **⌘** in place of **Ctrl**.

## Open the New Project window

1. Choose **File › New Project** (**Ctrl+N**).
2. Beside **3D mesh**, choose **Select...** and pick your model. Until you do, the row reads **No file selected** and **Create** is not available.
3. Change the other settings if you need to. They are described below.
4. Choose **Create**.

![The New Project window over the sample project: Basic settings with the 3D mesh row reading No file selected beside a Select button, the Project template set to Default (OpenPBR) and the Document resolution set to 1024 x 1024, then Advanced settings with the Normal map format, the UV Tile settings, the Import settings, Import baked maps and Physical size, and Cancel and Create at the bottom](https://media.craft.wiki/texturecraft/new-project-dd783671167c.webp)

TextureCraft reads these mesh files:

| Kind | Extensions |
| --- | --- |
| glTF | `.glb`, `.gltf` |
| FBX | `.fbx` |
| OBJ | `.obj` |
| USD | `.usd`, `.usda`, `.usdc`, `.usdz` |
| Alembic | `.abc` |
| Collada | `.dae` |
| PLY and STL | `.ply`, `.stl` |

A mesh without UVs is unwrapped for you when the project is created.

## Basic settings

| Setting | What it does |
| --- | --- |
| **3D mesh** | The model to paint. |
| **Project template** | Sets the starting channels, resolution, normal map format and shader settings. |
| **Document resolution (px)** | The texture size of every texture set, from 128 x 128 to 8192 x 8192. You can change it later for each texture set. |

TextureCraft 0.7.4 has four built-in templates:

| Template | Channels it starts with |
| --- | --- |
| **Default (OpenPBR)** | Base color, metallic, roughness, normal, height |
| **PBR - Specular Glossiness (starter_assets)** | Base color, normal, height, specular, glossiness |
| **PBR - Metallic Roughness Alpha blend (starter_assets)** | Base color, metallic, roughness, normal, height, opacity |
| **Unlit - Emissive (starter_assets)** | Base color, emissive, opacity |

Keep **Default (OpenPBR)** unless the engine you export to needs one of the others. You can add and remove channels later in **Texture Set Settings**.

## Advanced settings

| Setting | What it does |
| --- | --- |
| **Normal map format** | The green channel convention of normal maps: **OpenGL** (Y+) or **DirectX** (Y-). Normal maps you import and export follow it. |
| **Use UV Tile workflow** | Turn it on for a mesh whose UVs span several UV tiles (UDIMs). The tiles of a material then stay together in one texture set (**Keep UV tiles together per material**), and strokes paint across tiles. **Use a separate texture set for each tile** is shown but cannot be chosen in 0.7.4. You can turn UV tiles on or off later in **Texture Set Settings**. |
| **Import cameras** | Keeps the cameras stored in the mesh file. It is on by default. |
| **Rebuild mesh UVs** | Makes a new UV layout even when the mesh already has UVs. |
| **Import baked maps** | **Add** takes normal maps and other baked maps you made in another app, for all materials. Name each file after its texture set: the normal map of a texture set called Body is `Body_normal`. **Clear** empties the list. |
| **Physical size** | TextureCraft uses the unit scale stored in the mesh file (**Use the mesh file's unit scale**). **Custom unit scale** and **Scale material fills in real-world units** are shown but cannot be chosen in 0.7.4. |

The small circled **i** at the end of each row shows a short explanation when you point at it.

## What you get

Each material in the model becomes a texture set, listed in the **Texture Sets** panel at the top right. The picture below shows a crate whose model has three materials, so the project has three texture sets: **Crate**, **Lid** and **Handle**.

![A new project in Painting mode: the gray crate in the 3D view on the left and its six UV islands in the 2D view on the right, the Texture Sets panel listing Crate, Lid and Handle at 1024 with Main shader, the Layers panel holding one paint layer called Layer 1, the Assets panel of materials on the left and the Properties panel of the Paint tool at the bottom right](https://media.craft.wiki/texturecraft/texture-sets-ea743caafdcf.webp)

- Click a texture set to work on it. The **Layers** panel and the 2D view show the selected set.
- The eye icon at the left of a row shows or hides that part of the model.
- The number in each row is the texture size. Open its menu to change the size of that set.
- Every texture set starts with one empty paint layer, **Layer 1**.

The 3D view is on the left and the 2D view, which shows the UV layout, is on the right. You can paint in either.

## Open a mesh from a terminal

Give TextureCraft a mesh file when you start it, and it opens the mesh as a new project right away:

```bash
texturecraft crate.glb
```

## Save the project

Choose **File › Save** (**Ctrl+S**). TextureCraft saves a `.tcraft` project file. **File › Save As** saves under a new name, and **File › More Save Options › Save As Copy** saves a copy and keeps you working on the original.

## Related

- [Bake mesh maps](/apps/texturecraft/bake-mesh-maps/)
- [Add materials and smart materials](/apps/texturecraft/add-materials/)
- [Getting started](/apps/texturecraft/getting-started/)
- [Workflows](/apps/texturecraft/workflows/)
