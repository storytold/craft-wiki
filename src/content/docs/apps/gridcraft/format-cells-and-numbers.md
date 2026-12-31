---
title: Format cells and numbers
description: Show numbers as currency, percentages or dates, set fonts, borders and alignment in Format Cells, and apply ready-made cell styles in GridCraft.
sidebar:
  order: 11
type: guide
category: Enter and format
summary: Number formats, the Format Cells dialog and cell styles.
cover: https://media.craft.wiki/gridcraft/format-cell-styles-3ef31acacda8.webp
parent: workflows
---

This guide shows how to change the way cells look without changing what they hold: number formats such as currency and dates, the **Format Cells** dialog for everything else, and cell styles for headings and totals.

## Choose a number format

A number format changes how a value is shown. The value itself stays the same, so formulas keep working with the full number.

1. Select the cells.
2. On the **Home** tab, open the number format box. It shows the format of the active cell, such as **General**.
3. Choose a format.

| Format | 1234.5 is shown as |
| --- | --- |
| **General** | 1234.5 |
| **Number** | 1234.50 |
| **Currency** | $1,234.50 |
| **Accounting** | $ 1,234.50, with the symbols and decimal points of a column lined up |
| **Short Date**, **Long Date**, **Time** | A date or a time |
| **Percentage** | A percentage. 0.125 is shown as 12.50% |
| **Fraction** | A whole number and a fraction |
| **Scientific** | 1.23E+03 |
| **Text** | Exactly what you type |

The buttons under the box are shortcuts: **Accounting Number Format** (**$**), **Percent Style** (**%**), **Comma Style** (**,**), **Increase Decimal** and **Decrease Decimal**.

## Open Format Cells

**Format Cells** holds every formatting option in one place. To open it, select the cells and press **Ctrl+1** (**⌘1** on a Mac). You can also right-click the selection and choose **Format Cells…**, or choose **More Number Formats…** at the bottom of the number format box.

![The Format Cells dialog on its Number tab beside a list of orders: Currency is selected under Category, the Sample reads $24.50, and the Type box holds the format code with a list of other codes under it](https://media.craft.wiki/gridcraft/format-cells-dialog-9d4d105ccd15.webp)

| Tab | What you set there |
| --- | --- |
| **Number** | The **Category**, with a **Sample** of the active cell. **Type (custom format code)** holds the format's code |
| **Alignment** | **Horizontal** and **Vertical** alignment, **Indent**, **Wrap text**, **Shrink to fit**, **Orientation (degrees)** and **Reading direction** |
| **Font** | **Size**, **Color**, **Bold**, **Italic**, underline, **Strikethrough**, **Superscript** and **Subscript** |
| **Border** | Lines around and between the selected cells |
| **Fill** | The **Background Color** |
| **Protection** | **Locked** and **Hidden**. They take effect when you protect the sheet with **Review › Protect Sheet** |

### Write your own format code

On the **Number** tab, click a code in the list under **Type (custom format code)**, or type your own in the box. The **Sample** shows the result as you go.

| Code | 1234.56 is shown as |
| --- | --- |
| `0` | 1235 |
| `0.00` | 1234.56 |
| `#,##0` | 1,235 |
| `#,##0.00` | 1,234.56 |

Date codes such as `m/d/yyyy` and `d-mmm-yy`, and time codes such as `h:mm AM/PM`, are in the same list.

## Apply a cell style

A cell style sets font, fill, border and number format in one step. Use styles for headings and totals so they look the same on every sheet.

1. Select the cells.
2. On the **Home** tab, click **Cell Styles**.
3. Click a style.

![The Cell Styles gallery open on the Home tab, with the groups Good, Bad and Neutral, Data and Model, Titles and Headings, Themed Cell Styles and Number Format. In the list behind it, row 1 has the Heading 3 style and row 13 the Total style](https://media.craft.wiki/gridcraft/format-cell-styles-3ef31acacda8.webp)

| Group | Styles |
| --- | --- |
| **Good, Bad and Neutral** | **Normal**, **Bad**, **Good**, **Neutral** |
| **Data and Model** | **Calculation**, **Check Cell**, **Explanatory Text**, **Input**, **Linked Cell**, **Note**, **Output**, **Warning Text** |
| **Titles and Headings** | **Heading 1** to **Heading 4**, **Title**, **Total** |
| **Themed Cell Styles** | **Accent1** to **Accent6**, each also at 20%, 40% and 60% strength |
| **Number Format** | **Comma**, **Comma [0]**, **Currency**, **Currency [0]**, **Percent** |

**Normal** puts a cell back to the default look.

## Copy or remove formatting

- To copy formatting, select a cell that looks right, click **Format Painter** (the brush button next to **Paste**), then select the cells to format. Double-click **Format Painter** to keep it on for several selections.
- To remove formatting and keep the values, select the cells and choose **Clear › Clear Formats** on the **Home** tab. **Clear** is the eraser button near the right end of the tab.

## Fix a cell that shows `######`

A cell shows `######` when its column is too narrow for the formatted number. Select the column and choose **Format › AutoFit Column Width** on the **Home** tab, or choose **Format › Column Width…** to set a width yourself. You can also drag the right edge of the column's heading.

## Related guides

- [Highlight values with conditional formatting](/apps/gridcraft/highlight-values-with-conditional-formatting/)
- [Enter data and formulas](/apps/gridcraft/enter-data-and-formulas/)
- [Set up a sheet for printing](/apps/gridcraft/set-up-a-sheet-for-printing/)
