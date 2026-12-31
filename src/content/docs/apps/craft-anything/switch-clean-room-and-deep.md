---
title: Switch between Clean room and Deep
description: Change how closely Craft Anything may look at an original, see what Clean room refuses, and answer the Ghidra question when you turn Deep mode on.
sidebar:
  order: 14
type: guide
category: Modes and settings
summary: Change how closely Craft Anything may look, and see what Clean room refuses.
cover: https://media.craft.wiki/craft-anything/mode-clean-room-4f98735bc4d5.webp
parent: workflows
---

Clean room and Deep decide how closely Craft Anything may look at an original. This guide shows the places where you switch between them, what happens in the workbench when you do, and how to choose the mode for one command on the command line. [Clean room or Deep](/apps/craft-anything/overview/#clean-room-or-deep) in the overview says what each mode may read.

## Choose a mode

| | Clean room | Deep |
|---|---|---|
| **What it reads** | Nothing inside the original. It works from what can be seen from outside. | The original's code, files and page source, with every tool Craft Anything has. |
| **Use it when** | You want your own version of something, built from how it looks and behaves. | You own the original or are allowed to examine it, and want to know how it works inside. |
| **In the workbench** | The lists and views that read inside the target are refused. | Every list and view works. |

Clean room is the default.

:::caution
Clean room is a rule about which tools Craft Anything offers. It doesn't sandbox your computer: a coding agent you run still acts as you, with its own permissions.
:::

## Switch the mode

The mode is one setting for the whole app. Any of these changes it:

- **The switch in the title bar.** It reads **Clean room** or **Deep**. Click it to change to the other mode. The change takes effect at once.
- **The Make screen.** After you choose what to recreate, pick **Clean room** or **Deep** under **How closely may Craft Anything look at it?** The choice is the same setting as the switch in the title bar, and applies to everything you make.
- **The search.** Press **Ctrl+K** (**Cmd+K** on a Mac) and run **Switch Clean room / Deep**.
- **A refused view.** Press **Turn on Deep mode** in the note that says a view needs it.

## Answer the Ghidra question

When you turn on Deep mode and Ghidra isn't installed, a window named **Get Ghidra for Deep mode** can open. Ghidra is a free reverse-engineering tool that gives Deep mode richer decompiled code and types. Without it, Deep mode uses Craft Anything's own decompiler, which is rougher.

![The window Get Ghidra for Deep mode over the workbench, with the title bar switch on Deep. It says Ghidra isn't on this computer yet, that Craft Anything can download Ghidra and the Java runtime it needs, about 700 MB, check both against their publishers' checksums and set them up in its own folder, and it has the buttons Download and use Ghidra, I have Ghidra and Not now](https://media.craft.wiki/craft-anything/mode-deep-ghidra-prompt-51e70c000d44.webp)

| Button | What it does |
|---|---|
| **Download and use Ghidra** | Downloads Ghidra and the Java runtime it needs, about 700 MB, checks both against their publishers' checksums and sets them up in Craft Anything's own folder. |
| **I have Ghidra** | Uses a Ghidra you already installed. |
| **Not now** | Closes the window. Deep mode is on and uses the built-in decompiler. |

You can get Ghidra later from **Settings → Engines**.

## What Clean room refuses

In Clean room, anything that would read inside the original is refused. In the Advanced workbench, the lists on the left and the views in the middle then show a note in place of their content:

> **Looking inside needs Deep mode**
> Clean room never reads the original's code, files or page source. Deep mode reads them with every tool Craft Anything has.

![The workbench in Clean room with the thermostat sample open. The Functions list and the Graph view both show the note Looking inside needs Deep mode with a Turn on Deep mode button, and the Target card in the Inspector reads Mode: Clean room](https://media.craft.wiki/craft-anything/mode-clean-room-4f98735bc4d5.webp)

The **Target** card in the **Inspector** shows the current mode in its **Mode** row.

### After you switch

- A list or view that was already loaded keeps showing what it loaded. Click the reload button at the top right of a list to load it again in the new mode.
- Records that were saved in Deep mode stay in the **Evidence** panel after you switch back to Clean room.

## Choose the mode for one command

On the command line, `--deep` and `--clean-room` set the mode for one run, whatever Settings say. Put them before the command:

```bash
craft-anything-cli --deep triage <file>         # reads inside the file
craft-anything-cli --clean-room triage <file>   # refused: Clean room never looks inside
```

A tool that reads inside a file stops in Clean room with a message that names `--deep` as the fix. [Study a file from the command line](/apps/craft-anything/study-a-file-from-the-command-line/) has the details, and [says how to start the program](/apps/craft-anything/study-a-file-from-the-command-line/#start-the-program) from the Flatpak or the AppImage.

## Related

- [Overview: Clean room or Deep](/apps/craft-anything/overview/#clean-room-or-deep)
- [Look inside a program](/apps/craft-anything/look-inside-a-program/)
- [Troubleshooting: A tool is refused in Clean room](/apps/craft-anything/troubleshooting/#a-tool-is-refused-in-clean-room)
- [Workflows](/apps/craft-anything/workflows/)
