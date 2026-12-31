---
title: Use parent pages
description: Put page numbers and running footers on a parent page in DesignCraft, apply parents to pages, and add more parents.
sidebar:
  order: 11
type: guide
category: Pages and layout
summary: Put page numbers and running footers on a parent page, and apply it to pages.
cover: https://media.craft.wiki/designcraft/parent-page-500b895ef3bc.webp
parent: workflows
---

A parent page holds what repeats from page to page, such as a page number, a running footer or a background. This page shows how to edit the parent a new document starts with, add automatic page numbers, go back to your pages, and make and apply more parents.

Shortcuts on this page use **Ctrl**. On a Mac, use **⌘** in place of **Ctrl**, and **Option** in place of **Alt**.

## Find the parents

Open the **Pages** panel (**Window › Pages**). The top of the panel lists the parents: **[None]**, then **A-Parent**, which every new document has, then **New Parent**. Below them are the document's pages. The small letter on each page thumbnail is the prefix of the parent that page uses, so a page marked **A** uses **A-Parent**.

In a document with **Facing Pages** on, a parent is a spread with a left page and a right page. With **Facing Pages** off, it is a single page. A left document page takes what is on the parent's left page, and a right page takes what is on its right page.

## Edit a parent

1. In the **Pages** panel, double-click **A-Parent**. The canvas shows the parent spread, and the page box in the status bar reads **A-Parent**.
2. Draw on the parent as you would on any page. Everything you put here shows on each page that uses the parent.
3. To go back to your document, double-click a page thumbnail in the **Pages** panel.

![The A-Parent spread on the canvas with empty two-column guides on both pages. A selected text frame under the left page reads A, Harbor Lines, and a frame under the right page reads Spring issue, A. In the Pages panel A-Parent is highlighted, and the page box in the status bar says A-Parent](https://media.craft.wiki/designcraft/parent-page-500b895ef3bc.webp)

## Add page numbers

A page number on a parent is a marker. Each page that uses the parent shows its own number in its place.

1. Double-click **A-Parent** in the **Pages** panel.
2. Choose the **Type Tool** (**T**) and drag a small text frame where the number belongs, for example under the bottom margin of the left page.
3. With the cursor in the frame, choose **Type › Insert Special Character › Markers › Current Page Number** (**Ctrl+Alt+Shift+N**). On the parent, the marker shows as the parent's prefix, **A**.
4. Type any text that goes with the number, such as the name of the publication.
5. If the parent has a right page, which it does when **Facing Pages** is on, do the same there. For a number at the outer edge, align the paragraph to the right with **Ctrl+Shift+R**.
6. Double-click a page thumbnail to leave the parent.

Every page now shows its number. On your document pages, objects that come from a parent have a dotted outline in place of a solid one, so you can tell them from the page's own objects.

The same **Markers** submenu has **Next Page Number**, **Previous Page Number** and **Section Marker**. To start the numbering at another number, use **Start Page #** in **File › Document Setup…**, or **Layout › Numbering & Section Options…**.

## Make another parent

Use a second parent when some pages need a different frame, such as a chapter opening without a footer.

1. Choose **Layout › Pages › New Parent…**.
2. Fill in the **New Parent** dialog. The table below lists the fields.
3. Click **OK**.

For a quick start, click **New Parent** in the **Pages** panel. It adds an empty parent with the next free prefix, such as **B-Parent**, without a dialog.

![The New Parent dialog over the A-Parent spread. It has Prefix B, Name Parent, Based on Parent set to None, Number of Pages 2, and Page Size Letter at 51p0 by 66p0 with a portrait orientation](https://media.craft.wiki/designcraft/new-parent-1c653aa4f3d4.webp)

| Field | What it sets |
| --- | --- |
| **Prefix** | The letter shown on the thumbnails of the pages that use the parent. DesignCraft suggests the next free letter. |
| **Name** | The name after the prefix, as in **B-Parent**. |
| **Based on Parent** | Another parent this one starts from. **[None]** starts it empty. |
| **Number of Pages** | The pages in the parent spread: 2 for facing pages. |
| **Page Size**, **Width**, **Height** and **Orientation** | The size of the parent's pages. |

Right-click a parent in the **Pages** panel for **New Parent…**, **Duplicate Parent Spread**, **Parent Options…** and **Delete Parent**. **Parent Options…** opens the same fields for a parent you already have, and is also at **Layout › Pages › Parent Options…**.

## Apply a parent to pages

1. Choose **Layout › Pages › Apply Parent to Pages…**.
2. Pick the parent under **Apply Parent**.
3. Type the pages under **To Pages**, for example `1-5, 8` or `all`. These are positions in the document, counted from 1, not the numbers printed on the pages.
4. Click **OK**.

New pages take a parent when you add them: **Layout › Pages › Insert Pages…** has a **Parent** box.

## Related guides

- [Set up a document](/apps/designcraft/set-up-a-document/)
- [Thread text across frames](/apps/designcraft/thread-text-across-frames/)
- [Format text with styles](/apps/designcraft/format-text-with-styles/)
