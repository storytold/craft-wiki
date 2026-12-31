---
title: Use the built-in instruments
description: Add one of LoopCraft's built-in instruments to the channel rack, load a factory preset, shape the sound with its knobs and set how the channel plays its notes.
sidebar:
  order: 12
type: guide
category: Make beats
summary: Add an instrument, pick a preset and shape its sound.
cover: https://media.craft.wiki/loopcraft/use-instruments-window-d46b6f2afc19.webp
parent: workflows
---

Every row of the **Channel rack** is a channel that plays one instrument. This guide adds a built-in instrument, loads a preset, changes the sound in the instrument's window, and routes the channel to a mixer track. It describes the Developer Build, which has seventeen built-in instruments. All of them make their sound inside LoopCraft; only the sample-based ones need an audio file from you.

## Add an instrument

1. Open the **Add** menu, or click **+** under the rows of the **Channel rack** (**F6**).
2. Click an instrument. A new channel appears at the end of the rack and its window opens.

![The Add menu open over the channel rack, listing Browse presets, Automation for last tweaked parameter and Plugin picker, then the instruments from Sampler and Triple Osc down to Drum Pads and Piano](https://media.craft.wiki/loopcraft/use-instruments-add-menu-522176509213.webp)

**Add › Plugin picker** (**F8**) and **Add › Browse presets** are two more ways to find an instrument or a preset.

## The built-in instruments

| Instrument | What it is |
|---|---|
| **Sampler** | Plays an audio file across the keys |
| **Triple Osc** | Three oscillators through one envelope and a filter |
| **Drum Synth** | One synthesised drum per channel. The drum channels of a new project are Drum Synths. |
| **Pluck** | A plucked string |
| **FM Synth** | Two-operator FM |
| **Super Saw** | A stack of detuned saws through a filter |
| **Additive** | Builds a tone from harmonics |
| **SoundFont Player** | Plays the presets of a SoundFont 2 (`.sf2`) file |
| **Slicer** | Cuts a loop into slices and puts one slice on each key |
| **Wavetable** | Scans through a wavetable |
| **Bass Line** | A one-oscillator bass synth with a resonant filter |
| **Drum Machine** | A whole synthesised drum kit on one channel, one piece per key |
| **Granular** | Plays a cloud of short grains taken from an audio file |
| **String Ensemble** | A string machine for chords and pads |
| **Noise & Tone** | A signal generator: noise, a sine tone or a sine sweep |
| **Drum Pads** | A kit of sixteen pads, each with its own sample |
| **Piano** | A synthesised piano that needs no samples |

Every sound in the demo songs comes from these instruments. Open one with **File › Demo songs** and click the channel names to see how each sound is set up.

## The instrument window

Click a channel's name in the rack to open its window. Each window is a window of its own, so you can keep several open side by side.

![The Lead channel's Triple Osc window open beside the channel rack: a PRESETS bar that reads 6 to choose from, shape boxes and coarse, fine and level knobs for three oscillators, Attack, Decay, Sustain, Release, Cutoff and Resonance knobs, and the CHANNEL bar at the bottom](https://media.craft.wiki/loopcraft/use-instruments-window-d46b6f2afc19.webp)

| Part | What it does |
|---|---|
| **PRESETS** bar | Lists the instrument's factory presets and says how many there are. Click it and pick one. |
| Knobs | Drag up or down to change a value. The value shows under the knob. |
| Boxes | A choice such as a wave shape. Click for the next choice. |
| **CHANNEL** bar | Opens the note settings that every channel has: polyphony, cut groups, arpeggio, echoes, timing and tuning |

To close every instrument and effect window at once, choose **View › Close all plugin windows** (**Alt+F12**).

## Load a preset and change it

1. Click the **PRESETS** bar and choose a preset. Triple Osc, for example, has **Saw Bass**, **Sub Bass**, **Acid Line**, **Square Lead**, **Soft Pad** and **Organ**.
2. Play a few notes: with **Options › Typing keyboard to piano** (**Ctrl+T**) on, the computer keyboard plays the selected channel.
3. Turn the knobs until the sound fits. For Triple Osc, **Cutoff** and **Resonance** set the filter, and **Attack**, **Decay**, **Sustain** and **Release** set how each note starts and ends.

## Set the channel's level, pan and mixer track

The controls at the left of the channel's row in the rack set its pan, its volume and the mixer track it plays into. Give each instrument its own mixer track so you can add effects to it alone:

1. Right-click the channel's name.
2. Choose **Route to free mixer track**.

The number box in the row now shows that track. See [Mix with the mixer and effects](/apps/loopcraft/mix-with-effects/).

## Shape how the channel plays notes

Click the **CHANNEL** bar in any instrument window. These settings work the same for every instrument:

| Setting | What it does |
|---|---|
| **Max poly** | The most notes that sound at once |
| **Mono**, **Porta ms** | One note at a time, and how long it glides to the next |
| **Cut**, **Cut by** | Cut groups, so one channel can silence another |
| **Arp** and the other Arp controls | An arpeggiator for held chords |
| **Echoes** and the Echo controls | Repeats of each note |
| **Transpose**, **Fine** | Tuning in semitones and in finer steps |
| **Key low**, **Key high** | The keys the channel answers to |

[Program drums in the channel rack](/apps/loopcraft/program-drums/#make-a-closed-hat-cut-off-an-open-hat) shows the open **CHANNEL** bar and uses its cut groups.

## Automate a knob

Any knob in an instrument window can change over the song. Move the knob, then choose **Add › Automation for last tweaked parameter**. See [Automate a parameter](/apps/loopcraft/automate-a-parameter/).

## Related guides

- [Program drums in the channel rack](/apps/loopcraft/program-drums/)
- [Write melodies in the piano roll](/apps/loopcraft/write-melodies/)
- [Mix with the mixer and effects](/apps/loopcraft/mix-with-effects/)
