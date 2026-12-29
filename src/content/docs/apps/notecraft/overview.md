---
title: NoteCraft
description: Independent open-source note-taking app for the Craft ecosystem. Notebooks, sections and pages are plain folders and files on your device, synced by any tool you choose.
sidebar:
  order: 0
---

:::note[Third-Party Application]
NoteCraft is an independent, community-developed application created and maintained by **AlienTech Software** and the NoteCraft contributors. It is not developed, endorsed or officially maintained by ArtCraft, but follows the architecture and conventions of the Craft apps.
:::

NoteCraft is an open-source note-taking app written in Rust. Notebooks, sections, pages, pictures and attachments are ordinary folders and files on your device, so you choose how to sync and back them up. There is no NoteCraft server and no account. You write straight on the page in its finished look, under a ribbon with coloured notebooks and sections, tags and to-do boxes. It is a native, GPU-rendered app with no Electron or web view, and it also runs in a browser tab.

![NoteCraft with the Home tab of the ribbon open, a tree of notebooks and sections on the left, and a page with a checklist, a numbered list, a table and an equation](/assets/uploads/notecraft/hero.webp)

[Try NoteCraft in your browser](https://notecraft.cloud/), no install required. Notes made there are discarded when you reload or close the tab.

## Features

- **Your notes are files:** a notebook is a folder, and a page is `index.html` or `index.md` with its pictures beside it. Open them in any editor, search them, or put them in git.
- **Two page formats:** HTML for rich layouts or CommonMark for plain Markdown text, chosen per page, per section or per notebook.
- **Free-form pages:** a page is a sheet of boxes you can move and resize, and sub-pages nest as deep as you like.
- **Rich content:** headings, lists, tables, tags, TeX equations and Mermaid diagrams and charts, drawn in the page as you write.
- **Drawing:** pens, pencils and highlighters with pressure, erasers, shapes, a ruler, and ink converted to text or shapes.
- **Recording and dictation:** audio and video recordings on the page, and local dictation that never leaves your computer.
- **Search and review:** search across every page of every notebook, spelling and a thesaurus, page versions and password-protected sections.
- **Sync on your terms:** put a notebook in the folder OneDrive, Google Drive, Dropbox, Nextcloud, Syncthing or iCloud already watches.
- **Import:** bring in OneNote `.one` section files and `.onepkg` packages, or an Obsidian vault.
- **Languages and themes:** the interface in 22 languages, including right-to-left scripts, and 12 light and dark themes.
- **Automation and AI agents:** every action is a command you can run from the CLI, a control channel or an MCP server.

## Status

NoteCraft is in alpha. It runs and it is tested, but it is not finished, and the folder format can still change before version 0.1. Keep a backup of any notebook you care about. The desktop builds are not code-signed yet, so Windows and macOS warn you before running them (see [Install and update](/apps/notecraft/install-update/)). It is used most on Windows and Linux; macOS and Android get less testing. What NoteCraft can't do yet is listed in its [gaps list](https://github.com/AlienTechSoftware/notecraft/blob/main/docs/gaps.md) and [roadmap](https://github.com/AlienTechSoftware/notecraft/blob/main/ROADMAP.md).

## Documentation guides

- [Getting started](/apps/notecraft/getting-started/): open the Welcome notebook, make a notebook of your own and write a first page.
- [Install and update](/apps/notecraft/install-update/): installers for Windows, macOS, Linux, FreeBSD, Android and the browser.
- [Workflows](/apps/notecraft/workflows/): page formats, syncing, importing notes, looking inside a page and automation.
- [Troubleshooting](/apps/notecraft/troubleshooting/): installer warnings, logs and known limits.

## Project links

- [NoteCraft website](https://notecraft.cloud/)
- [NoteCraft on GitHub](https://github.com/AlienTechSoftware/notecraft)
- [How-to guides](https://github.com/AlienTechSoftware/notecraft/tree/main/docs/how-to)
- [Issue tracker](https://github.com/AlienTechSoftware/notecraft/issues)
- [NoteCraft Discord](https://discord.gg/63P7scMPyt)

NoteCraft is free and open source (MIT or Apache-2.0). It is not affiliated with Microsoft.
