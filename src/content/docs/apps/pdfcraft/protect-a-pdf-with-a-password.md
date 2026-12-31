---
title: Protect a PDF with a password
description: Set a password that is needed to open a PDF, or one that limits printing, editing and copying, check the result in the security properties, and remove the protection again.
sidebar:
  order: 14
type: guide
category: Protect and share
summary: Require a password to open a PDF, or to print, change or copy it.
cover: https://media.craft.wiki/pdfcraft/protect-dialog-9d3d28b34e8a.webp
parent: workflows
---

A PDF can carry two kinds of password. One is needed to open the file at all. The other lets everyone open it, but limits what they can do with it, such as printing or changing pages. This guide sets each kind, checks the result, and removes the protection again.

## Require a password to open the PDF

1. Choose **Protect a PDF** in the **All tools** panel, then **Protect with password**. **File › Protect** has the same command. The **Protect Using Password** window opens.
2. Leave **Requires user to enter a password for** on **Viewing**.
3. Type the password in **Type Password**, and again in **Re-type Password**. A bar and a label such as **Strength: Medium** rate it as you type. The eye button shows the characters.
4. Press **Apply**. A notice says **Password protection will be applied when you save**.
5. Save the PDF with **Ctrl+S** (**⌘S** on a Mac). The file is encrypted from then on.

![The Protect Using Password window with Viewing selected. Both password boxes are filled with dots, a bar and the label Strength: Medium rate the password, and the Advanced Options section is closed. The Protect a PDF tools are listed on the left](https://media.craft.wiki/pdfcraft/protect-dialog-9d3d28b34e8a.webp)

:::caution
Keep the password somewhere safe. Without it the file can't be opened, and PdfCraft can't recover it for you.
:::

## Limit printing, editing and copying

1. Open **Protect with password** as before and choose **Editing**. The password you type now is the one needed to change the restrictions, not to open the file.
2. Type the password twice.
3. Click **Advanced Options** to open the restrictions and set them:

| Setting | Choices |
| --- | --- |
| **Printing allowed** | **None**, **Low Resolution (150 dpi)** or **High Resolution** |
| **Changes allowed** | **None**; **Inserting, deleting, and rotating pages**; **Filling in form fields and signing existing signature fields**; **Commenting, filling in form fields, and signing existing signature fields**; or **Any except extracting pages** |
| **Enable copying of text, images, and other content** | Lets people copy from the pages. |
| **Enable text access for screen reader devices for the visually impaired** | Keeps the text readable by assistive software when copying is off. |
| **Require a password to open the document** | Adds a password for opening as well. |

4. Press **Apply**, then save the PDF.

With **Viewing** selected, **Advanced Options** has **Restrict editing and printing of the document** instead, for adding restrictions to a file that also needs a password to open.

These restrictions depend on the program that opens the file respecting them. They are not a substitute for an opening password when the content is confidential.

### Encryption settings

**Advanced Options** also has two settings that apply to both kinds of password:

- **Compatibility** sets the encryption. The first choice, 256-bit AES, is the strongest and is selected to begin with. The others are 128-bit AES, 128-bit RC4 and 40-bit RC4, for older PDF readers.
- **Encrypt** is **All document contents** or **All document contents except metadata**. The second leaves the document information, such as the title and author, unencrypted.

## Check the protection

Choose **Protect a PDF › Security properties**. It opens the **Security** tab of **Document Properties**, which lists the security method, the encryption, and what is allowed: printing, changing the document, document assembly, content copying, content copying for accessibility, commenting, and filling of form fields.

![The Security tab of Document Properties after a viewing password is set: Security method is Password security, Encryption is AES, 256-bit, and every action from Printing to Filling of form fields is allowed. Change settings and Remove security buttons sit in the middle](https://media.craft.wiki/pdfcraft/protect-security-properties-9843a41b2321.webp)

Until you save, **Opened with** reads **protection is applied when you save**. **Change settings…** opens the password window again.

## Remove the protection

1. Open the PDF. If it has an opening password, PdfCraft asks for it first.
2. Choose **Protect a PDF › Remove security**, or **Remove security** on the **Security** tab.
3. A notice says **Security will be removed when you save**. Save the PDF.

## Related guides

- [Redact text from a PDF](/apps/pdfcraft/redact-text/)
- [Add a watermark](/apps/pdfcraft/add-a-watermark/)
- [Workflows](/apps/pdfcraft/workflows/#protect-and-redact): removing hidden information.
- [Troubleshooting](/apps/pdfcraft/troubleshooting/)
