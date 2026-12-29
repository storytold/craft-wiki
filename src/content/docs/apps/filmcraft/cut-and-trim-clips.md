---
title: Cut and trim clips
description: Split clips with the Razor Tool, trim their ends, remove a section with or without leaving a gap, and fix a ripple delete that a sync lock refuses.
sidebar:
  order: 11
type: guide
category: Timeline editing
summary: Split clips, trim their ends, and close the gaps you leave.
parent: workflows
---

This guide shows how to shorten and rearrange what is on the timeline: cut a clip in two, drag its ends, take a section out, and close the gap. It also covers the one message new users meet most often when they remove a clip, the sync lock refusal. The trim tools themselves are listed in [Workflows](/apps/filmcraft/workflows/#trim).

## Move around the timeline

Trimming is easier when the playhead is exactly where you want the cut.

| Key | What it does |
| --- | --- |
| **Left** and **Right** | Step back or forward one frame |
| **Shift+Left** and **Shift+Right** | Step back or forward five frames |
| **Up** and **Down** | Go to the previous or next edit point |
| **Home** and **End** | Go to the start or end of the sequence |
| **D** | Select the clip at the playhead |
| **\\** | Zoom the timeline to show the whole sequence (**View › Zoom to Sequence**) |
| **=** and **-** | Zoom in and out |

**Snap in Timeline** (**S**) turns snapping on and off. Its button is in the row under the timeline's timecode, next to **Linked Selection**.

## Cut a clip in two

1. Press **C** for the **Razor Tool**.
2. Click the clip where you want the cut. FilmCraft splits it into two clips with the same name.
3. Press **V** to go back to the **Selection Tool**.

While **Linked Selection** is on, the cut also goes through the sound that belongs to the picture, so the two stay together.

To cut at the playhead without changing tools, choose **Sequence › Add Edit** (**Ctrl+K**, or **⌘K** on a Mac). It cuts the targeted tracks. **Sequence › Add Edit to All Tracks** (**Ctrl+Shift+K**, or **⇧⌘K** on a Mac) cuts every track.

## Trim the ends of a clip

With the **Selection Tool**, drag the start or the end of a clip inward to shorten it. The clips after it stay where they are.

To trim to the playhead instead of dragging, move the playhead and press one of these keys:

| Key | Command |
| --- | --- |
| **Q** | Ripple Trim Previous Edit to Playhead |
| **W** | Ripple Trim Next Edit to Playhead |
| **Alt+Q** | Trim Previous Edit to Playhead |
| **Alt+W** | Trim Next Edit to Playhead |

The ripple commands close the gap as they trim. The other two leave it open. On a Mac, use **Option** for **Alt**.

## Remove a section

1. Cut the clip at the start and at the end of the part you don't want.
2. Click the part between the cuts to select it.
3. Remove it:
   - **Edit › Clear** removes it and leaves a gap.
   - **Edit › Ripple Delete** (**Shift+Delete**) removes it and moves everything after it to the left.

To close a gap later, click the empty space to select it. Then choose **Sequence › Close Gap**, or press **Shift+Delete**.

## When a ripple delete is refused

A ripple edit moves the later clips on the tracks that have **Sync Lock** on, so that picture and sound stay lined up. If one of those tracks has a clip that can't move, such as a music clip that runs under the whole sequence, FilmCraft doesn't make the edit. The status bar at the bottom of the window says which track is in the way, for example:

> edit failed: this edit would break sync: A2 is sync-locked and has a clip in the way (turn off its sync lock, or lock the track, to make this edit)

To make the edit anyway:

1. Find that track's header at the left of the timeline.
2. Click **Toggle Sync Lock** to turn its sync lock off, or click **Toggle Track Lock** to lock the track.
3. Do the ripple delete again.

The clip on that track stays where it is, and the other tracks close up. Turn the sync lock back on afterward if you want later ripple edits to move that track too.

## Undo a trim

**Edit › Undo** (**Ctrl+Z**, or **⌘Z** on a Mac) takes back the last edit. The **History** panel (**Window › History**) lists the edits you have made.

## Related guides

- [Add transitions](/apps/filmcraft/add-transitions/)
- [Import and organize media](/apps/filmcraft/organize-media/)
- [Workflows](/apps/filmcraft/workflows/#edit-with-the-source-monitor): three-point editing with the Source monitor
