---
title: Link screens into a prototype
description: Set a flow starting point, add interactions with a trigger, an action and an animation, keep headers fixed while a screen scrolls, and present or export the prototype.
sidebar:
  order: 16
type: guide
category: Prototype and export
summary: Connect buttons to screens, choose transitions and present the flow.
cover: https://media.craft.wiki/figcraft/guide-prototype-interaction-db4ab5f5462e.webp
parent: workflows
---

A prototype turns a set of frames into something you can click through. This guide shows how to mark where a flow starts, connect layers to screens with interactions, set how a screen scrolls, and present the result. The **Mobile app** template on the home screen has four linked screens to try this on.

## Open the Prototype panel

Click **Prototype** at the top of the right panel, or press **Shift+E** to switch between **Design** and **Prototype**. While the panel is open, the canvas shows each interaction as a curve from its layer to its destination.

## Set a flow starting point

A flow starting point is the frame a presentation begins on. A file can have several, one for each flow you want to show.

1. Select a top-level frame, such as the first screen.
2. In the Prototype panel, click **+** next to **Flow starting point**.
3. Type a name for the flow, and a description if you want one.

With nothing selected, the panel lists every flow under **Flow starting points**, each with a button to present it. **Prototype settings** is below the list: choose a **Device** to show the prototype in, turn on **Responsive**, and set the **Background** color behind the device.

## Add an interaction

1. Select the layer people will click, such as a button.
2. Drag the round **+** handle on the layer's edge to the frame it should open. Or click **+** next to **Interactions** in the Prototype panel.
3. Click the interaction's row in the panel to open the **Interaction** window.
4. Choose a **Trigger**, an **Action** and its **Destination**.
5. Under **Animation**, choose a transition, an easing curve and a duration.

![The Mobile app template with the Prototype panel open. Green curves connect the screens. The Get started button on the Welcome screen is selected, and the Interaction window shows Trigger On click, Action Navigate to, Destination Explore, a Preserve scroll position checkbox, Add action, and an Animation of Dissolve with Ease out and 200ms above a curve preview](https://media.craft.wiki/figcraft/guide-prototype-interaction-db4ab5f5462e.webp)

| Trigger | When it runs |
| --- | --- |
| **On click** | A click or a tap on the layer. |
| **On drag** | A drag on the layer. |
| **While hovering**, **While pressing** | As long as the pointer is over the layer, or held down on it. |
| **Key/Gamepad** | A key, a key combination or a controller button. |
| **Mouse enter**, **Mouse leave**, **Mouse down**, **Mouse up** | The single pointer event. |
| **After delay** | A set time after the frame shows. |

| Action | What it does |
| --- | --- |
| **Navigate to** | Opens another frame. |
| **Change to** | Switches a component instance to another variant. |
| **Back** | Returns to the frame shown before. |
| **Scroll to** | Scrolls to a layer in the same frame. |
| **Open link** | Opens a web address. |
| **Open overlay**, **Swap overlay**, **Close overlay** | Shows a frame on top of the current one, replaces it or closes it. |
| **Set variable**, **Set variable mode** | Changes a variable's value, or the mode of a collection. |
| **Conditional** | Runs actions only if a condition holds, with **Else if** and **Else** branches. |

The action menu also has commands for video: play, pause, mute and skip.

**Add action** puts more than one action on the same trigger. **Preserve scroll position** keeps the destination scrolled to where the current frame is.

The transitions are **Instant**, **Dissolve**, **Smart animate**, **Move in**, **Move out**, **Push**, **Slide in** and **Slide out**.

To remove an interaction, click **−** on its row.

## Keep a header fixed while the screen scrolls

Select a layer or a frame, and use **Scroll behavior** in the Prototype panel.

| Setting | Choices | What it sets |
| --- | --- | --- |
| **Overflow** | **No scrolling**, **Horizontal**, **Vertical**, **Both directions** | Whether a frame's contents scroll when they are larger than the frame. |
| **Position** | **Scroll with parent**, **Fixed**, **Sticky** | Whether a layer moves with the scrolling contents, stays in place, or sticks to the top once it reaches it. |

For a tab bar that stays at the bottom of a long screen, set the screen frame's **Overflow** to **Vertical** and the tab bar's **Position** to **Fixed**.

## Present and share the prototype

- Click the play button at the top of the right panel, or press **Ctrl+Alt+Enter** (**⌥⌘Enter** on a Mac), to present the flow in the whole window.
- Press **Shift+Space** to open a preview over the canvas. It follows your edits while you work.
- **File › Export prototype as HTML** saves the prototype as an HTML file.

The keys for moving through a presentation are listed in [Workflows](/apps/figcraft/workflows/#make-a-prototype).

## Related

- [Workflows](/apps/figcraft/workflows/)
- [Create components and variants](/apps/figcraft/create-components-and-variants/)
- [Use styles and variables](/apps/figcraft/use-styles-and-variables/)
- [Export layers and frames](/apps/figcraft/export-layers-and-frames/)
