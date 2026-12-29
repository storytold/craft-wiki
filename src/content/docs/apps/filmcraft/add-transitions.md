---
title: Add transitions
description: Put a dissolve or another transition on a cut or on the end of a clip, change its length and alignment, and remove it.
sidebar:
  order: 12
type: guide
category: Timeline editing
summary: Dissolve between shots, fade a clip in or out, and adjust the transition.
parent: workflows
---

This guide shows how to add a transition between two clips or at one end of a clip, set how long it lasts and where it sits on the cut, and take it off again. It uses the **Effects** workspace (**Window › Workspaces › Effects**, **Alt+Shift+4**, or **Option+Shift+4** on a Mac), which puts the **Effects** panel beside the **Program** monitor and **Effect Controls** at the top left.

## Find a transition

1. Open the **Effects** panel (**Window › Effects**, **Shift+7**).
2. Open the **Video Transitions** folder. It has these folders: **Animation**, **Dissolve**, **Grunge & Distort**, **Immersive Video**, **Lights & Blurs**, **Slide**, **Smart Tools**, **Text**, **Transformers** and **Wipe**.
3. Open a folder, or type a name in **Search effects**.

The **Dissolve** folder holds the ones you will use most:

| Transition | Use it for |
| --- | --- |
| **Cross Dissolve** | Blending one shot into the next |
| **Dip to Black** | Fading out to black and back in, or fading a clip in or out |
| **Dip to White** | The same through white |
| **Dip to Color** | The same through a color |
| **Additive Dissolve**, **Blur Dissolve**, **Film Dissolve**, **Luma Fade** | Other ways to blend two shots |

Audio transitions are in **Audio Transitions › Crossfade**.

## Add a transition with the mouse

- **Between two clips**: drag the transition from the **Effects** panel onto the cut between them. It appears as a hatched block across the cut.
- **At the start or end of one clip**: drag it onto that end of the clip. Use this to fade a clip in or out, for example a title on **V2**.

## Add the default transition with the keyboard

1. Move the playhead to the cut. **Up** and **Down** jump to the previous and next edit point.
2. Press one of these:

| Command | Shortcut | What it adds |
| --- | --- | --- |
| **Sequence › Apply Video Transition** | **Ctrl+D**, or **⌘D** on a Mac | A **Cross Dissolve** on the picture |
| **Sequence › Apply Audio Transition** | **Ctrl+Shift+D**, or **⇧⌘D** on a Mac | A crossfade on the sound |
| **Sequence › Apply Default Transitions to Selection** | **Shift+D** | The default transitions on the selected clips |

## Change the length

There are three ways:

- **Drag** either end of the transition on the timeline.
- **Double-click** the transition. In **Set Transition Duration**, type a **Duration** as timecode, such as `00:00:01:06`, and click **OK**.
- **Select** the transition and change **Duration** in **Effect Controls**.

## Change where it sits on the cut

Click the transition to select it. **Effect Controls** shows its name, such as **Main Edit · Cross Dissolve**, and these settings:

| Setting | What it does |
| --- | --- |
| **Duration** | The length of the transition |
| **Alignment** | **Center at Cut** puts half on each clip. **Start at Cut** begins the transition at the cut. **End at Cut** finishes it at the cut. |
| **Reverse** | Plays the transition the other way round |
| **Reset** | Puts the settings back |

The right side of **Effect Controls** has a small timeline with the outgoing clip above, the incoming clip below and the transition between them, so you can see how much of each clip the transition covers.

## Remove a transition

Click the transition to select it and press **Delete**. The clips and the cut stay as they were.

## Related guides

- [Cut and trim clips](/apps/filmcraft/cut-and-trim-clips/)
- [Add titles and text](/apps/filmcraft/add-titles/)
- [Workflows](/apps/filmcraft/workflows/#effects-transitions-and-keyframes): effects and keyframes
