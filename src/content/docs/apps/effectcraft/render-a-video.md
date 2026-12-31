---
title: Render a video
description: Queue a composition in EffectCraft's Render Queue, set the part to render, pick render settings and an output module, keep transparency, and render several versions in one go.
sidebar:
  order: 17
type: guide
category: Effects and output
summary: Queue a composition, choose the format and file, and render it.
cover: https://media.craft.wiki/effectcraft/render-queue-items-8a36c215604f.webp
parent: workflows
---

Rendering turns a composition into a video file, an image sequence or an audio file. This guide queues a composition, limits the render to part of it, chooses the quality and the format, and renders two versions: an H.264 file to share, and one with transparency to use in an edit. The list of formats and file types is in [Workflows](/apps/effectcraft/workflows/#formats).

On a Mac, use **⌘** in place of **Ctrl**, and **Option** in place of **Alt**.

## Queue the composition

1. Open the composition, or select it in the Project panel.
2. Choose **Composition › Add to Render Queue** (**Ctrl+M**). The same command is at **File › Export › Add to Render Queue**.
3. Open the Render Queue with **Window › Render Queue** (**Ctrl+Alt+0**). It is a tab beside the Timeline.

Each item in the queue is one render of one composition. Queue the same composition again to render it a second way.

Click the arrow at the left of an item to twirl it open. The line beside **Render Settings** sums up what will be rendered: the frame size, the frame rate, the start and end times and the number of frames.

![The Render Queue with two items for the Launch Title composition, both twirled open. Item 1 has the status Done, a start time and a render time of 3.5 s, with Best Settings, the output module H.264 - Match Render Settings and an .mp4 file name beside Output To. Item 2 is checked and Queued, with a Custom output module and a .mov file name. Each item shows 1920×1080, 30.000 fps, 0.00s to 1.00s and 30 frames](https://media.craft.wiki/effectcraft/render-queue-items-8a36c215604f.webp)

## Render only part of the composition

A new item renders the composition's work area, the bar above the layer bars in the Timeline. The work area starts as the whole composition.

1. In the Timeline, drag the ends of the work area bar to the part you want.
2. Check the item in the Render Queue: its summary shows the new start, end and frame count. In the picture above, the work area is the first second, so each item is 30 frames.

**Composition › Trim Comp to Work Area** (**Ctrl+Shift+X**) shortens the composition itself to the work area.

## Choose the render settings

Click the menu beside **Render Settings**. The top of the menu has ready-made sets, and below them each setting can be changed on its own.

| Part of the menu | Choices |
| --- | --- |
| Sets | **Best Settings** (the default), **Draft Settings**, **DV Settings**, **Multi-Machine Settings**, **Current Settings**, and **Make Template...** to save your own |
| **Quality** | **Best** or **Draft** |
| **Resolution** | **Full**, **Half**, **Third** or **Quarter** |
| **Proxy Use** | **Current Settings**, **Use All Proxies**, **Use Comp Proxies Only** or **Use No Proxies** |
| **Effects** | **Current Settings**, **All On** or **All Off** |
| **Solo Switches**, **Guide Layers** | **Current Settings** or **All Off** |
| **Color Depth** | **Current Settings**, or **8**, **16** or **32 bits per channel** |
| **Frame Blending**, **Motion Blur** | **Current Settings**, **On for Checked Layers** or **Off for All Layers** |

For a quick test, pick **Quality: Draft** and **Resolution: Half** or **Quarter**. Go back to **Best Settings** for the final render.

## Choose the format and the file

1. Click the menu beside **Output Module**.
2. Pick a ready-made module from the top of the menu, or a **Format:** entry lower down.
3. Click the file name beside **Output To** to choose the folder and the file name.

The default is **H.264 - Match Render Settings - 15 Mbps**, which writes an .mp4 file.

| Ready-made module | Use it for |
| --- | --- |
| **H.264 - Match Render Settings - 5 Mbps**, **15 Mbps** or **40 Mbps** | Sharing and uploading. A higher number is a bigger, better-looking file. |
| **High Quality**, **Lossless** | A copy with less or no compression, to keep or to edit with. |
| **High Quality with Alpha**, **Lossless with Alpha**, **WebM with Alpha** | Video that keeps transparency. |
| **PNG Sequence**, **JPEG Sequence** | One image per frame. |
| **PNG Sequence with Alpha**, **TIFF Sequence with Alpha**, **OpenEXR Sequence with Alpha** | One image per frame, with transparency. |
| **Alpha Only** | The alpha channel alone. |
| **Animated GIF**, **WebM (VP9 + Opus)** | The web. |
| **WAV 48kHz**, **AIFF 48kHz** | Sound only. |

Below the **Format:** entries, the menu has **Channels** and, for formats that use one, **Bitrate**. Once you change a setting by hand, the menu shows **Custom**. **Make Template...** saves the current settings as a module of your own.

### Keep transparency

A video with transparency can be laid over other footage in an editor. Use one of the **with Alpha** modules. A layer that fills the frame, such as a background solid, makes every pixel opaque, so turn off its **Video** switch in the Timeline before you render the transparent version. To get both versions from one queue, uncheck the transparent item's **Render** box and render the opaque item first. Then hide the background, check the transparent item and render again. H.264, HEVC and AV1 cannot store transparency.

## Render

1. Check the **Render** box of each item you want. An unchecked item shows **Unqueued** and is skipped.
2. Check **Notify** if you want a notification when the queue is finished.
3. Click **Render** at the top right of the panel.

The line under **Current Render** shows progress. When an item is finished, its **Status** changes from **Queued** to **Done**, **Started** shows when it began and **Render Time** how long it took. The bottom of the panel counts the finished items and the total time.

A finished item is unchecked, so clicking **Render** again renders only what is still queued. To render an item again, check its **Render** box.

The **Log** menu of an item sets how much is written to a text log beside the output file. It starts at **Errors Only**.

## Related

- [Create a composition and add layers](/apps/effectcraft/create-a-composition/)
- [Apply and adjust effects](/apps/effectcraft/apply-effects/)
- [Workflows](/apps/effectcraft/workflows/#render): formats, Lottie export, saving a still frame, and rendering from the command line.
- [Troubleshooting](/apps/effectcraft/troubleshooting/)
