---
title: Automate a parameter
description: Make a fader, knob or the tempo change over the course of a LoopCraft song with an automation clip, shape its curve in the playlist and the automation editor, add an LFO and record your moves.
sidebar:
  order: 14
type: guide
category: Arrange and perform
summary: Draw a curve that moves a fader or knob as the song plays.
cover: https://media.craft.wiki/loopcraft/automate-editor-f6919375a589.webp
parent: workflows
---

An automation clip holds a curve, and a parameter follows that curve while the clip plays. This guide makes a clip for a mixer fader, shapes the curve in the playlist and in the automation editor, sets its range and LFO, and records moves as you make them. It describes the Developer Build.

## Make an automation clip

1. Right-click the control you want to automate.
2. Choose **Create automation clip**.

![The mixer in its wide layout with the Lead track selected and the right-click menu of its fader open, showing Create automation clip, Link to controller… and Reset this track](https://media.craft.wiki/loopcraft/automate-fader-menu-3087439347d0.webp)

Controls you can automate this way include a mixer track's fader, the volume and pan knobs of a channel in the rack, and the knobs of an instrument or effect window. For the tempo, right-click the tempo display in the toolbar.

Two more ways:

- Move a control, then choose **Add › Automation for last tweaked parameter**. **Tools › Last tweaked** shows which parameter that is.
- **Link to controller…** in the same right-click menu links the control to a knob or slider of a MIDI controller instead.

The new clip is named after its parameter, for example **Lead volume**. LoopCraft places it on a playlist track and lists it under the patterns at the left of the **Playlist**, from where you can place it again. Where no automation clip plays, the parameter stays where you set it.

## Shape the curve in the playlist

Press **F5** to open the **Playlist**. With the **Draw** tool:

1. Click the clip to add a point.
2. Drag a point to move it.
3. Drag the handle in the middle of a stretch to bend the line between two points.
4. Right-click a point for its menu.

![The playlist of the demo song with an automation clip named Lead volume on a taller track under the pattern clips: a line with diamond points and round bend handles that rises until bar 9, stays level until bar 13 and falls to the end of the song](https://media.craft.wiki/loopcraft/automate-clip-06c63fb407d9.webp)

Turn on **STEP** in the playlist's tool strip to draw in steps: drag across the clip to write a point on each grid line you cross. Hold **Shift** to keep the previous level until each crossing.

To give a track more room for a curve, click **…** in its header and choose a larger **Height**.

## Edit the curve at full size

Click the small triangle at the top right of the clip and choose **Edit curve…**. The **Automation editor** opens with the curve at full size, and the scale at its left reads in the units of the parameter, such as dB for a fader.

![The Automation editor for the Lead volume clip: Draw, Line, Select, Snap and Slide buttons above a five-point curve with a dB scale at the left and bar numbers along the top, and Simplify, Flip vertically, Flip horizontally, Copy, Paste, Delete, Scale levels and LFO… buttons below](https://media.craft.wiki/loopcraft/automate-editor-f6919375a589.webp)

| Control | What it does |
|---|---|
| **Draw** | Click to add a point, drag a point to move it, drag on empty space to write points along the way |
| **Line** | Drag to lay a straight line in place of what was under it |
| **Select** | Drag a box around points, then drag a selected point to move them all |
| **Snap** | Points land on the grid of the snap setting |
| **Slide** | A dragged point takes the later points along |
| **Simplify** | Drops the points that a straight line between their neighbours already covers. The box beside **Delete** sets how far off the curve a dropped point may be. |
| **Flip vertically**, **Flip horizontally** | Turns the curve upside down, or back to front |
| **Copy**, **Paste** | **Paste** adds the copied points after the end of the curve |
| **Scale levels** | Makes the swings of the curve larger or smaller |
| **LFO…** | Opens the clip's output range and LFO |

Right-click a point for its menu:

| Item | What it does |
|---|---|
| **Mode** | The shape of the stretch after the point |
| **Reset tension** | Straightens a stretch you have bent |
| **Type in value…** | Sets the point's level by typing it |
| **Copy value**, **Paste value** | Carries one point's level to another |
| **Delete** | Removes the point |

## Set the range and add an LFO

Click the clip's triangle and choose **Properties and LFO…**, or click **LFO…** in the editor.

| Control | What it does |
|---|---|
| **Min**, **Max** | The output at the bottom and at the top of the curve, in the parameter's units |
| LFO light | Switches the LFO on or off |
| Shape box | The LFO's wave shape, **Sine** at first |
| **Sync** | Times the LFO by the song's beats |
| **Multiply** | The LFO takes away from the curve instead of swinging about it |
| **Rate**, **Depth**, **Phase** | The length of one cycle, how far the LFO swings, and where in its cycle it starts |

The preview at the top of the dialog shows the drawn curve with the LFO applied.

## Record your moves

1. Turn on **Options › Record automation**.
2. Click **Record** in the transport, then press **Space** to play the song.
3. Move a fader or a knob while the song plays.
4. Press **Space** to stop.

The move is written as a curve for that parameter.

## Reuse, copy and remove automation

- Every clip of a curve plays that one curve, so an edit shows in all of them. To change one placement alone, open its menu and choose **Make unique**.
- **Merge selected clips** in the same menu joins selected automation clips of one parameter that follow each other.
- **Mute** in the clip's menu switches one clip off without deleting it.
- Performance mode does not launch automation clips. See [Perform with clips and scenes](/apps/loopcraft/perform-live/).

## Related guides

- [Arrange patterns in the playlist](/apps/loopcraft/arrange-patterns/)
- [Mix with the mixer and effects](/apps/loopcraft/mix-with-effects/)
- [Use the built-in instruments](/apps/loopcraft/use-instruments/)
