---
title: Write a MIDI part
description: Create an instrument track in SoundCraft, choose its instrument, make a MIDI clip, enter and edit notes in the MIDI Editor, and quantize or transpose them.
sidebar:
  order: 16
type: guide
category: MIDI and instruments
summary: Add an instrument track and write notes for it.
cover: https://media.craft.wiki/soundcraft/midi-editor-f44291f5dd02.webp
parent: workflows
---

This guide shows how to add an instrument track, choose the instrument that plays it, make a MIDI clip and write notes into it. The notes are entered by hand in the MIDI Editor.

On a Mac, the shortcuts on this page use **⌘** and **⌥**. On Windows and Linux, use **Ctrl** and **Alt** in their place.

## Add an instrument track

1. Choose **Track › New...** (**⇧⌘N**).
2. In the track type list, choose **Instrument Track**. Set the format, type a **Name**, and click **Create**.

The track starts with the **Subtractive Synth** as its instrument.

## Choose the instrument

1. Select the instrument track.
2. Open **Track › Instrument**. The name of the track's current instrument is at the top of the menu.
3. Open **Built-in** and choose **Subtractive Synth**, **Drum Synth** or **Sampler**. **CLAP** and **VST3** list instrument plugins installed on your computer, and **Search instruments...** finds one by name.
4. To shape the sound, choose **Track › Instrument › Edit Parameters...**. A window opens with a slider for each setting. For the Subtractive Synth these include the two oscillators, **Cutoff**, **Resonance** and the amp and filter envelopes.

![The Mix window with the Track menu open on Instrument. The submenu has a Search instruments field, the current instrument Subtractive Synth, Edit Parameters, and the Built-in, CLAP and VST3 submenus. A new instrument track called Arp is selected in the track list](https://media.craft.wiki/soundcraft/midi-instrument-menu-fbc7919e4150.webp)

## Make a MIDI clip

1. In the **Edit** window, press **F7** for the **Selector** tool and drag across the instrument track where the part should go.
2. Choose **Clip › New MIDI Clip**.

The clip is as long as the selection. With no range selected, it is one bar long.

## Enter and edit notes

1. Select the clip.
2. Choose **Window › MIDI Editor**, or click **MIDI EDITOR** at the bottom of the Edit window. The editor opens under the tracks, with a piano keyboard at the left, the notes as bars, and a **Velocity** lane below them.
3. Edit the notes. The line above the notes names the clip, counts its notes and the selected ones, and lists the gestures:

| To | Do this |
| --- | --- |
| Add a note | Click with the **Pencil** tool (**F10**) |
| Select or move a note | Click it or drag it |
| Move the selected notes | Press the arrow keys |
| Remove the selected notes | Press **Delete** |

![The Edit window with the MIDI Editor open under the tracks. It shows the Arp clip's 16 notes as an arpeggio that rises and falls twice, a piano keyboard at the left with C3 and C4 labeled, a Velocity lane with one bar per note, and the buttons Quantize, Vel +10, Vel −10 and Legato](https://media.craft.wiki/soundcraft/midi-editor-f44291f5dd02.webp)

Four buttons at the top right of the editor change the notes: **Quantize**, **Vel +10**, **Vel −10** and **Legato**.

## Quantize, transpose and change velocity

For more control, choose **Event › MIDI Operations › MIDI Operations Window**. It works on the selected MIDI clips, or on those under the selection.

1. Under **Operation**, choose **quantize**, **transpose**, **change velocity**, **flatten performance** or **restore performance**.
2. Set the options. For **quantize** these are the **Grid**, which starts on **1/16**, the **Strength %** and the **Swing %**.
3. Click **Apply**.

**Event › MIDI Operations** also has **Quantize...** (**⌥0**), **Transpose...** (**⌥T**), **Change Velocity...** and **Change Duration...** (**⌥P**) as single commands.

## More MIDI tools

[Work with MIDI](/apps/soundcraft/workflows/#work-with-midi) covers importing and exporting MIDI files and the Score Editor. The **MIDI Event List** and the on-screen **MIDI Keyboard** are under [Other windows](/apps/soundcraft/workflows/#other-windows).

## Related guides

- [Create and group tracks](/apps/soundcraft/create-and-group-tracks/): the other track types.
- [Add effects with plugin inserts](/apps/soundcraft/add-effects-with-plugin-inserts/): put effects on the instrument track.
- [Edit clips on the timeline](/apps/soundcraft/edit-clips-on-the-timeline/): move, duplicate and repeat MIDI clips like audio clips.
