---
title: Send a mail merge
description: Write one letter, connect a list of recipients, insert merge fields, preview each copy and merge them into a new document or print them.
sidebar:
  order: 16
type: guide
category: Review and mailings
summary: One letter and a list of people make a personal copy for each.
cover: https://media.craft.wiki/wordcraft/guide-mail-merge-preview-6519848bfe54.webp
parent: workflows
---

A mail merge makes a personal copy of one document for every person in a list. In this guide you write a letter, add a list of recipients, put merge fields where the names go, check the result and make the letters. Everything is on the **Mailings** tab, in the order you use it, from left to right.

## Start the letter

1. Start a blank document.
2. On the **Mailings** tab, click **Start Mail Merge** and choose **Letters**.

The menu also has **E-mail Messages**, **Envelopes**, **Labels** and **Directory**. **Normal Word Document** turns the document back into an ordinary one.

## Add the recipients

Click **Select Recipients**. There are two ways to give WordCraft the list.

**Use an Existing List…** opens a file. It can be a text list (.csv, .tsv or .txt) or a spreadsheet (.xlsx, .xlsm, .xls or .ods). The first row holds the field names, such as `First Name`, and every row after it is one person.

**Type a New List…** opens the **Recipient List** dialog with an empty list:

1. The top row holds the field names. It starts with **First Name**, **Last Name**, **Address**, **City** and **Postal Code**. Type over a name to change it, click **Add Field** for another column, or click the **×** beside a field to remove it.
2. Type the first person's details in the row below.
3. Click **New Entry** for each further person.
4. Click **OK**.

![The Recipient List dialog with the fields First Name, Last Name, Studio and Renewal and three recipients. Above the list are a Use an Existing List button and a Find in list box, and below it are New Entry, Add Field, and Filter and Sort](https://media.craft.wiki/wordcraft/guide-mail-merge-recipients-3144a9cdd06a.webp)

**Edit Recipient List** opens the same dialog later. **Find in list** searches it, and **Filter and Sort** chooses which recipients are merged and in what order.

## Insert the merge fields

1. Type the letter. Stop where a detail from the list belongs.
2. Click **Insert Merge Field**, pick the field and click **Insert**.
3. Go on typing, and repeat for each field. Type the spaces and punctuation between fields yourself.

A field shows as its name between double angle marks, such as **«First Name»**.

![A letter on the Mailings tab that begins Dear «First Name» «Last Name», and goes on with a sentence that contains the fields «Renewal» and «Studio»](https://media.craft.wiki/wordcraft/guide-mail-merge-fields-1cf6107107fb.webp)

Other buttons in the **Write & Insert Fields** group:

| Button | What it does |
|---|---|
| **Address Block** | Inserts one **«AddressBlock»** field for the whole postal address. |
| **Greeting Line** | Inserts a **«GreetingLine»** field for the opening line. |
| **Match Fields** | Shows which field of your list fills each part of an address block and greeting line, such as **First Name**, **City** or **Postal Code**. Parts with no matching field read **(not matched)**. |
| **Highlight Merge Fields** | Marks the fields so they are easy to find. |
| **Rules** | Adds a condition: **If…Then…Else…**, **Skip Record If…**, **Next Record** or **Merge Record #**. |

## Preview the letters

1. Click **Preview Results**. The fields are replaced by the first person's details.
2. Use the arrows in the **Preview Results** group to step through the list: first, previous, next and last. The box between them shows the record number.

![The letter with Preview Results on and record 2 showing. It now reads Dear Theo Park, and the sentence names April and the Kiln yard](https://media.craft.wiki/wordcraft/guide-mail-merge-preview-6519848bfe54.webp)

**Find Recipient** jumps to the record that contains the text you type. **Check for Errors** reports the number of recipients and any merge field that is not in the list.

## Finish the merge

Click **Finish & Merge** and choose:

- **Edit Individual Documents…** to put the letters into a new document, which you can read through, change and save. The **Merge to New Document** dialog asks which records to include: **All**, **Current record**, or a range with **From** and **To**.
- **Print Documents…** to merge and then open **Print** for the result.

Your letter with its fields stays open as it was. Save it to use it again with another list.

## Envelopes and labels

The **Create** group at the left of the tab has **Envelopes** and **Labels**, for one envelope or a sheet of labels.

## Related guides

- [Build a table](/apps/wordcraft/build-a-table/)
- [Track changes and comments](/apps/wordcraft/track-changes-and-comments/)
- [Workflows](/apps/wordcraft/workflows/#print): the print options.
