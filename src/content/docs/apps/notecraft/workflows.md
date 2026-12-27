---
title: Workflows
description: Page formats, syncing, importing notes, looking inside a page, the CLI and AI agents in NoteCraft.
sidebar:
  order: 3
---

:::note[Third-Party Application]
NoteCraft is an independent open-source application maintained by AlienTech Software. Each topic here has a longer [how-to guide](https://github.com/AlienTechSoftware/notecraft/tree/main/docs/how-to) in the NoteCraft repository.
:::

## How your notes are stored

A notebook is a folder, and so is everything inside it:

```text
NoteCraft/                    the notebooks folder
  my-notebook/                notebook
    work/                     section group
      projects/               section
        project-x/            page: index.html + assets/
          meeting-notes/      sub-page: index.md + assets/
    ideas/                    section
```

A page carries its own title, id and dates inside its file, so it is still a page after it is copied, moved or synced. To move a notebook, section or page, move its folder: the page keeps its pictures because they live inside it.

To use another notebooks folder, start NoteCraft with `notecraft --notebooks <folder>` or set the `NOTECRAFT_NOTEBOOKS` environment variable.

## Choose the page format

| Format | File | Good for |
| --- | --- | --- |
| **HTML** (the default) | `index.html` | Rich layout, and pages that came from somewhere else |
| **CommonMark + GFM** | `index.md` | Clean diffs and merges, and reading the file by itself |

Both are edited the same way. Pick the format when you add a page, section or notebook, or set the default for new pages in the **New pages** box at the right of the status bar. Changing a setting never rewrites pages that already exist.

## Sync a notebook

NoteCraft has no sync of its own. Put a notebook where your sync tool already looks, and that tool copies the files.

- **File › New › Cloud storage** has a button for each cloud folder NoteCraft finds on your computer, and makes the notebook there.
- **File › Open › Cloud storage** opens a notebook that is already in a cloud folder.
- **File › Info** says which cloud a notebook is stored in.

NoteCraft finds the folders of OneDrive, Google Drive, Dropbox, kDrive, Nextcloud, ownCloud and iCloud Drive on Windows, macOS and Linux. For any other folder, such as Syncthing's, use **Browse**. NoteCraft never signs in to these services and never uploads anything: the provider's own app does the syncing, so it has to be installed and running on each device.

## Move your notes in

- **OneNote files:** choose **File › Open › Import notebook folder** for a notebook's folder of `.one` section files, or **Import File** for one section or a `.onepkg` package. The folder becomes one new notebook with its sections, pages, sub-pages, pictures, attachments, handwriting and tags.
- **Obsidian vault:** choose **Import Obsidian vault** to bring in a vault with its links between pages, pictures and attached files.

The source is never changed, and each import creates a new notebook. Sections that could not be read are listed with their reasons in `import-errors.txt` inside the imported notebook. Password-protected sections are not read yet, so unlock them first.

From the command line:

```sh
notecraft-cli import onenote <folder> --dry-run     # show what would be imported
notecraft-cli import onenote <folder>
notecraft-cli import obsidian <vault>
```

## Look inside a page

The **< >** button at the bottom left of the window opens the page's folder: every file the page owns on the left and the one you pick on the right. You can read and edit the whole page file, and a file that nothing on the page uses is marked.

## Draw, record and dictate

- The **Draw** tab has pens, pencils and highlighters with pressure, erasers, lasso selection, shapes and a ruler, and converts ink to text or shapes.
- The **Insert** tab adds audio and video recordings to the page.
- Dictation runs on your computer and is included in the Linux, Windows and macOS packages. Review the transcript, then insert it.

## Equations and diagrams

Write TeX maths inline or as a display equation, with a gallery to start from. Mermaid diagrams and charts (flowcharts, sequence diagrams, Gantt charts, pie, bar and line charts and more) are drawn in the page where they stand. Click one to edit its source.

## Make it yours

- Right-click a notebook, section group or section and choose **Colour** to pick one of nine colours.
- Use the sun or moon switcher in the title bar to change between the 12 light and dark themes.
- Press **Ctrl+F1**, or double-click a ribbon tab, to fold the ribbon to its tab names.
- Press **Ctrl+M** for a second note window and **Ctrl+Shift+M** for Quick Notes.

## Automation and the CLI

Every action in the window is a command with an id, and `notecraft-cli` runs the same ones:

```sh
notecraft-cli commands                                  # every command and its parameters
notecraft-cli run notebook.create name=Work
notecraft-cli run node.create parent=work kind=page title="First page"
notecraft-cli tree
notecraft-cli search "quarterly"
```

## AI agents (MCP)

`notecraft-cli mcp` is an MCP server on standard input and output, so an assistant can read and write your notes without a cloud account. There is no network listener and nothing is uploaded.

```json
{
  "mcpServers": {
    "notecraft": {
      "command": "notecraft-cli",
      "args": ["mcp"]
    }
  }
}
```

- `notecraft-cli mcp --notebooks <folder>` uses another notebooks folder.
- `notecraft-cli mcp --connect <port>` drives a running window, so the assistant sees what you see. Start the window with `notecraft --control 0` to open a free port. It prints nothing: the port number is the end of the name of the `control-key.local-PORT` file it writes.

The tools cover the notebook tree, search, reading and writing pages, making notebooks and pages, and running any command by id. Deleting is not a tool of its own. See [Connect an AI assistant](/apps/connect-ai/overview/) for client setup, and the [MCP reference](https://github.com/AlienTechSoftware/notecraft/blob/main/docs/mcp.md) for details.
