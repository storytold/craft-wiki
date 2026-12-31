---
title: Add lettering
description: Place editable text in StencilCraft, set its font, size and spacing in the Text Style panel, curve it, and prepare it for cutting.
sidebar:
  order: 16
type: guide
category: Draw and edit
summary: Place text, style it, curve it and get it ready to cut.
cover: https://media.craft.wiki/stencilcraft/curved-lettering-b45c91fcf2ee.webp
parent: workflows
---

Lettering in StencilCraft is live text. You can change the wording, the font and the size at any time, and every export cuts the outlines of the letters. In this guide you place a line of text, style it in the **Text Style** panel, bend it into an arc and learn what to do before you cut it.

## Place a line of text

1. Choose **Type › Place Lettering…** or press **T**. The status bar shows `click the page where the text starts`.
2. Click the page where the first letter should start.
3. Type the text. The letters appear on the page while you type.
4. Press **Esc** when you are done. The status bar shows `text done`, and the selection tool is active again.

The text is one object in the **Geometry** panel and is assigned to the cut operation like a drawn shape.

To change the wording later, select the text and choose **Type › Edit Selected Text…**.

## Style the text

Open the **Text Style** panel with **Type › Character** (**Ctrl+T**) or **Window › Text Style**. With a text selected, the panel changes that text. With nothing selected, it sets the style for the next text you place.

| Control | What it does |
| --- | --- |
| Font list | Chooses the font family. The list holds the fonts installed on your computer and the built-in **StencilCraft Single Line** font |
| **Load Font File…** | Uses a TTF, OTF or TTC font file that is not installed |
| **B**, **I** | Bold and italic, when the font has those styles |
| **Style** | The styles of the chosen family, such as Regular or Bold |
| **Size** | The letter size in points |
| **Left**, **Centre**, **Right**, **Justify** | The alignment of the lines |
| **Line Spacing** | The distance between lines, in percent of the normal distance |
| **Character Spacing** | The spacing between letters, as a percentage |
| **Kerning** | Uses the font's own adjustments between letter pairs |
| **Horizontal**, **Vertical** | The direction in which the letters run |
| **Flow** | **Straight** or **Curve**. It appears when a text is selected |

The **Type** menu also has **Bold**, **Italic** and **Change Case** with **UPPERCASE**, **lowercase**, **Title Case** and **Sentence case**.

### Pick a font for the tool

- For a blade or a laser that cuts letters out, use a font with a clear, thick stroke. Thin strokes tear in vinyl and burn away in card.
- For a pen, a scoring tool or an engraving line, use **StencilCraft Single Line**. Its letters are single strokes, not outlines, so the tool draws each stroke once. It has the printable ASCII characters.

## Curve the text

1. Select a text with one line.
2. Choose **Type › Curve Text…**. In the **Text Style** panel, **Flow** changes to **Curve** and a **Diameter** field appears.
3. Type the diameter of the circle the text should follow. A smaller diameter bends the text more. A negative diameter bends the text downwards.

![The word Garden bent into an upward arc and selected on the page. The Text Style panel shows the font Liberation Sans, Style Regular, Size 72 pt, Left alignment, Line Spacing and Character Spacing at 100 percent, Kerning ticked, and Flow set to Curve with a Diameter field.](https://media.craft.wiki/stencilcraft/curved-lettering-b45c91fcf2ee.webp)

Choose **Straight** under **Flow** to make the line straight again.

To run text along the outline of a shape instead, select the text and the shape together and choose **Type › Type on a Path**. The command is available only when a text and at least one more shape are selected, and it works on one horizontal line of text. For text with several lines or with the **Vertical** direction, the command is refused with the message that text on a path works on one horizontal line.

## Prepare the text for cutting

Text stays editable in the `.stencilcraft` file, and exports contain the outlines of the letters. You do not have to convert it before exporting. Convert it only when you need to edit the outlines themselves.

| Command | Result |
| --- | --- |
| **Type › Create Outlines** | The text becomes plain paths. It can no longer be edited as text |
| **Type › Ungroup to Letters** | Each letter becomes its own text object in the same place, so you can move or delete single letters |

For a stencil, letters with closed openings need bridges. See [Add weed lines and bridges](/apps/stencilcraft/add-weed-lines-and-bridges/). Add the bridges last, because bridged lettering is no longer editable text.

A text needs the font it was set in. If you open the document on a computer that does not have the font, the outlines are still there and still cut, but the text cannot be edited until the font is installed. Use **Create Outlines** on a copy before you send a file to someone else.

## Related guides

- [Add weed lines and bridges](/apps/stencilcraft/add-weed-lines-and-bridges/)
- [Combine and offset shapes](/apps/stencilcraft/combine-and-offset-shapes/)
- [Create a rosette and decorative label](/apps/stencilcraft/create-geometric-and-label-artwork/), which uses text in a label
