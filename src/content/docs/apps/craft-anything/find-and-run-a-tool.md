---
title: Find and run a tool
description: Search every command and tool in Craft Anything by name, fill in a tool's form, run it and read its result.
sidebar:
  order: 11
type: guide
category: Look inside
summary: Search every tool by name, fill in its form and read the result.
cover: https://media.craft.wiki/craft-anything/palette-search-fc588f60f2bb.webp
parent: workflows
---

Craft Anything has several hundred tools, and the workbench's lists and tabs use only a few of them. This guide shows how to find any tool with the search, run it from its form and read the result. As an example, it opens a file by its path.

## Open the search

Press **Ctrl+K** (**Cmd+K** on a Mac). In the Advanced workbench you can also click the magnifier at the bottom of the left edge.

The search opens with the app's own commands first, marked **App**:

| Command | What it does |
|---|---|
| **Open a file…** | Asks for a file and opens it as a target. |
| **Open a folder or app bundle…** | Asks for a folder or an app bundle. |
| **Switch Beginner / Experienced** | Switches between Simple and Advanced mode. |
| **Switch Clean room / Deep** | Same as the switch in the title bar. |
| **Switch light / dark theme** | Switches between the Studio and Studio Light themes. |
| **Settings** | Opens Settings. |
| **Export a report (Markdown)** | Saves what was found so far as a Markdown file. |
| **Go home** | Goes to the Make screen. |

Below them is every tool. Each row has the tool's name, its id, the start of its description and a tag for the group it belongs to, such as **Essentials**, **Programs (native code)** or **File formats**.

## Find a tool

1. Type part of a name. The list narrows as you type. The search matches a tool's name and its id, so both `strings` and `native_strings_find` find **Search strings**.
2. Press the **Up** and **Down** arrow keys to move through the list.
3. Press **Enter** to choose the highlighted row, or click a row.
4. Press **Esc** to close the search without running anything.

![The search is open over the workbench with strings typed in its box. The list starts with Search strings and List strings, both tagged Programs (native code), followed by tools from other groups, and the last line reads arrows to move, Enter to run, Esc to close](https://media.craft.wiki/craft-anything/palette-search-fc588f60f2bb.webp)

## Fill in the form and run

An app command runs at once. A tool opens a form first:

1. Read the description at the top. The line below it is the tool's id.
2. Fill in the fields. A field marked with **\*** is required. The line under a field says what it expects.
3. Press **Run**. **Back** returns to the search.

Many tools that work on a target have a **document** field. Leave it empty to use the target that is open.

The result opens in the **Result** tab of the workbench. A tool that finds something also adds a record to the **Evidence** panel on the right; see [Check the evidence behind a finding](/apps/craft-anything/check-the-evidence/).

### Tools that need Deep mode or your OK

- A tool that reads inside a target is refused in Clean room, with a note that it needs Deep mode. See [Switch between Clean room and Deep](/apps/craft-anything/switch-clean-room-and-deep/).
- Tools that run code from a target or change a phone ask first. **Settings → Safety → Ask before running anything** controls this, and it is on by default.

## Open a file by its path

The **Open** tool opens a file, app bundle or folder from a path you type, without a file dialog.

1. Turn on **Deep** in the title bar.
2. Press **Ctrl+K** (**Cmd+K** on a Mac) and type `core_target_open`. The first row is **Open**. Press **Enter**.
3. Type the full path in **path**. Leave the other fields empty unless the file is raw machine code; the lines under them say what raw code needs.
4. Press **Run**.

![The form of the Open tool. Its description says it opens a file, app bundle or folder as the active target, the required path field holds /tmp/sample/thermostat, and below it are the optional fields architecture, entry_point, format and language_id, then the Run and Back buttons](https://media.craft.wiki/craft-anything/palette-tool-form-78cc8c8fd201.webp)

The **Result** tab shows what was opened: its name, kind, size, path and SHA-256. The **Functions** list fills in.

## The same tools on the command line

Every tool in the search is also a command of `craft-anything-cli`. The command is the tool's id with dashes in place of underscores:

```bash
craft-anything-cli commands                     # every tool, by group
craft-anything-cli native-strings-find --help   # one tool's options
```

[Study a file from the command line](/apps/craft-anything/study-a-file-from-the-command-line/) has a worked example.

## Keyboard shortcuts

| Action | Windows and Linux | Mac |
|---|---|---|
| Open the search | Ctrl+K | Cmd+K |
| Move through the list | Up, Down | Up, Down |
| Run the highlighted row | Enter | Enter |
| Close the search | Esc | Esc |

## Related

- [Look inside a program](/apps/craft-anything/look-inside-a-program/)
- [Check the evidence behind a finding](/apps/craft-anything/check-the-evidence/)
- [Study a file from the command line](/apps/craft-anything/study-a-file-from-the-command-line/)
- [Workflows](/apps/craft-anything/workflows/)
