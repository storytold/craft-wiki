---
title: Mix with faders, pan and sends
description: Balance levels in SoundCraft's Mix window, pan, solo and mute tracks, and send several tracks to one shared effect on an aux input.
sidebar:
  order: 13
type: guide
category: Mix
summary: Set levels and pan, and feed a shared reverb with sends.
cover: https://media.craft.wiki/soundcraft/mix-send-window-d3bb13d41a95.webp
parent: workflows
---

This guide walks through a channel strip in the **Mix** window, then shows how to send several tracks to one shared effect. The demo song already has that setup: an aux input called **Verb** with a plate reverb, fed by sends on the Snare, Pad, Keys and Lead tracks.

On a Mac, the shortcuts on this page use **⌘**. On Windows and Linux, use **Ctrl** in its place.

## Open the Mix window

Press **⌘=** to switch between the **Edit** and **Mix** windows. Each track is one vertical channel strip, in the same order as the tracks in the Edit window. **View › Narrow Mix** makes the strips narrower when a session has many tracks.

## Read a channel strip

From top to bottom, a strip has these parts:

| Part | What it does |
| --- | --- |
| **INSERTS A-E** | Five slots for plugins. See [Add effects with plugin inserts](/apps/soundcraft/add-effects-with-plugin-inserts/). |
| **SENDS A-E** | Five slots, **a** to **e**, that each send a copy of the track to a bus |
| **I/O** | The track's input, its output, and its automation mode, which starts on **auto read** |
| Group menu | The group the track belongs to, or **no group** |
| Pan | One knob on a mono track, and a left and a right knob on a stereo track. The value is shown below it. |
| **I** and the record button | Input monitoring and record enable |
| **S** and **M** | Solo and mute |
| Fader and meter | The track's level. The value in dB is shown below the fader. |
| Type and name | **audio**, **inst**, **aux** or **master**, and the track's name |

## Set levels and pan

1. Drag a fader up or down to set the track's level.
2. Drag a pan knob up to move the track to the right, or down to move it to the left.
3. Click **S** to hear only that track, and **M** to silence it. Click again to switch them off.

If the track is in a mix group, its fader moves the other members too. See [Create and group tracks](/apps/soundcraft/create-and-group-tracks/#group-tracks).

## Send a track to a shared effect

A send copies part of a track's signal to a bus. An aux input that listens to that bus carries the effect, so several tracks can share one reverb.

1. On the track's strip, click an empty slot under **SENDS A-E**.
2. In the menu, choose the bus. In the demo song, choose **Verb**. With many buses, type in **Search buses...** to find one.
3. The send's window opens. A new send starts at **-inf**, which is silent. Drag the fader in the window up until you hear enough of the effect.
4. Close the window with the **×** in its title bar.

![The Mix window with the send window titled Kick · Send A open over the first strips. It names the bus Verb and has PRE and M buttons, a pan knob and a fader at -14.0. The Kick strip now shows Verb in send slot a, and the Groups list shows a group called Drums](https://media.craft.wiki/soundcraft/mix-send-window-d3bb13d41a95.webp)

The send window has these controls:

- **PRE** takes the signal before the track's fader, so the send level no longer follows the fader.
- **M** mutes the send.
- The knob pans the send.
- The fader sets the send level, shown below it in dB.

To open the window again later, click the small level bar at the right end of the used slot. To change the bus or delete the send, click the name in the slot and choose another bus or **Remove send**.

## Make a new effect bus

1. Click an empty send slot and choose **new bus...**. SoundCraft creates a bus, such as **Bus 2**, points the send at it and opens the send's window.
2. The new send starts at **-inf**, so nothing reaches the bus yet. Drag the fader in the send's window up, then close the window.
3. Choose **Track › New...**, pick **Aux Input**, and click **Create**.
4. On the new aux strip, click the first menu under **I/O**, which reads **no input**, and choose the bus under **Bus**.
5. Add the effect to one of the aux input's insert slots.
6. Send more tracks to the same bus from their own send slots, and raise each send's fader in the same way.

You hear a bus only through a track that takes it as its input.

## Related guides

- [Add effects with plugin inserts](/apps/soundcraft/add-effects-with-plugin-inserts/): put a reverb or delay on the aux input.
- [Automate volume, pan and plugins](/apps/soundcraft/automate-a-mix/): make level and pan change during the song.
- [Bounce a mix](/apps/soundcraft/bounce-a-mix/): save the finished mix as an audio file.
