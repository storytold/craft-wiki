---
title: Add fades and set clip gain
description: Fade a clip in or out, crossfade two clips, choose a fade shape, and change the level of one clip in SoundCraft.
sidebar:
  order: 11
type: guide
category: Edit and arrange
summary: Fade in, fade out, crossfade and level single clips.
cover: https://media.craft.wiki/soundcraft/fades-clip-gain-913164cc6d3b.webp
parent: workflows
---

A cut in the middle of a sound can click, and two takes edited together rarely sit at the same level. This guide shows how to fade the start or end of a clip, crossfade from one clip into the next, and raise or lower one clip without touching the track fader.

On a Mac, the shortcuts on this page use **⌘**. On Windows and Linux, use **Ctrl** in its place.

## Create a fade or a crossfade

Where the selection sits decides what kind of fade you get.

| The selection covers | Result |
| --- | --- |
| The start of a clip | A fade in, as long as the selection |
| The end of a clip | A fade out |
| The boundary between two clips | A crossfade from the first clip into the second |

1. Press **F7** for the **Selector** tool.
2. Drag a selection across the clip start, the clip end or the boundary between two clips.
3. Choose **Edit › Fades › Create...** (**⌘F**).
4. Choose a shape and click **OK**.

![The Fades dialog over the Edit window with five shapes, Linear, Equal Power, S-Curve, Exponential and Logarithmic, and Equal Power chosen. Behind it, a selection on the Bass track runs across the boundary between two clips](https://media.craft.wiki/soundcraft/fades-dialog-b9bf38600864.webp)

The dialog offers **Linear**, **Equal Power**, **S-Curve**, **Exponential** and **Logarithmic**. **Equal Power** is chosen when it opens.

If the selection touches none of these, SoundCraft makes no fade.

The fade is drawn on the clip as a curve. In the picture below, the first Bass clip fades in with an S-curve, and it crossfades into the next clip around bar 7.

![The Edit window zoomed in on bars 5 to 7. The first Bass clip is selected, starts with a curved fade in, shows -4.0 dB at its lower left, and ends in a crossfade drawn as two crossing curves into the next Bass clip](https://media.craft.wiki/soundcraft/fades-clip-gain-913164cc6d3b.webp)

## Fade from the insertion point

To fade without making a selection first, click inside a clip with the **Selector** tool to place the insertion point, then choose one of these:

- **Edit › Fades › Fade to Start** fades in from the start of the clip up to the insertion point.
- **Edit › Fades › Fade to End** fades out from the insertion point to the end of the clip.

## Remove a fade

Select across the fade and choose **Edit › Fades › Delete**.

## Set the gain of one clip

Clip gain sets the level of one clip, apart from the track fader. Use it to even out clips on the same track.

1. Select the clip. With the **Grabber** tool (**F8**), click it.
2. Press **Ctrl+Shift+Up** to make it louder, or **Ctrl+Shift+Down** to make it quieter.

A clip whose gain is not 0 dB shows the value at its lower left, such as **-4.0 dB** in the picture above.

The **Clip › Clip Gain** menu has two more commands:

- **Bypass** switches the clip gain of the selected clips off, without losing the value.
- **Render** writes the gain into the audio.

To see clip gain across a whole track, open the view menu in the track header, which reads **waveform** on an audio track, and choose **clip_gain**.

## Related guides

- [Edit clips on the timeline](/apps/soundcraft/edit-clips-on-the-timeline/): make the cuts that fades smooth over.
- [Automate volume, pan and plugins](/apps/soundcraft/automate-a-mix/): change level over time instead of per clip.
- [Workflows](/apps/soundcraft/workflows/#clip-gain-and-locks): clip locks, clip groups and copying clip gain.
