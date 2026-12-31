---
title: Enter data and formulas
description: Type values, write formulas with cell references, copy them down a column with the fill handle and add totals with AutoSum in GridCraft.
sidebar:
  order: 10
type: guide
category: Enter and format
summary: Type values, write formulas, fill them down and add totals.
cover: https://media.craft.wiki/gridcraft/enter-formula-daa871559f4d.webp
parent: workflows
---

This guide builds a small list of orders: you type the values, write one formula that multiplies two cells, copy it down the column and add a total under it. The same steps work for any list.

## Type values

1. Click a cell and type. The status bar at the bottom left changes from **Ready** to **Enter**.
2. Press **Enter** to keep what you typed and move down, or **Tab** to move right. **Shift+Enter** moves up and **Shift+Tab** moves left.
3. Press **Escape** to leave the cell as it was.

To change a cell without typing it again, select it and press **F2**, or edit its content in the formula bar above the sheet.

GridCraft works out what kind of value you typed:

| You type | The cell holds |
| --- | --- |
| `42` or `24.5` | A number, aligned to the right |
| `12.5%` | The number 0.125, shown as 12.50% |
| `$1,200` | The number 1200, shown as $1,200 |
| `3/14/2026` or `2026-03-14` | A date |
| `Desk lamp` | Text, aligned to the left |
| `'00412` | Text. The apostrophe keeps the leading zeros and isn't shown |

To show a number another way, for example with two decimals, see [Format cells and numbers](/apps/gridcraft/format-cells-and-numbers/).

## Write a formula

A formula starts with `=` and can use the values of other cells.

1. Click the cell for the result, for example **F2**.
2. Type `=`, then the formula, for example `=D2*E2`. You can type a cell reference, or click the cell to put its reference into the formula.
3. Press **Enter**.

While you type, each reference gets its own color in the formula, and the cell it points to is outlined in the same color.

![A list of orders with the formula =D2*E2 being typed into cell F2: D2 is outlined in blue and E2 in red, matching the colors of the two references in the cell and in the formula bar, and the status bar reads Enter](https://media.craft.wiki/gridcraft/enter-formula-daa871559f4d.webp)

When you type a function name and its opening bracket, a hint under the cell lists the function's arguments and says what it does.

![The formula =SUM(F2:F11 being typed into cell F13 with the Formulas tab open: the range F2 to F11 is outlined, and a hint under the cell shows SUM(number1, [number2], ...) and the text Adds all the numbers in the arguments](https://media.craft.wiki/gridcraft/enter-sum-hint-81648c1fbfc6.webp)

The cell shows the formula's result. Select the cell to see the formula itself in the formula bar.

## Copy a formula down a column

A reference such as `D2` is relative: when you copy the formula one row down, it becomes `D3`. This is what lets one formula serve a whole column.

1. Select the cell with the formula.
2. Drag the small square at the bottom right corner of the selection (the fill handle) down over the cells to fill. Or double-click the fill handle: GridCraft fills down as far as the column next to it has data.

You can also select the formula cell together with the empty cells under it and press **Ctrl+D** (**⌘D** on a Mac).

To keep a reference on the same cell when the formula is copied, make it absolute. With the text cursor on the reference, press **F4**. Each press changes the reference, for example from `E2` to `$E$2` and then to `E$2`. A `$` before the column letter or the row number keeps that part fixed.

## Fill a series

The fill handle also continues a pattern:

| Start with | Dragging the fill handle gives |
| --- | --- |
| `January` | February, March, April |
| `Q1` | Q2, Q3 |
| A date | The following days |
| `5` and `10`, both selected | 15, 20, 25 |
| One number | The same number in every cell |

## Add a total with AutoSum

1. Click the empty cell under a column of numbers.
2. On the **Formulas** tab, click **AutoSum**. GridCraft writes a `SUM` formula for the numbers above the cell.

To total several columns at once, select the block of numbers and click **AutoSum**. A total appears under each column.

The arrow next to **AutoSum** offers **Average**, **Count Numbers**, **Max** and **Min** in place of **Sum**, and **More Functions…** opens the full list of functions.

For a quick answer without a formula, select some cells and read the status bar: it shows their **Average**, **Count** and **Sum**.

## Related guides

- [Format cells and numbers](/apps/gridcraft/format-cells-and-numbers/)
- [Sort and filter a list](/apps/gridcraft/sort-and-filter-a-list/)
- [Write formulas](/apps/gridcraft/workflows/#write-formulas) on the Workflows page, for names, formula auditing and regional formats
