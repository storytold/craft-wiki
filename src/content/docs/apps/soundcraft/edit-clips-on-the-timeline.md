---
title: Edit clips on the timeline
description: Select a range, split clips, move and trim them, and duplicate, repeat or mute a section in SoundCraft's Edit window.
sidebar:
  order: 10
type: guide
category: Edit and arrange
summary: Split, move, trim, duplicate and mute clips.
cover: https://media.craft.wiki/soundcraft/edit-clips-separate-ca0b71b8c248.webp
parent: workflows
---

This guide shows how to cut a section out of a clip and rearrange it: select a range, separate the clip there, then move, trim, duplicate, repeat or mute the pieces. It uses the demo song, so you can follow along without your own audio. To open it, choose **File › New**, select **Start from the demo session**, and press **Create**.

On a Mac, the shortcuts on this page use **⌘** and **⌥**. On Windows and Linux, use **Ctrl** and **Alt** in their place.

## Pick a mode and a tool

Two choices at the top left of the **Edit** window decide how every edit behaves. [Workflows](/apps/soundcraft/workflows/#edit-audio) lists all the modes and tools. For this guide you need these:

| Key | Choice | Use it to |
| --- | --- | --- |
| **F4** | **Grid** mode | Make selections and moves snap to the grid, so cuts land on the beat |
| **F2** | **Slip** mode | Move and cut freely, anywhere |
| **F7** | **Selector** tool | Drag across a track to select a range |
| **F8** | **Grabber** tool | Drag a clip to move it |
| **F6** | **Trim** tool | Drag the edge of a clip to shorten or lengthen it |

The demo song's grid is a sixteenth note.

## Separate a clip

1. Press **F4** for **Grid** mode and **F7** for the **Selector** tool.
2. Drag across the part of a track you want to cut out. The counter in the top bar shows the **Start**, **End** and **Length** of the selection.
3. Choose **Edit › Separate › At Selection** (**⌘E**).

SoundCraft cuts the clips on that track at both ends of the selection. The part between the cuts becomes a clip of its own, and the **Clips** list on the right gains an entry for it. An end of the selection that already sits on a clip boundary needs no cut.

![The Edit window in Grid mode with the Selector tool. On the Bass track, the two bars from bar 7 to bar 9 are selected and form a clip of their own between two other Bass clips, and the counter shows Start 7|1|000 and End 9|1|000](https://media.craft.wiki/soundcraft/edit-clips-separate-ca0b71b8c248.webp)

To join the pieces again, select across the cut and choose **Edit › Heal Separation** (**⌘H**). **⌘Z** undoes any edit.

## Move and trim clips

- **Move**: press **F8** for the **Grabber** tool and drag a clip left or right. In **Grid** mode it moves in grid steps. In **Slip** mode it moves freely.
- **Trim by hand**: press **F6** for the **Trim** tool and drag the start or the end of a clip. Trimming hides audio. It does not delete it, so you can drag the edge back out later.
- **Trim to a selection**: select the part you want to keep and choose **Edit › Trim › To Selection** (**⌘T**).
- **Restore a trimmed clip**: choose **Edit › Trim › To File Boundaries** to open a clip back out to the full length of its audio.

## Duplicate or repeat a section

Both commands work on the selection, so they suit a selected clip as well as a range.

1. Select the clip or range.
2. Choose **Edit › Duplicate** (**⌘D**) to put one copy directly after the selection. The copy replaces whatever was in that place on the track.
3. For several copies in a row, choose **Edit › Repeat...** (**⌥R**), enter how many **times**, and click **OK**.

![The Repeat dialog over the Edit window, with a field that reads 2.0 times and Cancel and OK buttons, while a two-bar Bass clip is selected](https://media.craft.wiki/soundcraft/edit-clips-repeat-4b248f2e4de0.webp)

## Mute a clip

Select the clip and choose **Edit › Mute** (**⌘M**). The clip stays in place but makes no sound. Choose the command again to unmute it. Use this to try an arrangement without a part before you delete anything.

## Related guides

- [Add fades and set clip gain](/apps/soundcraft/add-fades-and-clip-gain/): smooth the cuts you just made.
- [Create and group tracks](/apps/soundcraft/create-and-group-tracks/): edit several tracks as one.
- [Workflows](/apps/soundcraft/workflows/#edit-audio): every edit mode, tool and Edit menu command.
