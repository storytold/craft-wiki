---
title: Mix with the mixer and effects
description: Route LoopCraft channels to mixer tracks, set level, pan and stereo width, add and order effects, send one track to another, and switch the mixer between its three layouts.
sidebar:
  order: 16
type: guide
category: Mix and export
summary: Balance tracks, add effects and send tracks to a shared effect.
cover: https://media.craft.wiki/loopcraft/mix-mixer-ac381798ece1.webp
parent: workflows
---

The **Mixer** balances the sounds of a project and holds their effects. This guide routes channels to mixer tracks, sets levels, adds effects to a track, and sends part of one track to another, for example to a shared reverb. It describes the Developer Build. On a Mac, use **⌘** in place of **Ctrl**.

## Open the mixer

Press **F9**. The first strip, **M**, is the master. The other strips are insert tracks, and a new project has twenty of them. The rack of effect slots at the right belongs to the selected track.

![The mixer in its wide layout while the First Light demo song plays: the master and twenty numbered tracks, named Kick, Snare/Clap, Hats, Bass, Chords, Lead, Arp and Space, with level meters moving on the tracks that play, the Lead track selected, and its effect rack at the right holding Delay and Reverb above empty slots](https://media.craft.wiki/loopcraft/mix-mixer-ac381798ece1.webp)

The button above the effect rack switches the strips between **Compact**, **Wide** and **Large**, which has taller meters. **+** beside it adds a mixer track after the selected one.

## Route a channel to a mixer track

A channel plays into the mixer track whose number shows in its row in the **Channel rack** (**F6**).

- Drag the number box up or down to pick a track. **—** is the master.
- Or right-click the channel's name and choose **Route to free mixer track**.

Several channels can share one track. In the demo song, the Clap and the Snare both play into track 2.

## Set level, pan and width

From top to bottom, a strip has these controls:

| Control | What it does |
|---|---|
| Number and name | Click to select the track. **Ctrl**+click toggles one track in the selection and **Shift**+click selects a range; the faders of selected tracks move together. Double-click to rename. Right-click for the track menu. |
| Light | Click to mute. Right-click to solo. **Ctrl**+click solos this track alone, and **Alt**+click solos it together with the tracks it is routed with. |
| First knob | Pan |
| Second knob | Stereo width. Clockwise narrows toward mono, counterclockwise widens up to 200%. Double-click for 100%. |
| Read-out | The highest peak since the last reset, in dB. Click it to reset. |
| Fader and meter | Drag to set the level. Hold **Alt** for fine changes. Double-click to reset. |

Play the loudest part of the song and watch the read-out of the master. If it goes above 0 dB, pull faders down or add a **Limiter** to the master.

## Add an effect

1. Click a track's name to select it.
2. Click an empty slot in the rack at the right. A list of effects opens.
3. Type in **Search effects…** to narrow the list, then click an effect. It lands in the slot.

![The right side of the mixer with the list of effects open from an empty slot: Paste and a Search effects… field at the top, then Reverb, Delay, Equalizer, Compressor, Filter, Distortion, Limiter, Chorus, Flanger, Phaser and more, with an arrow at the bottom for the rest of the list](https://media.craft.wiki/loopcraft/mix-effect-list-c5f36907c144.webp)

The list holds more than thirty effects, among them **Equalizer** and **Parametric EQ**, **Compressor** and **Multiband Compressor**, **Noise Gate**, **Limiter** and **Maximizer**, **Reverb** and **Convolution Reverb**, **Delay**, **Chorus**, **Flanger**, **Phaser**, **Distortion**, **Stereo Imager**, **Spectrum Analyser**, a loudness meter and a tuner.

## Work with a loaded slot

| Action | What it does |
|---|---|
| Click the slot | Opens the effect's window |
| Drag the slot up or down | Reorders the effects |
| Click the light at its left | Switches the effect off or on |
| Turn the knob at its right | Sets the mix: how much of the signal goes through the effect |
| Right-click the slot | Opens a menu with **Replace with**, **Presets**, **Move up**, **Move down**, a bypass switch, **Smart disable**, **Copy**, **Paste over** and **Delete** |

**Presets** in that menu lists the effect's factory presets. The order of the slots matters: an equalizer before a compressor changes what the compressor reacts to.

## Send a track to a shared effect

A send copies part of one track into another. Use it to share one reverb between several tracks.

1. Pick a free insert track, double-click its name and call it something like **Space**.
2. Add a **Reverb** to it.
3. Select the track you want to send from, for example **Lead**.
4. At the foot of the **Space** strip, drag the small knob up. This makes a send from the selected track and sets its level. Drag the knob down to zero to remove the send.

The line along the bottom of the mixer shows where the selected track goes. In the picture at the top of this page, **Lead** feeds the master and sends to **Space**.

Right-click that small knob for the other kinds of routing: an ordinary send, routing the selected track to this track only (a group bus), or a sidechain that keys an effect on this track without being heard.

## Use the track menu

Right-click a strip's name for the track menu. It renames and colors the track, routes the selected channels to it, copies its state to another track, reverses polarity, swaps left and right, sets the stereo width, renders the track to an audio file, moves the track, adds a track after it, saves or loads its state (a `.loopmix` file), resets it and deletes it.

## Automate the mix

Right-click a fader and choose **Create automation clip** to make the level change over the song. See [Automate a parameter](/apps/loopcraft/automate-a-parameter/).

## Related guides

- [Use the built-in instruments](/apps/loopcraft/use-instruments/)
- [Automate a parameter](/apps/loopcraft/automate-a-parameter/)
- [Export audio and stems](/apps/loopcraft/export-audio-and-stems/)
