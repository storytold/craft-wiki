---
title: Set up a document
description: Start a DesignCraft document with the page size, pages, columns, margins and bleed you need, and change them later.
sidebar:
  order: 10
type: guide
category: Pages and layout
summary: Choose the page size, pages, columns, margins and bleed, and change them later.
cover: https://media.craft.wiki/designcraft/new-document-16b3ea573262.webp
parent: workflows
---

This page shows how to start a document with the right page size, number of pages, columns, margins and bleed, and how to change each of them after the document exists. The examples build a four-page newsletter on Letter paper with two columns.

Shortcuts on this page use **Ctrl**. On a Mac, use **⌘** in place of **Ctrl**, and **Option** in place of **Alt**.

## Start a new document

1. Choose **File › New Document…** (**Ctrl+N**). The **New Document** dialog opens.
2. Pick a tab at the top: **Recent**, **Saved**, **Print**, **Web** or **Mobile**. **Print** lists the blank print presets, such as **Letter**, **Legal**, **Tabloid** and the A sizes.
3. Click a preset. Its size appears under **Preset Details** on the right.
4. Type a name for the document in the box at the top of **Preset Details**.
5. Set the rest of the details. The table below lists them.
6. Click **Create**.

![The New Document dialog on its Print tab. The left side shows a grid of blank presets from Letter to B6. Preset Details on the right has the name Harbor Lines, a width of 51p0 and height of 66p0 in picas, 4 pages, Facing Pages turned on, 2 columns with a 1p0 gutter, and Margins and Bleed and Slug sections below](https://media.craft.wiki/designcraft/new-document-16b3ea573262.webp)

| Detail | What it sets |
| --- | --- |
| **Width** and **Height** | The page size. Change them to make a custom size. |
| **Units** | The unit the dialog and the rulers use. Print documents start in picas, where `51p0` means 51 picas and 0 points. |
| **Orientation** | Portrait or landscape. |
| **Pages** | How many pages the document starts with. |
| **Facing Pages** | Left and right pages side by side, as in a magazine. Turn it off for single pages. |
| **Start #** | The number of the first page. |
| **Primary Text Frame** | Adds a text frame to the pages for the main story. |
| **Columns** and **Column Gutter** | The number of column guides on each page and the space between them. |
| **Margins** | **Top**, **Bottom**, **Inside** and **Outside**. With **Facing Pages** on, the inside margin is the one next to the spine. The link button keeps the four values the same. |
| **Bleed and Slug** | Extra area outside the page edge. A print shop that trims the pages usually asks for a bleed. |

Turn on **Preview** at the bottom left to see the document behind the dialog before you click **Create**.

## Read the new document

The page appears with its guides. The margin guides are a magenta box, the column guides are violet lines, and the bleed is a red line outside the page edge.

With nothing selected, the **Properties** panel shows the document's settings: the page size, the page count, **Facing Pages** and the margins. Its **Page** section goes to a page, and adds or deletes one. Its **Quick Actions** are **Import File** and **Insert Page**.

The **Pages** panel (**Window › Pages**) shows every page as a thumbnail. With **Facing Pages** on, page 1 stands alone and the pages after it pair up into spreads, so four pages make three spreads. With it off, every page is a spread of its own. The line under the thumbnails gives the count, such as **4 Pages in 3 Spreads**. Double-click a page to go to it.

## Change the page size, page count or bleed

1. Choose **File › Document Setup…** (**Ctrl+Alt+P**).
2. Change **Number of Pages**, **Start Page #**, **Facing Pages**, **Page Size**, **Width**, **Height**, **Orientation** or the margins. Open **Bleed and Slug** to set the bleed and slug on each side.
3. Click **OK**.

![The Document Setup dialog over a blank four-page document. It shows Intent set to Print, Number of Pages 4, Facing Pages turned on, Page Size Letter at 51p0 by 66p0, margins of 4p6 and 3p6, and a bleed of 0p9 on all four sides. The Pages panel on the right shows page 1 alone, pages 2 and 3 as a spread, and page 4 alone](https://media.craft.wiki/designcraft/document-setup-f18feda2cae0.webp)

**Intent** switches the document between print, web and mobile. To change the page size or margins of a document that already has content, use **File › Adjust Layout…** (**Alt+Shift+P**), which moves and resizes the objects on the pages to follow the change.

## Change margins and columns

**Layout › Margins and Columns…** changes the guides of pages you already have.

1. Go to the page you want to change.
2. Choose **Layout › Margins and Columns…**.
3. Set **Top**, **Bottom**, **Inside** and **Outside** under **Margins**, and **Number** and **Gutter** under **Columns**.
4. Choose which pages get the change under **Apply to**. It starts at **This page**, and the line below names that page.
5. Turn on **Adjust Layout** if the objects on the page should follow the new margins. Leave it off to move only the guides.
6. Click **OK**.

Turn on **Preview** to see the guides move before you click **OK**. You can also type new margins straight into the **Margins** section of the **Properties** panel.

Column guides are only guides. Text doesn't flow into them by itself: draw a text frame on each column, then thread the frames. See [Thread text across frames](/apps/designcraft/thread-text-across-frames/).

## Add, move and delete pages

1. Choose **Layout › Pages › Insert Pages…** (**Ctrl+Shift+P**).
2. Type the number of pages in **Pages**.
3. Under **Insert**, choose where they go, such as **After Page**, and pick the page.
4. Under **Parent**, pick the parent page the new pages use.
5. Click **OK**.

The **Layout › Pages** submenu also has **Move Pages…**, **Duplicate Spread** and **Delete Page**.

## Related guides

- [Use parent pages](/apps/designcraft/use-parent-pages/)
- [Thread text across frames](/apps/designcraft/thread-text-across-frames/)
- [Check and export a PDF](/apps/designcraft/check-and-export-a-pdf/)
- [Getting started](/apps/designcraft/getting-started/)
