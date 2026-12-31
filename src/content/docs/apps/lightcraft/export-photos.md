---
title: Export photos
description: Export edited photos from LightCraft as JPEG or another format, with the size, sharpening, metadata, file names and destination you choose, and save the choices as an export preset.
sidebar:
  order: 17
type: guide
category: Export
summary: Choose format, size, metadata, names and destination, and save them as a preset.
cover: https://media.craft.wiki/lightcraft/export-window-b11a2703cb21.webp
parent: workflows
---

This guide shows how to get finished pictures out of LightCraft. Your edits live in the library, and the original files stay as they were, so an export is how you make a file with the edits in it. You will select photos, pick a format and size, decide what metadata to include, choose where the files go, and save the setup for next time.

## Open the Export window

1. Select the photos in the grid or the filmstrip. **Edit › Select by** can select by flag, rating or label, for example every pick.
2. Choose **File › Export…**.

The top line of the **Export** window counts the photos, and the button at the bottom right repeats it, for example **Export 3 Photos**.

![The Export window for 3 photos. From the top: a Preset menu, Format JPEG, HDR output, Color space sRGB, Quality 90, Limit file size, Full size unchecked with Resize to Long Edge at 2048 pixels, Don't enlarge checked, Resolution 240 ppi, Sharpen None, Metadata All, Remove location info, Watermark, File name {name}, Export to set to Same folder as original photo, a Subfolder field, and If file exists set to Add number. The buttons at the bottom are Copy Active Photo, Cancel and Export 3 Photos](https://media.craft.wiki/lightcraft/export-window-b11a2703cb21.webp)

## Start from a preset

The **Preset** menu fills in the window for a common job. You can change anything afterwards.

| Preset | Format | Size | Also sets |
| --- | --- | --- | --- |
| **JPEG (Small)** | JPEG, quality 85 | Long edge 2048 px | sRGB |
| **JPEG (Large)** | JPEG, quality 92 | Full size | sRGB |
| **Original + Settings** | Original files | Unchanged | Copies each file as it is, with its edits in an XMP sidecar beside it |
| **DNG** | DNG | | |
| **Instagram Feed** | JPEG, quality 85 | Long edge 1080 px | sRGB, sharpening for screen |
| **Instagram Story / Reel** | JPEG, quality 85 | Long edge 1920 px | sRGB, sharpening for screen |
| **Web / Portfolio** | JPEG, quality 85 | Long edge 2048 px | sRGB, copyright metadata only |
| **Full Resolution Master** | JPEG, quality 95 | Full size | Display P3 |

**File › Export with Preset** lists the same presets, plus **Export Custom…**.

**Original + Settings** and the **Original files** format do not make a picture with your edits in it. They copy the original file unchanged and write the edits to an XMP sidecar, a small file next to it. Use them to hand a photo to another raw developer or to archive it. For a picture that looks the way it does in LightCraft, choose a rendered format such as **JPEG** or **TIFF**.

## Choose the format and size

1. Set **Format** to **JPEG**, **PNG**, **TIFF**, **PSD**, **WebP**, **AVIF**, **JPEG XL**, **DNG** or **Original files**.
2. For JPEG, set **Quality**. To cap the size of each file instead, type a number of kilobytes in **Limit file size**. Zero turns the limit off.
3. Check **Full size** to keep every pixel, or leave it unchecked and choose a **Resize to** mode:

   | Mode | You set |
   | --- | --- |
   | **Long Edge**, **Short Edge** | The length of that edge in pixels |
   | **Width**, **Height** | One side in pixels |
   | **Width & Height**, **Dimensions** | Both sides |
   | **Megapixels** | The total number of pixels |
   | **Percentage** | A share of the original size |

4. Leave **Don't enlarge** checked so that a small photo is never scaled up.
5. Set **Sharpen** to **Screen**, **Matte** or **Glossy** if the photo is resized for a screen or a print. It starts at **None**.

**Color space** starts at **sRGB**, which is the safe choice for the web and for sending to other people. **Resolution (ppi)** only matters for print.

## Choose what metadata goes along

| Setting | Effect |
| --- | --- |
| **Metadata** | **All**, **No camera**, **Copyright** or **None** |
| **Remove location info** | Leaves the GPS position out of the files. An original file is copied unchanged, so with **Original files** LightCraft refuses to export a photo whose file holds a location, instead of leaving it in. Export a rendered format for those photos. |
| **Watermark** | Adds a watermark to each exported photo |

## Name the files and choose where they go

1. Set **File name**. It starts as `{name}`, the original file name. **Tags** lists the tags you can add, such as `{seq}` for a running number.
2. Choose **Export to**:
   - **Specific folder** writes every file into one folder. The **Folder** row shows it, and **Choose…** picks another. It starts as a **LightCraft Exports** folder in your Pictures folder.
   - **Same folder as original photo** writes each file beside its original.
3. Optionally type a **Subfolder**. **Insert…** adds tags such as `{album}`, `{date}` and `{hour}`, so that each album or day gets a folder of its own.
4. Set **If file exists** to **Add number**, **Overwrite** or **Skip**.

## Export

Click the export button at the bottom right. The export runs in the background, so you can keep working while the files are written.

**Copy Active Photo**, beside **Cancel**, puts the active photo on the clipboard instead of writing a file. **File › Copy Photo to Clipboard** does the same without opening the window.

## Save the setup and repeat it

- Scroll to the bottom of the window, type a name next to **Save preset**, and save. Your preset joins the **Preset** menu.
- **File › Export with Previous** (**Ctrl+Alt+Shift+E**, or **⌘⌥⇧E** on a Mac) exports the selected photos with the settings of your last export.

## Related

- [Workflows](/apps/lightcraft/workflows/)
- [Rate, flag and filter photos](/apps/lightcraft/rate-flag-and-filter-photos/)
- [Adjust light and color](/apps/lightcraft/adjust-light-and-color/)
- [Crop and straighten](/apps/lightcraft/crop-and-straighten/)
