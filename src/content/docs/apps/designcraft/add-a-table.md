---
title: Add a table
description: Insert a table in a DesignCraft text frame, fill it in, add a header row, and change its rows, columns and cells.
sidebar:
  order: 14
type: guide
category: Text and tables
summary: Insert a table in a text frame, add a header row, and change rows, columns and cells.
cover: https://media.craft.wiki/designcraft/table-fad73e3c6364.webp
parent: workflows
---

A table in DesignCraft lives inside a text frame, at a place in the text, and moves with the text around it. This page shows how to insert a table, fill it in, mark its header row, and change its rows, columns and cells.

Shortcuts on this page use **Ctrl**. On a Mac, use **⌘** in place of **Ctrl**, and **Option** in place of **Alt**.

## Insert a table

1. Choose the **Type Tool** (**T**) and click in a text frame where the table belongs. For a table with a heading above it, type the heading, press **Enter** and leave the cursor on the new line.
2. Choose **Table › Insert Table…** (**Ctrl+Alt+Shift+T**).
3. Set the size of the table. The table below lists the fields.
4. Click **OK**.

![The Insert Table dialog over a newsletter spread. Under Table Dimensions it has Body Rows 4, Columns 3, Header Rows 1 and Footer Rows 0, and below them Table Style set to Basic Table](https://media.craft.wiki/designcraft/insert-table-b636dd29f81e.webp)

| Field | What it sets |
| --- | --- |
| **Body Rows** | The rows that hold the data. |
| **Columns** | The number of columns. |
| **Header Rows** | Rows at the top for the column titles. |
| **Footer Rows** | Rows at the bottom, for totals or a note. |
| **Table Style** | The look of the table. **[Basic Table]** is the plain style every document has. |

The new table is as wide as the frame, with columns of equal width.

## Fill in the table

Click in a cell with the **Type Tool** and type. A cell holds text like a small text frame does, so you can format it with the same paragraph and character styles as the rest of the document.

**Table › Select** has **Select Row**, **Select Column** and **Select Table** for the row, column or table the cursor is in.

![The finished table in the right column of page 3, under the bold heading Moorings by quay. Its tinted header row reads Quay, Rings and Ladders, and four body rows list East, North, West and Breakwater with their numbers. The cell East is selected. The Table panel at the bottom right shows Cell Type, Move buttons for rows and columns, Table Style Basic Table, Cell Style None, Rows 5, Columns 3, a Row Height of At Least 0p3 and a Column Width of 7p0](https://media.craft.wiki/designcraft/table-fad73e3c6364.webp)

## Use the Table panel

Open the panel with **Window › Type & Tables › Table** (**Shift+F9**). It works on the cell, row or column the cursor is in.

| Control | What it does |
| --- | --- |
| **Cell Type** | **Text** makes the cell hold text. **Graphic…** makes it hold a picture. |
| **Move** | **Row ↑** and **Row ↓** move the row up or down. **Col ←** and **Col →** move the column left or right. |
| **Table Style** and **Cell Style** | Apply a saved table or cell style. |
| **Rows** and **Columns** | The size of the table. |
| **Row Height** | **At Least** lets the row grow with its text, starting from the height you type. |
| **Column Width** | The width of the column. |
| **Distribute Rows Evenly** | Gives the selected rows the same height. |

## Add and remove rows and columns

Put the cursor in a cell, then use the **Table** menu.

| To do this | Choose |
| --- | --- |
| Add a row | **Table › Insert › Insert Row Above** or **Insert Row Below** |
| Add a column | **Table › Insert › Insert Column Left** or **Insert Column Right** |
| Remove the row or column the cursor is in | **Table › Delete › Delete Row** or **Delete Column** |
| Remove the whole table | **Table › Delete › Delete Table** |
| Make rows or columns the same size | **Table › Distribute Rows Evenly** or **Distribute Columns Evenly** |
| Jump to a row in a long table | **Table › Go to Row…** |

## Mark header and footer rows

Header rows hold the column titles. If you didn't ask for one in the **Insert Table** dialog, you can turn the top row into one later.

1. Click in the top row.
2. Choose **Table › Convert Rows › To Header**.

**To Footer** does the same for a row at the bottom of the table, and **To Body** turns a header or footer row back into an ordinary row.

## Merge and split cells

1. Select the cells you want to join.
2. Choose **Table › Merge Cells**. The cells become one.

**Table › Unmerge Cells** undoes a merge. **Table › Split Cell Horizontally** and **Split Cell Vertically** divide one cell in two.

## Change how cells look

- **Table › Cell Options › Strokes and Fills…** sets the lines around the selected cells and the color behind them. The header row in the picture above has a light tint of cyan.
- **Table › Cell Options › Diagonal Lines…** draws a line across a cell from corner to corner.
- **Table › Table Options › Alternating Fills…** tints every other row or column, which makes a wide table easier to read.

## Turn text into a table, and back

Text with a tab between the columns and a new paragraph for each row converts straight to a table.

1. Select the paragraphs with the **Type Tool**.
2. Choose **Table › Convert Text to Table…**.
3. Choose what separates the columns and the rows, and click **OK**.

**Table › Convert Table to Text…** does the reverse. A spreadsheet file placed with **File › Place…** also comes in as a table.

## Related guides

- [Format text with styles](/apps/designcraft/format-text-with-styles/)
- [Thread text across frames](/apps/designcraft/thread-text-across-frames/)
- [Place and fit pictures](/apps/designcraft/place-and-fit-pictures/)
