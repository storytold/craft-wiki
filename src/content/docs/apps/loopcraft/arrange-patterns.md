---
title: Arrange patterns in the playlist
description: Place, move, resize, slice and copy pattern clips in the LoopCraft playlist, manage tracks, loop a region, add time markers and keep more than one arrangement of a song.
sidebar:
  order: 13
type: guide
category: Arrange and perform
summary: Turn patterns into a song with clips, tracks, markers and a loop region.
cover: https://media.craft.wiki/loopcraft/arrange-patterns-playlist-d500b9706a7f.webp
parent: workflows
---

The **Playlist** is where patterns become a song. This guide places pattern clips along tracks, edits them with the playlist tools and the clip menu, loops a section, marks the parts of the song and makes a second arrangement. It describes the Developer Build. On a Mac, use **⌘** in place of **Ctrl**.

## Open the playlist and switch to song mode

1. Press **F5** to open the **Playlist**.
2. Press **L** until the transport button reads **SONG**. In **PAT** mode, **Space** plays only the selected pattern.

The list at the left holds the project's patterns, and under them its automation clips. To the right are the track headers, then the ruler with bar numbers, then the grid. The strip above the ruler is an overview of the whole song: drag its window to scroll, and drag the edges of the window to zoom.

![The playlist of the First Light demo song with the Browser hidden: the pattern list at the left, tracks named Drums, Bass, Chords, Lead and Arp with colored pattern clips, three time markers named Intro, Build and Drop under the ruler, and a loop region shaded from bar 5 to bar 9](https://media.craft.wiki/loopcraft/arrange-patterns-playlist-d500b9706a7f.webp)

## Place and edit clips

1. Click a pattern in the list at the left to select it.
2. With the **Draw** tool, click in the grid to place a clip of that pattern.
3. Drag a clip to move it. Drag either edge to resize it.

Any kind of clip can go on any track. The tool buttons are at the top left of the playlist:

| Tool | What it does |
|---|---|
| **Draw** | Click to place the selected pattern. Drag a clip to move it, or an edge to resize it. |
| **Paint** | Drag to lay copies of the selected pattern end to end along a track |
| **Delete** | Click or drag over clips to remove them |
| **Mute** | Click a clip to mute or unmute it, or drag across clips to give them all the same state |
| **Slice** | Click a clip to cut it in two at the grid |
| **Select** | Drag a box around clips, click one to pick it, and drag the selection to move it |

Beside the tools:

- **FIT** zooms to fit the song (**Ctrl+Shift+F**) and **SEL** zooms to the selected clips or time (**Ctrl+Shift+E**).
- The snap box sets the grid clips land on. **Main** follows the toolbar's snap. Pick another entry to give the playlist a grid of its own.
- The button left of **FIT** makes the playlist scroll along while the song plays.

Every clip of a pattern plays that one pattern, so an edit to the pattern changes all of its clips. Click the pencil at the right of a pattern's row in the list to open the pattern for editing.

## Use the clip menu

Click the small triangle at the top right corner of a clip.

![The clip menu open on a Bass clip in the playlist, with Mute, Duplicate, Slice at the playhead, Quantize start times, Replace with full pattern, Replace pattern and keep trim, Split selected at the playhead, Make unique, Group, Ungroup, Consolidate selected clips to audio… and three Select commands](https://media.craft.wiki/loopcraft/arrange-patterns-clip-menu-afbaf3092e1d.webp)

| Item | What it does |
|---|---|
| **Mute**, **Duplicate** | Silences the clip, or places a copy after it |
| **Slice at the playhead** | Cuts the clip where the playhead is, when the playhead is inside the clip |
| **Quantize start times** | Moves the start of the clip to the nearest snap line (**Shift+Q**) |
| **Replace with full pattern** | The clip stays in place and plays another pattern from its beginning |
| **Replace pattern and keep trim** | The clip plays another pattern and keeps its position and length |
| **Make unique** | Gives the clip its own copy of the pattern, so you can change it without changing the other clips |
| **Group**, **Ungroup** | With two or more clips selected: the clips then act as one |
| **Consolidate selected clips to audio…** | Renders the clips to one audio clip in their place |
| **Select all of this source** | Selects every clip of the same pattern |

## Work with tracks

- Double-click a track's name to rename it.
- Click the light at the right of a track header to mute the track.
- Click **…** in a track header for the track menu. It renames and colors the track, mutes or solos it, mutes all of its clips, locks it to its content, freezes it to audio, sets its height, links it to a mixer track, and inserts, deletes, moves and groups tracks.

## Loop a region and move around the song

The ruler takes four gestures:

| Gesture on the ruler | What it does |
|---|---|
| Click or drag | Moves the song position |
| **Ctrl**+drag | Sets the loop region. In **SONG** mode, playback loops over it. **Ctrl**+click clears it. |
| **Shift**+drag | Selects a stretch of time. Right-click the selection to cut, copy, paste or delete it. **Shift**+click clears it. |
| Right-click | Adds a time marker |

## Mark the sections of the song

A marker names a place in the song, such as **Intro** or **Drop**. Markers show as tabs in a lane under the ruler.

1. Right-click the ruler where the section starts, or press **Alt+T** to add a marker at the playhead.
2. Right-click the marker's tab and choose **Rename…** to name it.
3. Press **Alt+Right** and **Alt+Left** to jump to the next and the previous marker.

The same menu sets what a marker does when the song reaches it in **SONG** mode: **Marker** (only a name), **Loop back from here**, **End the song here**, **Jump to another marker**, **Pause here**, **Stop here**, **Start recording** or **Skip to the next marker**. **Quantise jumps** makes jumps wait for a beat or a bar line.

## Keep more than one arrangement

A project can hold several arrangements of its song, for example a full version and a short edit. Each arrangement has its own tracks, clips and markers. The patterns, channels and mixer are shared.

1. Click **ARR** in the tool strip of the playlist.
2. Choose the command that adds a new arrangement, or the one that clones the arrangement on screen.
3. Open **ARR** again to switch between arrangements, or to rename, move or delete one.

The title bar of the playlist names the arrangement it shows, and **SONG** mode plays that one.

## Related guides

- [Program drums in the channel rack](/apps/loopcraft/program-drums/)
- [Automate a parameter](/apps/loopcraft/automate-a-parameter/)
- [Perform with clips and scenes](/apps/loopcraft/perform-live/)
- [Export audio and stems](/apps/loopcraft/export-audio-and-stems/)
