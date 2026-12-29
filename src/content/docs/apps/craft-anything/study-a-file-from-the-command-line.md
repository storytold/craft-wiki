---
title: Study a file from the command line
description: Take a first look at a file with craft-anything-cli, run single tools on it, keep the evidence in a project folder and write a report.
sidebar:
  order: 13
type: guide
category: Look inside
summary: First look, single tools, a project folder for the evidence, and a report.
parent: workflows
---

`craft-anything-cli` runs the same tools as the app without opening a window. This guide takes a first look at a file, runs single tools on it, keeps the evidence in a project folder, records an open question and writes a report. None of it needs an AI.

The examples use a small sample program named `thermostat` in the current folder. It is not part of Craft Anything: put the path of your own file wherever a command says `thermostat`, in quotes if it contains a space (`"My Files/program"`). [Workflows](/apps/craft-anything/workflows/#from-the-command-line) covers the commands that build, and [Troubleshooting](/apps/craft-anything/troubleshooting/) says where the program is on each system.

## Start the program

The examples start the program as `craft-anything-cli`. Two kinds of install start it another way, so replace `craft-anything-cli` at the start of each command:

| Install | Write this in place of `craft-anything-cli` |
|---|---|
| Flatpak | `flatpak run --command=craft-anything-cli ai.storyteller.craft-anything` |
| AppImage | `<AppImage> --cli`, unless you made a link to the AppImage named `craft-anything-cli` |

For example, with the Flatpak:

```bash
flatpak run --command=craft-anything-cli ai.storyteller.craft-anything --deep --format text triage thermostat
```

The Flatpak can read your home folder but not write to it. Commands that write a project folder, a report or an evidence file need a folder the Flatpak may write to, such as `Documents/Craft Anything`: change to that folder first and give the file you study by its full path.

## Options that go before the command

These options work with every command. Put them before the command's name:

| Option | What it does |
|---|---|
| `--deep` | Deep mode for this run: tools may read a target's code, files and page source. |
| `--clean-room` | Clean room for this run, whatever Settings say. |
| `--project <folder>` | A project folder whose name ends in `.cany`. Evidence and open questions are kept there. It is created if it is missing. |
| `--format <format>` | How the result is printed: `json` (the default), `jsonl`, `md`, `text`, `csv` or `tsv`. |
| `--allow-run` | Lets tools that run code or change a device go ahead without asking. |

Reading inside a file needs Deep mode. In Clean room the tools in this guide stop with this message:

```text
error: This looks inside the original (its code, files or page source), which Clean room never does.
fix: Turn on Deep mode: the switch in the title bar or Settings, `settings_set deep_mode true`, or `--deep` on the CLI.
```

[Switch between Clean room and Deep](/apps/craft-anything/switch-clean-room-and-deep/) explains the two modes.

## Take a first look

`triage` opens a file and says what it is. The output below is shortened:

```bash
craft-anything-cli --deep --format text triage thermostat
```

```text
thermostat is a program for Linux, built for x86_64 (64-bit).
[ev_5fd0…; inferred]
architecture: x86_64
bits: 64
entry_point: 0x401126
format: elf
format_name: ELF (Linux, Android, BSD)
kind: executable
next_steps:
  -
    tool: core_overview_show
    why: a one-page summary: sections, imports, counts
  -
    tool: native_functions_list
    why: every function we found
```

The first line is the answer in plain words. The second is the id of the evidence record and how sure it is. `next_steps` names the tools worth running next and why.

## Run one tool

Every tool is a command. Its name is the tool's id with dashes in place of underscores, and a tool that works on a file takes the file's path first:

```bash
craft-anything-cli commands                                              # every tool, by group
craft-anything-cli --format text commands                                # the same as a plain list
craft-anything-cli native-strings-browse --help                          # one tool's options
craft-anything-cli --deep --format text native-strings-browse thermostat
craft-anything-cli --deep --format text native-functions-list thermostat
craft-anything-cli --deep --format text native-strings-find thermostat --pattern report
```

`native-strings-browse` lists each string with its address, encoding, file offset, section and how many places refer to it. `native-functions-list` lists each function with its address, name, size and how it was found. `native-strings-find` lists each match with the functions that refer to it.

Many tools return their results in pages. `--limit` sets how many items a page has and `--offset` where it starts; a tool's `--help` gives its limits.

A tool's options can also be given as one JSON object with `--json '{...}'`, from a file with `@params.json`, or from standard input with `-`.

## Keep the evidence in a project folder

These commands create `thermostat.cany` in the current folder, so run them in a folder you can write to. Without `--project`, a command does not see the evidence of the command before it. With it, each command adds its evidence to the same folder:

```bash
craft-anything-cli --deep --project thermostat.cany triage thermostat
craft-anything-cli --deep --project thermostat.cany native-functions-list thermostat
craft-anything-cli --project thermostat.cany --format text core-evidence-show --detail summary
```

The folder holds `project.toml` and the folders `evidence`, `unknowns`, `journal` and `annotations`.

`core-session-show` prints the state of a project: its name and path, the mode, and how many evidence records and open questions it has.

## Record an open question

Write down what you could not establish yet, so that it ends up in the report:

```bash
craft-anything-cli --project thermostat.cany core-unknown-add --question "When does the program send a report?"
craft-anything-cli --project thermostat.cany --format text core-unknowns-show
```

A new question has the severity `medium` and the domain `general` unless you give `--severity` and `--domain`. `--probes` holds what would settle it.

## Write a report

```bash
craft-anything-cli --project thermostat.cany report --out report.md
craft-anything-cli --project thermostat.cany report --html --out report.html
```

`report` writes Markdown, or one self-contained HTML page with `--html`. Without `--out` it prints the report. `--no-evidence` leaves out the list of evidence records at the end.

The report has these sections:

| Section | What it holds |
|---|---|
| **What we looked at** | The targets and their kind. |
| **What we found** | The findings recorded in the project. |
| **Open questions** | Each open question with its severity and status. |
| **How this was done** | The mode, the engines and the limits of the results. |
| **Evidence ledger** | Each record's id, tool, summary and how sure it is. |

## Move evidence to another computer

`core-evidence-export` writes every evidence record and open question of a project to one JSON file, and `core-evidence-import` loads such a file. Records that were changed after the export are rejected on import.

```bash
craft-anything-cli --project thermostat.cany core-evidence-export --path /tmp/thermostat-evidence.json
```

`--path` must be a full path. Add `--overwrite` to replace a file that is already there.

On the other computer, copy the file over and load it into a project. The project is created if it is missing:

```bash
craft-anything-cli --project thermostat.cany core-evidence-import --path /tmp/thermostat-evidence.json
```

The reply says how many records were imported, which were rejected and how many open questions were added.

## Related

- [Look inside a program](/apps/craft-anything/look-inside-a-program/)
- [Find and run a tool](/apps/craft-anything/find-and-run-a-tool/)
- [Check the evidence behind a finding](/apps/craft-anything/check-the-evidence/)
- [From the command line](/apps/craft-anything/workflows/#from-the-command-line)
- [From an AI agent (MCP)](/apps/craft-anything/workflows/#from-an-ai-agent-mcp)
