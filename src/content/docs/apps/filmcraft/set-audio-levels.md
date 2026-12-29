---
title: Set audio levels
description: Change a clip's volume with keys or the Audio Gain dialog, balance tracks in the Audio Track Mixer, read the meters, and lower music under speech with ducking.
sidebar:
  order: 15
type: guide
category: Color and sound
summary: Set clip and track volume, read the meters, and duck music under speech.
parent: workflows
---

This guide shows how to make a mix that is easy to listen to: set the level of single clips, balance whole tracks, check the result on the meters, and have FilmCraft lower the music whenever someone speaks. The **Audio** workspace (**Window › Workspaces › Audio**, **Alt+Shift+5**, or **Option+Shift+5** on a Mac) opens the panels used here.

## Read the meters first

The **Audio Meters** panel is at the right of the timeline. Play the sequence and watch it.

- The two bars show the left and right channel in dB. The scale runs from 0 at the top down to -57.
- Under the bars, **M**, **S** and **I** show momentary, short-term and integrated loudness in LUFS, and **TP** shows the true peak in dBTP.

Keep the bars below 0 dB. Sound that reaches 0 is clipped and distorts.

## Change one clip's volume

Each audio clip has a **Volume** line across it on the timeline. In the demo project the clips with picture sit at -8 dB and the music at -14 dB.

Select the clip, then use the keys:

| Key | Change |
| --- | --- |
| **]** | 1 dB louder |
| **[** | 1 dB quieter |
| **Shift+]** | 6 dB louder |
| **Shift+[** | 6 dB quieter |

To fade a clip's sound in or out over time, add keyframes to its volume line: see [Workflows](/apps/filmcraft/workflows/#audio).

## Set or normalize gain

**Audio Gain** changes the level of the selected clips by an exact amount, or works the amount out from their loudest peak.

1. Select one or more audio clips.
2. Choose **Clip › Audio Options › Audio Gain…** (**G**).
3. Pick one option and type a value in dB:

   | Option | What it does |
   | --- | --- |
   | **Set Gain to** | Sets the gain to the value |
   | **Adjust Gain by** | Adds the value to the gain the clip has now |
   | **Normalize Max Peak to** | Brings the loudest peak of the selection to the value |
   | **Normalize All Peaks to** | Brings the peak of each selected clip to the value |

4. Click **OK**.

**Peak Amplitude** at the bottom of the dialog shows the loudest peak of the selection, for example **-12.4 dB**, so you can tell how much room there is before 0 dB.

## Balance whole tracks

Open the **Audio Track Mixer** (**Window › Audio Track Mixer**, **Shift+6**). It has one strip for each audio track, named **Audio 1**, **Audio 2** and so on, and a strip for the **Mix**, which is everything together.

| Control | What it does |
| --- | --- |
| Fader | Sets the track's volume. The number under it shows the value in dB. |
| Pan knob | Moves the track toward the left or right speaker |
| **M** | Mutes the track |
| **S** | Solos the track, so that you hear only it |
| **R** | Enables the track for recording |
| Meter | Shows the track's level while the sequence plays |

The **M** and **S** buttons are also in each track's header on the timeline. A common setup is dialogue on **A1** and music on **A2**: set the clips so that speech is even, then use the **A2** fader to bring all the music up or down at once.

The **Audio Clip Mixer** (**Window › Audio Clip Mixer**, **Shift+9**) has faders for clips instead of tracks.

## Lower music under speech

Ducking lowers one kind of sound while another plays. FilmCraft needs to know what each clip is first.

1. Open **Essential Sound** (**Window › Essential Sound**). It is at the right in the **Audio** workspace.
2. Select the clips with speech on the timeline and click **Dialogue**.
3. Select the music clip and click **Music**.
4. With the music clip still selected, turn on the **Ducking** switch.
5. Under **Duck against**, leave the first icon, **Dialogue**, selected.
6. Set how the music should react:

   | Setting | What it does | Starts at |
   | --- | --- | --- |
   | **Sensitivity** | How easily the ducking is triggered | 6.0 |
   | **Reduce By** | How far the music drops | -15.0 dB |
   | **Fades** | How long the music takes to drop and come back | 800 ms |

7. Click **Generate Keyframes**.

FilmCraft writes keyframes on the music clip's volume line: the line drops where there is dialogue and rises again where there is none. If you change the edit afterward, click **Generate Keyframes** again. It replaces the clip's volume keyframes.

To take a clip's type away, select it and click **Clear Audio Type**. The other types are **SFX** and **Ambience**. A clip tagged **Music** also has a **Loudness** section with an **Auto-Match** button.

## Related guides

- [Correct color](/apps/filmcraft/correct-color/)
- [Export a video](/apps/filmcraft/export-video/)
- [Workflows](/apps/filmcraft/workflows/#record-a-voice-over): record a voice-over, and Text to Speech
