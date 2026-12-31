---
title: Change the mode, theme and language
description: Switch between Simple and Advanced, pick a theme and a language, make the text bigger or smaller, and choose where new projects go.
sidebar:
  order: 15
type: guide
category: Modes and settings
summary: Simple or Advanced, theme, language, text size and the projects folder.
cover: https://media.craft.wiki/craft-anything/settings-general-96dda086c6f8.webp
parent: workflows
---

This guide goes through **Settings → General**: the mode, where projects are kept, the theme, the language and the size of the interface. It also shows what changes on screen between Simple and Advanced mode.

## Open Settings

Any of these opens Settings:

- **Settings** at the bottom of the sidebar on the Make screen.
- The gear in the title bar. It is there in Advanced mode.
- **Ctrl+K** (**Cmd+K** on a Mac), then **Settings**.

Settings has the pages **General**, **Engines**, **AI**, **Builds**, **Plugins** and **Safety**, and **About** at the bottom. Close Settings with the **x** at its top right.

![Settings open on the General page in the Studio theme. The rows are Mode with Simple and Advanced, New projects go in with a Change button and the sample folder /tmp/projects, Also list projects from with Add a folder, When a folder you pick has files set to Ask each time, Theme with System, Studio and Studio Light, Language set to English, and UI scale at 100%](https://media.craft.wiki/craft-anything/settings-general-96dda086c6f8.webp)

## Switch between Simple and Advanced

**Mode** has two choices:

- **Simple**: say what you want and it's handled for you.
- **Advanced**: every tool, the evidence and the logs.

The same switch is at the top right of the Make screen, and in the title bar while you are in Advanced mode.

| | Simple | Advanced |
|---|---|---|
| **Title bar** | The **Clean room** / **Deep** switch and the help menu | Also the AI picker, the **Simple** / **Advanced** switch and the gear |
| **Sidebar of the Make screen** | **New project**, your projects, **Settings** | Also **Workbench** |
| **Workbench** | Not shown | Lists, views, Inspector, evidence and console; see [Look inside a program](/apps/craft-anything/look-inside-a-program/) |

Both modes use the same engine and the same projects, so you can switch at any time.

## Choose where projects go

| Row | What it does |
|---|---|
| **New projects go in** | The folder new projects are created in. The line below shows the current folder. **Change…** picks another one. Unless you change it, it is `Documents/Craft Anything`. |
| **Also list projects from** | **Add a folder…** adds a folder of projects, or a project you started in a folder you picked, to the list in the sidebar. Removing one only takes it off the list. |
| **When a folder you pick has files** | What happens when you start a project in a folder that already has files. It starts as **Ask each time**. [Work on your own project](/apps/craft-anything/workflows/#work-on-your-own-project) explains the choices. |

## Pick a theme

**Theme** has three choices:

| Choice | What you get |
|---|---|
| **System** | Follows the light or dark appearance of your system. |
| **Studio** | The dark theme. |
| **Studio Light** | The light theme. |

The search has a quick way too: press **Ctrl+K** (**Cmd+K** on a Mac) and run **Switch light / dark theme**.

## Pick a language

Choose a language from the **Language** list. The list has the languages this release comes in.

## Make the interface bigger or smaller

**UI scale** changes the size of everything in the window. It is separate from your system's display scaling.

- Drag the slider, or type a percentage in the box below it.
- **Reset UI scale** goes back to 100%.
- From the keyboard, anywhere in the app: **Ctrl +** and **Ctrl −** make it bigger or smaller, and **Ctrl 0** resets it (**Cmd** on a Mac).

## The last two rows

| Row | What it does |
|---|---|
| **Raw agent stream** | **Show the Raw tab** adds a **Raw** tab to the console in Advanced mode. It shows everything each AI is sent and sends back, as it happens, with secrets hidden. It is kept in memory on your computer and never sent anywhere. |
| **Show the welcome again** | **Reset** runs the first-run steps again the next time the app starts. |

## Check for updates

The help menu, the **?** in the title bar, has **Check for Updates…**. [Install and update](/apps/craft-anything/install-update/) covers updating on each system.

## Keyboard shortcuts

| Action | Windows and Linux | Mac |
|---|---|---|
| Search for a command, such as **Settings** | Ctrl+K | Cmd+K |
| Make the interface bigger | Ctrl + | Cmd + |
| Make the interface smaller | Ctrl − | Cmd − |
| Reset the size | Ctrl 0 | Cmd 0 |

## Related

- [Tune how builds are checked](/apps/craft-anything/tune-how-builds-are-checked/)
- [Switch between Clean room and Deep](/apps/craft-anything/switch-clean-room-and-deep/)
- [Choose what the builder may do](/apps/craft-anything/workflows/#choose-what-the-builder-may-do)
- [Workflows](/apps/craft-anything/workflows/)
