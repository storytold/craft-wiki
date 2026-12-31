---
title: Thread text across frames
description: Flow one story through several text frames in DesignCraft, across columns and pages, and fix text that doesn't fit.
sidebar:
  order: 12
type: guide
category: Text and tables
summary: Flow one story through several frames, across columns and pages.
cover: https://media.craft.wiki/designcraft/text-threaded-d50c50ec057e.webp
parent: workflows
---

A story that is too long for one text frame can continue in another. Linking frames this way is called threading. This page shows how to spot text that doesn't fit, thread it into more frames, and see how the frames of a story connect.

Shortcuts on this page use **Ctrl**. On a Mac, use **⌘** in place of **Ctrl**, and **Option** in place of **Alt**.

## Spot text that doesn't fit

Select a text frame with the **Selection Tool** (**V**). The frame shows two small squares, called ports: the in port near its top left corner and the out port near its bottom right corner.

- An empty out port means the story ends in this frame.
- A red **+** in the out port means there is more text than the frame can show. This is overset text. It is still in the story, but it isn't on the page and it won't be in an export.

The status bar counts overset text as an error. Its light turns red and it shows the number of errors.

![A two-page spread with a headline, A working harbor, mapped, and one selected text frame in the left column of page 2, filled with body text under bold subheads. The out port at the bottom right of the frame shows a red plus, and the status bar shows a red light and 1 error](https://media.craft.wiki/designcraft/text-overset-7f418806c8e0.webp)

## Thread the text into another frame

1. With the **Selection Tool**, select the frame that has the red **+**.
2. Click its out port. The pointer changes to a loaded text cursor that carries the rest of the story.
3. Place the text in one of these ways:
   - Click an empty part of a column. DesignCraft makes a new frame as wide as that column. It starts at the height where you clicked and ends at the bottom margin.
   - Click another text frame to thread the story into it.
   - Drag to draw a frame of any size.
4. If the new frame's out port also shows a red **+**, click that port and place the text again. Repeat until the last frame has an empty out port.

Press **Esc** to put the loaded cursor away without placing anything.

Threading doesn't depend on where the frames are. A story can run down the columns of one page, jump to the next page or continue several pages later.

## See how the frames connect

1. Choose **View › Extras › Show/Hide Text Threads** (**Ctrl+Alt+Y**).
2. Select any frame of the story.

DesignCraft draws a line from the out port of each frame to the in port of the next. Choose the command again to hide the lines.

![The same spread with the story threaded through three frames: two columns on page 2 and the lower left column of page 3. The middle frame is selected, and a thin blue line runs from its out port at the bottom of page 2 to the in port of the frame on page 3. The status bar shows a green light and No errors](https://media.craft.wiki/designcraft/text-threaded-d50c50ec057e.webp)

The **Layers** panel lists each frame of a threaded story as its own object, named after the start of the story.

## Edit a threaded story

A threaded story is still one piece of text. When you add or delete words in any frame, the text after them moves through the frames that follow.

- Click in the text with the **Type Tool** (**T**) and press **Ctrl+A** to select the whole story, in all its frames.
- Choose **Edit › Edit in Story Editor** (**Ctrl+Y**) to edit the story as one column of plain text, including any overset text you can't see on the page.
- Resize a frame with the **Selection Tool** to change how much of the story it holds. The rest moves to the next frame.

To try a layout before the real text arrives, click in an empty frame and choose **Type › Fill with Placeholder Text**.

## When the text still doesn't fit

If the last frame keeps its red **+**, the story needs more room. You can:

- Thread it into one more frame, on this page or the next.
- Make a frame taller or wider.
- Cut the text.
- Make the type smaller or the leading tighter by changing the paragraph style. See [Format text with styles](/apps/designcraft/format-text-with-styles/).

The **Preflight** panel lists every overset story with the number of characters that don't fit and the page it is on. Click the line to go to the frame. See [Check and export a PDF](/apps/designcraft/check-and-export-a-pdf/).

## Related guides

- [Set up a document](/apps/designcraft/set-up-a-document/)
- [Format text with styles](/apps/designcraft/format-text-with-styles/)
- [Add a table](/apps/designcraft/add-a-table/)
- [Check and export a PDF](/apps/designcraft/check-and-export-a-pdf/)
