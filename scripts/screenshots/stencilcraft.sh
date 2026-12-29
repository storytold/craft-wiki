#!/usr/bin/env bash
# Takes the screenshots of the StencilCraft task guides: scripts/screenshots/stencilcraft.sh
#
# StencilCraft's control channel (`--control <port>`, no token) runs engine commands, sets the
# selection and takes pictures, but it has no pointer or menu method. Panels, menus and dialogs are
# opened with real clicks on the private display: `ui.find` gives a control's place by its
# accessible name, and a small Python helper sends the click through XTest (needs python3 with
# libX11 and libXtst; xdotool is not required).
#
# Never click anything that opens a native file chooser: File › Open, Merge, Place, Import, Save,
# Export As…, the Export buttons in Make and in the Tiled SVG dialog, Load Font File…, and never
# click in the Machine menu (it can reach real cutters).
source "$(dirname "$0")/lib.sh"
SHOTS_SIZE=1440x900
shots_init stencilcraft ai.storyteller.stencilcraft
SHOTS_TOKEN=''   # the control channel takes no token

CLI=(flatpak run --command=stencilcraft-cli "$SHOTS_FLATPAK")
"${CLI[@]}" make-starter --out "$SHOTS_WORK/design.stencilcraft" >/dev/null

# --- helpers written to the work folder -------------------------------------------------------
cat >"$SHOTS_WORK/x11.py" <<'EOF'
"""Pointer and key input on the private Xvfb display, through XTest.
usage: x11.py DISPLAY resize W H | focus | click X Y | drag X1 Y1 X2 Y2 | key KEYSYM..."""
import ctypes, sys, time
X = ctypes.CDLL("libX11.so.6"); T = ctypes.CDLL("libXtst.so.6")
V, U = ctypes.c_void_p, ctypes.c_ulong
X.XOpenDisplay.restype = V
X.XDefaultRootWindow.argtypes = [V]; X.XDefaultRootWindow.restype = U
X.XStringToKeysym.restype = U
X.XKeysymToKeycode.argtypes = [V, U]; X.XKeysymToKeycode.restype = ctypes.c_ubyte
d = X.XOpenDisplay(sys.argv[1].encode())
assert d, "cannot open display"
def top():
    root, parent, kids, n = U(), U(), ctypes.POINTER(U)(), ctypes.c_uint()
    X.XQueryTree(V(d), U(X.XDefaultRootWindow(d)), ctypes.byref(root), ctypes.byref(parent), ctypes.byref(kids), ctypes.byref(n))
    assert n.value, "no window on the display"
    return kids[n.value - 1]
def flush(): X.XSync(V(d), 0); time.sleep(0.12)
def move(x, y): T.XTestFakeMotionEvent(V(d), -1, int(float(x)), int(float(y)), 0); flush()
def button(down): T.XTestFakeButtonEvent(V(d), 1, int(down), 0); flush()
cmd, a = sys.argv[2], sys.argv[3:]
if cmd == "resize": X.XMoveResizeWindow(V(d), U(top()), 0, 0, int(a[0]), int(a[1]))
elif cmd == "focus": X.XSetInputFocus(V(d), U(top()), 1, 0)
elif cmd == "click": move(a[0], a[1]); button(1); button(0)
elif cmd == "drag":
    x1, y1, x2, y2 = map(float, a)
    move(x1, y1); button(1)
    for i in range(1, 9): move(x1 + (x2 - x1) * i / 8, y1 + (y2 - y1) * i / 8)
    button(0)
elif cmd == "key":
    codes = [X.XKeysymToKeycode(V(d), X.XStringToKeysym(k.encode())) for k in a]
    for c in codes: T.XTestFakeKeyEvent(V(d), c, 1, 0); flush()
    for c in reversed(codes): T.XTestFakeKeyEvent(V(d), c, 0, 0); flush()
flush(); X.XCloseDisplay(V(d))
EOF

# A black-on-white silhouette to trace: a leaf with a hole, made here so no outside file is needed.
python3 - "$SHOTS_WORK/leaf.png" <<'EOF'
import math, struct, sys, zlib
W, H = 640, 440
def dark(x, y):
    # two circle arcs make the leaf; a small circle is the hole; a bar is the stem
    leaf = math.hypot(x - 320, y - 40) < 290 and math.hypot(x - 320, y - 400) < 290
    hole = math.hypot(x - 320, y - 220) < 38
    stem = abs(y - 220) < 9 and 520 < x < 610
    return (leaf and not hole) or stem
rows = b"".join(b"\0" + bytes(0 if dark(x, y) else 255 for x in range(W)) for y in range(H))
def chunk(kind, data): return struct.pack(">I", len(data)) + kind + data + struct.pack(">I", zlib.crc32(kind + data))
open(sys.argv[1], "wb").write(b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">IIBBBBB", W, H, 8, 0, 0, 0, 0))
                              + chunk(b"IDAT", zlib.compress(rows)) + chunk(b"IEND", b""))
EOF

x11() { python3 "$SHOTS_WORK/x11.py" "$SHOTS_DISPLAY" "$@"; }
key() { x11 key "$@"; }
# cmd <engine command> [params json]: one engine command on the open document.
cmd() { shots_ctl '{"method":"command.execute","params":{"command":"'"$1"'","params":'"${2:-{\}}"'}}'; }
# place <name> [extra ui.find params]: "x y" of the middle of a control, by its accessible name.
place() {
  local reply
  reply="$(shots_ctl '{"method":"ui.find","params":{"name":"'"$1"'"'"${2:+,$2}"'}}')" || { echo "error: no control \"$1\": $reply" >&2; exit 1; }
  node -e 'const r=JSON.parse(process.argv[1]).result.rect;console.log(r[0]+r[2]/2,r[1]+r[3]/2)' "$reply"
}
click() { local xy; xy="$(place "$@")"; x11 click $xy; sleep 0.35; }
# menu <top menu> <item> [sub-item…]
menu() { click "$1" '"role":"MenuItem"'; shift; local item; for item in "$@"; do click "$item"; done; }
# setnum <field name> <value>: replace the text of a number field.
setnum() {
  click "$1" '"role":"SpinButton"'; key Control_L a
  local i c; for ((i = 0; i < ${#2}; i++)); do c="${2:i:1}"; [[ $c == . ]] && c=period; key "$c"; done
  key Return; sleep 0.3
}
select_ids() { shots_ctl '{"method":"app.select","params":{"ids":['"$1"']}}' >/dev/null; sleep 0.3; }
shot() { sleep 0.5; shots_ctl '{"method":"app.screenshot","params":{"path":"'"$SHOTS_WORK/$1.png"'"}}' >/dev/null; shots_webp "$1"; }
all_ids() { cmd select.all | node -e 'console.log(JSON.parse(require("fs").readFileSync(0,"utf8")).result.Selection.ids.join(","))'; }
# scene <width mm> <height mm>: empty the document and set the board, so every guide starts clean.
scene() {
  key Escape
  local ids; ids="$(all_ids)"
  [[ -n "$ids" ]] && cmd shapes.remove '{"ids":['"$ids"']}' >/dev/null
  cmd document.set-board '{"width_mm":'"$1"',"height_mm":'"$2"'}' >/dev/null
  cmd kerf.set '{"width_mm":0}' >/dev/null
  shots_ctl '{"method":"app.view","params":{"kerf_preview":false}}' >/dev/null
  select_ids ''; click Fit
}
# workspace <which>: the default panel layout, with the lower (or upper) dock of the right side enlarged.
workspace() {
  menu Window Workspace "Reset Workspace"
  local xy
  if [[ $1 == lower ]]; then xy=($(place Transform '"role":"Tab"')); x11 drag 1280 $(( ${xy[1]%.*} - 15 )) 1280 290
  else xy=($(place Operations '"role":"Tab"')); x11 drag 1280 $(( ${xy[1]%.*} - 15 )) 1280 600; fi
  sleep 0.4
}

# --- start the app ----------------------------------------------------------------------------
# Started from the work folder with a relative file name, so no folder path shows in the window.
SHOTS_COMMAND=sh shots_launch -c 'cd "$1" && shift && exec stencilcraft "$@"' sh "$SHOTS_WORK" \
  --control "$SHOTS_PORT" design.stencilcraft
x11 resize 1440 900; x11 focus; sleep 1

# --- Compensate for kerf ----------------------------------------------------------------------
workspace upper
scene 30 20
cmd shape.add-rounded-rect '{"x":3,"y":3,"width":24,"height":14,"radius":2}' >/dev/null
cmd shape.add-star '{"cx":10,"cy":10,"radius":5,"inner_radius":2.2,"points":5,"rotation":0}' >/dev/null
cmd shape.add-ellipse '{"x":17,"y":7,"width":6,"height":6}' >/dev/null
click Fit; click Properties '"role":"Tab"'
shot kerf-off
shots_ctl '{"method":"kerf.apply","params":{"width_mm":0.3}}' '{"method":"app.view","params":{"kerf_preview":true}}' >/dev/null
shot kerf-preview

# --- Tile an oversized design -----------------------------------------------------------------
scene 500 350
cmd shape.add-rounded-rect '{"x":10,"y":10,"width":480,"height":330,"radius":25}' >/dev/null
cmd shape.add-star '{"cx":250,"cy":180,"radius":140,"inner_radius":60,"points":5,"rotation":0}' >/dev/null
cmd shape.add-ellipse '{"x":40,"y":40,"width":60,"height":60}' >/dev/null
cmd shape.add-ellipse '{"x":400,"y":250,"width":60,"height":60}' >/dev/null
click Fit
menu File Export "Tiled SVG Sheets…"
click A4
shot tiled-svg-dialog
click Cancel

# --- Add weed lines and bridges ---------------------------------------------------------------
workspace lower
scene 200 100
cmd text.add '{"text":"BOOK","font":{"family":"Adwaita Sans","style":"Bold"},"size":150,"x":22,"y":72}' >/dev/null
select_ids "$(all_ids)"
menu Effect "Weed Lines and Border…"
setnum "Weed line spacing" 12
click Apply
shot weed-lines

scene 200 100
cmd text.add '{"text":"BOOK","font":{"family":"Adwaita Sans","style":"Bold"},"size":150,"x":22,"y":72}' >/dev/null
select_ids "$(all_ids)"
menu Effect "Bridges…"
click Apply
# The pieces Bridges makes are in no operation, so no export would include them: put them back in Cut.
select_ids "$(all_ids)"
menu Object "Line Style" Cut
select_ids ''
shot stencil-bridges

# --- Combine and offset shapes ----------------------------------------------------------------
workspace lower
scene 200 140
cmd shape.add-ellipse '{"x":30,"y":30,"width":80,"height":80}' >/dev/null
cmd shape.add-star '{"cx":125,"cy":70,"radius":45,"inner_radius":20,"points":5,"rotation":0}' >/dev/null
select_ids "$(all_ids)"
menu Object Modify "Modify Panel…"
click Weld '"role":"Button"'
shot modify-weld
select_ids "$(all_ids)"
click Offset '"role":"Tab"'
setnum "Offset distance" 4
shot offset-preview
click Apply

# --- Replicate copies -------------------------------------------------------------------------
workspace lower
scene 200 140
cmd shape.add-star '{"cx":22,"cy":22,"radius":14,"inner_radius":6,"points":5,"rotation":0}' >/dev/null
select_ids "$(all_ids)"
click Replicate '"role":"Tab"'
setnum Spacing 4
click "Fill Page" '"role":"Button"'
shot replicate-fill-page

# --- Add lettering ----------------------------------------------------------------------------
workspace lower
scene 200 100
menu Type "Place Lettering…"
x11 click 180 520
key Shift_L g; for c in a r d e n; do key "$c"; done
key Escape
select_ids "$(all_ids)"
menu Type Character
menu Type "Curve Text…"
shot curved-lettering


# --- Import and trace artwork -----------------------------------------------------------------
workspace lower
scene 200 140
image="$(shots_ctl '{"method":"import.file","params":{"path":"'"$SHOTS_WORK/leaf.png"'"}}' |
  node -e 'console.log(JSON.parse(require("fs").readFileSync(0,"utf8")).result.images[0])')"
shots_ctl '{"method":"command.execute","params":{"command":"image.fit-board","params":{"id":'"$image"'}}}' >/dev/null
menu Effect "Trace Image…"
click "Select Trace Area"
x11 drag 100 150 1080 840
shot trace-area-preview
click Trace '"role":"Button"'
sleep 1
shots_ctl '{"method":"objects.remove","params":{"image_ids":['"$image"']}}' >/dev/null
select_ids ''
shot trace-result

# --- Export cut files -------------------------------------------------------------------------
workspace upper
scene 200 140
cmd shape.add-rounded-rect '{"x":10,"y":10,"width":180,"height":120,"radius":10}' >/dev/null
cmd shape.add-star '{"cx":100,"cy":70,"radius":42,"inner_radius":18,"points":5,"rotation":0}' >/dev/null
cmd shape.add-ellipse '{"x":25,"y":25,"width":22,"height":22}' >/dev/null
cmd shape.add-ellipse '{"x":153,"y":93,"width":22,"height":22}' >/dev/null
click "Make →"
shot make-design-only
click "← Design"
menu File Export
shot export-menu
key Escape

echo "all screenshots written"
