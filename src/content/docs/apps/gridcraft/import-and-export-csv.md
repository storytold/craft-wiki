---
title: Import and export CSV files
description: Open a CSV file in GridCraft, see how its values are converted, keep your work as a workbook, and export a sheet as CSV again.
sidebar:
  order: 16
type: guide
category: Files and printing
summary: Open CSV files, keep your work as .xlsx, and export a sheet as CSV.
cover: https://media.craft.wiki/gridcraft/csv-opened-5c0e534087ec.webp
parent: workflows
---

A CSV file is plain text with one row per line and commas between the values. Many programs can write and read it. This guide opens a CSV file, shows what GridCraft changes on the way in, and writes a sheet back out as CSV.

## Open a CSV file

1. Choose **File › Open**, or press **Ctrl+O** (**⌘O** on a Mac).
2. Choose the file. GridCraft opens **.csv**, **.tsv** and **.txt** files this way.

**Data › Get Data (Text/CSV)** opens the same file chooser.

The file opens as a workbook of its own with one sheet. The title bar shows the file's name, and the sheet is named after the file.

![A CSV file named inventory.csv open in GridCraft with one sheet named inventory: the Code column holds 412, 77, 1530, 981 and 2204 as right-aligned numbers, the Received column holds dates, and the other columns hold text and numbers](https://media.craft.wiki/gridcraft/csv-opened-5c0e534087ec.webp)

## Check how the values were converted

GridCraft reads each value the way it would if you typed it into a cell:

| In the file | In the sheet |
| --- | --- |
| `42` or `11.80` | A number. `11.80` is shown as 11.8 |
| `2026-03-02` | A date |
| `Desk lamp` | Text |
| `00412` | The number 412. The leading zeros are gone |

Look at columns of codes, such as product numbers or postal codes, before you go on. If their leading zeros matter, keep the original file as it is: saving the opened file as CSV writes `412`, not `00412`.

To make numbers easier to read, apply a number format. See [Format cells and numbers](/apps/gridcraft/format-cells-and-numbers/).

## Keep your work as a workbook

A CSV file holds values only. It can't keep formulas, formatting, column widths, charts or more than one sheet. Pressing **Ctrl+S** in a workbook you opened from a CSV file writes the file as CSV again, so those things are lost when you close it.

To keep them:

1. Choose **File › Save As**.
2. Under **Save as type**, choose **Excel Workbook (\*.xlsx)**.
3. Choose where to save.

## Export a sheet as CSV

1. Open the sheet you want to export. Only the active sheet is written.
2. Choose **File › Export**.
3. Under **Change File Type**, choose **CSV (Comma delimited)**.
4. Choose where to save.

![The Export page of the File view: Create PDF at the top, and under Change File Type the choices CSV (Comma delimited), which saves the active sheet as comma-separated text, and Web Page (.html)](https://media.craft.wiki/gridcraft/export-page-b262995cb162.webp)

The export is a copy. Your workbook keeps its own file and stays open.

What ends up in the file:

- Each cell is written as the sheet shows it. A cell that shows `$24.50` is written as `$24.50`, and a formula is written as its result.
- To export plain numbers, set the cells to the **General** number format first.

**File › Save As** with **CSV UTF-8 (Comma delimited) (\*.csv)** under **Save as type** also writes a CSV file.

## Related guides

- [Enter data and formulas](/apps/gridcraft/enter-data-and-formulas/)
- [Sort and filter a list](/apps/gridcraft/sort-and-filter-a-list/)
- [Your files](/apps/gridcraft/overview/#your-files) on the overview page, for every file type GridCraft opens
