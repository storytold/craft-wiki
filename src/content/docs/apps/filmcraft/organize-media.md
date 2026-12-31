---
title: Import and organize media
description: Bring video, audio and stills into a FilmCraft project, sort them into bins, and find, label and rename clips in the Project panel.
sidebar:
  order: 10
type: guide
category: Media
summary: Import files, sort them into bins, and find and label clips.
cover: https://media.craft.wiki/filmcraft/assembly-7ed482092901.webp
parent: workflows
---

This guide shows how to bring media into a project and keep it tidy in the **Project** panel: import files, make bins, move clips into them, switch between the panel's views, and search, label and rename clips. You can follow every step with the demo project that FilmCraft opens on.

## Import files

FilmCraft links to your files where they are. It doesn't copy them into the project, so keep them in the same place after you import them.

1. Click the **Import** tab at the top of the window.
2. Choose a source:

   | Card | What it adds |
   | --- | --- |
   | **Browse files…** | Movies, audio and stills that you pick from your disk |
   | **Demo footage** | Six generated 1080p clips with sound, for trying things out |
   | **Demo project** | A cut sequence with transitions, effects and music |
   | **Bars and Tone** | Color bars with a 1 kHz reference tone |

3. Click the **Edit** tab. The new items are in the **Project** panel.

You can also drop files or folders anywhere on the window, or stay on the **Edit** tab and use the **File** menu:

| Command | Shortcut |
| --- | --- |
| **File › Import…** | **Ctrl+I**, or **⌘I** on a Mac |
| **File › Import Image Sequence…** | |
| **File › Import From › Demo Footage** | |

## Find your way around the Project panel

Open the panel with **Window › Project** (**Shift+1**). The **Assembly** workspace (**Alt+Shift+2**, or **Option+Shift+2** on a Mac) gives it the most room.

![The Assembly workspace: the Project panel in icon view at the top left with clip thumbnails, the Source and Program monitors beside it, and the timeline below](https://media.craft.wiki/filmcraft/assembly-7ed482092901.webp)

- The top row shows where you are, for example **FilmCraft – Demo Project.fcproj / Footage**. The arrow at its left is **Up one level**.
- The **Search** box searches the project, and the count at the right says how many items are shown.
- The buttons at the bottom left switch between **List View**, **Icon View** and **Freeform View**. The slider beside them sets the size of the thumbnails.
- The buttons at the bottom right are **Automate to Sequence**, **Find**, **New Bin**, **New Item** and **Clear**.

**List View** has one row for each item, with columns such as **Name**, **Frame Rate**, **Media Start**, **Media End** and **Media Duration**. A bin has an arrow beside its name: click it to show the bin's contents in place. **Icon View** shows a thumbnail for each clip and a folder for each bin: double-click a bin to open it, and click **Up one level** to go back.

## Sort clips into bins

A bin is a folder inside the project. The demo project has four: **Footage**, **Audio**, **Graphics** and **Sequences**.

1. Choose **File › New › Bin** (**Ctrl+B**, or **⌘B** on a Mac), or click **New Bin** at the bottom of the panel.
2. The new bin is named **New Bin** and its name is ready to edit. Type a name and press **Enter**.
3. Drag clips onto the bin to move them into it.

To make a bin from clips you have already selected, choose **File › New › Bin From Selection** (**Shift+B**).

## Rename, label and reuse clips

Right-click a clip in the **Project** panel for the commands that act on it:

| Command | What it does |
| --- | --- |
| **Rename** | Changes the clip's name in the project |
| **Open in Source Monitor** | Opens the clip in the **Source** monitor, where you can mark the part to use |
| **New Sequence From Clip** | Makes a sequence with the clip's settings and puts the clip in it |
| **Duplicate** | Makes a second copy of the clip in the project |
| **Set Poster Frame** | Chooses the frame that the clip's thumbnail shows |
| **Make Subclip…** | Saves part of the clip as its own item |
| **Label** | Gives the clip one of 16 label colors |
| **Clear** | Removes the clip from the project |

The colored square at the start of each row in **List View** is the clip's label. The same colors are in **Edit › Label**, for example **Iris**, **Caribbean**, **Lavender** and **Forest**. In the demo project the footage is **Iris**, the music is **Caribbean** and the sequences are **Forest**, so you can tell the kinds of item apart at a glance.

## Related guides

- [Cut and trim clips](/apps/filmcraft/cut-and-trim-clips/)
- [Export a video](/apps/filmcraft/export-video/)
- [Workflows](/apps/filmcraft/workflows/#proxies-for-heavy-footage): proxies for heavy footage, and moving a project to another computer
