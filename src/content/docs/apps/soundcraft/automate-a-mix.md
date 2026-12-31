---
title: Automate volume, pan and plugins
description: Draw automation in SoundCraft so that a track's volume, pan, mute or a plugin setting changes during the song, and choose an automation mode.
sidebar:
  order: 15
type: guide
category: Mix
summary: Draw level, pan and plugin changes over time.
cover: https://media.craft.wiki/soundcraft/automation-volume-98cf69fb9e0b.webp
parent: workflows
---

Automation makes a control move by itself as the song plays. This guide shows how to display a track's automation in the **Edit** window, draw and move breakpoints, automate a plugin setting, and choose how a track treats its automation. The demo song has one automated track to look at: the volume of **Pad** rises into the verse and falls at the end.

On a Mac, the shortcuts on this page use **⌘** and **⌥**. On Windows and Linux, use **Ctrl** and **Alt** in their place.

## Show a track's automation

Each track header in the **Edit** window has two small menus. The upper one is the view menu. It reads **waveform** on an audio track and **notes** on a MIDI or instrument track. The lower one, which reads **read**, is the automation mode.

1. Click the view menu of the track.
2. Choose what to look at: **volume**, **pan** or **mute**.

The clips dim, and the automation is drawn over them as a line with a breakpoint at every change. To go back to the clips, choose **waveform** in the same menu on an audio track, or **notes** on a MIDI or instrument track.

## Draw and move breakpoints

1. Press **F10** for the **Pencil** tool.
2. Click on the lane to add a breakpoint. Higher is louder for **volume**.
3. Drag a breakpoint to move it, up or down for the value and left or right in time. The **Grabber** tool (**F8**) moves breakpoints too.
4. Press **⌘Z** to undo a breakpoint you did not want.

![The Edit window with the Pencil tool chosen. The Pad track shows its volume automation as a line with four breakpoints, rising to bar 5, staying level, dipping around bar 11 and rising again. The track's automation mode menu is open and lists off, read, touch, latch, touch/latch, write and trim, with read chosen](https://media.craft.wiki/soundcraft/automation-volume-98cf69fb9e0b.webp)

## Automate a plugin setting

A track with built-in plugins lists each of them at the bottom of its view menu.

1. Click the view menu of the track.
2. Point to the plugin, for example **Chorus** on the Pad track of the demo song, and choose one of its settings.
3. Draw breakpoints with the **Pencil** tool, as for volume.

## Choose an automation mode

The automation mode menu of a track decides what the track does with its automation.

| Mode | What the track does |
| --- | --- |
| **off** | Ignores its automation |
| **read** | Plays its automation. This is the mode a track starts in. |
| **touch**, **latch**, **touch/latch**, **write**, **trim** | Record the moves you make on the controls while the song plays |

Set a track back to **read** when you have finished recording moves, so that it plays them back.

In the **Mix** window, the same menu is the third one under **I/O**, where it reads **auto read**.

## Use the Automation window

Choose **Window › Automation** (**⌘4**) to open a small window with these parts:

- A row of mode buttons, **off** to **trim**, that set the automation mode of the selected tracks.
- **Enabled parameters**: checkboxes for **volume**, **pan**, **mute**, **send level**, **send pan**, **send mute** and **plugin**. All are checked to begin with.
- **Write to Current** and **Thin All** buttons.

## Tidy up automation

- **Edit › Automation › Thin** (**⌥⌘T**) removes breakpoints that barely change the line on the selected tracks. **Thin All** does the same for every track.
- **Edit › Clear Special** and **Edit › Copy Special** work on the automation under a selection. See [Copy and clear special](/apps/soundcraft/workflows/#copy-and-clear-special).

## Related guides

- [Mix with faders, pan and sends](/apps/soundcraft/mix-with-faders-and-sends/): set the levels that automation then changes.
- [Add effects with plugin inserts](/apps/soundcraft/add-effects-with-plugin-inserts/): add the plugins whose settings you automate.
- [Add fades and set clip gain](/apps/soundcraft/add-fades-and-clip-gain/): change the level of one clip instead.
