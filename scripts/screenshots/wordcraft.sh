#!/usr/bin/env bash
# Takes the screenshots of WordCraft's task guides (src/content/docs/apps/wordcraft/*.md with
# `type: guide`). Run it: scripts/screenshots/wordcraft.sh
#
# Every picture starts from the app's own sample document (File › New's "Studio handbook"), so no
# picture shows a file of yours. The script never opens a file dialog or a recent-files list: the
# sample picture and the recipient list are made here and handed to the app by path under $SHOTS_WORK.
source "$(dirname "$0")/lib.sh"
SHOTS_SIZE=1440x900
shots_init wordcraft ai.storyteller.wordcraft

# WordCraft refuses a token file that others can read.
(umask 077; node -e 'console.log(require("crypto").randomBytes(32).toString("hex"))' >"$SHOTS_TOKEN")
shots_launch --sample --control "$SHOTS_PORT" --control-token-file "$SHOTS_TOKEN"

# The app must not see the person's folders (lib.sh takes them away): stop if it does.
app_pid=''
for p in $(pgrep -u "$(id -u)" -x wordcraft || true); do
  if grep -qzx "DISPLAY=$SHOTS_DISPLAY" "/proc/$p/environ" 2>/dev/null; then app_pid="$p"; break; fi
done
[[ -n "$app_pid" ]] || { echo "error: WordCraft is not running on the private display" >&2; exit 1; }
for folder in Documents Pictures Downloads Desktop Music Videos; do
  if [[ -n "$(ls -A "/proc/$app_pid/root$HOME/$folder" 2>/dev/null)" ]]; then
    echo "error: the app can see the $folder folder; not taking pictures" >&2; exit 1
  fi
done

# run <command id> [params json]: one command, as a ribbon button would run it.
run() { shots_ctl '{"method":"engine.execute","params":{"command":"'"$1"'","params":'"${2:-{\}}"'}}' >/dev/null; }
# ctl <request json…>: input and window requests (ui.click, ui.key…).
ctl() { shots_ctl "$@" >/dev/null; }
click() { ctl '{"method":"ui.click","params":{"label":"'"$1"'"}}' '{"sleep":600}'; }
pos() { echo '{"story":"body","path":'"$1"',"off":'"${2:-0}"'}'; }
caret() { run caret.set '{"pos":'"$(pos "$1" "${2:-0}")"'}'; }
# shot <name>: a picture of the window, after the frame has settled.
shot() {
  ctl '{"sleep":700}' '{"method":"ui.screenshot","params":{"path":"'"$SHOTS_WORK/$1"'.png"}}'
  shots_webp "$1"
}
# fresh: closes what is open (dialogs, menus, the document) and starts again from the sample document.
fresh() {
  ctl '{"method":"ui.key","params":{"key":"Escape"}}' '{"sleep":200}'
  run file.close '{"force":true}'
  run file.new '{"template":"sample"}'
  run ui.tab '{"tab":"'"${1:-Home}"'"}'
  ctl '{"sleep":400}'
}

run ui.theme '{"value":"light"}'
ctl '{"method":"ui.resize","params":{"width":1440,"height":900}}'

# --- Use and change styles -------------------------------------------------------------------
fresh Home
run styles.pane
caret '[5]' 3
run styles.create '{"name":"Pull quote","fromSelection":true}'
run styles.modify '{"style":"Pull quote","chr":{"color":"0F4761","bold":true},"para":{"spaceBefore":12,"spaceAfter":12}}'
run para.style '{"style":"Pull quote"}'
shot guide-styles-pane
ctl '{"method":"ui.click","params":{"x":1232,"y":551,"button":"right"}}' '{"sleep":600}'   # Heading 1's row in the pane
click 'Modify…'
shot guide-styles-modify
ctl '{"method":"ui.dialog.cancel","params":{"dialog":"top"}}'
run styles.pane

# --- Build a table ---------------------------------------------------------------------------
fresh Insert
caret '[12]' 97
click 'Table'
ctl '{"method":"ui.move","params":{"label":"4x3 Table"}}'
shot guide-table-insert
ctl '{"method":"ui.key","params":{"key":"Escape"}}'

fresh Home
caret '[13,2,0,0]'
run ui.tab '{"tab":"Table Layout"}'
ctl '{"method":"ui.wheel","params":{"x":700,"y":500,"dy":-90}}'
shot guide-table-layout
run table.style '{"style":"Grid Table 4 – Orange"}'
run ui.tab '{"tab":"Table Design"}'
shot guide-table-design

# --- Add a picture and wrap text around it ---------------------------------------------------
node - "$SHOTS_WORK/studio-sunset.png" <<'EOF'
// A small sample picture (a sun over blue hills), written as a PNG with no dependencies.
const zlib = require('zlib'), fs = require('fs');
const w = 480, h = 320, raw = Buffer.alloc((w * 3 + 1) * h);
for (let y = 0; y < h; y++) for (let x = 0; x < w; x++) {
  const t = y / h; let c = [250 - 60 * t, 226 - 70 * t, 200 - 20 * t];
  if (Math.hypot(x - 330, y - 120) < 58) c = [232, 120, 48];
  if (y > 210 + 28 * Math.sin(x / 60)) c = [58, 110, 150];
  if (y > 255 + 22 * Math.sin(x / 38 + 2)) c = [21, 71, 97];
  raw.set(c.map(Math.round), y * (w * 3 + 1) + 1 + x * 3);
}
const crc = (b) => { let c = ~0; for (const v of b) { c ^= v; for (let k = 0; k < 8; k++) c = (c >>> 1) ^ (0xedb88320 & -(c & 1)); } return ~c >>> 0; };
const chunk = (type, data) => { const len = Buffer.alloc(4), body = Buffer.concat([Buffer.from(type), data]), sum = Buffer.alloc(4);
  len.writeUInt32BE(data.length); sum.writeUInt32BE(crc(body)); return Buffer.concat([len, body, sum]); };
const head = Buffer.alloc(13); head.writeUInt32BE(w, 0); head.writeUInt32BE(h, 4); head.set([8, 2, 0, 0, 0], 8);
fs.writeFileSync(process.argv[2], Buffer.concat([Buffer.from('\x89PNG\r\n\x1a\n', 'latin1'), chunk('IHDR', head), chunk('IDAT', zlib.deflateSync(raw)), chunk('IEND', Buffer.alloc(0))]));
EOF
fresh Home
caret '[4]'
run insert.picture '{"path":"'"$SHOTS_WORK"'/studio-sunset.png","width":200,"alt":"A sun setting over blue hills"}'
run ui.tab '{"tab":"Picture Format"}'
shot guide-picture-inline
run arrange.wrap '{"wrap":"square"}'
run arrange.align '{"value":"right"}'
run ui.tab '{"tab":"Picture Format"}'
click 'Wrap Text'
shot guide-picture-wrap
ctl '{"method":"ui.key","params":{"key":"Escape"}}'

# --- Set up pages, headers and footers -------------------------------------------------------
fresh Layout
click 'Page Setup settings'
shot guide-page-setup-dialog
ctl '{"method":"ui.dialog.cancel","params":{"dialog":"top"}}'
click 'Margins'
shot guide-page-margins
ctl '{"method":"ui.key","params":{"key":"Escape"}}'
run ui.tab '{"tab":"Insert"}'
run insert.editHeader
shot guide-page-header
run insert.closeHeader

# --- Track changes and comments --------------------------------------------------------------
fresh Review
run review.trackChanges '{"value":true}'
run select.text '{"text":"thirty"}'
run text.insert '{"text":"forty"}'
run select.text '{"text":" This step is not optional."}'
run text.delete
caret '[4]' 277
run text.insert '{"text":" Bring something you are stuck on."}'
run select.text '{"text":"Quiet hours"}'
run review.newComment '{"text":"Should these be longer in winter?"}'
run select.text '{"text":"somebody always brings bread"}'
run review.newComment '{"text":"Add the bakery rota here."}'
caret '[2]' 10
run ui.tab '{"tab":"Review"}'
shot guide-review-markup
click 'Accept options'
shot guide-review-accept
ctl '{"method":"ui.key","params":{"key":"Escape"}}'
click 'WordCraft User: Add the bakery rota here., Just now'   # the comment's balloon
shot guide-review-comment

# --- Add a table of contents -----------------------------------------------------------------
fresh References
caret '[0]'
click 'Table of Contents'
shot guide-toc-menu
ctl '{"method":"ui.key","params":{"key":"Escape"}}'
caret '[2]'
run references.toc '{"levels":3}'
run ui.tab '{"tab":"References"}'
ctl '{"method":"ui.click","params":{"x":720,"y":860}}'   # a click on the page takes the button's tooltip away
shot guide-toc-inserted

# --- Send a mail merge -----------------------------------------------------------------------
run file.close '{"force":true}'
run file.new '{"template":"blank"}'
run mailings.start '{"kind":"letters"}'
run mailings.recipients '{"csv":"First Name,Last Name,Studio,Renewal\nMara,Okafor,Print room,March\nTheo,Park,Kiln yard,April\nInes,Rocha,Office,May\n"}'
run text.insert '{"text":"Dear "}'
run mailings.insertField '{"field":"First Name"}'
run text.insert '{"text":" "}'
run mailings.insertField '{"field":"Last Name"}'
run text.insert '{"text":","}'
run text.newParagraph
run text.insert '{"text":"Your membership of the Open Studio renews in "}'
run mailings.insertField '{"field":"Renewal"}'
run text.insert '{"text":". Your shelf in the "}'
run mailings.insertField '{"field":"Studio"}'
run text.insert '{"text":" stays yours for another year."}'
run text.newParagraph
run text.insert '{"text":"See you on Thursday."}'
run ui.tab '{"tab":"Mailings"}'
shot guide-mail-merge-fields
click 'Edit Recipient List'
shot guide-mail-merge-recipients
ctl '{"method":"ui.dialog.cancel","params":{"dialog":"top"}}'
run mailings.preview
run mailings.next
run ui.tab '{"tab":"Mailings"}'
shot guide-mail-merge-preview

shots_ctl '{"method":"app.quit","params":{"force":true}}' >/dev/null || true
