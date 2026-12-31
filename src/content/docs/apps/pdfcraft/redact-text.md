---
title: Redact text from a PDF
description: Find names, phrases or patterns such as email addresses in a PDF, mark them for redaction, check the marks, then apply them so the content is removed from the file.
sidebar:
  order: 15
type: guide
category: Protect and share
summary: Mark every match of a name or pattern, review the marks, then remove the content for good.
cover: https://media.craft.wiki/pdfcraft/redact-applied-82ff5fc93aab.webp
parent: workflows
---

Redaction removes content from a PDF and leaves a filled box in its place. It works in two stages: first you mark what should go, then you apply the marks. Nothing is removed until you apply. This guide marks a name and every email address in a document, reviews the marks, applies them and saves.

:::caution
Applied redactions can't be undone after you save, so work on a copy. Check the result before you share the file. See the notes under [Protect and redact](/apps/pdfcraft/workflows/#protect-and-redact).
:::

:::danger
PdfCraft is in alpha. For now, use another tool to redact sensitive documents before you share them.
:::

## Mark every match of a word or phrase

1. Choose **Redact a PDF** in the **All tools** panel, then **Find text and redact**.
2. With **Single word or phrase** selected, type the text in the box under it.
3. Press **Mark all**. A line at the bottom of the window reports the result, such as **3 match(es) marked for redaction**.
4. The window stays open, so you can type another phrase and press **Mark all** again.
5. Press **Cancel** to close the window. The marks stay.

![The Find text and redact window with "Robin Example" typed under Single word or phrase. Below it are Multiple words or phrases, Patterns, Whole words only and Case-sensitive, and the line "3 match(es) marked for redaction". Red outlines show on the page behind the window](https://media.craft.wiki/pdfcraft/redact-find-dialog-f7ab7c615c39.webp)

| Option | What it does |
| --- | --- |
| **Multiple words or phrases** | Marks several at once. Type one word or phrase per line, or load them with **Import list…**. |
| **Patterns** | Marks everything that looks like one kind of data: **Phone Numbers**, **Email Addresses**, **Credit Cards**, **Social Security Numbers**, **Dates** or **IBAN Numbers**. |
| **Whole words only** | Skips matches inside longer words. |
| **Case-sensitive** | Matches capitals and small letters exactly as typed. |

The search reads the text of the pages. Words inside a scanned picture aren't found: [recognize the text](/apps/pdfcraft/workflows/#recognize-scanned-text) first.

## Review the marks

Each mark is a red outline around the content it will remove. The bottom of the **Redact a PDF** panel counts them, such as **4 marks**.

![Page 6 of the sample handbook with red outlines around three occurrences of a name and around an email address. The Redact a PDF panel on the left lists its tools, and the bottom of the panel reads 4 marks next to a Clear all button](https://media.craft.wiki/pdfcraft/redact-marks-9d7b2a629626.webp)

Go through every page before you apply. A pattern can miss an unusual way of writing a number, and a phrase search can't find a name that is spelled differently.

- To start over, press **Clear all** at the bottom of the panel. It removes every mark and leaves the content alone.
- To mark something the search didn't find, choose **Redact text and images** and drag over the text or the area.
- To mark whole pages, choose **Redact pages**, then **All pages**, **Current page** or a range in the **Mark Page Range** window.

**Set properties** opens **Redaction Tool Properties**, where you choose the fill color of the redacted area, which is black to begin with, and whether to print overlay text on it: your own text, or a redaction code.

## Apply the redactions

1. Press **Redact all** at the bottom of the panel. You can also press **Ctrl+K** (**⌘K** on a Mac) and run **Apply redactions…**.
2. PdfCraft says how many marks it is about to apply and what goes with them: the text, images and drawings under the marks, and any comments and form fields that overlap them.
3. Press **Apply**.
4. Save the PDF. Saving rewrites the whole file, so the removed content doesn't stay in it.

![The same page after the redactions are applied: solid black boxes cover the name in three places and the email address. A notice at the bottom says the marks were applied, to save to remove the content from the file, and that the redacted text also appears in a bookmark title](https://media.craft.wiki/pdfcraft/redact-applied-82ff5fc93aab.webp)

## Check what is left

Redaction works on the pages. The same words can also be in places you don't see on a page. When PdfCraft finds the redacted text in a bookmark title, the notice says so.

- **Protect a PDF › Remove hidden information** lists what the file holds besides its pages, with a count for each: metadata, file attachments, comments and markups, form fields, hidden text, hidden layers, bookmarks, links and scripts, and private data of other applications. Tick what to remove and press **Remove**.
- **Redact a PDF › Sanitize document** clears all of those at once.

Neither command deletes what a form field shows. Form fields are flattened: the field goes, and its value stays visible on the page. If the PDF is a filled-in form, read the pages again before you share it, and redact any value that should not be seen.

Save again afterward, then open the saved file and search it for the redacted words with **Ctrl+F**.

## Related guides

- [Protect a PDF with a password](/apps/pdfcraft/protect-a-pdf-with-a-password/)
- [Find text and move around a PDF](/apps/pdfcraft/find-text-and-move-around/)
- [Workflows](/apps/pdfcraft/workflows/#protect-and-redact)
