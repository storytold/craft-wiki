#!/usr/bin/env bash
# Takes the screenshots for the DesignCraft task guides: scripts/screenshots/designcraft.sh
# It builds a four-page newsletter, "Harbor Lines", through DesignCraft's control channel and takes a
# picture at each stage. The picture on the page is a render of the app's own sample document.
# No file dialog is opened: files are read and written by path, under $SHOTS_WORK only.
source "$(dirname "$0")/lib.sh"
SHOTS_SIZE="${SHOTS_SIZE:-1600x1000}"
shots_init designcraft ai.storyteller.designcraft
SHOTS_TOKEN=''   # DesignCraft's --control port takes no token
# A picture to place: page 1 of the sample document, rendered by the app's CLI without a window.
# Like shots_launch, it runs with a clean environment and no folder grants (host:reset drops them all).
env -i HOME="$HOME" PATH="$PATH" XDG_RUNTIME_DIR="${XDG_RUNTIME_DIR:-/run/user/$(id -u)}" \
  DBUS_SESSION_BUS_ADDRESS="${DBUS_SESSION_BUS_ADDRESS:-unix:path=/run/user/$(id -u)/bus}" \
  flatpak run --nosocket=x11 --nosocket=wayland --nosocket=fallback-x11 --nofilesystem=host:reset \
  --no-talk-name=org.freedesktop.Flatpak \
  --command=designcraft-cli "$SHOTS_FLATPAK" run --sample --scale 1 --export "$SHOTS_WORK/spring-cover.png" >/dev/null 2>&1

shots_launch --control "$SHOTS_PORT" --sample

# The steps need results of earlier steps (frame and story ids), which craftctl.mjs does not keep,
# so this script has its own small runner.
cat >"$SHOTS_WORK/driver.mjs" <<'DRIVER'
// Runs a steps file against the control port: node driver.mjs <port> <work dir> <steps file>
//   name = command {json}   an engine command; its result is kept as $name
//   command {json}          an engine command
//   !method {json}          a control-channel method (ui.set, ui.click, ui.menu.invoke, …)
//   shot name               a picture of the window, <work dir>/name.png
//   sleep ms
// "$name.path" in the JSON becomes that value of an earlier result. $WORK is the work dir.
import net from 'node:net';
import { readFileSync } from 'node:fs';
const [port, work, file] = process.argv.slice(2);
const socket = net.connect(Number(port), '127.0.0.1');
let buffer = '', waiting = null;
// Split on \n only: a reply can hold U+2028, which readline would treat as a line end.
socket.setEncoding('utf8').on('data', (d) => { buffer += d; const i = buffer.indexOf('\n'); if (i >= 0 && waiting) { const line = buffer.slice(0, i); buffer = buffer.slice(i + 1); const w = waiting; waiting = null; w(JSON.parse(line)); } });
const call = (method, params) => new Promise((resolve) => { waiting = resolve; socket.write(JSON.stringify({ method, params }) + '\n'); });
const vars = {};
const look = (ref) => ref.split('.').reduce((v, k) => v?.[k], vars);
const fill = (v) => typeof v === 'string' ? (/^\$[\w.]+$/.test(v) ? look(v.slice(1)) : v.replace(/\$\{?([\w.]+)\}?/g, (m, r) => look(r) ?? m))
  : Array.isArray(v) ? v.map(fill) : v && typeof v === 'object' ? Object.fromEntries(Object.entries(v).map(([k, x]) => [k, fill(x)])) : v;
vars.WORK = work;
for (const raw of readFileSync(file, 'utf8').split('\n')) {
  const line = raw.trim();
  if (!line || line.startsWith('#')) continue;
  let m;
  if ((m = line.match(/^sleep (\d+)$/))) { await new Promise((r) => setTimeout(r, +m[1])); continue; }
  if ((m = line.match(/^shot (\S+)$/))) {
    const cleared = await call('ui.set', { status: '' });   // no stale status-bar message in a picture
    if (!cleared.ok) { console.error(`shot ${m[1]}: could not clear the status bar: ${cleared.error}`); process.exit(1); }
    await new Promise((r) => setTimeout(r, 700));
    const r = await call('ui.screenshot', { path: `${work}/${m[1]}.png` });
    if (!r.ok) { console.error(`shot ${m[1]}: ${r.error}`); process.exit(1); }
    continue;
  }
  m = line.match(/^(?:(\w+) = )?(!?)([\w.]+)(?: (.*))?$/);
  if (!m) { console.error(`cannot read step: ${line}`); process.exit(1); }
  const params = fill(JSON.parse(m[4] || '{}'));
  const reply = m[2] ? await call(m[3], params) : await call('engine.execute', { command: m[3], params });
  if (!reply.ok) { console.error(`${m[3]} failed: ${reply.error}\n  ${line}`); process.exit(1); }
  if (m[1]) vars[m[1]] = reply.result;
  if (process.env.SHOTS_VERBOSE) console.log(m[3], JSON.stringify(reply.result)?.slice(0, 300));
}
socket.end();
DRIVER

cat >"$SHOTS_WORK/steps.txt" <<'STEPS'
!ui.resize {"width":1440,"height":900}
sleep 1500
window.taskBar
# Set up a document
!ui.menu.invoke {"command":"app.newDocumentDialog"}
!ui.dialog.set {"field": "tab", "value": "print"}
!ui.dialog.set {"field": "name", "value": "Harbor Lines"}
!ui.dialog.set {"field": "pages", "value": 4}
!ui.dialog.set {"field": "columns", "value": 2}
!ui.move {"x":700,"y":20}
shot new-document
!ui.dialog.cancel
file.new {"preset": "Letter", "pages": 4, "facingPages": true, "columns": 2, "gutter": 12, "margins": {"top": 54, "bottom": 54, "inside": 54, "outside": 42}, "bleed": 9, "title": "Harbor Lines"}
file.close {"index": 0}
!ui.set {"panel":"pages"}
!ui.menu.invoke {"command":"layout.documentSetup"}
shot document-setup
!ui.dialog.cancel
# Use parent pages
layout.parents.edit {"on": true}
left = frame.create {"spread": {"kind": "parent", "index": 0}, "rect": [42, 750, 294, 768], "content": "text", "text": ""}
text.select {"story": "$left.story", "anchor": 0, "focus": 0}
app.insertCurrentPageNumber
text.insert {"text": "   Harbor Lines", "raw": true}
right = frame.create {"spread": {"kind": "parent", "index": 0}, "rect": [930, 750, 1182, 768], "content": "text", "text": ""}
text.select {"story": "$right.story", "anchor": 0, "focus": 0}
text.insert {"text": "Spring issue   ", "raw": true}
app.insertCurrentPageNumber
type.para {"attrs": {"align": "right"}}
selection.set {"ids": ["$left.id"]}
shot parent-page
edit.deselectAll
!ui.menu.invoke {"command":"layout.parents.new"}
shot new-parent
!ui.dialog.cancel
layout.parents.edit {"on": false}
!ui.set {"page":2,"fit":"spread"}
# Thread text
head = frame.create {"spread": 1, "rect": [42, 54, 558, 128], "content": "text", "text": "A working harbor, mapped\nNotes from the spring survey of the east quay"}
c1 = frame.create {"spread": 1, "rect": [42, 140, 294, 738], "content": "text", "text": "The east quay\nThe survey began at the east quay in the first week of March. Two crews walked the full length of the wall and recorded every mooring ring, ladder and bollard. Each entry has a position, a condition note and a photograph.\nMost of the ironwork dates from the rebuilding of the quay. It has been painted many times, and the oldest layers show at the edges where ropes have worn through.\nThe fish market\nThe market hall stands at the north end of the quay. Boats land their catch at the steps before dawn, and the hall is busy until mid-morning. By noon the floor has been washed down and the doors are shut.\nThe survey counted forty-two stalls. Eleven of them have been held by the same families for three generations.\nThe breakwater\nThe breakwater runs four hundred metres from the lighthouse to the harbor mouth. It was built in two stages, and the join between them is still plain to see in the stonework.\nWinter storms moved several of the cap stones last year. The crews marked each one, and repairs are planned for the summer.\nThe lighthouse\nThe light has been automatic for many years, but the keeper's house is still lived in. Its garden is the only patch of green on the breakwater.\nVisitors can climb the tower on the first Sunday of each month. The view takes in the whole harbor, the town behind it and the hills to the south.\nThe slipway\nThe slipway is the oldest working part of the harbor. Boats have been hauled out here for repair since before the quay was built, and the winch house still holds its original gear.\nThree boats were on the slip during the survey. One was being re-planked, and the other two were in for paint before the season starts.\nThe harbor office\nThe office keeps the tide tables, the mooring register and the weather log. The log goes back more than a century, and the earliest volumes are written in a fine, even hand.\nA new register was started this year. It lists every mooring by number and gives the name of the boat that holds it.\nThe west quay\nThe west quay is newer and plainer than the east. It was laid out for the coasting trade, and its long sheds once held grain, coal and timber. Two of the sheds are now boat stores, and the third is a sail loft.\nThe crews found the wall sound along its whole length. Only the fenders need work, and the harbor office has ordered new timber for them.\nThe ferry steps\nThe ferry has crossed the harbor mouth from these steps for as long as anyone can remember. It runs every half hour in summer and on the hour in winter.\nThe steps were relaid ten years ago. The old stones were kept and now line the path to the lighthouse.\nWhat comes next\nThe full survey will be published in the autumn, with a map of every feature. Until then, the notes are kept at the harbor office, where anyone may read them.\nThe crews will return in June to finish the west side, and a second report will follow."}
style.paragraph.create {"name": "Body", "chars": {"size": 12, "leading": {"kind": "points", "value": 16}}, "para": {"align": "leftJustified", "firstLineIndent": 12}}
style.paragraph.create {"name": "Subhead", "chars": {"fontStyle": "Bold", "size": 13, "leading": {"kind": "points", "value": 16}}, "para": {"spaceBefore": 10, "spaceAfter": 3}, "nextStyle": "Body"}
style.paragraph.create {"name": "Headline", "chars": {"fontStyle": "Bold", "size": 34, "leading": {"kind": "points", "value": 38}}}
style.paragraph.create {"name": "Deck", "chars": {"fontStyle": "Italic", "size": 14, "leading": {"kind": "points", "value": 18}}}
style.character.create {"name": "Place name", "chars": {"fontStyle": "Bold Italic"}}
text.select {"story": "$c1.story", "anchor": 0, "focus": 0}
edit.selectAll
style.paragraph.apply {"name": "Body"}
f = find.find {"find": "The east quay", "caseSensitive": true, "story": "$c1.story"}
text.select {"story": "$c1.story", "anchor": "$f.0.start", "focus": "$f.0.end"}
style.paragraph.apply {"name": "Subhead"}
f = find.find {"find": "The fish market", "caseSensitive": true, "story": "$c1.story"}
text.select {"story": "$c1.story", "anchor": "$f.0.start", "focus": "$f.0.end"}
style.paragraph.apply {"name": "Subhead"}
f = find.find {"find": "The breakwater", "caseSensitive": true, "story": "$c1.story"}
text.select {"story": "$c1.story", "anchor": "$f.0.start", "focus": "$f.0.end"}
style.paragraph.apply {"name": "Subhead"}
f = find.find {"find": "The lighthouse", "caseSensitive": true, "story": "$c1.story"}
text.select {"story": "$c1.story", "anchor": "$f.0.start", "focus": "$f.0.end"}
style.paragraph.apply {"name": "Subhead"}
f = find.find {"find": "The slipway", "caseSensitive": true, "story": "$c1.story"}
text.select {"story": "$c1.story", "anchor": "$f.0.start", "focus": "$f.0.end"}
style.paragraph.apply {"name": "Subhead"}
f = find.find {"find": "The harbor office", "caseSensitive": true, "story": "$c1.story"}
text.select {"story": "$c1.story", "anchor": "$f.0.start", "focus": "$f.0.end"}
style.paragraph.apply {"name": "Subhead"}
f = find.find {"find": "The west quay", "caseSensitive": true, "story": "$c1.story"}
text.select {"story": "$c1.story", "anchor": "$f.0.start", "focus": "$f.0.end"}
style.paragraph.apply {"name": "Subhead"}
f = find.find {"find": "The ferry steps", "caseSensitive": true, "story": "$c1.story"}
text.select {"story": "$c1.story", "anchor": "$f.0.start", "focus": "$f.0.end"}
style.paragraph.apply {"name": "Subhead"}
f = find.find {"find": "What comes next", "caseSensitive": true, "story": "$c1.story"}
text.select {"story": "$c1.story", "anchor": "$f.0.start", "focus": "$f.0.end"}
style.paragraph.apply {"name": "Subhead"}
f = find.find {"find": "market hall", "caseSensitive": true, "story": "$c1.story"}
text.select {"story": "$c1.story", "anchor": "$f.0.start", "focus": "$f.0.end"}
style.character.apply {"name": "Place name"}
f = find.find {"find": "A working harbor", "caseSensitive": true, "story": "$head.story"}
text.select {"story": "$head.story", "anchor": "$f.0.start", "focus": "$f.0.end"}
style.paragraph.apply {"name": "Headline"}
f = find.find {"find": "Notes from", "caseSensitive": true, "story": "$head.story"}
text.select {"story": "$head.story", "anchor": "$f.0.start", "focus": "$f.0.end"}
style.paragraph.apply {"name": "Deck"}
!ui.set {"panel":"properties"}
selection.set {"ids": ["$c1.id"]}
shot text-overset
c2 = text.thread {"from": "$c1.id", "rect": [306, 140, 558, 738], "spread": 1}
c3 = text.thread {"from": "$c2.to", "rect": [666, 372, 918, 738], "spread": 1}
!ui.set {"textThreads":true}
selection.set {"ids": ["$c2.to"]}
shot text-threaded
!ui.set {"textThreads":false}
# Styles
f = find.find {"find": "The fish market", "caseSensitive": true, "story": "$c1.story"}
text.select {"story": "$c1.story", "anchor": "$f.0.start", "focus": "$f.0.start"}
# The panel opens in a window of its own, which the picture would not show: dock it beside Layers.
window.panel.move {"panel": "paragraphStyles", "anchor": "layers", "zone": "tab"}
!ui.set {"panel":"properties"}
sleep 500
shot paragraph-styles
!ui.dialog.open {"id":"paragraphStyleOptions","fields":{"name":"Subhead"}}
shot paragraph-style-options
!ui.dialog.cancel
window.panel.close {"panel": "paragraphStyles"}
# The Links panel shows the folder of a linked file, which is under the home folder: keep Properties in front.
!ui.set {"panel":"properties"}
# Pictures
pic = frame.create {"spread": 1, "rect": [666, 54, 1182, 360], "content": "graphic"}
file.place {"path": "$WORK/spring-cover.png", "frame": "$pic.id"}
!ui.set {"panel":"properties"}
selection.set {"ids": ["$pic.id"]}
shot picture-placed
object.fit {"mode": "fitProportionally", "ids": ["$pic.id"]}
shot picture-fit
object.fit {"mode": "fillProportionally", "ids": ["$pic.id"]}
!ui.menu.invoke {"command":"app.fittingOptions"}
shot frame-fitting-options
!ui.dialog.cancel
# Tables
tf = frame.create {"spread": 1, "rect": [930, 372, 1182, 738], "content": "text", "text": "Moorings by quay\n"}
f = find.find {"find": "Moorings by quay", "caseSensitive": true, "story": "$tf.story"}
text.select {"story": "$tf.story", "anchor": "$f.0.start", "focus": "$f.0.end"}
style.paragraph.apply {"name": "Subhead"}
text.select {"story": "$tf.story", "anchor": 17, "focus": 17}
!ui.menu.invoke {"command":"app.insertTableDialog"}
!ui.dialog.set {"field": "bodyRows", "value": 4}
!ui.dialog.set {"field": "columns", "value": 3}
!ui.dialog.set {"field": "headerRows", "value": 1}
shot insert-table
!ui.dialog.cancel
tb = table.insert {"rows": 4, "cols": 3, "headerRows": 1}
table.select {"story": "$tb.story", "table": "$tb.table", "row": 0, "col": 0}
table.setCell {"text": "Quay"}
table.select {"story": "$tb.story", "table": "$tb.table", "row": 0, "col": 1}
table.setCell {"text": "Rings"}
table.select {"story": "$tb.story", "table": "$tb.table", "row": 0, "col": 2}
table.setCell {"text": "Ladders"}
table.select {"story": "$tb.story", "table": "$tb.table", "row": 1, "col": 0}
table.setCell {"text": "East"}
table.select {"story": "$tb.story", "table": "$tb.table", "row": 1, "col": 1}
table.setCell {"text": "48"}
table.select {"story": "$tb.story", "table": "$tb.table", "row": 1, "col": 2}
table.setCell {"text": "6"}
table.select {"story": "$tb.story", "table": "$tb.table", "row": 2, "col": 0}
table.setCell {"text": "North"}
table.select {"story": "$tb.story", "table": "$tb.table", "row": 2, "col": 1}
table.setCell {"text": "31"}
table.select {"story": "$tb.story", "table": "$tb.table", "row": 2, "col": 2}
table.setCell {"text": "4"}
table.select {"story": "$tb.story", "table": "$tb.table", "row": 3, "col": 0}
table.setCell {"text": "West"}
table.select {"story": "$tb.story", "table": "$tb.table", "row": 3, "col": 1}
table.setCell {"text": "27"}
table.select {"story": "$tb.story", "table": "$tb.table", "row": 3, "col": 2}
table.setCell {"text": "3"}
table.select {"story": "$tb.story", "table": "$tb.table", "row": 4, "col": 0}
table.setCell {"text": "Breakwater"}
table.select {"story": "$tb.story", "table": "$tb.table", "row": 4, "col": 1}
table.setCell {"text": "12"}
table.select {"story": "$tb.story", "table": "$tb.table", "row": 4, "col": 2}
table.setCell {"text": "2"}
table.select {"story": "$tb.story", "table": "$tb.table", "row": 0, "what": "row"}
table.setCell {"fill": "C=100 M=0 Y=0 K=0", "tint": 0.2}
table.select {"story": "$tb.story", "table": "$tb.table", "row": 1, "col": 0}
!ui.menu.invoke {"command":"app.tablePanel"}
sleep 500
shot table
!ui.menu.invoke {"command":"app.tablePanel"}
# Preflight and export
note = frame.create {"spread": 2, "rect": [42, 54, 294, 84], "content": "text", "text": "Harbor office hours\nThe office is open on weekdays from eight until four, and on Saturday mornings from April to September. Mooring fees can be paid at the desk."}
edit.deselectAll
window.panel {"panel": "preflight"}
sleep 500
shot preflight
!ui.menu.invoke {"command":"app.exportPdf"}
shot export-pdf
!ui.dialog.cancel
STEPS

node "$SHOTS_WORK/driver.mjs" "$SHOTS_PORT" "$SHOTS_WORK" "$SHOTS_WORK/steps.txt"

for name in $(sed -n 's/^shot //p' "$SHOTS_WORK/steps.txt"); do shots_webp "$name"; done
