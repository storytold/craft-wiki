---
title: Preview a material in the 3D View
description: Show a MaterialCraft graph on a sphere, a cube or another shape, move the camera, change the lighting and the material settings, and save the picture.
sidebar:
  order: 14
type: guide
category: Preview and export
summary: Pick a shape, move the camera, and change the light and material settings.
cover: https://media.craft.wiki/materialcraft/preview-3d-environment-4793e63d1315.webp
parent: workflows
---

The **3D View** shows your material on a shape, lit as it would be in a game engine or a 3D app. This guide shows how to pick the shape, move the camera, change the lighting and the material settings, and save the picture. The examples use the Glazed_tiles graph from [Build your first material graph](/apps/materialcraft/build-a-material-graph/).

## What the 3D View shows

When you open a material graph, the 3D View shows its outputs. It places each one by its usage: the Base color output becomes the color, the Normal output the surface detail, and so on. [Set what an output is](/apps/materialcraft/build-a-material-graph/#set-what-an-output-is) explains usages.

| To | Do this |
| --- | --- |
| Show the outputs of the open graph again | Choose **Tools › View outputs in 3D view**. **Tools › Reset and view outputs in 3D view** also clears what was shown before. |
| Show one node's image in a channel of the material | Right-click the node, open **View in 3D view** and pick the channel |

A graph whose outputs have no usage shows a plain white shape, with the note **Assign an image with View in 3D view, or connect Output nodes with material usages**.

The view renders on the processor, so a large view can take a moment to sharpen after a change.

## Pick a shape

Open the **Scene** menu at the top of the 3D View and choose a shape. The tab of the view shows the name of the current shape.

![The 3D View is enlarged and its Scene menu is open. It lists Cube, Cylinder, Hollow box, Inner box, Plane, Plane (hi-res), Sphere, which is selected, then Cloth, Mat ball, Rounded cube, Rounded cylinder, Sphere 2 tiles and Torus, followed by Load mesh..., Display UVs in 2D View and the state commands. A sphere covered in teal tiles shows behind the menu, and Properties shows the Material tab with the Shader, Height technique, Tiling and UV scale settings](https://media.craft.wiki/materialcraft/preview-3d-scene-menu-2c69263bc43b.webp)

| Scene menu item | What it does |
| --- | --- |
| **Cube** to **Torus** | The built-in shapes. **Rounded cube** is the one a new package starts with. |
| **Load mesh...** | Shows your own OBJ, glTF or GLB model |
| **Display UVs in 2D View** | Draws the shape's UV layout over the image in the 2D View |
| **Save Current State...**, **Load State File...** | Save the settings of the 3D View to a file, and load them again |
| **Save Current State As Default** | Makes the current settings the ones a new package starts with |
| **Reset Scene** | Goes back to the default settings |

To give the 3D View more room, drag the edge between the graph and the views upward.

## Move the camera

| To | Do this |
| --- | --- |
| Turn around the shape | Drag in the view |
| Zoom | Scroll the wheel |
| Move sideways | Drag with the middle button, or **Alt**+drag |
| Turn the lighting | **Shift**+drag |
| Fit the shape in the view | Press **F**, or choose **Camera › Frame** |
| Look from a fixed side | Choose **Camera › Viewpoint**, then **Default**, **Front**, **Right**, **Back**, **Left**, **Top** or **Bottom** |
| Put the camera back | Press **R**, or choose **Camera › Reset Position** |

## Change the material settings

The **Materials**, **Lights**, **Camera**, **Environment** and **Renderer** menus each have an item that opens their settings in the **Properties** panel: **Edit properties**, or **Edit settings** for the renderer. For the material, choose **Materials › Default › Edit properties**. Properties then shows five tabs: **Material**, **Lights**, **Camera**, **Environment** and **Renderer**. The **x** under the tabs goes back to the properties of your selection.

The **Material** tab has the settings you change most:

| Setting | What it does |
| --- | --- |
| **Shader** | The shading model. **OpenPBR** is the default. |
| **Height technique** | How the height output shows: **Tessellation + Displacement** or **Parallax Occlusion** |
| **Flip normal map Y (DirectX)** | Reads the normal map in the DirectX convention. Match it to the **OpenGL normals** setting of your Normal node, as described in [Make height, normal and roughness maps](/apps/materialcraft/make-height-normal-and-roughness-maps/#make-the-normal-map). |
| **Tiling** | How many times the material repeats across the shape |
| **UV scale U**, **UV scale V** | Stretch the material in one direction |
| **Enable physical size from graph** | Sizes the material by the physical size set in the graph |

Below these, the tab lists the parameters of the shader in groups such as **Base** and **Specular**. A parameter fed by one of your outputs is marked **Graph output**. The others have a slider or a color. Clear the checkbox beside a parameter to leave it out, for example to see the material without its roughness map.

The **Renderer** tab has **Samples per pixel side**, **Ambient occlusion rays**, **Shadows**, **Transparency (alpha)**, **Raise the mesh by the height output** and the **Preview resolution**.

## Change the lighting

Choose **Environment › Edit properties** to set the light that comes from the surroundings:

| Setting | What it does |
| --- | --- |
| **Enabled** | Turns the environment light on or off |
| **Exposure** | Makes the lighting brighter or darker |
| **Rotation Angle** | Turns the environment around the shape |
| **Environment image** | The surroundings: **Studio**, **Sunset**, **Overcast** or **Night** |

![The Glazed_tiles material on a torus in the enlarged 3D View, lit by the Sunset environment, which also shows as a warm orange background. Properties shows the Environment tab with Enabled checked, the Exposure and Rotation Angle sliders, and Sunset chosen as the Environment image](https://media.craft.wiki/materialcraft/preview-3d-environment-4793e63d1315.webp)

The background of a new view is a dark studio backdrop. To see the environment behind the shape, as in the picture, turn on **Show the environment behind the mesh** in the row of buttons under the menus. **Camera › Edit properties** has the **Background Type** setting as well, with the **Focal Length (mm)** and the **Projection**.

**Lights › Edit properties** adds up to two point lights. Each has **Enabled**, **Color**, **Intensity**, **Angle around the scene**, **Angle above the horizon** and **Distance**. **Lights › Reset Lights** and **Environment › Reset Environment** go back to the defaults.

The **Display** menu turns helpers on and off: **Wireframe**, **Axis**, **Backface culling**, **Bounding box**, **Grid**, **Light**, **Vertex tangent space**, **Resolution**, **Scene stats** and **FPS**.

## Save the picture

- **Camera › Save Render...** (**Alt+S**) saves the picture in the view as an image file.
- **Camera › Copy Render to Clipboard** (**Alt+C**) copies it, so you can paste it into another app.

From a terminal, `materialcraft-cli render` makes the same kind of picture without opening the app. See [Use it with an AI assistant](/apps/materialcraft/workflows/#use-it-with-an-ai-assistant).

## Related

- [Make height, normal and roughness maps](/apps/materialcraft/make-height-normal-and-roughness-maps/)
- [Export texture maps](/apps/materialcraft/export-texture-maps/)
- [Preview your material](/apps/materialcraft/workflows/#preview-your-material)
- [Troubleshooting](/apps/materialcraft/troubleshooting/)
