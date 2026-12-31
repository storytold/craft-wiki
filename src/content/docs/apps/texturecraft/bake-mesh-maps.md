---
title: Bake mesh maps
description: Bake normal, ambient occlusion, curvature and other mesh maps in TextureCraft's Bake mode, so generators and smart materials can place wear and dirt on your model.
sidebar:
  order: 11
type: guide
category: Projects and baking
summary: Choose the texture sets and maps, set the output size, and bake.
cover: https://media.craft.wiki/texturecraft/bake-mode-60d9d7d4acca.webp
parent: workflows
---

Mesh maps are images that describe the shape of your model: where its edges are, which parts are hidden in corners, which way each surface faces. Generators, smart masks and smart materials read them to put wear on edges and dirt in cavities. This guide shows how to bake them in Bake mode. It documents TextureCraft 0.7.4.

Bake once after you create a project, before you add smart materials. Bake again when you change the mesh.

## Open Bake mode

Choose **Mode › Bake Mesh Maps** (**F8**). The top right corner of the window reads **Baking**, and the panels change:

![Bake mode: the Texture Sets panel with Crate, Lid and Handle ticked at 1024x1024, the Mesh Map Bakers panel with Normal, World Space Normal, ID, Ambient Occlusion, Curvature, Position and Thickness ticked and Height and Bent Normals not, the Common Settings panel with an Output Size of 2048, the Baking Log listing finished maps, and the gray crate in the 3D view under the Baking Visualization panel, with the Bake (21) and Return to Painting Mode buttons below it](https://media.craft.wiki/texturecraft/bake-mode-60d9d7d4acca.webp)

| Panel | What it holds |
| --- | --- |
| **Texture Sets** | Every texture set, with its texture size. The eye shows or hides the set in the view. The tick includes the set in the bake. |
| **Mesh Map Bakers** | The maps you can bake, each with a check box. **Common Settings** shows the settings all maps share. |
| **Common Settings** | The output size, antialiasing, dilation, high-poly, cage and skew correction settings. |
| **Mesh Map Settings** | The settings of the map you clicked in **Mesh Map Bakers**. |
| **Baking Log** | What the last bake did, map by map. |

The **Baking Visualization** panel over the 3D view chooses what is drawn while you set up a bake, such as the high definition mesh and the cage. During setup the model is shown with a plain **Neutral Material**.

## Choose what to bake

1. In **Texture Sets**, tick the sets to bake. All of them are ticked at first.
2. In **Mesh Map Bakers**, tick the maps you want. **Check All** ticks or clears every map.

The ticked maps belong to the texture set that is selected in **Texture Sets**: each set keeps its own. Ticking **Height** for Crate does not tick it for Lid. Select each set in turn, or open the menu at the right of **Check All** and choose **Apply Checked to All Texture Sets**.

A new project has these seven maps ticked: **Normal**, **World Space Normal**, **ID**, **Ambient Occlusion**, **Curvature**, **Position** and **Thickness**. **Height**, **Bent Normals** and **Opacity** are off until you tick them.

| Map | What it records |
| --- | --- |
| **Normal** | Surface detail from a high-poly mesh, as a tangent space normal map |
| **World Space Normal** | The direction each point of the surface faces |
| **ID** | A flat color per part, to select parts in a mask |
| **Ambient Occlusion** | How hidden each point is from open light: dark in corners and gaps |
| **Curvature** | Convex edges and concave creases |
| **Position** | Where each point is in space, as a color |
| **Thickness** | How thin the model is at each point |
| **Height** | The distance between the low-poly and the high-poly surface |
| **Bent Normals** | The average direction of open light at each point |
| **Opacity** | The opacity of the mesh material |

## Set the common settings

The **Common Settings** panel applies to every map.

| Setting | What it does |
| --- | --- |
| **Output Size** | The size of the baked maps. It starts at 2048 and does not have to match the texture size you paint at. The link button between the two boxes keeps width and height the same. |
| **Antialiasing** | **None**, **Subsampling 2x2**, **Subsampling 4x4** or **Subsampling 8x8**. Higher values give smoother edges and take longer. |
| **Dilation Width** | How far, in pixels, each map is extended past the edges of the UV islands. |

### Bake from a high-poly mesh

To take detail from a detailed version of your model:

1. Under **High-Poly Parameters**, choose the **+** button beside **High Poly Scene** (**Add High-Poly Meshes**) and pick the high-poly file.
2. Leave **Match** on **Always**, or choose **By Mesh Name** to bake each low-poly part only from the high-poly part with the matching name. With the default suffixes, a part named `Lid_low` is baked from `Lid_high`.

The match, suffix and backface settings are grayed out until a high-poly mesh is loaded. To bake without one, turn on **Use Low Poly Mesh as High Poly Mesh**, or leave the list empty: the maps are then baked from the project mesh itself.

## Bake

1. Choose **Bake** under the 3D view. The number on the button is how many maps will be baked: in the picture above, 7 maps for each of 3 texture sets.
2. Wait for the progress bar to finish. The 3D view shows each map on the model as it is finished, and **Cancel** stops the bake.
3. Choose **Return to Painting Mode**, or press **F9**.

Baking uses your graphics card when it can, and your processor otherwise. The **Baking Log** panel lists each map with a tick when it is done. Its **High Poly Parameters** and **Matching by Name** tabs show which high-poly files were loaded and how parts were paired.

## Check the result

Back in Painting mode, press **B** to show the next mesh map on the model and **Shift+B** for the previous one. Press **M** to show the full material again. The same commands are on the **Viewport** menu: **Display Next Mesh Map**, **Display Previous Mesh Map** and **Display Material**.

If a generator needs a map that has not been baked, its **Properties** show a line such as "Curvature map not baked" with a **Bake** button, which bakes that texture set's maps without leaving Painting mode.

## Related

- [Start a project from a mesh](/apps/texturecraft/start-a-project/)
- [Mask a layer](/apps/texturecraft/mask-a-layer/)
- [Add materials and smart materials](/apps/texturecraft/add-materials/)
- [Workflows](/apps/texturecraft/workflows/)
