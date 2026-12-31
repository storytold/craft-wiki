---
title: Add and style text
description: Set fonts, size, alignment and color for text in PhotoCraft, bend it with Warp Text, add a layer style, and find, replace or convert text.
sidebar:
  order: 16
type: guide
category: Adjust and finish
summary: Format text, bend it with Warp Text and give it a shadow.
cover: https://media.craft.wiki/photocraft/guide-text-warp-71547f133baa.webp
parent: workflows
---

This guide shows how to format a headline, bend it into an arc, give it a shadow and change its words later. How to create text is in [Workflows](/apps/photocraft/workflows/#add-and-edit-text).

In this guide, **Ctrl** is **⌘** on a Mac, and **Alt** is **Option**.

## Format text

Text lives on its own type layer. The layer is named after its words and has a **T** as its thumbnail.

1. Click the type layer in the **Layers** panel.
2. Pick the **Horizontal Type Tool** (**T**).
3. Change the settings in the options bar.

| Setting in the options bar | What it sets |
| --- | --- |
| Font menu and style menu | The font family, such as **Inter**, and its style, such as **Regular** |
| Size | The text size in points |
| Anti-aliasing menu | How the edges of the letters are smoothed: **None**, **Sharp**, **Crisp**, **Strong** or **Smooth** |
| The three alignment buttons | Left, center or right |
| The color box | The text color |

For more settings, such as leading and tracking, open the **Character** and **Paragraph** panels with **Type › Panels › Character Panel** and **Type › Panels › Paragraph Panel**. The same settings are in the **Properties** panel while a type layer is active.

## Bend text with Warp Text

1. Click the type layer.
2. Choose **Type › Warp Text…**.
3. Pick a **Style**, such as **Arc**, **Arch**, **Bulge**, **Flag**, **Wave**, **Rise**, **Fisheye**, **Inflate**, **Squeeze** or **Twist**.
4. Drag **Bend** to set how strong the warp is. A negative value bends the other way.
5. Use **Horizontal Distortion** and **Vertical Distortion** to make one side or one edge larger than the other.
6. Click **OK**.

With **Preview** checked, the canvas shows the result as you change the settings. **Orientation** switches the warp between **Horizontal** and **Vertical**.

![The harbor sample image with the headline HARBOR LIGHTS in cream letters bent into an arc across the sky, with a dark shadow behind the letters. The Horizontal Type Tool is active, the options bar shows Inter, Regular, 120 pt and center alignment, and in the Layers panel the HARBOR LIGHTS type layer lists Effects and Drop Shadow under it](https://media.craft.wiki/photocraft/guide-text-warp-71547f133baa.webp)

Warped text is still text. You can change the words and the font, and you can open **Warp Text…** again to change the warp. To remove it, set **Style** to **None**.

## Add a shadow, an outline or a glow

Layer styles work on type layers and follow the letters when you change the text.

1. Click the type layer.
2. Choose **Layer › Layer Style › Drop Shadow…**, or another effect such as **Stroke…** for an outline or **Outer Glow…**.
3. Set it up in the **Layer Style** dialog and click **OK**.

The effect is listed under the layer in the **Layers** panel, below an **Effects** row. Click the eye icon next to an effect to hide it. See [Add a layer style](/apps/photocraft/workflows/#add-a-layer-style) for the full list of effects.

## Find and replace words

**Edit › Find and Replace Text…** searches the text on your type layers.

1. Type the words to look for in **Find What** and the new words in **Change To**.
2. Click **Find Next** to go to the next match, **Change** to replace it, or **Change All** to replace every match.
3. Click **Done**.

**Search All Layers** looks in every type layer and not only the active one. **Case Sensitive**, **Whole Word Only** and **Ignore Accents** narrow or widen what counts as a match.

**Edit › Check Spelling…** checks the spelling of your text.

## Convert text

These commands are in the **Type** menu. They need a type layer to be active.

| Command | What it does |
| --- | --- |
| **Convert to Paragraph Text**, **Convert to Point Text** | Switches between text in a box, which wraps, and a single line |
| **Orientation › Horizontal**, **Vertical** | Sets the direction the text runs in |
| **Convert to Shape** | Turns the letters into a vector shape. You can't edit the words afterwards |
| **Create Work Path** | Makes a path from the outlines of the letters and keeps the type layer |
| **Rasterize Type Layer** | Turns the letters into pixels, so that you can paint on them or run a filter. You can't edit the words afterwards |
| **Paste Lorem Ipsum** | Fills the text you are editing with placeholder words |

If a file uses fonts that are not on your computer, **Type › Resolve Missing Fonts…** and **Type › Replace All Missing Fonts** let you choose replacements.

## Related guides

- [Work with layers and blend modes](/apps/photocraft/work-with-layers-and-blend-modes/)
- [Mask a layer](/apps/photocraft/mask-a-layer/)
- [Crop and resize an image](/apps/photocraft/crop-and-resize-an-image/)
