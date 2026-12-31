---
title: Find text and move around a PDF
description: Search a PDF for a word, jump between pages with bookmarks and page thumbnails, add your own bookmarks, and change how pages are laid out.
sidebar:
  order: 10
type: guide
category: Read and review
summary: Search for text, use bookmarks and thumbnails, and change the page display.
cover: https://media.craft.wiki/pdfcraft/navigate-bookmarks-d45803286092.webp
parent: workflows
---

This guide shows the ways to get to the right place in a long PDF: searching for text, jumping with bookmarks, picking a page from its thumbnail, and using the page controls at the edge of the window. It also shows how to add a bookmark of your own.

## Find a word or phrase

1. Press **Ctrl+F** (**⌘F** on a Mac), or choose **Edit › Find…**. The find bar opens above the page.
2. Type the text. PdfCraft shades every match on the page and shows a count, such as **1 of 5**.
3. Use **Find Next** and **Find Previous**, the two arrows in the bar, to step through the matches. **Ctrl+G** and **Ctrl+Shift+G** do the same from the keyboard.
4. Press **Esc**, or the cross at the end of the bar, to close it.

The **Find options** button in the bar has two switches:

| Option | What it does |
| --- | --- |
| **Whole words only** | Skips matches inside longer words, so `oven` no longer finds `proven`. |
| **Case-sensitive** | Matches capitals and small letters exactly as you typed them. |

![The find bar above page 2 of a sample handbook, with "oven" typed in it and the count 1 of 5. Two matches are shaded in the first line of the page, and the Bookmarks panel is open on the right](https://media.craft.wiki/pdfcraft/navigate-find-aa49601702d4.webp)

Text inside a scanned picture can't be found until it's recognized. See [Recognize scanned text](/apps/pdfcraft/workflows/#recognize-scanned-text).

## Jump with bookmarks

Bookmarks are a table of contents stored in the PDF. Not every PDF has them.

1. Click **Bookmarks** in the column of buttons at the right edge of the window.
2. Click a bookmark to go to its page. The page number is shown at the end of each row.

![The Bookmarks panel listing six bookmarks, from Cover to 5. Contacts and orders, each with its page number. The page in the middle shows the chapter 2. Baking schedule](https://media.craft.wiki/pdfcraft/navigate-bookmarks-d45803286092.webp)

### Add a bookmark

1. Go to the page the bookmark should open.
2. Press **Ctrl+B** (**⌘B** on a Mac), or click **New bookmark** next to the panel's title.
3. A bookmark named **Untitled** appears at the end of the list, ready to rename. Type a name and press **Enter**.

The menu at the top right of the panel (**⋯**) has more commands:

| Command | What it does |
| --- | --- |
| **New bookmarks from structure** | Builds bookmarks from the document's tagged headings. |
| **New bookmarks from text styles…** | Builds bookmarks from the text styles used for headings. |
| **Expand all bookmarks**, **Collapse all bookmarks** | Opens or closes every level of a nested list. |
| **Expand top-level bookmarks** | Opens only the first level. |

Bookmarks are part of the file, so save the PDF to keep the ones you add.

## Pick a page from its thumbnail

1. Click **Page thumbnails** in the column of buttons at the right edge.
2. Scroll the panel and click a page. The page you are on has a blue outline.

The slider at the top of the panel makes the thumbnails smaller or larger.

![The Page thumbnails panel showing small pictures of pages 2, 3 and 4 with their numbers. Page 4 has a blue outline, and the same page, 3. Serving customers, fills the middle of the window](https://media.craft.wiki/pdfcraft/navigate-thumbnails-4c521bc3c8be.webp)

To rearrange, rotate or delete pages instead, see [Organize pages](/apps/pdfcraft/organize-pages/).

## Use the page controls

The lower part of the column at the right edge holds the page controls, from top to bottom:

| Control | What it does |
| --- | --- |
| Page number box | Shows the current page, with the number of pages below it. Type a number and press **Enter** to go there. **Ctrl+Shift+N** puts the cursor in the box. |
| **Previous view**, **Next view** | Go back to where you were before a jump, and forward again (**Ctrl+[** and **Ctrl+]**). |
| **Previous page**, **Next page** | Move one page (**Ctrl+Left** and **Ctrl+Right**). **Ctrl+Shift+Up** and **Ctrl+Shift+Down** go to the first and last page. |
| Zoom box, **Zoom in**, **Zoom out** | Show and change the zoom. |
| **Toggle fit** | Switches how the page is fitted to the window. |
| **Rotate view clockwise** | Turns the view a quarter turn. The file isn't changed. |
| **Page display** | Opens the page layout menu, described below. |

On a Mac, use **⌘** in place of **Ctrl**.

## Change the page layout

Click **Page display**, the last-but-one button in the column, or choose **View › Page display**.

| Item | What it does |
| --- | --- |
| **Single page**, **Two-page view** | Shows one page across, or two side by side. |
| **Continuous scrolling** | Scrolls through the pages as one strip. Turn it off to see one page, or one pair, at a time. |
| **Show gaps between pages** | Adds or removes the space between pages. |
| **Show cover page in two-page view** | Puts the first page on its own, so later pages pair up like a book. |
| **Fit to width scrolling**, **Fit one full page**, **Actual size**, **Zoom to page level**, **Fit visible** | Set the zoom. |
| **Read mode**, **Full screen mode** | Hide the tools, or everything but the page. |

## Related guides

- [Comment on a PDF](/apps/pdfcraft/comment-on-a-pdf/)
- [Workflows](/apps/pdfcraft/workflows/#read): the reading shortcuts and the theme.
- [Organize pages](/apps/pdfcraft/organize-pages/)
