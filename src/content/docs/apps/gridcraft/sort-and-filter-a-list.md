---
title: Sort and filter a list
description: Sort a list by one or several columns and show only the rows you need with filter buttons in GridCraft.
sidebar:
  order: 13
type: guide
category: Analyze data
summary: Sort by several columns and show only the rows you need.
cover: https://media.craft.wiki/gridcraft/sort-dialog-ebe915c8c389.webp
parent: workflows
---

This guide sorts a list of orders by region and then by amount, and filters it to show some regions only. Sorting changes the order of the rows. Filtering hides rows without changing or deleting them.

## Prepare the list

GridCraft works on the block of filled cells around the active cell, so you don't have to select the whole list first.

- Give every column a heading in the first row.
- Leave no empty row or column inside the list.
- Keep an empty row between the list and anything under it, such as a total. A total that touches the list is sorted and filtered with it.

## Sort by one column

1. Click any cell in the column to sort by.
2. On the **Data** tab, click **Sort A to Z** or **Sort Z to A**, the two small buttons at the left of **Sort**.

The whole rows move together, and the heading row stays at the top. Numbers sort from smallest to largest with **Sort A to Z**.

The same commands are in **Home › Sort & Filter**, and in the menu that opens when you right-click a cell.

## Sort by several columns

1. Click any cell in the list.
2. Choose **Data › Sort**. The **Sort** dialog opens with one level.
3. In the **Sort by** row, choose the first column under **Column** and a direction under **Order**.
4. Click **Add Level**, and in the new **Then by** row choose the next column and its direction.
5. Choose **OK**.

![The Sort dialog beside a list of orders, with two levels: Sort by Region, on Cell Values, A to Z, then by Total, on Cell Values, Largest to Smallest. My list has headers is selected](https://media.craft.wiki/gridcraft/sort-dialog-ebe915c8c389.webp)

Rows are sorted by the first level. Rows with the same value there are sorted by the next level.

| Control | What it does |
| --- | --- |
| **Add Level**, **Delete Level**, **Copy Level** | Add a level, or remove or copy the selected one |
| The up and down arrows | Move the selected level before or after the others |
| **My list has headers** | Keeps the first row in place and shows its names under **Column**. Turn it off for a list without headings |
| **Sort On** | **Cell Values**, **Cell Color** or **Font Color** |
| **Order** | **A to Z** or **Z to A** for text, **Smallest to Largest** or **Largest to Smallest** for numbers |

If a sort isn't what you wanted, press **Ctrl+Z** (**⌘Z** on a Mac) to put the rows back.

## Filter rows

1. Click any cell in the list.
2. Choose **Data › Filter**, or press **Ctrl+Shift+L**. A button appears in each heading.
3. Click the button of the column to filter by.
4. Clear the check boxes of the values to hide. **(Select All)** selects or clears all of them. In a long list, type in **Search** to narrow the values.
5. Choose **Apply**.

![The filter menu of the Region column open over a sorted list: Sort Ascending and Sort Descending at the top, then a Search box and check boxes for Select All, East, North, South and West with only North and South selected, and the Clear Filter and Apply buttons](https://media.craft.wiki/gridcraft/filter-menu-5783f1752581.webp)

Rows that don't match are hidden, and their row numbers are skipped at the left of the sheet. You can filter by more than one column: a row shows only when it passes every filter.

**Sort Ascending** and **Sort Descending** at the top of the menu sort the list by that column.

A quick way to filter is to right-click a cell that holds the value you want and choose **Filter by Selected Cell's Value**.

## Show all rows again

- For one column, open its filter menu and choose **Clear Filter**.
- For the whole list, choose **Data › Clear**.
- To remove the filter buttons too, choose **Data › Filter** again.

After you change values in a filtered list, choose **Data › Reapply** to filter again with the same choices.

## Related guides

- [Summarize data with a pivot table](/apps/gridcraft/summarize-data-with-a-pivot-table/)
- [Highlight values with conditional formatting](/apps/gridcraft/highlight-values-with-conditional-formatting/)
- [Sort, filter and clean up data](/apps/gridcraft/workflows/#sort-filter-and-clean-up-data) on the Workflows page, for the advanced filter, duplicates and data validation
