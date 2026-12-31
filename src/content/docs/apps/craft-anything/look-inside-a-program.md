---
title: Look inside a program
description: Open a program in the Advanced workbench and read its functions, strings, pseudo-C, assembly and bytes, with no AI needed.
sidebar:
  order: 10
type: guide
category: Look inside
summary: Read a program's functions, strings, pseudo-C and bytes in the workbench.
cover: https://media.craft.wiki/craft-anything/workbench-pseudo-c-7a51dabf45d9.webp
parent: workflows
---

This guide opens a program in the Advanced workbench and walks through what the workbench shows: the lists on the left, the views in the middle and the Inspector on the right. Everything here runs on Craft Anything's built-in engines. You don't need a coding agent or an AI.

The pictures use a small sample program named `thermostat`. Use the workbench on software you own or are allowed to examine.

## Before you start

The workbench needs two things:

- **Advanced** mode. Choose it in **Settings → General → Mode**, or with the **Simple** / **Advanced** switch on the Make screen.
- **Deep** mode. Turn on the switch in the title bar so that it reads **Deep**. In Clean room the lists and views show **Looking inside needs Deep mode** and a **Turn on Deep mode** button. [Switch between Clean room and Deep](/apps/craft-anything/switch-clean-room-and-deep/) explains the two modes.

## Open a program

1. Choose **Workbench** in the sidebar. With nothing open, the middle says **Open something to start**.
2. Press **Open a file…** and pick the program. **Open a folder…** opens a folder or an app bundle. You can also drop a file on the window.

The program's name appears in the title bar, and the **Functions** list fills in.

To open a file by typing its path, use the **Open** tool from the search instead. [Find and run a tool](/apps/craft-anything/find-and-run-a-tool/#open-a-file-by-its-path) shows how.

## Browse the lists on the left

The icons down the left edge choose which list the left panel shows. Each list has a **Filter…** box, a count beside its title and a reload button at its top right.

| List | What it shows |
|---|---|
| **Targets** | Everything you have open. You can have several targets open at once. |
| **Functions** | Each function with its address, name and size. |
| **Strings** | Readable text in the program, with its address and section. |
| **Imports / Exports** | Named addresses the program takes from, or offers to, other code. |
| **Sections** | The parts of the file, with address and size. |
| **Classes** | Classes, for targets that have them, such as .NET, Java and Android apps. |
| **Modules** | The modules of a JavaScript app. |
| **Resources** | Resources packed into a Windows program. |
| **Saved findings** | What earlier tools already found. See [Check the evidence behind a finding](/apps/craft-anything/check-the-evidence/#see-what-was-already-found). |

A list that doesn't apply to the kind of target you opened stays empty.

## Read a function

1. Choose **Functions** on the left edge.
2. Click a function. The middle shows it in the open tab, and the **Inspector** on the right shows its details.
3. Switch between the tabs above the middle panel to see the same function another way.

![The workbench in Deep mode with the thermostat sample open. The Functions list shows eight functions, run_thermostat is selected, and the Pseudo-C tab shows a Best guess badge and the function's pseudo-code, which calls show_message, set_target, read_sensor and choose_action. The Inspector lists the function's address, size and name](https://media.craft.wiki/craft-anything/workbench-pseudo-c-7a51dabf45d9.webp)

| Tab | What it shows for the selected item |
|---|---|
| **Pseudo-C** | The function rewritten as C-like code, with the functions it calls. |
| **Disassembly** | The function's assembly: address, bytes and instruction on each line. |
| **Hex** | The bytes at the item's address, as hexadecimal and as text. |
| **Graph** | The functions and imports this function reaches. |
| **Source** and **Network** | Views for JavaScript and web targets. |
| **Result** | The result of the last tool you ran, or of the finding you picked in the **Evidence** panel. |

Every view starts with a badge that says how sure the result is, then one line that sums it up, then the result as a tree. Click the arrow beside a name in the tree to fold or unfold that part. [Check the evidence behind a finding](/apps/craft-anything/check-the-evidence/#how-sure-a-finding-is) explains the badges.

![The Disassembly tab for run_thermostat with a Seen it badge and the line 33 instructions of run_thermostat. The listing shows addresses, bytes and instructions, and notes the text Thermostat 2.1 and the names show_message and set_target beside the calls](https://media.craft.wiki/craft-anything/workbench-disassembly-bdcc879a46dd.webp)

### Pseudo-C without Ghidra

Craft Anything has its own decompiler. Its pseudo-C is marked **Best guess**, and the summary line says that Ghidra wasn't used. With Ghidra installed, Deep mode uses it for richer decompiled code and types. Get it from **Settings → Engines**.

## Read a string

1. Choose **Strings** on the left edge.
2. Click a string. The Inspector shows its address, encoding, file offset, section and how many places refer to it.
3. Choose the **Hex** tab to see the bytes around it.

![The Strings list shows five strings of the thermostat sample, and the first one, a web address, is selected. The Hex tab shows 143 bytes at its address as text and as hexadecimal, and the Inspector shows the string's address, encoding, file offset, references and section](https://media.craft.wiki/craft-anything/workbench-strings-hex-ddf3023574f0.webp)

A string is data, not code, so **Pseudo-C** has nothing to show for it and says that no function is at that address.

## Use the Inspector

The **Inspector** tab on the right has two cards:

- **Selection**: the details of the item you clicked. **Ask the agent about this** puts a question about the item to the AI you have chosen in the title bar. It needs an AI; [Build with another AI](/apps/craft-anything/workflows/#build-with-another-ai) lists them.
- **Target**: the open file's kind, size, SHA-256, path and the mode it was read in.

The **Evidence** and **Unknowns** tabs beside it are covered in [Check the evidence behind a finding](/apps/craft-anything/check-the-evidence/).

## The console

The panel below the views has three tabs:

| Tab | What it shows |
|---|---|
| **Agent** | The conversation with your AI about this target. |
| **Jobs** | Each tool that ran, and how long it took. |
| **Log** | A line for each step, such as opening the file and running a tool. |

## Go further

The lists and tabs cover the most common views. Every other tool, such as searching strings, listing who calls a function or comparing two functions, is in the search: press **Ctrl+K** (**Cmd+K** on a Mac). See [Find and run a tool](/apps/craft-anything/find-and-run-a-tool/).

## Related

- [Find and run a tool](/apps/craft-anything/find-and-run-a-tool/)
- [Check the evidence behind a finding](/apps/craft-anything/check-the-evidence/)
- [Switch between Clean room and Deep](/apps/craft-anything/switch-clean-room-and-deep/)
- [Study a file from the command line](/apps/craft-anything/study-a-file-from-the-command-line/)
- [Workflows](/apps/craft-anything/workflows/)
