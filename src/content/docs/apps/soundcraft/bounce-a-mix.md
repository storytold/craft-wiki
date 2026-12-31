---
title: Bounce a mix
description: Render a SoundCraft session, or a selected part of it, to a WAV, AIFF or FLAC file, choose the bit depth, and read the peak and loudness of the result.
sidebar:
  order: 17
type: guide
category: Export
summary: Render the mix or a section of it to an audio file.
cover: https://media.craft.wiki/soundcraft/bounce-dialog-92b5a736a5d0.webp
parent: workflows
---

Bouncing renders what you hear, with every plugin, send and automation move, into one audio file. This guide shows how to choose what gets bounced, set the file options, and check the level of the result. It also shows how to bounce from the command line.

On a Mac, the shortcuts on this page use **⌘** and **⌥**. On Windows and Linux, use **Ctrl** and **Alt** in their place.

## Choose what to bounce

SoundCraft bounces the edit selection. When nothing is selected, it bounces the whole session.

- **The whole song**: click once in the timeline with the **Selector** tool (**F7**), so that no range is selected.
- **A section**: drag across the bars you want with the **Selector** tool. The counter in the top bar shows the **Start**, **End** and **Length** of the selection.

## Bounce the mix

1. Choose **File › Bounce Mix...** (**⌥⌘B**).
2. In **File**, type where to save the file and what to call it, or click **Browse...** to choose a place.
3. Choose the **Format**: **WAV**, **AIFF** or **FLAC**.
4. Choose the **Bit Depth**. It starts on **24-bit**.
5. Turn on the options you need (see the table below).
6. Click **Bounce**.

![The Bounce Mix dialog over the Edit window, where bars 5 to 13 are selected. It has a File field with a file name ending in .wav and a Browse button, a Format menu on WAV, a Bit Depth menu on 24-bit, unchecked Normalize to -0.1 dBFS and Dither (TPDF) options, a note that it bounces the edit selection or the whole session when nothing is selected, and Cancel and Bounce buttons](https://media.craft.wiki/soundcraft/bounce-dialog-92b5a736a5d0.webp)

| Option | What it does |
| --- | --- |
| **Format** | **WAV** and **AIFF** are uncompressed. **FLAC** is smaller and loses no quality. |
| **Bit Depth** | **24-bit** suits most uses. Choose 16-bit for CD-quality files. |
| **Normalize to -0.1 dBFS** | Raises or lowers the whole file so that its loudest peak sits just below full scale |
| **Dither (TPDF)** | Adds very quiet noise that hides the rounding errors of a lower bit depth. It applies to 16-bit and 24-bit files. |

:::note
The **Format** menu in SoundCraft 0.21 lists more entries than these three, including MP4, MPEG audio, AC-3 and Ogg. This release writes only WAV, AIFF and FLAC files, so choose one of those ([#648](https://github.com/storytold/soundcraft/issues/648)).
:::

## Check the result

When the bounce is done, SoundCraft reports the file's peak level in dB and its loudness in LUFS. A peak close to 0 dB means the mix is near clipping. Lower the master fader, or bounce again with **Normalize to -0.1 dBFS**.

A long bounce shows its progress in **Window › Task Manager**.

## Bounce one track

**Track › Commit...** renders the selected track, plugins included, to a new audio track in the session, instead of a file. See [Manage tracks](/apps/soundcraft/workflows/#manage-tracks).

## Bounce from the command line

`soundcraft-cli` bounces a session without opening a window. This bounces the demo song:

```sh
soundcraft-cli run --demo --bounce mix.wav
```

Add `--start` and `--end`, in seconds, to bounce only part of it. The command prints the length of the file, its peak level and its loudness. `soundcraft-cli run --help` lists every option, and [AI agents](/apps/soundcraft/ai-agents/) explains how to get the tool.

## Related guides

- [Mix with faders, pan and sends](/apps/soundcraft/mix-with-faders-and-sends/): balance the mix before you bounce it.
- [Automate volume, pan and plugins](/apps/soundcraft/automate-a-mix/): fades and level rides that end up in the bounce.
- [Getting started](/apps/soundcraft/getting-started/#6-bounce-your-mix): the short version.
