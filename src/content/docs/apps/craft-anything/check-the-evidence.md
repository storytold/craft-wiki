---
title: Check the evidence behind a finding
description: Read the evidence ledger in the Advanced workbench, see how sure each finding is, open its proof, and record questions that are still open.
sidebar:
  order: 12
type: guide
category: Look inside
summary: See how sure each finding is, open its proof and record open questions.
cover: https://media.craft.wiki/craft-anything/evidence-ledger-proof-456437f1aeb2.webp
parent: workflows
---

Every tool that finds something saves a record of it, with how sure the result is and what it could not check. This guide shows where those records are in the Advanced workbench, how to read one, how to see what was already found without running anything again, and how to write down a question that is still open.

It follows on from [Look inside a program](/apps/craft-anything/look-inside-a-program/), which opens a target and fills the ledger with its first records.

## How sure a finding is

Each result and each record carries one of three badges:

| Badge | What it means |
|---|---|
| **Seen it** | Read directly from the target, such as its bytes, its strings or a function's assembly. |
| **Worked it out** | Computed from what was read, such as the list of functions or a call graph. |
| **Best guess** | An interpretation that can be wrong, such as pseudo-C from the built-in decompiler. |

## Read the ledger

1. In the workbench, choose the **Evidence** tab on the right. **Evidence ledger** lists every record of this session, newest first, with a count beside the title.
2. Read a record's card: the tool that made it, its badge and a one-line summary.
3. Click a record. It opens in the **Result** tab in the middle.

## Open the proof

A record in the **Result** tab starts with a card: the badge, the tool's name, the engine that produced it and the summary.

1. Click **Show me the proof** on the card.
2. Read what it adds:
   - **Where we found it**: the addresses the result comes from.
   - **What we couldn't check**: the limits of this result. Read these before you rely on it.
   - How much was covered, such as **Looked at everything**, then the engine and the system it ran on, then the record's id, which starts with `ev_`.
3. Click **The raw result** to see the full data the tool returned. The same data is shown as a tree below the card.

![The Evidence tab lists five records with Seen it, Best guess and Worked it out badges, and the newest, Native bytes show, is selected. In the Result tab its card is open at Show me the proof, with Where we found it and an address, What we couldn't check and one limit, a Looked at everything label, the engine and the record's id](https://media.craft.wiki/craft-anything/evidence-ledger-proof-456437f1aeb2.webp)

## See what was already found

The **Saved findings** list, the last icon on the left edge, groups the saved records by what they show: **Functions**, **Strings**, **Imports / Exports**, **Call graph**, **Decompiled** and **Other**, each with a count.

1. Choose **Saved findings**.
2. Click a group. Its records are listed below with their summary, the tool and the engine.
3. Click a record to open it in the **Result** tab.

Nothing runs again to show a saved record, so this is the quick way back to an earlier result.

## Record an open question

The **Unknowns** tab on the right lists **Open questions**: things that are not established yet. Add one with a tool:

1. Press **Ctrl+K** (**Cmd+K** on a Mac), type `core_unknown_add` and press **Enter**. The form **Record an open question** opens.
2. Type the question in **question**. It is the only required field.
3. Fill in the others if you want to:

   | Field | What it holds |
   |---|---|
   | **domain** | The area the question belongs to. Empty gives `general`. |
   | **severity** | How much it matters. Empty gives `medium`. |
   | **probes** | What would settle it. |
   | **evidence_for**, **evidence_against** | Records that point one way or the other. |

4. Press **Run**.

The question appears in the **Unknowns** tab with its severity, its status, **Open**, and its domain.

![The Unknowns tab shows one open question, When does the program send a report?, marked Medium, Open and general. On the left the Saved findings list shows its groups with counts and one record of eight functions, and at the bottom the Jobs tab lists the tools that ran, each with a check mark and its time](https://media.craft.wiki/craft-anything/evidence-open-questions-63ccb9a37441.webp)

## Follow what ran

The console at the bottom keeps two records of the work itself:

- **Jobs** lists each tool that ran, with a check mark when it finished and the time it took.
- **Log** has a line for each step in order, with the tool's id.

## Take the evidence with you

- **Export a report** saves the conversation and the evidence as a Markdown file. [Export a report](/apps/craft-anything/workflows/#export-a-report) says where to find it.
- On the command line, `craft-anything-cli report` writes the same kind of report from a project folder, as Markdown or HTML. See [Study a file from the command line](/apps/craft-anything/study-a-file-from-the-command-line/#write-a-report).

The command-line report has the sections **What we looked at**, **What we found**, **Open questions**, **How this was done** and **Evidence ledger**. **How this was done** names the mode, the engines and the limits of the results.

## Related

- [Look inside a program](/apps/craft-anything/look-inside-a-program/)
- [Find and run a tool](/apps/craft-anything/find-and-run-a-tool/)
- [Study a file from the command line](/apps/craft-anything/study-a-file-from-the-command-line/)
- [Workflows](/apps/craft-anything/workflows/)
