#!/usr/bin/env bash
# Takes the screenshots of CADCraft's task guides: scripts/screenshots/cadcraft.sh
# It draws a mounting plate step by step in a new metric drawing, the way the guides do, and takes
# a picture at each stage. Nothing is opened from disk and no file dialog is shown.
source "$(dirname "$0")/lib.sh"
SHOTS_SIZE=1440x900
shots_init cadcraft ai.storyteller.cadcraft

# CADCraft writes its control token to cadcraft-control-<port>.token in XDG_RUNTIME_DIR and wants
# it as a top-level "token" in every request. Point XDG_RUNTIME_DIR at an owner-only folder under
# $SHOTS_WORK so the script can read it, and let craftctl send no `auth` call of its own.
mkdir -m 700 "$SHOTS_WORK/run"
SHOTS_COMMAND=env
shots_launch XDG_RUNTIME_DIR="$SHOTS_WORK/run" cadcraft --control "$SHOTS_PORT"
TOKEN="$(cat "$SHOTS_WORK/run/cadcraft-control-$SHOTS_PORT.token")"
SHOTS_TOKEN=''

# call <method> [params json]: one control request. A refused command line stops the script.
call() {
  local params="${2:-}" out
  [[ -n "$params" ]] || params='{}'
  # The request goes through a file in the owner-only folder, so the token is never a program argument.
  printf '%s\n' '{"method":"'"$1"'","params":'"$params"',"token":"'"$TOKEN"'"}' >"$SHOTS_WORK/run/request.jsonl"
  out="$(shots_ctl --script "$SHOTS_WORK/run/request.jsonl")" || { echo "error: $1 $params: $out" >&2; exit 1; }
  if [[ "$out" == *'"error":"'* ]]; then echo "error: $1 $params: $out" >&2; exit 1; fi
}
run() { local params="${2:-}"; [[ -n "$params" ]] || params='{}'; call engine.execute '{"command":"'"$1"'","params":'"$params"'}'; }
typed() { local line; for line in "$@"; do call cmdline.input '{"text":"'"$line"'"}'; done; }   # lines typed at the command line
pick() { call ui.pointer '{"x":'"$1"',"y":'"$2"'}'; sleep 0.3; }                              # a click in the drawing, drawing units
click() { call ui.click '{"x":'"$1"',"y":'"$2"'}'; sleep 0.4; }                               # a click in the window, screen points
view() { run view.set '{"center":['"$1"','"$2"'],"height":'"$3"'}'; }
dialog() { call ui.set '{"dialog":'"$1"'}'; sleep 0.4; }                                       # "name" or null
# idle [x y]: no command running, and the pointer on an empty spot of the drawing (drawing units)
idle() { call cmdline.key '{"key":"escape"}'; call ui.pointer '{"x":'"${1:-135}"',"y":'"${2:-8}"',"action":"move"}'; }
shot() { sleep 0.8; call ui.screenshot '{"path":"'"$SHOTS_WORK/$1.png"'"}'; shots_webp "$1"; }

# A metric drawing, alone in the window.
run new '{"metric":true}'
run close '{"index":0}'

# --- Draw with coordinates and object snaps -----------------------------------------------------
typed "line 0,0 @120,0 @0,80 @-120,0 c" "circle 15,15 d 10"
view 75 45 150
typed "line"
call ui.move '{"x":914,"y":712}'          # near the plate's lower right corner: the Endpoint marker
shot guide-snap-endpoint
click 914 712
call ui.click '{"x":620,"y":250,"button":"right","shift":true}'   # the object snap menu
shot guide-snap-menu
call ui.key '{"key":"Escape"}'
idle
dialog '"dsettings"'
shot guide-drafting-settings
dialog null

# --- Trim, extend, offset, fillet and chamfer ---------------------------------------------------
typed "offset 20"; pick 60 80; pick 60 70; typed ""
typed "offset 30"; pick 120 40; pick 110 40; typed ""
typed "line 40,20 40,50" ""
typed "trim"
call ui.pointer '{"x":40,"y":60,"action":"move"}'
shot guide-trim-before
pick 40 60; pick 90 30; pick 105 80; pick 120 70; typed ""
typed "extend"; pick 40 48; typed ""
typed "fillet" "r" "8"; pick 10 0; pick 0 10
typed "fillet"; pick 100 60; pick 90 70
typed "chamfer" "d" "5" "5"; pick 110 0; pick 120 10
idle
shot guide-trim-after
run select '{"at":[40,40]}'
run erase

# --- Layers -------------------------------------------------------------------------------------
run linetype '{"load":"CENTER"}'
run layer.new '{"name":"OUTLINE","color":"white","lineweight":0.5}'
run layer.new '{"name":"HOLES","color":"cyan"}'
run layer.new '{"name":"CENTER","color":"red","linetype":"CENTER"}'
run layer.new '{"name":"DIMS","color":"green"}'
run layer.new '{"name":"HATCH","color":9}'
run layer.new '{"name":"NOTES","color":"yellow"}'
run selectall
run properties.set '{"layer":"OUTLINE"}'
run select '{"at":[20,15]}'
run properties.set '{"layer":"HOLES"}'
run select '{"clear":true}'
run layer.current '{"name":"HOLES"}'
typed "circle 105,15 d 10" "circle 15,65 d 10" "circle 75,65 d 10" "circle 55,40 14"
typed "ltscale 0.3"
run layer.current '{"name":"CENTER"}'
typed "line 35,40 75,40" "" "line 55,20 55,60" ""
run layer.current '{"name":"OUTLINE"}'
idle
call ui.set '{"showLayerList":true}'
run ui.dock '{"operation":"close","panel":"properties"}'
shot guide-layers-palette
run ui.dock.reset
dialog '"layers"'
shot guide-layer-manager
dialog null
call ui.set '{"showLayerList":false}'

# --- Blocks -------------------------------------------------------------------------------------
run layer.current '{"name":"0"}'
typed "polygon 6 15,15 i 4" "circle 15,15 2"
typed "block" "BOLT" "15,15"; pick 19 15; pick 17 15; typed ""
run select '{"at":[19,15]}'
run properties.set '{"layer":"HOLES"}'
run select '{"clear":true}'
run layer.current '{"name":"HOLES"}'
typed "insert" "BOLT" "105,15" "" "" ""
typed "insert" "BOLT" "15,65" "" "" ""
typed "insert" "BOLT" "75,65" "" "" ""
idle
run ui.dialog.blocks
run ui.dock '{"operation":"close","panel":"properties"}'
shot guide-blocks-palette
dialog '"bedit"'
click 517 384                              # BOLT in the list
click 873 628                              # OK: the Block Editor opens
call ui.move '{"x":980,"y":700}'
shot guide-block-editor
run bclose '{"save":false}'
run ui.dock.reset

# --- Dimensions ---------------------------------------------------------------------------------
run layer.current '{"name":"DIMS"}'
typed "dimlinear" "0,80" "90,80" "45,92"
typed "dimcontinue" "120,60" ""
typed "dimlinear" "0,0" "120,0" "60,-14"
typed "dimlinear" "0,0" "0,80" "-14,40"
typed "dimdiameter"; pick 64.9 30.1; typed "88,22"
typed "dimradius"; pick 2.34 2.34; typed "-9,-9"
typed "mleader" "108.5,18.5" "128,34" "4 HOLES DIA 10"
idle
view 72 40 160
shot guide-dimensions
dialog '"dimstyle"'
click 577 143                              # Modify...
click 237 67                               # the Text tab
shot guide-dimension-style
dialog null

# --- Hatch --------------------------------------------------------------------------------------
idle
run layer.current '{"name":"OUTLINE"}'
typed "rectang 190,20 240,60" "circle 215,40 10" "circle 198,40 3" "circle 232,40 3"
run layer.current '{"name":"HATCH"}'
view 187.2 48.6 110                        # the gasket, right of where the dialog opens
typed "hatch"
sleep 0.4
click 440 86                               # Add: Pick points
pick 193 23
typed ""
shot guide-hatch-dialog
click 38 588                               # OK
view 215 40 80
idle 180 70
shot guide-hatch-result

# --- Layout and viewport ------------------------------------------------------------------------
run layer.current '{"name":"0"}'
run layout.set '{"name":"Layout1"}'
typed "layout" "r" "" "A4 Plate"
run pagesetup '{"paper":"A4","landscape":true}'
run zoom.extents
typed "mview" "15,15" "282,190"
run select '{"at":[15,100]}'
sleep 0.4
click 973 887                              # the viewport scale list on the status bar
shot guide-viewport-scale
click 963 522                              # 1:1 in the list
run viewport.set '{"locked":true}'
run select '{"clear":true}'
run layer.current '{"name":"NOTES"}'
run text '{"at":[20,20],"text":"MOUNTING PLATE   SCALE 1:1","height":5}'
call ui.move '{"x":680,"y":130}'
shot guide-layout-sheet
