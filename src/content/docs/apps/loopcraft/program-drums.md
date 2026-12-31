---
title: Program drums in the channel rack
description: Switch steps on and off in the LoopCraft channel rack, shape their velocity and timing in the graph editor, fill and rotate rows from the row menu, and make a closed hat cut off an open one.
sidebar:
  order: 10
type: guide
category: Make beats
summary: Build a drum pattern on the step grid and shape each hit.
cover: https://media.craft.wiki/loopcraft/program-drums-rack-64c043c1baf1.webp
parent: workflows
---

This guide builds a one-bar drum pattern in the **Channel rack**, the step sequencer of LoopCraft. You switch steps on, set how hard each one hits, use the row menu to fill and shift a row, set the pattern's length and make one channel silence another. It describes the Developer Build. On a Mac, use **⌘** in place of **Ctrl**.

## Switch steps on and off

1. Choose **File › New** (**Ctrl+N**). A new project has four drum channels: **Kick**, **Clap**, **Hat** and **Snare**.
2. Press **F6** if the **Channel rack** is not open.
3. Click a step to switch it on. Drag across steps to switch on a run of them.
4. Drag with the right mouse button to switch steps off.
5. Press **Space** to hear the pattern. While the transport button reads **PAT**, playback loops the selected pattern. Press **L** to switch between **PAT** and **SONG**.

A row has sixteen steps for a bar in 4/4. For a basic beat, switch on steps 1, 5, 9 and 13 of **Kick** and steps 5 and 13 of **Clap**.

![The channel rack of a new project: Kick, Clap, Hat and Snare rows with lit steps, the Hat channel selected, and under the rows the graph editor set to Velocity with a taller or shorter bar for each lit Hat step](https://media.craft.wiki/loopcraft/program-drums-rack-64c043c1baf1.webp)

## The controls of a row

Each row is one channel, which is one instrument. From left to right:

| Control | What it does |
|---|---|
| Light | Click to mute the channel. Right-click to solo it. |
| First knob | Pan |
| Second knob | Volume |
| Number box | The mixer track the channel plays into. Drag up or down, or turn the mouse wheel over it. Hold **Shift** as you drag for fine control. **—** is the master. |
| Name | Click to open the instrument's window. Drag up or down to move the row. Right-click for the row menu. |
| Thin bar | Click to select the channel. **Ctrl**+click adds a channel to the selection or takes it out. **Shift**+click selects up to that row. |
| Steps | The pattern of this channel |

A step is a short note on the channel's root key. A channel whose notes are longer, or on other keys, shows a small picture of its notes in place of the steps. Edit those notes in the [piano roll](/apps/loopcraft/write-melodies/).

## Set velocity, pan, pitch and timing per step

1. Click the thin bar beside a channel's name to select the channel.
2. Click the **Graph editor** button at the top right of the rack. A bar appears under each lit step.
3. Click in a bar, or drag across the bars, to set the value.
4. Use the box at the left of the bars to choose what they edit.

| Choice | What the bars set |
|---|---|
| **Velocity** | How hard each step hits |
| **Pan** | Where each step sits between left and right |
| **Pitch** | The step's pitch against the channel's root key |
| **Shift** | How late in the step the note plays |

Lower every second hat step, as in the picture above, to give a row of hats a pulse. The **Swing** knob in the header of the rack delays every second step of the whole pattern.

## Fill, rotate and copy a row

Right-click a channel's name for the row menu.

![The row menu of a channel, open over the rack, from Rename… and Color… at the top to Save state… and Load state… at the bottom](https://media.craft.wiki/loopcraft/program-drums-row-menu-00b82182cfa1.webp)

| Item | What it does |
|---|---|
| **Fill each 2 steps**, **Fill each 4 steps** | Switches on every second or every fourth step |
| **Rotate left**, **Rotate right** | Moves the steps round by one |
| **Randomize** | Replaces the steps with a random pattern |
| **Copy steps**, **Paste steps** | Carries the steps of one row to another |
| **Clear steps** | Removes the steps of the row |
| **Clear notes in this pattern** | Removes everything the channel plays in this pattern |
| **Piano roll** | Opens the channel's notes in the piano roll |
| **Route to free mixer track** | Gives the channel a mixer track that nothing else uses |
| **Move up**, **Move down**, **Clone**, **Delete** | Act on the channel |

The same menu renames and colors the row, files it into a group with **Move to group**, and saves or loads the channel's sound with **Save state…** and **Load state…** (a `.loopchan` file).

## Set the pattern length and add patterns

- The button beside the **Graph editor** button shows the pattern's length. Click it for the next of auto, 1, 2, 4 and 8 bars, or right-click it to choose. **Auto** follows the notes.
- Press **F4** (**Patterns › Find next empty**) to go to the next pattern without notes; LoopCraft makes one when there is none. Each pattern has its own steps for every channel.
- Click the pattern name in the toolbar to pick another pattern. In that list, drag a pattern to move it, or right-click it for more commands.
- **Patterns › Clone** (**Ctrl+B**) copies the selected pattern, which is a quick start for a variation or a fill.

## Make a closed hat cut off an open hat

Every instrument window has a **CHANNEL** bar with settings that every channel has, whatever its instrument. Cut groups are among them.

This needs two hat channels. A new project has only **Hat**, so open the demo song with **File › Demo songs › First Light**, which has a closed **Hat** and an **Open Hat** channel. In your own project, click **+** under the rows, add a second **Drum Synth** and set its **Drum** box to the open hat.

1. Click the name of the open hat channel to open its window, then click the **CHANNEL** bar.
2. Set **Cut by** to **1**.
3. Open the closed hat channel in the same way and set **Cut** to **1**.

A note of a channel with **Cut 1** now silences the channels with **Cut by 1**, so the closed hat chokes the ringing open hat.

![The demo song's rack with the Open Hat channel selected and its Drum Synth window open: a PRESETS bar, the Drum, Tune, Decay and Tone controls, and the open CHANNEL bar with Cut by set to 1 among its knobs](https://media.craft.wiki/loopcraft/program-drums-channel-settings-0c7b3a3025f7.webp)

The same bar holds **Max poly**, **Mono** and **Porta ms**, an arpeggiator (**Arp**, **Arp range**, **Arp rate**, **Arp gate**, **Arp repeat**), note echoes (**Echoes**, **Echo time**, **Echo feed**, **Echo pitch**, **Ping-pong**), **Swing mix**, **Shift ms**, **Length**, **Transpose**, **Fine**, **Vel > vol**, **Key low**, **Key high**, **Fixed vel** and **Bend range**.

## Add a drum channel

Click **+** under the rows and pick an instrument. **Drum Synth** makes one synthesised drum per channel, and the drum channels of a new project are Drum Synths. See [Use the built-in instruments](/apps/loopcraft/use-instruments/).

## Related guides

- [Write melodies in the piano roll](/apps/loopcraft/write-melodies/)
- [Use the built-in instruments](/apps/loopcraft/use-instruments/)
- [Arrange patterns in the playlist](/apps/loopcraft/arrange-patterns/)
