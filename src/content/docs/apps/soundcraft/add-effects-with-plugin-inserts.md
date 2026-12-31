---
title: Add effects with plugin inserts
description: Put a built-in plugin on a track in SoundCraft, adjust it in its window, save a preset, and bypass, replace or remove it.
sidebar:
  order: 14
type: guide
category: Mix
summary: Insert, adjust, bypass and replace plugins on a track.
cover: https://media.craft.wiki/soundcraft/plugins-window-b26127f1b8c1.webp
parent: workflows
---

An insert puts a plugin directly in a track's signal path. This guide adds a compressor to the Snare track of the demo song, then shows how to adjust it, save its settings, switch it off for a comparison, and swap or remove it.

On a Mac, the shortcuts on this page use **⌘**. On Windows and Linux, use **Ctrl** in its place.

## Insert a plugin

1. Press **⌘=** to open the **Mix** window.
2. On the track's strip, click an empty slot under **INSERTS A-E**.
3. Open a category and choose a plugin, or type part of its name in **Search plugins...**.

![The Mix window with the plugin menu open from the Snare strip's first insert slot. It has a Search plugins field and the categories Eq, Dynamics, Reverb, Delay, Modulation, Harmonic, PitchShift, Other, Dither, CLAP and VST3. Dynamics is open and lists Compressor/Limiter, Expander/Gate, De-Esser, Maximizer and Channel Strip](https://media.craft.wiki/soundcraft/plugins-menu-9d292b30ab66.webp)

The plugin goes into the slot and its window opens.

## Built-in plugins

| Category | Plugins |
| --- | --- |
| **Eq** | EQ 1-Band, EQ 7-Band |
| **Dynamics** | Compressor/Limiter, Expander/Gate, De-Esser, Maximizer, Channel Strip |
| **Reverb** | Room Reverb, Plate Reverb |
| **Delay** | Mod Delay |
| **Modulation** | Auto Pan, Chorus, Flanger, Phaser, Ring Modulator, Frequency Shifter |
| **Harmonic** | Saturator, Bit Crusher, Rectifier, Subharmonic |
| **PitchShift** | Pitch Shifter |
| **Other** | Time Shift, Gain, Trim, Invert, DC Offset Removal, Signal Generator |
| **Dither** | Dither |

**CLAP** and **VST3** list the plugins of those kinds that are installed on your computer. They are less reliable than the built-in ones. Read the caution under [Use plugins](/apps/soundcraft/workflows/#use-plugins) before you depend on one.

## Adjust the plugin

The plugin window is named after the track, the slot and the plugin, for example **Snare · a · Compressor/Limiter**. Each setting is a slider with its value beside it.

![The Mix window with the Compressor/Limiter window open at the right, titled Snare · a · Compressor/Li…. Under a row with factory default, Bypass and Presets, it has sliders for Threshold, Ratio, Attack, Release, Knee, Makeup, SC HPF, SC HPF Freq, Limit, Lookahead and Mix. The Snare strip shows Comp in its first insert slot](https://media.craft.wiki/soundcraft/plugins-window-b26127f1b8c1.webp)

1. Drag a slider to change a setting. The Compressor/Limiter starts at a **Threshold** of -20.0 dB and a **Ratio** of 4.0:1.
2. Click **Bypass** to hear the track without the plugin, and again to bring it back.
3. Close the window with the **×** in its title bar. The plugin keeps working. Click its slot to open the window again.

## Save and load presets

1. Click **Presets** in the plugin window.
2. Type a name in the field and click **Save**.
3. To go back to the plugin's starting values, choose **\<factory default\>** in the same menu.

The name of the current preset is shown at the left of the row.

## Bypass, replace or remove a plugin

| To | Do this |
| --- | --- |
| Open the plugin's window | Click the used slot |
| Bypass it | **⌘**-click the slot, or right-click it and choose **Bypass** |
| Replace it | Right-click the slot and choose another plugin |
| Remove it | Right-click the slot and choose **no insert** |

**Track › Bypass Inserts** bypasses many plugins at once:

| Command | Shortcut |
| --- | --- |
| **All** | **⇧A** |
| **Inserts A-E** | **⇧2** |
| **Inserts F-J** | **⇧3** |
| **EQ** | **⇧E** |
| **Dynamics** | **⇧C** |
| **Reverb** | **⇧V** |
| **Delay** | **⇧D** |
| **Modulation** | **⇧W** |

## Process a clip instead of a track

The **AudioSuite** menu applies a built-in plugin to the selected clips once, instead of running it on the whole track. See [Use plugins](/apps/soundcraft/workflows/#use-plugins).

## Related guides

- [Mix with faders, pan and sends](/apps/soundcraft/mix-with-faders-and-sends/): share one reverb between tracks with sends.
- [Automate volume, pan and plugins](/apps/soundcraft/automate-a-mix/): change a plugin setting during the song.
- [Bounce a mix](/apps/soundcraft/bounce-a-mix/): save the result as an audio file.
