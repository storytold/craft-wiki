---
title: Write melodies in the piano roll
description: Draw, move and resize notes in the LoopCraft piano roll, highlight a scale and snap to it, stamp chords, edit velocity in the event lane, and tidy notes with the Tools menu.
sidebar:
  order: 11
type: guide
category: Make beats
summary: Draw notes, stay in key, stamp chords and tidy the timing.
cover: https://media.craft.wiki/loopcraft/write-melodies-piano-roll-54bf8efa0142.webp
parent: workflows
---

The **Piano roll** edits the notes of one channel in one pattern. This guide covers drawing and editing notes, highlighting a scale so you stay in key, stamping chords, setting velocity under the grid, and the note tools. It describes the Developer Build. On a Mac, use **⌘** in place of **Ctrl**.

## Open the piano roll

1. Select a pattern: click the pattern name in the toolbar and pick one.
2. Select a channel in the **Channel rack** (**F6**) by clicking the thin bar beside its name.
3. Press **F7**, or right-click the channel's name and choose **Piano roll**.

The title bar names the channel, for example **Piano roll – Lead**. To edit another channel without leaving, pick it in the channel box above the grid.

![The piano roll showing the Lead pattern of the First Light demo song: tool buttons and the Slide, Porta, snap, channel, root and scale boxes above the grid, the keys at the left, green notes labeled with their pitch on rows tinted for A minor, and velocity stems in the lane underneath](https://media.craft.wiki/loopcraft/write-melodies-piano-roll-54bf8efa0142.webp)

## Draw and edit notes

The six buttons at the top left choose the tool.

| Tool | What it does |
|---|---|
| **Draw** | Click to add a note. Drag a note to move it, or drag its right edge to resize it. |
| **Paint** | Drag to lay down a run of notes on the snap grid |
| **Delete** | Click or drag over notes to remove them |
| **Mute** | Click a note to silence it or bring it back |
| **Select** | Drag a box around notes, or click one to pick it |
| **Slice** | Click a note to cut it in two, or drag up or down across notes to cut them all |

- Notes land on the grid set by the snap box above the grid. **Main** follows the toolbar's snap. Pick another entry to give the piano roll a grid of its own.
- **Ctrl+D** duplicates notes. **Ctrl+Z** undoes the last edit.
- Drag along the ruler to select a stretch of time. The note tools then act on the notes inside it.

## Stay in key with a scale

1. Pick the key in the root box (**C** at first).
2. Pick a scale in the box beside it, for example **Minor**. The notes of the scale light up on the keys and across the rows.
3. Turn on **Snap**, beside the scale box, so the notes you draw and move land on the highlighted scale.

To move notes that are already off the scale, open **Tools** and choose the **Limit to** item, which names the highlighted scale (for example **Limit to A minor**).

**Ghosts** shows the notes of the pattern's other channels faintly behind the grid, so you can write against the chords or the bass. While **Lock** is on, ghost notes cannot be grabbed. With **Lock** off, a click on a ghost note switches to its channel.

## Stamp chords

1. Open the **Stamp** box and choose a chord: **Major**, **Minor**, **Dim**, **Aug**, **Sus2**, **Sus4**, **Maj7**, **Min7**, **Dom7**, **Power** or **Octave**.
2. With the **Draw** tool, click in the grid. The whole chord is laid down from the key you click.
3. Choose **Stamp: Off** to draw single notes again.

**Scale run** in the same list lays a run up the highlighted scale from the key you click.

## Set velocity in the event lane

The strip under the grid shows one stem for each note. Drag a stem up or down to change the value. The button at the left of the strip chooses what the stems edit: **Velocity**, **Pan**, **Fine pitch**, **Filter cutoff**, **Resonance** or **Release**. The same button offers **LFO…** and **Scale levels…**, which shape the values across many notes.

## Fix timing and shape phrases with Tools

The **Tools** button opens the note tools. They act on the selected notes. With no notes selected they use the time selection, and with neither they change every note of the channel in this pattern.

![The Tools menu open over the piano roll, listing Export score as MIDI…, Quantize, Legato, Chop, Glue, Chord, Flip, Limit to A minor, then Quantize…, Staccato…, Arpeggiate…, Strum…, Chop…, Claw machine…, Flam…, Thin out…, Randomize…, Humanize…, Scale levels… and LFO…](https://media.craft.wiki/loopcraft/write-melodies-tools-menu-cee57cdde392.webp)

| Item | What it does |
|---|---|
| **Quantize** (**Ctrl+Q**) | Moves note starts onto the grid |
| **Legato** (**Ctrl+L**) | Stretches each note to the next |
| **Chop** (**Ctrl+U**) | Cuts long notes into repeated short ones |
| **Glue** | Joins touching notes of one key |
| **Chord** | Builds a chord on each note |
| **Flip** | Mirrors the notes in time or in pitch |
| **Quantize…**, **Staccato…**, **Arpeggiate…**, **Strum…**, **Chop…**, **Thin out…**, **Randomize…** (**Alt+R**), **Humanize…** | The same kind of tool with a dialog for its settings |
| **Mute or unmute**, **Slide on or off**, **Portamento on or off** | Switches for the notes |
| **Export score as MIDI…** | Saves this channel's notes in this pattern as a MIDI file |

Further down, the menu has **Transpose**, a fixed length, fine pitch, the note properties and the selection commands.

## Slide and portamento notes

Turn on **Slide** or **Porta** above the grid before you draw. Only one of them is on at a time.

- A **slide** note starts no sound of its own. It glides the notes sounding under it to its pitch.
- A **portamento** note glides in from the note played before it. The glide takes the channel's **Porta ms** time, which is in the **CHANNEL** bar of the instrument window.

## Related guides

- [Program drums in the channel rack](/apps/loopcraft/program-drums/)
- [Use the built-in instruments](/apps/loopcraft/use-instruments/)
- [Arrange patterns in the playlist](/apps/loopcraft/arrange-patterns/)
