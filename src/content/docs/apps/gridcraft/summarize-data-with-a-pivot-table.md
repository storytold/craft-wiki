---
title: Summarize data with a pivot table
description: Build a pivot table in GridCraft that totals a list by row and column fields, change how values are summarized, and refresh it after the data changes.
sidebar:
  order: 15
type: guide
category: Analyze data
summary: Total a list by rows and columns, and change how values are summarized.
cover: https://media.craft.wiki/gridcraft/pivot-fields-db4a0a545ec4.webp
parent: workflows
---

A pivot table answers questions such as "how much did each region sell of each product?" without any formulas. This guide makes one from a list of orders, arranges its fields, changes the calculation and refreshes it.

## Check the source list

A pivot table reads a list where every column has a heading in the first row and every row is one record. The headings become the field names. Leave no empty rows inside the list.

## Create the pivot table

1. Click any cell in the list.
2. Choose **Insert › PivotTable**.

GridCraft adds a new sheet in front of the current one, puts the report there, and shows the **PivotTable Fields** pane at the right. If the pane isn't showing, click a cell of the report.

## Choose the fields

The top of the pane lists the fields under **Choose fields to add to report**. The lower part has the four areas of the report.

| Area | What a field does there |
| --- | --- |
| **Rows** | Each different value gets a row |
| **Columns** | Each different value gets a column |
| **Values** | The field is summarized in the cells of the report, for example as a sum |
| **Filters** | The field is shown above the report |

1. Select the check box of a field to add it. A field of numbers goes to **Values**, and any other field goes to **Rows**.
2. To move a field, click it in its area and choose **Move to Row Labels**, **Move to Column Labels**, **Move to Report Filter** or **Move to Values**.
3. To take a field out, clear its check box, or choose **Remove Field** in its menu.

![A pivot table on a new sheet with regions down the side, products across the top, a sum of the totals in the cells and grand totals. The PivotTable Fields pane at the right has Region, Product and Total selected, with Product in Columns, Region in Rows and Sum of Total in Values](https://media.craft.wiki/gridcraft/pivot-fields-db4a0a545ec4.webp)

The report gets a **Grand Total** row and column.

## Change how values are summarized

Click a field in **Values** to open its menu.

![The menu of the Sum of Total field in the Values area: Move to Row Labels, Move to Column Labels and Move to Report Filter, then Summarize by Sum, Count, Distinct Count, Average, Max and Min, then Show as No Calculation, % of Grand Total, Running Total and Rank, and Remove Field](https://media.craft.wiki/gridcraft/pivot-value-menu-30af1bff64db.webp)

| Choice | Result |
| --- | --- |
| **Summarize by Sum**, **Count**, **Distinct Count**, **Average**, **Max**, **Min** | The calculation used for each cell |
| **Show as % of Grand Total** | Each cell as a share of the grand total |
| **Show as Running Total** | Each cell added to the ones before it |
| **Show as Rank** | The position of each cell among the others |
| **Show as No Calculation** | The plain result again |

## Sort and group fields

Click a field in **Rows** or **Columns** to open its menu:

- **Sort A to Z** and **Sort Z to A** change the order of its items.
- **Group by Years**, **Group by Quarters** and **Group by Months** combine the items of a date field. **Ungroup** shows the single dates again.

## Change the layout

**Report Layout** at the bottom of the pane switches between **Compact**, **Outline** and **Tabular**. The tabular layout shows each field's own name in the heading in place of **Row Labels**.

**Calculated Field…** adds a field that is worked out from other fields.

## Refresh after the data changes

A pivot table doesn't follow its source list by itself. After you change the list, click a cell of the report and choose **Refresh** at the bottom of the pane.

## Related guides

- [Sort and filter a list](/apps/gridcraft/sort-and-filter-a-list/)
- [Create a chart](/apps/gridcraft/create-a-chart/)
- [Summarize with a pivot table](/apps/gridcraft/workflows/#summarize-with-a-pivot-table) on the Workflows page
