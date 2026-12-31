---
title: Set up your default new document
description: Choose the font and styles every new WordCraft document starts with, save a letterhead as a template, and open WordCraft straight into a new document.
parent: workflows
sidebar:
  order: 1
---

You can set up WordCraft so that new documents start the way you want. There are two ways to do it, depending on what you need:

| You want | Use | Where you'll find it |
|---|---|---|
| Your own font, heading styles and theme on an empty page | [Default formatting](#set-the-formatting-for-every-new-document) | Every new blank document, automatically |
| Text, a header or a logo already on the page, such as a letterhead | [A personal template](#start-from-a-document-with-content-in-it) | **File › New**, under **Personal** |

A new blank document is always empty. WordCraft can't yet put your own text, header or logo into it automatically, so use a personal template for those.

To skip the Start screen and go straight to your page, see [Open WordCraft ready to work](#open-wordcraft-ready-to-work).

You need WordCraft 0.21.0 or newer to set default formatting. See [Install and update](/apps/wordcraft/install-update/).

## Set the formatting for every new document

This example makes new documents use Georgia, 11 pt, with headings to match.

### 1. Choose your font

1. On the **Home** tab, click the small icon in the bottom-right corner of the **Font** group to open the **Font** dialog.
2. Choose the font and size you want.
3. Click **Set As Default**, not **OK**. **OK** formats only the document you're in.

![The Font dialog with Georgia and 11 pt chosen, and the Set As Default button outlined at the bottom right](https://media.craft.wiki/wordcraft/default-font-dialog-d62699eb89b0.webp)

### 2. Apply it to all new documents

Choose **All documents based on the Normal template?** and click **OK**. **This document only?** is selected at first, so make sure you change it. To go back to the Font dialog with your choices still in it, click **Cancel**.

![The Set As Default question with All documents based on the Normal template? selected and outlined](https://media.craft.wiki/wordcraft/default-font-scope-bca7589367d5.webp)

### 3. Change your headings

Headings have their own font, so set each one you use.

1. In the **Styles** gallery on the **Home** tab, right-click **Heading 1** and choose **Modify…**.

   ![The Styles gallery with the right-click menu open under Heading 1, showing Update Style to Match Selection and Modify](https://media.craft.wiki/wordcraft/default-style-menu-466e82a4e746.webp)

2. Choose the font, size, color and spacing.
3. Tick **New documents based on this template**, then click **OK**. Without the tick, only the open document changes.

   ![The Modify Style dialog for Heading 1 with Georgia chosen and New documents based on this template ticked and outlined](https://media.craft.wiki/wordcraft/default-modify-style-65366ae9ffa1.webp)

Do the same for **Heading 2**, **Title** and any other styles you use.

**Undo** reverses the change in the open document, but new documents keep it. To change a default back, set it again or [reset your defaults](/apps/wordcraft/default-formatting/#reset-to-the-built-in-formatting).

### 4. Choose a theme and style set (optional)

A style set and theme change the look of all your styles at once.

1. On the **Design** tab, pick a theme, style set and paragraph spacing.
2. In the **Document Formatting** group, click **Set as Default**.

   ![The Design tab with Set as Default outlined in the Document Formatting group](https://media.craft.wiki/wordcraft/default-design-tab-aa88b373f60d.webp)

3. Click **OK** to use them for all new documents.

   ![The Set as Default question: Use the current style set and theme for all new documents?](https://media.craft.wiki/wordcraft/default-design-confirm-3058723795ec.webp)

### 5. Check it

Press **Ctrl+N** (**⌘N** on a Mac) and type a few words. The new document uses your formatting, and so will every blank document from now on, including after you restart WordCraft.

![A new document with a heading and a line of text, both in Georgia](https://media.craft.wiki/wordcraft/default-new-document-3d91d3ca98c3.webp)

Documents you've already saved keep their own formatting.

## Start from a document with content in it

Use a personal template for a letterhead, a report cover, meeting notes or anything else that starts with something on the page. Personal templates are available in the desktop app, not the web version.

### 1. Make the document

Start a new document and add everything you want in every copy: the header and footer, your logo, the margins and any placeholder text. Leave out anything that changes each time.

### 2. Save it as a template

1. Choose **File › Save As**, then click **Save as Word Template…**.

   ![The Save As page with the Save as Word Template button outlined below Browse](https://media.craft.wiki/wordcraft/template-save-as-22dbfa236399.webp)

2. Give the template a name, such as `Letterhead`, and save it in the folder WordCraft suggests.
3. Close the document. The window now has the template itself open, so anything you type and save there changes the template.

### 3. Start a document from it

Choose **File › New** and click your template under **Personal**. If it isn't listed, click **Refresh**.

![The New page with a Letterhead template outlined under Personal, below the built-in templates](https://media.craft.wiki/wordcraft/template-personal-f69d3984c282.webp)

WordCraft opens a new, untitled copy. Saving it asks for a name, so your template stays as it was.

![An untitled new document that already has the letterhead's header and placeholder text](https://media.craft.wiki/wordcraft/template-new-document-c2ac7ac5ae21.webp)

To change the template later, open the `.dotx` file itself with **File › Open**, edit it and save. The folder it's in is shown in **File › Options › Advanced**, under **File locations**.

## Open WordCraft ready to work

WordCraft normally opens on its Start screen, where you choose what to work on. You can go straight to a new document instead.

### Start with a blank document

Use this if you've set your default formatting and want an empty page.

1. Choose **File › Options › General**.
2. Under **Start-up**, clear **Show the Start screen when WordCraft starts**.

   ![The Start-up section of the General options, with Show the Start screen when WordCraft starts cleared and outlined](https://media.craft.wiki/wordcraft/startup-start-screen-option-534dfb7b0f6b.webp)

The next time you open WordCraft, you get a blank document with your default formatting.

![WordCraft just after it opens, on an empty document with Georgia, 11 pt already chosen](https://media.craft.wiki/wordcraft/startup-blank-document-a5d0178629c2.webp)

To bring the Start screen back, tick the box again.

### Start from your template

WordCraft can't yet open a personal template when you click the app itself. Until it can, use a shortcut to the template. [Issue #3813](https://github.com/storytold/wordcraft/issues/3813) tracks the request.

1. Find your template in File Explorer or Finder. Its folder is shown in **File › Options › Advanced**, under **File locations**.
2. Make a shortcut to it on your desktop:
   - **Windows 11:** right-click the template and choose **Show more options › Send to › Desktop (create shortcut)**.
   - **Mac:** Control-click the template, choose **Make Alias**, then drag the alias to your desktop.
3. Rename the shortcut if you like, for example to `Meeting notes`.

Double-click the shortcut to open WordCraft on a new, untitled document made from your template. Your template isn't changed, and saving asks for a name.

![An untitled new document with the text from a meeting notes template already on the page](https://media.craft.wiki/wordcraft/startup-from-template-06090f043ed0.webp)

Use a shortcut or alias, not a copy of the template. A copy doesn't pick up changes you make to the original later.

## If it doesn't work

- **New documents still use the old font.** Repeat [step 2](#2-apply-it-to-all-new-documents) and check that **All documents based on the Normal template?** is selected.
- **Headings still use the old font.** Change each heading style and tick **New documents based on this template**.
- **The Font dialog has no Set As Default button, or it doesn't ask which documents to change.** Update to WordCraft 0.21.0 or newer.
- **You named your own file `Normal.dotx` and nothing happened.** WordCraft only uses the `Normal.dotx` it creates itself. Follow the steps above instead.
- **Your template shortcut opens another app, such as Microsoft Word.** Your computer opens `.dotx` files with that app. On Windows, right-click the template itself, choose **Open with › Choose another app**, pick WordCraft and click **Always**. On a Mac, select the template, choose **File › Get Info**, pick WordCraft under **Open with** and click **Change All…**.

To undo everything, [reset to the built-in formatting](/apps/wordcraft/default-formatting/#reset-to-the-built-in-formatting). Your personal templates aren't affected.

## Related pages

- [Default formatting reference](/apps/wordcraft/default-formatting/): resetting, where the defaults are kept, and commands for AI assistants.
- [Default folder for opening and saving](/apps/wordcraft/default-file-location/)
