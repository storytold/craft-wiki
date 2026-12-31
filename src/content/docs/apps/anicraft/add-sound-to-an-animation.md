---
title: Add sound to an animation
description: Import a WAV, Ogg Vorbis or MP3 sound into AniCraft, put it on a keyframe, choose how it syncs and repeats, fade it with the envelope editor, and set layer volume.
sidebar:
  order: 16
type: guide
category: Sound and export
summary: Import a sound, sync it to the timeline, and shape its volume.
cover: https://media.craft.wiki/anicraft/sound-envelope-78a7c2700c6b.webp
parent: workflows
---

AniCraft reads WAV, Ogg Vorbis and MP3 sound files and plays them from keyframes on the timeline. This guide shows how to bring a sound in, choose how it syncs with the frames, fade or pan it with an effect or your own volume envelope, and set the volume of a layer.

On macOS, use **⌘** for **Ctrl**.

## Import a sound

| Command | Result |
|---|---|
| **File › Import › Import to Stage…** (**Ctrl+R**) | Puts the sound on a new layer, named after the file, starting at the playhead. The layer's frames run as long as the sound. |
| **File › Import › Import to Library…** | Only adds the sound to the **Library**. |

You can also drag a sound file from your file manager onto the stage, onto a layer's frame in the timeline, or onto the **Library**.

Sounds are saved inside the document as they were imported. The timeline draws each sound's waveform over its frames, so you can line up keyframes with beats and syllables.

![A layer named anicraft-beat is at the top of the timeline with a speaker icon, and its span shows the waveform of four beats. The Library lists anicraft-beat.wav, and the status bar says the 2.00 s sound is on a new layer from frame 1](https://media.craft.wiki/anicraft/sound-22b125fc9aae.webp)

To put a Library sound on the timeline, select it in the **Library** and drag it onto the stage, or use **Place on Timeline**. It goes on the active layer's keyframe. Selecting a sound in the Library shows its waveform with a play button.

## Set how the sound plays

A sound belongs to a keyframe. Select the keyframe and use the **Sound** rows in **Properties**.

| Row | What it sets |
|---|---|
| **Sound** | Which Library sound plays, or **None** to take it off |
| **Sync** | How the sound follows the timeline (see the next table) |
| **Repeat** | A number of plays in a row, or **Loop** to play again and again |
| **Effect** | A fade or pan |

Below the rows you see the sound's length, sample rate, channels and format.

| Sync | What it does |
|---|---|
| **Event** | Plays in full from this keyframe, independent of the timeline. Good for clicks and hits. |
| **Start** | Like **Event**, but does not start again if the sound is already playing. |
| **Stop** | Stops this sound. |
| **Stream** | Tied to the frames: plays over this span and follows the playhead. Use it for dialogue and lip sync. |

A looping **Event** sound plays to the end of the movie. A looping **Stream** sound plays to the end of its span.

## Fade or pan the sound

The **Effect** menu has these presets: **None**, **Left channel**, **Right channel**, **Fade left to right**, **Fade right to left**, **Fade in** and **Fade out**. Each is shaped over the time the sound is heard. The waveform on the timeline follows the effect, so a fade-out shows as a shrinking wave.

For your own volume curve:

1. Click **Edit…** next to **Effect**, or choose **Custom** from the menu. The **Edit Envelope** window opens with a waveform and a volume line for each channel.
2. Click a channel to add a volume point. A sound can have up to 16 points.
3. Drag a point to move it, or right-click it to delete it. You can also select a point and type its time and its **Left** and **Right** levels below the waveforms.
4. Click the play button to hear the sound with its envelope.

![The Edit Envelope window for anicraft-beat.wav. The left and right channels each show a waveform with a volume line through four points, the Effect menu shows Custom, and the row below shows Point 2 of 4 at 0.400 s with Left 100 % and Right 25 %](https://media.craft.wiki/anicraft/sound-envelope-78a7c2700c6b.webp)

**Seconds** and **Frames** switch the time scale, and **−**, **+** and **Fit** zoom the waveform. Editing a preset turns it into **Custom**.

## Set layer volume and mute

A layer that holds sounds has a **Volume** (0 to 100 %) and **Mute** in **Properties**, and a speaker toggle in its timeline row. The volume applies to the layer's sounds and to sounds inside the symbols on it. A muted layer is silent while you work and in every export.

The speaker and slider in the timeline header are different: they set how loud you hear the movie while you work, are kept in your preferences, and never change an export. **Control › Mute Sounds** does the same as clicking that speaker.

## Hear the result

- Press **Enter** to play the movie with its sound. Press **Enter** again to stop all sound.
- Drag the playhead to scrub. You hear a short slice of the **Stream** sounds under it. **Control › Audio Scrubbing** turns this off.
- **Control › Test Movie** (**Ctrl+Enter**) plays the sounds too, including those inside symbols.

If the computer has no sound device, playback carries on silently and the status bar says so.

## Get the sound out

- **File › Export › Export Audio…** writes the soundtrack as a WAV file.
- **File › Export › Export Video…** includes the soundtrack.
- **File › Export › Export HTML Canvas…** writes a page that plays the sounds with their envelopes and volumes.
- Lottie animations carry no sound.

## Related guides

- [Export and publish your animation](/apps/anicraft/export-and-publish/): all export formats and their options.
- [The Timeline](/apps/anicraft/the-timeline/): frames, the playhead and playback.
- [Troubleshooting](/apps/anicraft/troubleshooting/): set up ffmpeg for video export.
