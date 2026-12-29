#!/usr/bin/env bash
# Takes the screenshots of GridCraft's task guides (src/content/docs/apps/gridcraft/).
# Run: scripts/screenshots/gridcraft.sh        Needs python3 besides what lib.sh needs.
#
# Every workbook is typed in by this script through the control channel: no file is opened and no
# file dialog, recent list or Print page (it lists printers) is ever shown.
# Click and drag positions are window points for a 1440 x 900 window in English: if a picture
# comes out without its menu or with a dialog in the wrong place, the ribbon moved; look at the
# picture and correct the numbers.
source "$(dirname "$0")/lib.sh"
SHOTS_SIZE=1440x900
shots_init gridcraft ai.storyteller.gridcraft
command -v python3 >/dev/null || { echo "error: python3 is not installed" >&2; exit 1; }

# The control channel always wants a token: choose one. It reaches the app as an environment
# variable that flatpak reads from a file descriptor, so its value is on no command line, and
# shots_ctl reads it from $SHOTS_TOKEN.
(umask 077; od -An -N32 -tx1 /dev/urandom | tr -d ' \n' >"$SHOTS_TOKEN")
exec 9< <(printf 'GRIDCRAFT_CONTROL_TOKEN=%s\0' "$(<"$SHOTS_TOKEN")")
SHOTS_FLATPAK_ARGS=(--env-fd=9 --nosocket=cups)
shots_launch --control "$SHOTS_PORT"
exec 9<&-

ctl() { shots_ctl "$@" >/dev/null; }
run() { ctl "{\"method\":\"$1\",\"params\":${2:-{\}}}"; }          # run <method> [params json]
exec_cmd() { ctl "{\"method\":\"engine.execute\",\"params\":{\"command\":\"$1\",\"params\":$2}}"; }
click() { ctl "{\"method\":\"ui.click\",\"params\":{\"x\":$1,\"y\":$2}}" '{"sleep":500}'; }
drag() { ctl "{\"method\":\"ui.drag\",\"params\":{\"x\":$1,\"y\":$2,\"toX\":$3,\"toY\":$4}}" '{"sleep":300}'; }
tab() { run ui.ribbon "{\"tab\":\"$1\"}"; }
zoom() { exec_cmd view.zoom "{\"percent\":$1}"; }

# snap <name>: a capture is refused while the window is still changing, so try a few times.
snap() {
  local i
  for i in 1 2 3 4 5 6; do
    sleep 0.5
    if ctl "{\"method\":\"ui.screenshot\",\"params\":{\"path\":\"$SHOTS_WORK/$1.png\"}}" 2>/dev/null; then
      shots_webp "$1" 1440; return 0
    fi
  done
  echo "error: no screenshot for $1" >&2; exit 1
}

# new_book: a blank workbook, alone (a second open window makes every capture fail).
# alone: closes every window but the active one.
new_book() { run file.new; sleep 0.4; alone; zoom 130; }
alone() {
  local w windows
  windows="$(shots_ctl '{"method":"window.list"}')"     # its own line, so a failed request stops the script
  for w in $(node -e '
      const r = JSON.parse(require("fs").readFileSync(0, "utf8")).result;
      console.log(r.filter((w) => !w.active).map((w) => w.window).join(" "));' <<<"$windows"); do
    run window.close "{\"window\":$w,\"force\":true}"
  done
}

# No window manager runs on the private display, so the window never gets the keyboard focus,
# and GridCraft closes its menus while it has none. Give the focus to the app's window.
python3 - "$SHOTS_DISPLAY" <<'EOF'
import ctypes, ctypes.util, sys
x = ctypes.CDLL(ctypes.util.find_library("X11"))
x.XOpenDisplay.restype = ctypes.c_void_p
x.XDefaultRootWindow.argtypes = [ctypes.c_void_p]
x.XDefaultRootWindow.restype = ctypes.c_ulong
d = x.XOpenDisplay(sys.argv[1].encode())
assert d, "cannot open the private display"
root, parent, count = ctypes.c_ulong(), ctypes.c_ulong(), ctypes.c_uint()
kids = ctypes.POINTER(ctypes.c_ulong)()
x.XQueryTree(ctypes.c_void_p(d), ctypes.c_ulong(x.XDefaultRootWindow(d)), ctypes.byref(root), ctypes.byref(parent), ctypes.byref(kids), ctypes.byref(count))
assert count.value, "the app has no window on the private display"
x.XSetInputFocus(ctypes.c_void_p(d), ctypes.c_ulong(kids[count.value - 1]), 1, 0)
x.XSync(ctypes.c_void_p(d), 0)
EOF

# A notice at start (software rendering, for one) would be in every picture: close it.
state="$(shots_ctl '{"method":"ui.inspect"}')"
if grep -q '"message":{' <<<"$state"; then run ui.key '{"key":"Enter"}'; fi
exec_cmd view.theme '{"mode":"light"}'

# The list most guides work on: ten orders.
orders() {
  new_book
  run range.setValues '{"range":"A1","values":[["Date","Region","Product","Units","Unit price","Total"],
    ["2026-01-08","North","Desk lamp",12,24.5,null],["2026-01-15","South","Notebook",40,3.2,null],
    ["2026-01-21","East","Desk lamp",7,24.5,null],["2026-02-03","West","Backpack",9,38,null],
    ["2026-02-11","North","Notebook",65,3.2,null],["2026-02-19","South","Backpack",5,38,null],
    ["2026-03-02","East","Notebook",30,3.2,null],["2026-03-10","West","Desk lamp",15,24.5,null],
    ["2026-03-18","North","Backpack",11,38,null],["2026-03-27","South","Desk lamp",6,24.5,null]]}'
  run home.bold '{"range":"A1:F1"}'
  run home.columnWidth '{"cols":"A:F","width":96}'
}
orders_done() {   # the same list with its Total column filled in and shown as currency
  orders
  run cell.set '{"cell":"F2","input":"=D2*E2"}'
  run edit.fillDown '{"range":"F2:F11"}'
  run home.numberFormat '{"range":"E2:F11","format":"Currency"}'
}

# --- Enter data and formulas ---
orders
tab Home
run selection.set '{"range":"F2"}'
run ui.edit.begin '{"text":"=D2*E2"}'
snap enter-formula
run ui.edit.commit '{"move":"none"}'
run edit.fillDown '{"range":"F2:F11"}'
run cell.set '{"cell":"C13","input":"Total"}'
run selection.set '{"range":"F13"}'
tab Formulas
run ui.edit.begin '{"text":"=SUM(F2:F11"}'
snap enter-sum-hint
run ui.edit.cancel

# --- Format cells and numbers ---
run cell.set '{"cell":"F13","input":"=SUM(F2:F11)"}'
tab Home
run selection.set '{"range":"E2:F13"}'
run ui.dialog '{"name":"formatCells"}'; sleep 0.4
drag 706 172 1050 250          # the dialog, by its title, off the data
click 1016 392                 # Category: Currency
snap format-cells-dialog
run ui.dialog.cancel
run home.numberFormat '{"range":"E2:F13","format":"Currency"}'
run home.cellStyle '{"range":"A1:F1","name":"Heading 3"}'
run home.cellStyle '{"range":"C13:F13","name":"Total"}'
run selection.set '{"range":"A1:F1"}'
click 1049 115                 # Cell Styles
snap format-cell-styles
run ui.key '{"key":"Escape"}'

# --- Sort and filter ---
orders_done
run selection.set '{"range":"A1"}'
tab Data
run ui.dialog '{"name":"sort"}'; sleep 0.4
run ui.dialog.set '{"field":"levels","value":[{"column":"B","order":"asc","by":"values"},{"column":"F","order":"desc","by":"values"}]}'
drag 706 274 1080 300
snap sort-dialog
click 1338 569                 # OK
run data.filter
click 226 232                  # the filter button of Region
click 60 393                   # East off
click 60 471                   # West off
snap filter-menu
run ui.key '{"key":"Escape"}'

# --- Conditional formatting ---
orders_done
run home.conditionalFormat '{"range":"D2:D11","rule":{"type":"dataBar","color":"#638EC6"}}'
run home.conditionalFormat '{"range":"F2:F11","rule":{"type":"cellIs","operator":"greater","value":300,"preset":"greenFill"}}'
run selection.set '{"range":"F2:F11"}'
tab Home
click 898 115                  # Conditional Formatting
ctl '{"method":"ui.move","params":{"x":929,"y":169}}' '{"sleep":300}'
click 929 169                  # Highlight Cells Rules
snap conditional-formatting-menu
run ui.key '{"key":"Escape"}'
run ui.key '{"key":"Escape"}'
run ui.dialog '{"name":"manageRules"}'; sleep 0.4
drag 706 380 1040 560
snap conditional-formatting-rules
run ui.dialog.cancel

# --- Charts ---
new_book
run range.setValues '{"range":"A1","values":[["Month","Desk lamp","Notebook","Backpack"],["January",1840,960,1210],
  ["February",2010,1130,1480],["March",2250,1020,1730],["April",2120,1260,1910],["May",2480,1390,2060],["June",2690,1310,2340]]}'
run home.bold '{"range":"A1:D1"}'
run home.numberFormat '{"range":"B2:D7","format":"$#,##0"}'
run home.columnWidth '{"cols":"A:D","width":90}'
run selection.set '{"range":"A1:D7"}'
tab Insert
run ui.dialog '{"name":"recommendedCharts"}'; sleep 0.5
snap chart-recommended
click 984 569                  # OK
run chart.set '{"title":"Monthly revenue by product","at":"F2","width":440,"height":320}'
tab 'Chart Design'
click 346 115                  # Format Pane
click 1220 407                 # Colors & Layout
click 1189 433                 # accent1
snap chart-format-pane
click 1418 215                 # close the pane

# --- Pivot tables ---
orders_done
run selection.set '{"range":"A1"}'
run insert.pivotTable '{"rows":["Region"],"columns":["Product"],"values":[{"field":"Total","func":"sum"}]}'; sleep 0.4
zoom 130
run home.autofitColumnWidth '{"cols":"A:E"}'
run selection.set '{"range":"A4"}'
tab Insert
snap pivot-fields
click 1323 553                 # Sum of Total, in Values
snap pivot-value-menu
run ui.key '{"key":"Escape"}'

# --- CSV ---
# The one file this script opens: written here, into the app's own data folder, and opened by a
# command, so no file dialog appears. Only its name shows, in the title bar and on the sheet tab.
printf '%s\n' 'Code,Item,Category,Received,In stock,Unit cost' '00412,Desk lamp,Lighting,2026-03-02,42,11.80' \
  '00077,Notebook,Stationery,2026-03-05,310,1.05' '01530,Backpack,Bags,2026-03-09,18,19.40' \
  '00981,Pencil case,Stationery,2026-03-12,96,2.30' '02204,Floor lamp,Lighting,2026-03-16,7,34.00' >"$SHOTS_WORK/inventory.csv"
run file.open "{\"path\":\"$SHOTS_WORK/inventory.csv\"}"; sleep 0.4
alone
zoom 130
run home.columnWidth '{"cols":"A:F","width":96}'
run selection.set '{"range":"A2"}'
tab Home
snap csv-opened
exec_cmd ui.backstage '{"page":"export"}'; sleep 0.4
snap export-page
exec_cmd ui.backstage '{"page":"close"}'

# --- Print setup ---
orders_done
zoom 100
run pageLayout.orientation '{"orientation":"landscape"}'
run pageLayout.printArea '{"range":"A1:F11"}'
run pageLayout.headerFooter '{"header":"&CQuarterly orders","footer":"&CPage &P of &N"}'
tab 'Page Layout'
run view.pageLayout; sleep 0.5
snap print-page-layout
run ui.dialog '{"name":"pageSetup"}'; sleep 0.4
drag 706 262 1130 300
ctl '{"method":"ui.move","params":{"x":1000,"y":110}}'   # off the page, which outlines its header boxes under the pointer
snap print-page-setup
run ui.dialog.cancel
