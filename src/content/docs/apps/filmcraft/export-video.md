---
title: Export a video
description: Choose a preset, a range and a file name on the Export tab, read the summary before you start, follow the export's progress, and line up several exports in the queue.
sidebar:
  order: 16
type: guide
category: Export
summary: Pick a preset and a range, check the summary, and export or queue.
parent: workflows
---

This guide walks through the **Export** tab from top to bottom: where the file goes, which preset to pick, how much of the sequence to export, and what happens after you click **Export**. The formats themselves are listed in [Workflows](/apps/filmcraft/workflows/#export).

## Open the Export tab

1. On the **Edit** tab, open the sequence you want to export so that its timeline is in front.
2. Click the **Export** tab, or choose **File › Export › Export** (**Ctrl+M**, or **⌘M** on a Mac).

The tab has three columns. The left one lists **Destinations** and the **Queue**. The middle one has the settings for the **Media File**. The right one has a preview, the **Range** and the **Summary**.

## Name the file and pick a preset

1. Type a **File Name**. It starts as the sequence's name. FilmCraft adds the extension for the format.
2. Beside **Location**, click **…** to choose the folder, or type its path.
3. Pick a **Preset**. **More presets…** opens the full list.

| Group | Presets | Use them for |
| --- | --- | --- |
| **Match Source** | **Adaptive High Bitrate**, **Adaptive Medium Bitrate**, **Adaptive Low Bitrate** | An H.264 file with the sequence's own frame size and frame rate. **Adaptive High Bitrate** is the preset the tab starts on. |
| **Web & Social** | **High Quality 1080p HD**, **High Quality 2160p 4K**, presets for video sites, and vertical 1080×1920 presets | Uploading to a video site |
| **Broadcast** | **Apple ProRes 422**, **Apple ProRes 4444** and others | Handing the video on for more editing or finishing |
| **Image Sequence** | **PNG Sequence**, **TIFF Sequence**, **JPEG Sequence** and others | One image file per frame |
| **Animated GIF** | **Animated GIF 640×360** | An animated GIF, which has no sound |
| **Audio Only** | **Waveform Audio**, **AIFF**, **AAC Audio**, **MP3** and **FLAC** presets | The sound without the picture |

A preset sets the **Format** and the settings below it. You can still change any setting afterward.

## Adjust the settings

The settings are in sections that open and close: **Video**, **Audio**, **Multiplexer**, **Captions**, **Effects** and **Metadata**. For an H.264 file, the ones you are most likely to change are these:

| Section | Setting | Notes |
| --- | --- | --- |
| **Video** | **Frame Size** and **Frame Rate** | **Match Source** is checked to start with |
| **Video** | **Bitrate Encoding** | **VBR, 1 pass** to start with |
| **Video** | **Target Bitrate** | Adaptive to start with. Click **Set** for a fixed bitrate. A higher bitrate gives better quality and a larger file. |
| **Video** | **Hardware Encoding** | **Use the hardware encoder when available**. Off to start with. |
| **Audio** | **Export Audio** | Uncheck it for a file without sound |
| **Audio** | **Audio Format**, **Sample Rate**, **Channels**, **Audio Bitrate** | **AAC**, **48000 Hz**, **Stereo** and **320 kbps** to start with |

## Choose how much to export

Under the preview, **Range** sets the part of the sequence that is exported. The length of the range is shown beside it in frames and seconds.

| Range | What is exported |
| --- | --- |
| **Entire Source** | The whole sequence |
| **Source In/Out** | From the sequence's In point to its Out point. Mark them with **I** and **O** on the timeline. |
| **Work Area** | The sequence's work area |
| **Custom** | A range that you set on the Export tab |

Drag the bar under the preview, or use the buttons below it, to check frames before you export.

## Check the summary

Read the **Summary** before you start. It is quicker than finding a mistake after a long export.

- **Output**: the full path and name of the file, then its format and video and audio settings.
- **Source**: the sequence's frame size, frame rate and sample rate.
- **Range**: what is exported and how long it is.
- **Estimated file size**: under the summary.

## Export, and follow the progress

Click **Export**. The export runs in the background. The right end of the status bar shows the percentage done and the time left, with a small button that cancels the export. You can go back to the **Edit** tab while it runs.

## Queue several exports

To export more than one file, such as a full-quality master and a smaller copy:

1. Set up the first export and click **Send to Queue** instead of **Export**. The export appears under **Queue** at the left.
2. Change the **File Name**, the preset or the range, and click **Send to Queue** again.
3. Click **Start Queue**.

Each item in the queue has buttons to move it up or down, cancel it and remove it. **Stop** stops the queue, and **Clear Finished** removes the items that are done.

## Export quickly from the Edit tab

The **Quick Export** button is among the buttons at the top right of the window. It opens a small panel with a **File Name**, the folder, and a list of presets. Pick a preset and click **Export**.

## Related guides

- [Set audio levels](/apps/filmcraft/set-audio-levels/)
- [Correct color](/apps/filmcraft/correct-color/)
- [Workflows](/apps/filmcraft/workflows/#move-timelines-to-and-from-other-editors): send a timeline to another editor
