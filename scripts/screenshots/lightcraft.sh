#!/usr/bin/env bash
# Takes the screenshots of LightCraft's task guides: scripts/screenshots/lightcraft.sh
#
# LightCraft is a photo library, so this script is strict about what a picture can show:
# - the library is a new one under $SHOTS_WORK, holding only the app's own generated demo photos;
# - the sidebar's Local and Folders sections (folder trees) are hidden, and nothing is ever imported,
#   because an imported folder is listed in the sidebar with its whole path;
# - the Export window is switched to "Same folder as original photo", which hides its folder field;
# - the Import Photos window is shown in "Add in place", which shows no destination path, and lists
#   only six gradient pictures this script made with ffmpeg. It is cancelled, never confirmed;
# - lc_shot refuses to take a picture when any of this does not hold.
# Needs ffmpeg besides what lib.sh needs.
source "$(dirname "$0")/lib.sh"
command -v ffmpeg >/dev/null || { echo "error: ffmpeg is not installed" >&2; exit 1; }
SHOTS_SIZE=1440x900
shots_init lightcraft ai.storyteller.lightcraft
SHOTS_TOKEN=''   # LightCraft's --control channel takes no token

shots_launch --library "$SHOTS_WORK/library" --control "$SHOTS_PORT" --no-update-check

# lc_run <command> [params json]: runs an app command.
lc_run() { shots_ctl '{"method":"engine.execute","params":{"command":"'"$1"'","params":'"${2:-null}"'}}' >/dev/null; }
lc_click() { shots_ctl '{"method":"ui.clickWidget","params":{"id":"'"$1"'"}}' >/dev/null; }
# lc_has <widget id>: true when the widget is on screen.
lc_has() { shots_ctl '{"method":"ui.widgets","params":{"filter":"'"$1"'"}}' | grep -q '"id":"'"$1"; }
# lc_state <javascript over r = ui.inspect's result>: prints the expression's value.
lc_state() {
  shots_ctl '{"method":"ui.inspect"}' | node -e 'const r=JSON.parse(require("fs").readFileSync(0)).result; console.log('"$1"')'
}
# Waits for background work, renders and toasts to finish, so no picture shows a progress card.
lc_settle() {
  local i
  for i in $(seq 600); do
    [[ "$(lc_state 'r.activity.length===0 && r.perf.renderQueue===0 && r.perf.rendersInFlight===0 && !r.loupe.pending')" == true ]] \
      && ! lc_has toast && { sleep 0.7; return 0; }
    sleep 0.5
  done
  echo "error: LightCraft did not settle" >&2; exit 1
}
# lc_shot <name>: checks that nothing private can be on screen, then takes the picture.
lc_shot() {
  lc_settle
  local ok
  ok="$(lc_state 'r.fileDialogs.length===0 && r.ui.localRoots.length===0 && r.memory.catalog.count===24 && r.import===null')"
  [[ "$ok" == true ]] || { echo "error: refusing to take $1: the library is not the untouched demo library" >&2; exit 1; }
  local id
  for id in sidebarSection:local sidebarSection:folders field:exportFolder button:importDest; do
    if lc_has "$id"; then echo "error: refusing to take $1: $id is on screen" >&2; exit 1; fi
  done
  rm -f "$SHOTS_WORK/$1.png"
  shots_ctl '{"method":"ui.screenshot","params":{"path":"'"$SHOTS_WORK/$1.png"'"}}' >/dev/null
  shots_webp "$1"
}

# First run: skip the welcome tour, decline the lens database download, hide the folder trees.
lc_click button:welcomeSkip
for _ in $(seq 20); do lc_has button:dialogCancel && { lc_click button:dialogCancel; break; }; sleep 0.3; done
lc_run view.sidebarSection '{"section":"local","show":false}'
lc_run view.sidebarSection '{"section":"folders","show":false}'
[[ "$(shots_ctl '{"method":"engine.execute","params":{"command":"library.folders"}}')" == *'"result":[]'* ]] \
  || { echo "error: the new library already lists folders" >&2; exit 1; }

# --- Organize with albums and keywords: the grid, the sidebar and the Keywords panel
lc_run view.photoGrid
shots_ctl '{"method":"ui.set","params":{"leftPanel":true}}' >/dev/null
for _ in 1 2 3; do lc_run view.thumbSizeDown; done
lc_run library.select '{"ids":[6]}'
lc_run panel.keywords
lc_shot organize-keywords-panel

# --- Rate, flag and filter: the Filter Bar set to three stars or more
lc_run panel.edit
lc_run view.filterBar
lc_run library.filter '{"rating":3}'
lc_shot rate-filter-bar
lc_run library.clearFilter
lc_run view.filterBar

# --- Adjust light and color: the Light sliders, then the Color sliders
shots_ctl '{"method":"ui.set","params":{"leftPanel":false}}' >/dev/null
lc_run library.select '{"ids":[6]}'
lc_run view.detail
lc_run develop.set '{"values":{"light.exposure":0.4,"light.contrast":18,"light.highlights":-45,"light.shadows":35,"light.whites":10,"light.blacks":-8}}'
lc_shot adjust-light
lc_click section:light
lc_click section:color
lc_run develop.wb '{"mode":"custom","temp":7400,"tint":8}'
lc_run develop.set '{"values":{"color.vibrance":25,"color.saturation":5}}'
lc_shot adjust-color

# --- Use presets and copy edits: a preset applied, then the settings to copy
lc_run library.select '{"ids":[13]}'
lc_run panel.presets
lc_click preset:lc.golden-hour
shots_ctl '{"method":"ui.move","params":{"x":60,"y":400}}' >/dev/null   # off the list: no hover preview
lc_shot presets-applied
lc_run develop.copy
lc_run dialog.copySettings
lc_shot presets-copy-settings
shots_ctl '{"method":"ui.dialog.cancel"}' >/dev/null
lc_run panel.presets

# --- Crop and straighten
lc_run library.select '{"ids":[20]}'
lc_run panel.crop
lc_run crop.aspect '{"aspect":"4x5"}'
lc_run crop.straighten '{"angle":-2}'
lc_shot crop-straighten
lc_run tool.done

# --- Edit part of a photo with masks: the mask types, then a linear gradient with its overlay
lc_run library.select '{"ids":[6]}'
lc_run panel.masking
lc_shot mask-types
lc_run mask.add '{"kind":"linear","start":[0.5,0.2],"end":[0.5,0.48],"name":"Sky"}'
lc_run mask.adjust '{"values":{"exposure":-0.6,"dehaze":20,"saturation":15}}'
lc_run view.maskOverlay
lc_shot mask-linear-overlay
lc_run view.maskOverlay
lc_run tool.done
lc_run panel.edit

# --- Export photos: the Export window, without its folder field
lc_run view.photoGrid
lc_run library.select '{"ids":[6,19,12]}'
lc_run dialog.export
lc_click button:exportDestinationMode-1
lc_shot export-window
shots_ctl '{"method":"ui.dialog.cancel"}' >/dev/null

# --- Import photos: the Import Photos window on six generated pictures. Last, and cancelled.
mkdir -p "$SHOTS_WORK/card"
for i in 1 2 3 4 5 6; do
  ffmpeg -loglevel error -y -f lavfi \
    -i "gradients=s=1800x1200:c0=0x$(printf %02x $((40 * i)))3060:c1=0xf0$(printf %02x $((30 * i)))40:c2=0x20a0$(printf %02x $((35 * i))):n=3:seed=$i:speed=0.01" \
    -frames:v 1 -q:v 3 "$SHOTS_WORK/card/sample-000$i.jpg"
done
shots_ctl '{"method":"ui.dropFiles","params":{"paths":["'"$SHOTS_WORK/card"'"]}}' >/dev/null
for _ in $(seq 40); do lc_has button:importAdd && break; sleep 0.3; done
lc_click button:importAdd
lc_click field:importKeywords
shots_ctl '{"method":"ui.text","params":{"text":"gradient, test card"}}' >/dev/null
lc_shot import-review
shots_ctl '{"method":"ui.dialog.cancel"}' >/dev/null
