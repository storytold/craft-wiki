---
title: Use styles and variables
description: Save colors, text settings, effects and layout grids as styles, create variables with modes such as Light and Dark, apply them to layers and switch a frame's mode.
sidebar:
  order: 13
type: guide
category: Design systems
summary: Name your colors and type once, then switch a frame from Light to Dark.
cover: https://media.craft.wiki/figcraft/guide-variables-window-7891af2c06c8.webp
parent: workflows
---

Styles and variables give names to the values a design uses again and again, so one edit changes every layer that uses them. A style saves a whole setting, such as a fill or a set of text properties. A variable holds one value, and can hold a different value in each mode, such as Light and Dark. This guide shows how to create and apply both. The **Design system starter** template on the home screen has styles, a **Theme** collection with two modes, and two example frames to try this on.

## Create a style

1. Select a layer that already looks the way you want: its fill, its text settings, its effects or its layout grid.
2. In the Design panel, click the styles button (four dots) in the header of the **Fill**, **Stroke**, **Typography**, **Effects** or **Layout grid** section.
3. In the picker that opens, click **+** (**Create style**). The style is made from the selection.

A slash in a style's name makes a folder. `Brand/Primary` and `Brand/Accent` both show under **Brand**.

When nothing is selected, the Design panel lists the file's styles under **Local styles**, grouped as **Text styles**, **Color styles** and so on. Each text style shows its size and line height, for example **30/38**.

## Apply and change a style

1. Select one or more layers.
2. Click the styles button in the section's header.
3. Click a style. A check mark shows the style in use.

The picker is named after what it lists: **Color styles**, **Text styles**, **Effect styles** or **Grid styles**. Type in **Search** to filter it, and use the button next to **+** to show it as a grid or as a list.

A layer with a style shows the style's name in place of the separate values. To stop using it, click **Detach style** on that row. The layer keeps its look.

To rename or change a style, open the picker and use **Edit style** on the style's row. It has the style's **Name**, **Description** and **Properties**. Every layer that uses the style follows. Deleting a style leaves the layers as they look.

## Create variables and modes

1. Click **Variables** in the left rail. The **Local variables** window opens. When nothing is selected, **Open variables** in the Design panel opens it too.
2. Under **Collections**, click **+** to make a collection, for example Theme.
3. Click **+ Create variable** and choose a type.
4. Type a name, then set the value.

| Type | Holds | Use it for |
| --- | --- | --- |
| **Color** | A color and its opacity | Fills, strokes and effect colors |
| **Number** | A number | Width, height, gap, opacity, font size and other number fields |
| **String** | Text | Text content and font names |
| **Boolean** | True or false | Showing and hiding layers |
| **Easing** | An easing curve | The timing of prototype interactions |

To add a mode, click **+** at the end of the column headers. Each mode is a column, and each variable has one value per mode.

![The Local variables window over the Design system starter template. The Theme collection is selected and lists nine color variables, from Surface to Danger, with one column of values for the Light mode and one for the Dark mode. Import, Export and Create variable buttons are at the top](https://media.craft.wiki/figcraft/guide-variables-window-7891af2c06c8.webp)

The menu above the list sorts the variables, and **Search** filters them. **Import…** and **Export…** are described in [Workflows](/apps/figcraft/workflows/#use-styles-and-variables).

## Apply a variable to a layer

- **Colors**: select a layer and click the styles button in the **Fill** or **Stroke** header. Under the styles, the picker lists **Color variables** by collection. Click one to use it.
- **Numbers**: point at a number field in the Design panel, such as the gap of an auto layout frame or a layer's width. A small variable button appears in the field. Click it and choose a number variable.
- **Text**: click **Apply variable to text** in the **Typography** header.
- **Visibility**: click **Apply variable to visibility** in the **Appearance** header and choose a Boolean variable.

A field that uses a variable shows the variable's name. To go back to a plain value, use **Detach variable**.

![The Example · Dark frame is selected in the Design system starter template. The Color styles picker is open and lists color styles, then Color variables from the Theme collection with a check mark next to Surface. The Design panel behind it shows a Variable modes section with Theme set to Dark](https://media.craft.wiki/figcraft/guide-styles-and-variables-5288f7c84c52.webp)

## Switch a frame's mode

A frame can show its contents in any mode of a collection. The layers inside take the values of that mode.

1. Select a frame.
2. In the Design panel, find **Variable modes**. It lists the collections that have more than one mode.
3. Next to the collection's name, choose a mode, for example **Dark**.

To compare two themes, duplicate a frame with **Ctrl+D** and set the copy to the other mode. The template's **Example · Light** and **Example · Dark** frames are made this way: the same layers, with **Theme** set to **Light** on one and **Dark** on the other.

## Related

- [Workflows](/apps/figcraft/workflows/): import and export variables, and publish a library.
- [Create components and variants](/apps/figcraft/create-components-and-variants/)
- [Add and format text](/apps/figcraft/add-and-format-text/)
- [Link screens into a prototype](/apps/figcraft/link-screens-into-a-prototype/)
