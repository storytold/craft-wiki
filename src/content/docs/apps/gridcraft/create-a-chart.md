---
title: Create a chart
description: Turn a block of data into a chart in GridCraft, pick the chart type, add a title, legend and data labels, and change its colors in the Format pane.
sidebar:
  order: 14
type: guide
category: Analyze data
summary: Insert a chart, pick its type, and set its title, elements and colors.
cover: https://media.craft.wiki/gridcraft/chart-format-pane-1ab31f273cb6.webp
parent: workflows
---

This guide makes a column chart from a small table of monthly figures, then changes its title, elements, type and colors. A chart stays linked to its cells: when a number changes, the chart follows.

## Lay out the data

Put the labels for the horizontal axis in the first column and a heading above each column of numbers. Each column of numbers becomes one series, and its heading becomes the series name in the legend.

## Insert a chart

1. Select the data, with its headings.
2. On the **Insert** tab, click **Recommended Charts**. The **Insert Chart** dialog opens.
3. On the **Recommended Charts** tab, click a chart type in the list at the left. The preview at the right draws it with your data.
4. Choose **OK**.

![The Insert Chart dialog on its Recommended Charts tab beside a table of monthly revenue for three products: Clustered Column is selected in a list that also offers Clustered Bar, Stacked Column, Line with Markers and Stacked Bar, and a preview shows the column chart](https://media.craft.wiki/gridcraft/chart-recommended-2e53172cc8f3.webp)

The **All Charts** tab of the dialog lists every chart type. To skip the dialog, use the small chart buttons next to **Recommended Charts**:

| Button | Chart types |
| --- | --- |
| **Column or Bar** | **Clustered Column**, **Stacked Column**, **Clustered Bar**, **Stacked Bar** |
| **Line or Area** | **Line**, **Line with Markers**, **Stacked Line**, **Area**, **Stacked Area** |
| **Pie or Doughnut** | **Pie**, **Doughnut** |
| **Scatter or Bubble** | **Scatter**, **Scatter with Lines**, **Bubble** |
| **Statistic** | **Histogram**, **Box & Whisker** |
| **Hierarchy & more** | **Treemap**, **Sunburst**, **Waterfall**, **Funnel**, **Radar**, **Stock**, **Combo** |

The chart is placed on the sheet and selected. While a chart is selected, its source cells are outlined on the sheet and a **Chart Design** tab is added to the ribbon.

## Move, resize or delete the chart

- Drag the chart to move it.
- Drag one of the round handles on its border to resize it.
- Press **Delete**, or click **Delete Chart** on the **Chart Design** tab, to remove it. The data stays.
- Press **Escape** to deselect the chart.

## Change the title and the elements

Click the chart, then open the **Chart Design** tab.

| Button | What it does |
| --- | --- |
| **Chart Title** | Edits the title |
| **Add Chart Element** | Shows, hides or moves parts of the chart |
| **Switch Row/Column** | Swaps what is on the horizontal axis with what is in the legend |
| **Select Data** | Changes which cells the chart draws |
| **Change Chart Type** | Redraws the same data as another chart type |
| **Format Pane** | Opens a pane with every chart setting |
| **Delete Chart** | Removes the chart |

**Add Chart Element** has these choices:

| Element | Choices |
| --- | --- |
| Legend | **Legend: Bottom**, **Legend: Right**, **Legend: Top**, **Legend: None** |
| Data labels | **Data Labels: Show**, **Data Labels: None** |
| Data table | **Data Table: With Legend Keys**, **Data Table: No Legend Keys**, **Data Table: None** |
| Gridlines | **Gridlines: Show**, **Gridlines: None** |

**Change Chart Type** offers **Clustered Column**, **Stacked Column**, **Bar**, **Line**, **Area**, **Pie**, **Doughnut**, **Scatter**, **Radar**, **Waterfall**, **Funnel** and **Treemap**.

## Change colors and layout in the Format pane

1. Click the chart.
2. On the **Chart Design** tab, click **Format Pane**. The **Format Chart Area** pane opens at the right of the window.
3. Click a section heading to open it: **Chart Title**, **Chart Type**, **Legend**, **Elements**, **Data Table**, **Series**, **Colors & Layout** or **Size**.
4. In **Colors & Layout**, click a palette. **accent1** to **accent6** draw the series in shades of one color.
5. In the same section, **Layout 1** to **Layout 6** apply a ready-made arrangement of the chart's parts.

![A column chart of monthly revenue by product, selected on the sheet with its source table outlined. The Chart Design tab is open, and the Format Chart Area pane at the right has its Colors & Layout section open, with the accent1 palette chosen and the columns drawn in shades of blue](https://media.craft.wiki/gridcraft/chart-format-pane-1ab31f273cb6.webp)

If a new chart is drawn in grays, an accent palette is the quickest way to give it color.

Close the pane with the cross at its top right.

## Related guides

- [Summarize data with a pivot table](/apps/gridcraft/summarize-data-with-a-pivot-table/)
- [Highlight values with conditional formatting](/apps/gridcraft/highlight-values-with-conditional-formatting/)
- [Add charts and sparklines](/apps/gridcraft/workflows/#add-charts-and-sparklines) on the Workflows page
