#!/usr/bin/env bash
# Takes the screenshots of PdfCraft's task guides: scripts/screenshots/pdfcraft.sh
#
# The sample PDF is built by PdfCraft's own CLI inside the Flatpak, under $SHOTS_WORK. Nothing is
# opened from anywhere else, and no step opens a file dialog: Export, Reduce file size, Optimize,
# Add image and Save as all ask where to save or what to open, so the script never presses them.
#
# PdfCraft 0.23.2 does not answer ui.screenshot on a display without a GPU, so the pictures are
# grabbed from the private Xvfb display with ffmpeg. The window is the only thing on that display.
source "$(dirname "$0")/lib.sh"
command -v ffmpeg >/dev/null || { echo "error: ffmpeg is not installed" >&2; exit 1; }
shots_init pdfcraft ai.storyteller.pdfcraft

# The CLI runs with no personal folder either. host:reset (Flatpak 1.10.7 or later) drops every
# folder the app or an override grants, named or not; the rest is lib.sh's list. The Flatpak's own
# data folder, where $SHOTS_WORK lives, stays.
PRIVATE=(--nofilesystem=host:reset --no-talk-name=org.freedesktop.Flatpak --nofilesystem=host --nofilesystem=home --nofilesystem=xdg-documents --nofilesystem=xdg-pictures
  --nofilesystem=xdg-download --nofilesystem=xdg-music --nofilesystem=xdg-videos --nofilesystem=xdg-desktop
  --nofilesystem=xdg-public-share --nofilesystem=xdg-templates
  --nofilesystem=/media --nofilesystem=/run/media --nofilesystem=/mnt)
cli() { flatpak run "${PRIVATE[@]}" --command=pdfcraft-cli "$SHOTS_FLATPAK" "$@"; }
# ui <method> [key=value…]: one control request; the reply is dropped, a failure stops the script.
ui() { cli ui --control "$SHOTS_PORT" --control-token-file "$SHOTS_TOKEN" "$@" >/dev/null; }
# widget <label> <role> [min-x]: the id of the widget with exactly that label and role (labels
# repeat), and, with min-x, whose left edge is at or right of it (the toolbar has a Save too).
widget() {
  cli ui --control "$SHOTS_PORT" --control-token-file "$SHOTS_TOKEN" inspect query="$1" role="$2" | node -e '
    let s = ""; process.stdin.on("data", (d) => (s += d)).on("end", () => {
      const minX = Number(process.argv[3] || 0);
      const w = JSON.parse(s).widgets.find((x) => x.label === process.argv[1] && (x.rect?.[0] ?? 0) >= minX);
      if (!w) { console.error(`no ${process.argv[2]} labelled ${process.argv[1]}`); process.exit(1); }
      console.log(w.id);
    });' "$1" "$2" "${3:-}"
}
press() { ui click id="$(widget "$1" "$2" "${4:-}")"; sleep "${3:-0.5}"; }
# shot <name>: the window, from the private display, to public/assets/uploads/pdfcraft/<name>.webp
shot() {
  sleep 0.8
  ffmpeg -loglevel error -y -f x11grab -draw_mouse 0 -video_size "$GRAB" -i "$SHOTS_DISPLAY" -frames:v 1 "$SHOTS_WORK/$1.png"
  shots_webp "$1"
}

# --- the sample document: a six-page handbook of an invented bakery -----------------------------
cat >"$SHOTS_WORK/sample.json" <<'JSON'
[
 {"tool":"doc_create","args":{"from":"blank","pages":6,"name":"harbor-handbook"}},
 {"tool":"page_add_text","args":{"doc":1,"page":1,"at":[72,180],"width":468,"size":34,"bold":true,"text":"Harbor Lane Bakery"}},
 {"tool":"page_add_text","args":{"doc":1,"page":1,"at":[72,232],"width":468,"size":20,"color":"#2F6F8F","text":"Staff handbook, spring edition"}},
 {"tool":"page_add_text","args":{"doc":1,"page":1,"at":[72,300],"width":468,"size":12,"text":"This handbook explains how the bakery runs from the first bake of the morning to closing time. Read it before your first shift and keep a copy at the counter.\n\nContents\n1. Opening the shop\n2. Baking schedule\n3. Serving customers\n4. Cleaning and closing\n5. Contacts and orders"}},
 {"tool":"page_add_text","args":{"doc":1,"page":2,"at":[72,72],"width":468,"size":22,"bold":true,"text":"1. Opening the shop"}},
 {"tool":"page_add_text","args":{"doc":1,"page":2,"at":[72,120],"width":468,"size":12,"text":"The first baker arrives at 5:00 and switches on the deck oven. The oven needs forty minutes to reach baking temperature, so it always comes before anything else.\n\nCheck the delivery at the back door against the order sheet. Flour, butter and eggs go straight to the cold room. Write any missing item on the board by the office.\n\nThe counter opens at 7:00. Before that, fill the display from left to right: loaves, rolls, pastries, then cakes. Put out the price cards and check that each one matches the list on the till.\n\nThe float in the till is 150.00 in mixed notes and coins. Count it with a second person and both sign the sheet."}},
 {"tool":"page_add_text","args":{"doc":1,"page":3,"at":[72,72],"width":468,"size":22,"bold":true,"text":"2. Baking schedule"}},
 {"tool":"page_add_text","args":{"doc":1,"page":3,"at":[72,120],"width":468,"size":12,"text":"Sourdough is shaped the evening before and proves overnight in the cold room. It goes into the oven first, at 5:45, and bakes for forty-five minutes.\n\nRolls and baguettes follow at 6:30. They bake hot and fast, so stay with the oven and turn the trays once.\n\nPastries are laminated on Tuesday and Friday and kept frozen. Take out what the day needs the night before and let it prove at room temperature for two hours.\n\nThe second bake starts at 11:00 and covers the lunch trade: rolls, focaccia and the soup loaf. Do not start a third bake after 14:00 without asking the shift lead."}},
 {"tool":"page_add_text","args":{"doc":1,"page":4,"at":[72,72],"width":468,"size":22,"bold":true,"text":"3. Serving customers"}},
 {"tool":"page_add_text","args":{"doc":1,"page":4,"at":[72,120],"width":468,"size":12,"text":"Greet each customer when they reach the counter. If you are busy with an order, a nod is enough to show that you have seen them.\n\nUse tongs or paper for every item. Bread is sliced on request, and the slicer is cleaned after any seeded loaf.\n\nAllergen questions are answered from the allergen folder, never from memory. If the folder does not list an item, say that you cannot confirm it.\n\nRefunds under 20.00 can be given by any member of staff. Larger refunds need the shift lead."}},
 {"tool":"page_add_text","args":{"doc":1,"page":5,"at":[72,72],"width":468,"size":22,"bold":true,"text":"4. Cleaning and closing"}},
 {"tool":"page_add_text","args":{"doc":1,"page":5,"at":[72,120],"width":468,"size":12,"text":"Wipe the counter and the display glass every hour. Sweep the shop floor after the lunch trade and again at closing.\n\nAt 17:30, move unsold bread to the donation crates. The food bank collects at 18:00 from the back door.\n\nSwitch off the oven, the proving cabinet and the coffee machine. Check that the cold room door is shut and the temperature reads between 2 and 5 degrees.\n\nThe last person out sets the alarm and locks both doors."}},
 {"tool":"page_add_text","args":{"doc":1,"page":6,"at":[72,72],"width":468,"size":22,"bold":true,"text":"5. Contacts and orders"}},
 {"tool":"page_add_text","args":{"doc":1,"page":6,"at":[72,120],"width":468,"size":12,"text":"Shift lead: Robin Example, phone 555-0142\nOffice: orders@harborlane.example\n\nStanding orders are kept in the green folder. Each one is signed off by the shift lead before the first bake.\n\nCafe order, collected on Monday: approved by Robin Example.\nSchool order, collected on Wednesday: approved by Robin Example.\nMarket stall order, collected on Saturday: waiting for approval."}},
 {"tool":"bookmark_add","args":{"doc":1,"page":1,"title":"Cover"}},
 {"tool":"bookmark_add","args":{"doc":1,"page":2,"title":"1. Opening the shop"}},
 {"tool":"bookmark_add","args":{"doc":1,"page":3,"title":"2. Baking schedule"}},
 {"tool":"bookmark_add","args":{"doc":1,"page":4,"title":"3. Serving customers"}},
 {"tool":"bookmark_add","args":{"doc":1,"page":5,"title":"4. Cleaning and closing"}},
 {"tool":"bookmark_add","args":{"doc":1,"page":6,"title":"5. Contacts and orders"}},
 {"tool":"doc_set_info","args":{"doc":1,"key":"Title","value":"Harbor Lane Bakery staff handbook"}},
 {"tool":"doc_save","args":{"doc":1,"path":"harbor-handbook.pdf"}}
]
JSON
cli run --script "$SHOTS_WORK/sample.json" --root "$SHOTS_WORK" >"$SHOTS_WORK/sample.log" 2>&1 ||
  { echo "error: the sample PDF was not built; see $SHOTS_WORK/sample.log" >&2; exit 1; }

# --- start the app ------------------------------------------------------------------------------
# OpenGL draws on a display without a GPU; the default renderer can't present there.
SHOTS_FLATPAK_ARGS=(--env=PDFCRAFT_RENDERER=gl)
shots_launch --control "$SHOTS_PORT" --control-token-file "$SHOTS_TOKEN" "$SHOTS_WORK/harbor-handbook.pdf"
ui resize width=1440 height=900
sleep 1
# The window is at the display's top left; its size in pixels is its size in points times the scale.
GRAB="$(cli ui --control "$SHOTS_PORT" --control-token-file "$SHOTS_TOKEN" state | node -e '
  let s = ""; process.stdin.on("data", (d) => (s += d)).on("end", () => {
    const w = JSON.parse(s).window; const px = (n) => 2 * Math.floor((n * w.pixels_per_point) / 2);
    console.log(`${px(w.width)}x${px(w.height)}`);
  });')"
ui command id=view.theme.light
ui set key=author value=Reviewer   # the name on new comments: never the system's user name

# --- Find your way around a PDF -----------------------------------------------------------------
ui set key=panel value=bookmarks
ui set key=page value=3
shot navigate-bookmarks
ui set key=page value=2
ui set key=find value=oven
shot navigate-find
press "Close (Esc)" Button
ui set key=panel value=pages
ui set key=page value=4
shot navigate-thumbnails

# --- Add headers, footers and page numbers ------------------------------------------------------
ui set key=panel value=none
ui set key=page value=2
ui command id=edit.header_footer
sleep 0.6
ui click label="Left Header Text"
ui type text="Harbor Lane Bakery staff handbook"
ui click label="Center Footer Text"
ui type text="Page "
ui click label="Insert Page Number"
ui click label="Right Footer Text"
ui click label="Insert Date"
shot header-footer-dialog
press OK Button 1
ui command id=view.fit_one_page
shot header-footer-result
ui command id=edit.header_footer.remove
ui command id=view.zoom.fit_width

# --- Add a watermark ----------------------------------------------------------------------------
ui set key=page value=3
ui command id=edit.watermark
sleep 0.6
press Text MultilineTextInput
ui type text="DRAFT"
shot watermark-dialog
press OK Button 1
ui command id=view.fit_one_page
shot watermark-result
ui command id=edit.watermark.remove
ui command id=view.zoom.fit_width

# --- Export pages as images or text -------------------------------------------------------------
ui click label="Export a PDF"
ui command id=export.image
sleep 0.6
press Format ComboBox
ui click label=JPEG
shot export-image-dialog
press Cancel Button
ui click label="Back to all tools"

# --- Reduce the size of a PDF -------------------------------------------------------------------
ui click label="Compress a PDF"
ui command id=optimize.audit
shot space-audit
press OK Button
ui click label="Back to all tools"

# --- Comment on a PDF ---------------------------------------------------------------------------
ui click label="Add comments"
ui set key=panel value=comments
ui set key=page value=2
ui command id=comment.note
ui click x=860 y=300
sleep 0.5
ui type text="Check the float amount with the office before printing."
shot comments-sticky-note
ui click label=Post
ui command id=view.select_tool
ui set key=select-text value=2:71-79   # "deck oven", counted from the start of the page's text
ui command id=comment.highlight
sleep 0.5
press Edit MultilineTextInput 0.3 1050
ui type text="Name the oven model here."
press Save Button 0.5 1050
ui command id=view.select_tool
ui click x=1218 y=351                  # the sticky note's entry in the Comments panel
sleep 0.5
ui click label="Add a reply"
ui type text="Confirmed with the office: 150.00 is right."
ui click label=Post
sleep 0.5
ui click label="Mark with checkmark"
shot comments-panel
ui click label="Back to all tools"

# --- Protect a PDF with a password --------------------------------------------------------------
ui set key=panel value=none
ui click label="Protect a PDF"
ui command id=protect.password
sleep 0.6
press "Type Password" PasswordInput
ui type text="oven-door-7"
press "Re-type Password" PasswordInput
ui type text="oven-door-7"
shot protect-dialog
press Apply Button
ui command id=protect.properties
shot protect-security-properties
press Cancel Button
ui command id=protect.remove
ui click label="Back to all tools"
sleep 12   # the "applied when you save" notices fade on their own; keep them out of the next picture

# --- Redact text (last: it removes content) -----------------------------------------------------
ui click label="Redact a PDF"
ui set key=page value=6
ui command id=redact.search
sleep 0.6
press "Text to find" TextInput
ui type text="Robin Example"
press "Mark all" Button 1
shot redact-find-dialog
press Patterns RadioButton
press Pattern ComboBox
ui click label="Email Addresses"
press "Mark all" Button 1
press Cancel Button
shot redact-marks
ui command id=redact.apply
sleep 0.6
press Apply Button
shot redact-applied
