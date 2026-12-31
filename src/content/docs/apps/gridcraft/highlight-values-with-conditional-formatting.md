---
title: Highlight values with conditional formatting
description: Color cells by their values in GridCraft with highlight rules, top and bottom rules, data bars, color scales and icon sets, then reorder or delete the rules.
sidebar:
  order: 12
type: guide
category: Enter and format
summary: Color cells by value with rules, data bars, color scales and icons.
cover: https://media.craft.wiki/gridcraft/conditional-formatting-menu-8ab2d17e71a5.webp
parent: workflows
---

Conditional formatting changes how a cell looks depending on its value, and updates when the value changes. This guide adds a rule that marks the larger amounts in a list, draws data bars in a column, and then reorders and removes rules.

All of it starts from **Home › Conditional Formatting**.

![The Conditional Formatting menu open on the Home tab with its Highlight Cells Rules submenu, listing Greater Than, Less Than, Between, Equal To, Text that Contains, A Date Occurring and Duplicate Values. In the list behind it, the Units column has blue data bars and the totals above 300 have a green fill](https://media.craft.wiki/gridcraft/conditional-formatting-menu-8ab2d17e71a5.webp)

## Highlight cells that match a condition

1. Select the cells to check, for example the amounts in a column. Leave out the heading and any total.
2. Choose **Home › Conditional Formatting › Highlight Cells Rules**, then a condition such as **Greater Than…**.
3. Type the value to compare with in the box under **Format cells that are (value):**.
4. Under **with**, pick how matching cells should look.
5. Choose **OK**.

| Condition | Marks cells that |
| --- | --- |
| **Greater Than…**, **Less Than…**, **Equal To…** | Compare that way with the value you type |
| **Between…** | Lie between two values |
| **Text that Contains…** | Contain the text you type |
| **A Date Occurring…** | Hold a date in a period, such as today |
| **Duplicate Values…** | Appear more than once in the selection. This one is applied at once, without a dialog |

The looks you can pick are **Light Red Fill with Dark Red Text**, **Yellow Fill with Dark Yellow Text**, **Green Fill with Dark Green Text**, **Light Red Fill**, **Red Text** and **Red Border**.

## Mark the highest or lowest values

Select the cells and choose **Home › Conditional Formatting › Top/Bottom Rules**, then one of **Top 10 Items**, **Top 10%**, **Bottom 10 Items**, **Bottom 10%**, **Above Average** or **Below Average**. The rule is applied at once.

## Add data bars, color scales or icons

These three kinds of rule draw in every selected cell, so you can compare a whole column at a glance.

| Menu | What it draws | Choices |
| --- | --- | --- |
| **Data Bars** | A bar in each cell. The longest bar is the largest value | **Blue**, **Green**, **Red**, **Orange**, **Light Blue**, **Purple** |
| **Color Scales** | A fill color that runs from one color to another with the value | **Green - Yellow - Red**, **Red - Yellow - Green**, **Green - White - Red**, **Blue - White - Red**, **White - Green**, **White - Red**, and **More Rules…** |
| **Icon Sets** | An icon that shows whether the value is high, in the middle or low | **3 Arrows**, **3 Traffic Lights**, **3 Symbols**, **4 Ratings**, **5 Arrows**, **5 Quarters** |

1. Select the numbers.
2. Choose **Home › Conditional Formatting**, then **Data Bars**, **Color Scales** or **Icon Sets**, and pick one.

## Make a rule of your own

**Home › Conditional Formatting › New Rule…** opens **New Formatting Rule**. Pick a kind of rule under **Select a Rule Type**, then fill in **Edit the Rule Description**:

- **Format all cells based on their values**
- **Format only cells that contain**
- **Format only top or bottom ranked values**
- **Format only values that are above or below average**
- **Format only unique or duplicate values**
- **Use a formula to determine which cells to format**

The first type is the color scale editor. Choose a **Format Style**, such as **3-Color Scale**, and set the value and color for **Minimum**, **Midpoint** and **Maximum**. A preview bar shows the scale.

## Reorder or delete rules

**Home › Conditional Formatting › Manage Rules…** opens **Conditional Formatting Rules Manager**. It lists every rule on the sheet with the cells it applies to.

![The Conditional Formatting Rules Manager listing two rules, a cell rule that applies to F2:F11 and a data bar that applies to D2:D11, each with an up arrow, a down arrow and a Delete button. The list behind it shows both rules at work](https://media.craft.wiki/gridcraft/conditional-formatting-rules-e8ff9d3822c6.webp)

- Click the up or down arrow beside a rule to move it in the list.
- Click **Delete** to remove one rule.

To remove rules without opening the manager, choose **Home › Conditional Formatting › Clear Rules**, then **Clear Rules from Selected Cells** or **Clear Rules from Entire Sheet**.

## Related guides

- [Format cells and numbers](/apps/gridcraft/format-cells-and-numbers/)
- [Sort and filter a list](/apps/gridcraft/sort-and-filter-a-list/)
- [Create a chart](/apps/gridcraft/create-a-chart/)
