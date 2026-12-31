---
title: Create and group tracks
description: Add audio, aux, instrument and other tracks in SoundCraft with the New Tracks dialog, and tie tracks together in an edit and mix group.
sidebar:
  order: 12
type: guide
category: Edit and arrange
summary: Add tracks of any type and group them.
cover: https://media.craft.wiki/soundcraft/tracks-new-dialog-7097b7242cd2.webp
parent: workflows
---

This guide shows how to add tracks to a session, what each track type is for, and how to group tracks so that one move changes all of them. The pictures use the demo song.

On a Mac, the shortcuts on this page use **⌘** and **⌥**. On Windows and Linux, use **Ctrl** and **Alt** in their place.

## Add tracks

1. Choose **Track › New...** (**⇧⌘N**).
2. Fill in the row from left to right: how many tracks, the channel format (it starts on **Mono**), the track type, the timebase (it starts on **Samples**), and a **Name**.
3. To create different kinds of track in one go, click **+** at the end of the row to add another row. **−** removes a row.
4. Click **Create**.

![The New Tracks dialog with one row that reads Create 1 new Mono Audio Track in Samples, a Name field, and minus and plus buttons. The track type list is open and shows Audio Track, Aux Input, Master Fader, MIDI Track, Instrument Track, VCA Master, Routing Folder Track and Video Track](https://media.craft.wiki/soundcraft/tracks-new-dialog-7097b7242cd2.webp)

## Choose a track type

| Type | What it is for |
| --- | --- |
| **Audio Track** | Recorded or imported audio clips |
| **Aux Input** | Audio that arrives from a bus, such as a shared reverb fed by sends |
| **Master Fader** | The level of the main output |
| **MIDI Track** | MIDI notes with no sound of its own |
| **Instrument Track** | MIDI notes played by an instrument on the same track |
| **VCA Master** | One fader that controls the level of the tracks assigned to it |
| **Routing Folder Track** | A folder that holds other tracks |
| **Video Track** | A movie shown along the timeline |

The demo song has five audio tracks, two instrument tracks, an aux input called **Verb** and a master fader.

A new instrument track starts with the **Subtractive Synth**. [Write a MIDI part](/apps/soundcraft/write-a-midi-part/) shows how to change it.

## Group tracks

Tracks in a group act together. With the demo song's drums in a group, dragging the **Kick** fader moves the **Snare** and **Hats** faders by the same amount.

1. Select the tracks you want in the group. You can also pick them in the dialog in step 5.
2. Choose **Track › Group...** (**⌘G**).
3. Type a **Name**.
4. Leave **Edit group** on to group the tracks for editing, and **Mix group** on to group them for mixing. Turn one off if you want only the other.
5. Under **Tracks**, check or uncheck tracks to change who is in the group. The tracks you selected are already checked.
6. Click **OK**.

![The Create Group dialog over the Edit window, with the Name Group 1, Edit group and Mix group both checked, and a Tracks list in which Kick, Snare and Hats are checked and Bass, Pad and Keys are not](https://media.craft.wiki/soundcraft/tracks-group-dialog-9428a8349496.webp)

The group appears under **GROUPS** in the **Tracks and Groups** panel at the left, with a letter beside its name. In the **Mix** window, each member shows the group's name in the menu above its pan control. Tracks outside a group show **no group** there.

## Organize tracks

- **Track › Duplicate...** (**⌥⇧D**) copies the selected tracks.
- **Track › Move to New Folder...** (**⌥⇧⌘N**) puts the selected tracks in a new folder track.
- **Track › Delete** removes the selected tracks.
- **Track › Make Inactive** switches a track off without deleting it.

Playlists, splitting a track into mono, and **Commit...** are described under [Manage tracks](/apps/soundcraft/workflows/#manage-tracks).

## Related guides

- [Mix with faders, pan and sends](/apps/soundcraft/mix-with-faders-and-sends/): balance the tracks you made.
- [Write a MIDI part](/apps/soundcraft/write-a-midi-part/): use an instrument track.
- [Edit clips on the timeline](/apps/soundcraft/edit-clips-on-the-timeline/): arrange what is on the tracks.
