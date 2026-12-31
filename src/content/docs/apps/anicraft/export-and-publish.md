---
title: Export and publish your animation
description: Choose an export format in AniCraft, set frames, scale, looping and background in Publish Settings, and write several formats at once with Publish.
sidebar:
  order: 17
type: guide
category: Sound and export
summary: Pick a format, set its options in Publish Settings, and publish several at once.
cover: https://media.craft.wiki/anicraft/publish-settings-a47b375a8445.webp
parent: workflows
---

AniCraft exports your animation as pictures, animated images, video, a web page, a Lottie animation, a sprite sheet or a soundtrack. This guide shows how to choose a format, how to export one format quickly, and how to set options and write several formats at once with **Publish Settings**. Setting up ffmpeg for video is covered in [Troubleshooting](/apps/anicraft/troubleshooting/#video-export-fails-mp4--webm).

On macOS, use **⌘** for **Ctrl** in the shortcuts below.

## Choose a format

| Format | **File › Export** item | Good for |
|---|---|---|
| PNG image | **Export Frame as PNG…** | A still of the current frame |
| SVG image | **Export Frame as SVG…** | A still of the current frame as a vector drawing |
| PNG sequence | **Export PNG Sequence…** | One PNG per frame, for compositing and editing tools |
| SVG sequence | **Export SVG Sequence…** | One SVG per frame |
| Animated GIF | **Export Animated GIF…** | Short loops anywhere; 256 colours |
| Animated PNG | **Export Animated PNG…** | Full colour and real transparency |
| Animated WebP | **Export Animated WebP…** | Like animated PNG, lossless and usually smaller |
| Video | **Export Video…** | WebM or MP4, made by ffmpeg installed on your computer |
| Sprite sheet | **Export Sprite Sheet…** | Frames in a grid on one PNG plus a JSON frame map, for game engines |
| Lottie | **Export Lottie Animation…** | A JSON animation for websites and apps |
| HTML canvas | **Export HTML Canvas…** | One web page that plays the movie, with buttons and scripts |
| Audio | **Export Audio…** | The soundtrack as a WAV file |

The picture exports (PNG, sequences, GIF, animated PNG and WebP, video and sprite sheets) draw what the stage shows, including tweens, masks, filters, colour effects, text and the camera. SVG, Lottie and HTML canvas come close, and the status bar names what they could not write. Guide layers never export.

## Export one format

1. Choose the item from **File › Export**.
2. Pick where to save the file. For **Export PNG Sequence…** you pick a folder.
3. Read the status bar: it says where the file went and how large it is.

**File › Export** uses the usual settings: the whole movie, every scene in order, at 100 %, and the current frame for PNG and SVG stills. If the file is already there, AniCraft asks before it replaces it.

For video, end the file name in `.webm` for WebM (the default) or `.mp4` for MP4. The soundtrack is included.

## Set options in Publish Settings

To choose frames, scale, looping or a background, use **Publish Settings**. Your choices are saved in the document, and the window can stay open while you work.

1. Choose **File › Publish Settings…** (**Ctrl+Shift+F12**).
2. On the left, tick each format you want to publish.
3. Click a format's name to see its options on the right.
4. Set its **Output** name and options.

![The Publish Settings window. HTML canvas, Animated GIF and Audio are ticked in the Formats list. Animated GIF is selected, with Output set to {name}.gif, Frames 1 to 24, Scale 50 % giving 640 × 360, and Loop ticked. The bottom row says 3 formats on, next to the Publish button](https://media.craft.wiki/anicraft/publish-settings-a47b375a8445.webp)

| Format | Options |
|---|---|
| HTML canvas | **Page title**, **Include sounds**, **Scale to the browser window** |
| Animated GIF | **Frames**, **Scale**, **Loop** |
| Animated PNG, Animated WebP | **Frames**, **Scale**, **Playback** (**Loop forever** or a number of plays), **Stage colour as background** |
| Video | **Frames**, **Scale**, **Include sound** |
| Lottie | **Frames**, **Stage colour as background** |
| Sprite sheet | **Frames**, **Scale**, **Columns**, **Padding**, **Stage colour as background** |
| PNG sequence | **Frames**, **Scale**, **Stage colour as background** |
| PNG image | **Frame** (or **Playhead**), **Scale**, **Stage colour as background** |
| SVG image | **Frame** (or **Playhead**) |
| Audio | **Frames**, **Sample rate** (22,050 to 96,000 Hz), **Bit depth** (16-bit, 24-bit or 32-bit float) |

**Frames** is **All** (every frame of every scene, in order) or a range you set. Frame numbers count through the whole movie, scene after scene. PNG images and sequences can be scaled up to 800 %.

Turn off **Stage colour as background** for real transparency where the stage has nothing. Animated PNG, animated WebP and sprite sheets are transparent unless you turn it on.

## Name the outputs

Output names are relative to the folder your document is saved in. `{name}` stands for the document's name and is the only placeholder.

| Format | Default output name |
|---|---|
| HTML canvas | `{name}.html` |
| Animated GIF | `{name}.gif` |
| Animated PNG | `{name}_animated.png` |
| Animated WebP | `{name}.webp` |
| Video | `{name}.webm` |
| Lottie | `{name}.json` |
| Sprite sheet | `{name}_sheet.png` |
| PNG sequence | `{name}_frames` (a folder) |
| PNG image | `{name}.png` |
| SVG image | `{name}.svg` |
| Audio | `{name}.wav` |

- You can put outputs in folders below the document's folder, for example `web/{name}.html`.
- A name cannot point outside the document's folder, and two formats cannot write the same file.
- A name without an extension gets the format's extension.
- Each name is checked as you type, and the full path shows below it. **Default** puts a format's usual name back.

## Publish

1. Choose **File › Publish** (**Shift+F12**), or click **Publish** at the bottom of **Publish Settings**.
2. If the document has never been saved, AniCraft asks you to save it first, because the files go beside it.
3. If an output is already there, AniCraft asks once before it replaces it.
4. The formats publish in the background. A window shows each format's progress, with **Cancel**.
5. When it finishes, the publish report lists what each format wrote, what it skipped or left out and why, or why it failed.

One failing format does not stop the others.

## Save your settings as a preset

1. Type a name next to **Preset** and click **Save Preset**. Saving under an existing name updates that preset.
2. To apply a preset, choose it from the **Preset** menu. **Default** turns the HTML page on and every other format off.
3. **Delete Preset** asks first, because deleting a preset cannot be undone.

Presets are kept in your preferences, not in the document, so you can apply them to any document.

## Limits in this release

- WebP export is lossless only.
- `{name}` is the only placeholder, and outputs cannot go outside the document's folder.
- Lottie cannot carry bitmaps, bitmap fills or sound.

## Related guides

- [Add sound to an animation](/apps/anicraft/add-sound-to-an-animation/): what goes into the soundtrack.
- [Pan and zoom with the camera](/apps/anicraft/pan-and-zoom-with-the-camera/): exports see through the camera.
- [AI agents](/apps/anicraft/ai-agents/): run exports without the window.
