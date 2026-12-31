---
title: Export audio and stems
description: Export a LoopCraft song, pattern or loop region as WAV, FLAC, MP3 or OGG, choose sample rate, bit depth, tail and normalisation, and write one file per mixer track, channel or playlist track.
sidebar:
  order: 17
type: guide
category: Mix and export
summary: Render the song to one audio file, or to a folder of stems.
cover: https://media.craft.wiki/loopcraft/export-dialog-7230200acc87.webp
parent: workflows
---

Exporting renders your project to audio files that play anywhere. This guide exports the whole song as one file, explains each option of the **Export** dialog, and writes stems: one file for each mixer track, channel or playlist track. It describes the Developer Build. On a Mac, use **⌘** in place of **Ctrl**.

## Export the song as one file

1. Save the project first with **Ctrl+S**.
2. Choose **File › Export › WAV file…** (**Ctrl+R**). The **Export** dialog opens.
3. Leave **Range** on **Full song** and **Files** on **One file**.
4. Click **Export…**, choose a folder and a name in the file dialog of your system, and confirm.

The other items of **File › Export** (**FLAC file…**, **MP3 file…**, **OGG file…**, **MIDI file…** and **All channels as WAV files…**) open the same dialog set up for that kind of file. You can still change the **Format** row afterwards.

The line at the bottom of the dialog gives the length of the export and an estimate of its size.

![The Export dialog set to WAV, Full song and Mixer tracks: rows of buttons for Format, Range, Files, Channels, Sample rate, Bit depth, Tail, Longest tail and Normalise, switches for Include master, Insert effects, Master effects and Markers, the line Length 0:30.5 + up to 4 s tail, up to 9.1 MB per file, and the Cancel and Export… buttons](https://media.craft.wiki/loopcraft/export-dialog-7230200acc87.webp)

## Choose the options

| Option | Choices | Notes |
|---|---|---|
| **Format** | **WAV**, **FLAC**, **MP3**, **OGG**, **MIDI** | WAV and FLAC are lossless: they store the rendered samples without lossy compression. MP3 and OGG are smaller, lossy copies. MIDI holds the notes, not the sound. |
| **Range** | **Full song**, **Pattern**, **Loop region** | **Pattern** exports the selected pattern. For **Loop region**, set the loop on the ruler of the playlist first. |
| **Files** | **One file**, **Mixer tracks**, **Channels**, **Playlist tracks** | The mix in one file, or a folder with a file per mixer track, channel or playlist track |
| **Channels** | **Stereo**, **Mono**, **Left only**, **Right only** | |
| **Sample rate** | **44.1 kHz**, **48 kHz**, **88.2 kHz**, **96 kHz** | |
| **Bit depth** | **16 bit**, **24 bit**, **32 bit float** | |
| **Dither** | on, off | A trace of noise that hides the rounding to 16 bits. Available at 16 bit. |
| **Tail** | **Cut at the end**, **Ring out**, **Wrap to the start** | What happens to sound past the end, such as a reverb: cut off, left to ring, or mixed into the start |
| **Longest tail** | **1 s**, **2 s**, **4 s**, **8 s**, **16 s** | The longest a ringing tail may last |
| **Normalise** | **Off**, **0 dB**, **-0.3 dB**, **-1 dB**, **-3 dB** | Brings the loudest peak of each file to this level |
| **Insert effects** | on, off | Off bypasses the effects on every mixer track except the master, for this export only |
| **Master effects** | on, off | Off bypasses the effects on the master |
| **Markers** | on, off | Writes the playlist's time markers into the WAV file as cue points |
| **As heard**, **One track** | on, off | For MIDI. **As heard** writes arpeggios, echoes, layers and swing as they play, not the notes as written. **One track** puts all channels in one track, for players that read only one. |

Use **Wrap to the start** when you export a loop: the tail of the last bar is mixed into the first, so the loop repeats without a gap in the sound.

## Export stems

Stems are separate files for the parts of a song, for mixing in another program or for sharing with someone else.

1. Choose **File › Export › WAV file…** (**Ctrl+R**).
2. In the **Files** row, choose how to split the song:

   | Choice | What you get |
   |---|---|
   | **Mixer tracks** | A file for each mixer track that makes sound, after its effects, pan and fader |
   | **Channels** | A file for each channel of the channel rack |
   | **Playlist tracks** | A file for each track of the playlist |

3. With **Mixer tracks**, leave **Include master** on to also get the full mix.
4. Click **Export…** and choose a folder.

The files are numbered and named after their track or channel. With **Mixer tracks**, the full mix is `00 Master.wav` and the track **Lead** on mixer track 6 becomes `06 Lead.wav`. Tracks that make no sound in the range are left out.

**File › Export › All channels as WAV files…** opens the dialog ready for a split export.

## Keep working while it renders

An audio export renders in the background, so you can go on working. A strip in the lower right corner of the window shows its progress with a **Cancel** button, and says when the export is done. A cancelled export writes nothing.

The export is the project as it was when the export started. Changes you make while it renders are not in the file.

## Export from the command line

`loopcraft-cli` renders without opening a window, which suits scripts:

```bash
loopcraft-cli render song.loopproj -o song.wav
loopcraft-cli render song.loopproj --stems stems/
```

The Linux nightly packages (`.deb`, `.rpm` and Arch) install the tool as `loopcraft-nightly-cli`, so use that name in place of `loopcraft-cli`. The Windows and macOS Developer Builds do not include it yet: [build it from source](/apps/loopcraft/install-update/#build-from-source) first. See [Use it with an AI assistant](/apps/loopcraft/workflows/#use-it-with-an-ai-assistant) for these notes and [Command-line workflows and scripts](/apps/loopcraft/workflows/#command-line-workflows-and-scripts) for the other commands.

## Other ways to make audio

- **Patterns › Render as audio clip** (**Ctrl+Alt+C**) renders the selected pattern and places it in the playlist as an audio clip. **Patterns › Render and replace** (**Ctrl+Alt+R**) also swaps the pattern's clips for the audio.
- In the track menu of the mixer, **Render to audio file** renders the song through one mixer track.

## Related guides

- [Mix with the mixer and effects](/apps/loopcraft/mix-with-effects/)
- [Arrange patterns in the playlist](/apps/loopcraft/arrange-patterns/)
- [Perform with clips and scenes](/apps/loopcraft/perform-live/)
