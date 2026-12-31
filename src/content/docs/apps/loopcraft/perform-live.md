---
title: Perform with clips and scenes
description: Use LoopCraft's performance mode to launch playlist clips as pads, fire whole columns as scenes, choose launch quantisation and launch modes, and record the performance back into the playlist.
sidebar:
  order: 15
type: guide
category: Arrange and perform
summary: Launch playlist clips like pads and record what you play.
cover: https://media.craft.wiki/loopcraft/perform-window-67495f93e72a.webp
parent: workflows
---

Performance mode turns the clips of the **Playlist** into pads that you launch live and in time. This guide prepares a song, launches clips and scenes, sets how launches are timed, and records the result. It describes the Developer Build, where performance mode is still new: read [What it does not do yet](#what-it-does-not-do-yet) first.

## Start performance mode

There are two ways in, both in the **Tools** menu:

| Command | What it does |
|---|---|
| **Tools › Macros › Prepare for performance mode** | Gets the song ready and opens performance mode: every clip is set to loop, and every clip's start moves to the nearest bar line. The changes to the clips are one undo step. |
| **Tools › Performance mode** | Opens performance mode with the song as it is. Choose it again, or close the window, to leave. |

To try it, open a demo song with **File › Demo songs › First Light** and choose **Tools › Macros › Prepare for performance mode**.

While you perform, the song itself does not play. The transport runs from the first bar line after the end of the song, and you hear only what you launch. Leaving performance mode stops every track and the transport.

## Read the Performance window

![The Performance window over the playlist of the First Light demo song: Stop all, Launch: 1 bar, Record and MIDI pads: off at the top, scene buttons labeled by bar above the columns, and rows for Drums, Bass, Chords, Lead and Arp whose colored pads read Loop. The Drums, Bass and Chords pads of the Bar 5 column are outlined because they are playing](https://media.craft.wiki/loopcraft/perform-window-67495f93e72a.webp)

- **Rows** are the playlist tracks that hold clips.
- **Columns** are the places in the song where clips start. Each column is labeled with its bar.
- Each **pad** is one clip, in the color of its pattern, with its launch mode written under its name. A place with no clip has no pad.

## Launch clips and scenes

1. Click a pad. The clip waits for the next line of the launch quantisation, then plays in time with everything else. If the transport is stopped, the launch starts it.
2. Click another pad in the same row. The track switches to that clip at the next line.
3. Click a button above a column to launch a **scene**: every clip that starts at that bar, on every track, together.
4. Click the square button at the left of a row to stop that track at the next line. **Stop all** stops every track.

A pad that plays is outlined, and the ring on it goes round with the clip.

## Choose when launches happen

The **Launch** box sets the launch quantisation: the line that a launch, a stop or a scene waits for. It starts at **1 bar**, and the list has five settings, from launching at once to waiting for a line every four bars. Use a shorter setting for fills and a longer one for changes of section.

## Choose a launch mode for a pad

Right-click a pad and choose its launch mode:

| Mode | What the clip does |
|---|---|
| **Loop** | Repeats until you stop it. This is the mode pads start in. |
| **Retrigger** | Repeats until you stop it, and starts over when you launch it again |
| **Trigger** | Plays once to its end |
| **Gate** | Plays while you hold its pad, and stops when you let go |

The launch modes and the quantisation belong to the session. They are not saved with the project.

## Record the performance

1. Click **Record** in the Performance window.
2. Launch clips and scenes.
3. Click **Record** again, or leave performance mode, to end the take.

What you launched is written into the playlist where it played, as one undo step. Because the performance runs after the end of the song, the take lands after the song too. Move the new clips where you want them, or keep the song and the take side by side. See [Arrange patterns in the playlist](/apps/loopcraft/arrange-patterns/).

## Launch pads from a MIDI controller

Pick a MIDI channel in the **MIDI pads** box, which starts at **off**. Notes on that channel then launch pads instead of playing an instrument: from C3 (note 36) on, eight notes to a track.

## What it does not do yet

- Automation clips are not launched. Performing plays pattern clips and audio clips only.
- From a MIDI controller, only the first eight columns of a track can be reached.
- Launch modes, the quantisation and what is playing are not saved with the project.

## Related guides

- [Arrange patterns in the playlist](/apps/loopcraft/arrange-patterns/)
- [Automate a parameter](/apps/loopcraft/automate-a-parameter/)
- [Export audio and stems](/apps/loopcraft/export-audio-and-stems/)
