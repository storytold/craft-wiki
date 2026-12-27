#!/usr/bin/env bash
# Takes the pictures of FigCraft's task guides (src/content/docs/apps/figcraft/). Run it:
#   bash scripts/screenshots/figcraft.sh
# Every design comes from FigCraft's own starter templates or is drawn by commands here, so no file
# is opened and no file dialog is shown. Needs jq besides what lib.sh needs.
source "$(dirname "$0")/lib.sh"
command -v jq >/dev/null || { echo "error: jq is not installed" >&2; exit 1; }
SHOTS_SIZE=1440x900
shots_init figcraft ai.storyteller.figcraft

# FigCraft takes the token from its environment, and each connection's first request carries it as
# a top-level "token" (docs/control-protocol.md), so craftctl's `auth` request is not used.
# The token never goes into a command line, where other accounts could read it: flatpak gets it on
# a file descriptor (--env-fd), jq from the environment, and craftctl from a request file only you can read.
export FC_TOKEN; FC_TOKEN="$(head -c 24 /dev/urandom | od -An -tx1 | tr -d ' \n')"
SHOTS_TOKEN=''
SHOTS_FLATPAK_ARGS=(--env-fd=3)
shots_launch --control "$SHOTS_PORT" --fresh \
  --automation-read-root "$SHOTS_WORK" --automation-write-root "$SHOTS_WORK" \
  3< <(printf 'FIGCRAFT_CONTROL_TOKEN=%s\0' "$FC_TOKEN")
REQUESTS="$SHOTS_WORK/requests.jsonl"; (umask 077; : >"$REQUESTS")

# fc <request json>…: sends requests with the token. $W in a string stands for the work folder.
fc() {
  local r
  for r in "$@"; do
    jq -c --arg w "$SHOTS_WORK" \
      'if has("sleep") then . else (. + {token: $ENV.FC_TOKEN}) | walk(if type == "string" then gsub("\\$W"; $w) else . end) end' <<<"$r"
  done >"$REQUESTS"
  shots_ctl --script "$REQUESTS"
}
# run <command id> [params json]: one engine command.
run() { local p="${2:-}"; fc '{"method":"engine.execute","params":{"command":"'"$1"'","params":'"${p:-{\}}"'}}' >/dev/null; }
# ui <ui.set params json>
ui() { fc '{"method":"ui.set","params":'"$1"'}' >/dev/null; }
# nid <Name/Child/…>: the id of the layer at that path of names, looked up in every page.
nid() {
  fc '{"method":"document.inspect","params":{"depth":8,"outline":true,"allPages":true}}' | jq -e --arg p "$1" \
    'reduce ($p | split("/"))[] as $n ({children: [.result.pages[].children[]?]}; (.children // []) | map(select(.name == $n)) | .[0]) | .id'
}
page() { fc '{"method":"document.inspect","params":{"depth":0,"allPages":true}}' | jq -e --arg n "$1" '.result.pages[] | select(.name == $n) | .id'; }
select_layer() { run select.set '{"ids":['"$1"']}'; }
# click <x> <y>: a click in window points (the window is 1440 x 900). Press and release are separate requests.
click() {
  fc '{"method":"ui.input","params":{"events":[{"move":['"$1,$2"']}]}}' '{"method":"ui.input","params":{"events":[{"down":['"$1,$2"']}]}}' \
    '{"method":"ui.input","params":{"events":[{"up":['"$1,$2"']}]}}' >/dev/null
}
# panel_scroll <dy>: scrolls the right panel (negative: down).
panel_scroll() { fc '{"method":"ui.input","params":{"events":[{"move":[1320,600]}]}}' '{"method":"ui.input","params":{"events":[{"scroll":[0,'"$1"']}]}}' >/dev/null; }
# shot <name> [keep]: takes the picture. Without `keep` the pointer leaves the window first, so nothing is hovered.
shot() {
  [[ "${2:-}" == keep ]] || fc '{"method":"ui.input","params":{"events":[{"leave":true}]}}' >/dev/null
  fc '{"sleep":800}' '{"method":"ui.screenshot","params":{"path":"$W/'"$1"'.png"}}' >/dev/null
  shots_webp "$1"
}
escape() { fc '{"method":"ui.input","params":{"events":[{"key":"Escape"}]}}' >/dev/null; }

# --- The Mobile app template: auto layout, prototype, export, layout grids ---
run file.newFromTemplate '{"template":"mobile-app"}'
content="$(nid Welcome/Content)"
select_layer "$content"; run view.zoomSelection
shot guide-auto-layout
click 1260 493                     # the width sizing menu of the Auto layout section
shot guide-auto-layout-sizing keep
escape

ui '{"rightTab":"prototype"}'
button="$(nid Welcome/Content/Actions/Button)"
select_layer "$button"; run view.zoomFit
ui '{"protoEditor":['"$button"',0]}'
shot guide-prototype-interaction
ui '{"protoEditor":null}'
ui '{"rightTab":"design"}'

select_layer "$(nid Welcome)"
run export.add '{"setting":{"size":"2x","format":"png","suffix":"@2x"}}'
run export.add '{"setting":{"size":"1x","format":"svg"}}'
ui '{"exportPreview":true}'
panel_scroll -3000
shot guide-export-settings
ui '{"exportPreview":false}'

select_layer "$(nid Explore)"
run grid.add '{"grid":{"kind":"columns","count":4,"gutter":16,"offset":16}}'
run view.layoutGrids '{"on":true}'
run view.zoomSelection
panel_scroll -3000
click "${GRID_ICON_X:-1229}" "${GRID_ICON_Y:-769}"   # Layout grid settings, the icon at the start of the grid's row
panel_scroll -3000
shot guide-layout-grid
run view.layoutGrids '{"on":false}'

# --- The Design system starter template: components, styles and variables ---
run file.newFromTemplate '{"template":"design-system"}'
run page.select '{"id":'"$(page Components)"'}'
select_layer "$(nid Button)"; run view.zoomFit
panel_scroll 3000
shot guide-component-variants
select_layer "$(nid Card/Button)"
shot guide-component-instance
select_layer "$(nid 'Example · Dark')"
ui '{"stylePicker":"fill"}'
shot guide-styles-and-variables
ui '{"stylePicker":null}'
ui '{"variables":true}'
shot guide-variables-window
ui '{"variables":false}'

# --- A new file: vector shapes and text ---
run file.new
run command.batch '{"commands":[
  {"command":"node.create","as":"f","params":{"type":"frame","name":"Icons","x":0,"y":0,"width":640,"height":400,"props":{"fill":"#F5F7F6"}}},
  {"command":"shape.ellipse","params":{"parent":{"$ref":"f"},"x":70,"y":80,"width":180,"height":180,"name":"Moon","props":{"fill":"#F2A33A"}}},
  {"command":"shape.ellipse","params":{"parent":{"$ref":"f"},"x":130,"y":50,"width":160,"height":160,"name":"Cutout","props":{"fill":"#1F6F5C"}}},
  {"command":"shape.rectangle","params":{"parent":{"$ref":"f"},"x":370,"y":80,"width":200,"height":130,"name":"Bubble","props":{"fill":"#1F6F5C","cornerRadius":24}}},
  {"command":"shape.polygon","params":{"parent":{"$ref":"f"},"x":410,"y":180,"width":70,"height":70,"name":"Tail","props":{"fill":"#1F6F5C","pointCount":3,"rotation":180}}},
  {"command":"vector.create","params":{"parent":{"$ref":"f"},"x":70,"y":310,"path":"M0 50 L80 0 L150 38 L220 6 L300 50 Z","name":"Ridge","props":{"fill":"#6FAE9A"}}},
  {"command":"node.create","as":"p","params":{"type":"frame","name":"Poster","x":760,"y":0,"width":480,"height":400,"props":{"fill":"#FFFFFF"}}},
  {"command":"text.create","params":{"parent":{"$ref":"p"},"x":40,"y":48,"width":400,"text":"Weekend trail guide","props":{"fontSize":40,"fontWeight":700}}},
  {"command":"text.create","params":{"parent":{"$ref":"p"},"x":40,"y":170,"width":400,"name":"Body","text":"Three short walks for a slow morning.\nPack water\nWear good shoes\nStart before nine","props":{"fontSize":18}}}
]}'
run bool.subtract '{"ids":['"$(nid Icons/Moon)"','"$(nid Icons/Cutout)"']}'
run bool.union '{"ids":['"$(nid Icons/Bubble)"','"$(nid Icons/Tail)"']}'
select_layer "$(nid Icons)"; run view.zoomSelection
select_layer "$(nid Icons/Subtract/Cutout)"
shot guide-vector-boolean
ridge="$(nid Icons/Ridge)"
run vector.edit.begin '{"id":'"$ridge"'}'
run vector.edit.select '{"vertices":[1]}'
shot guide-vector-edit
run vector.edit.end

select_layer "$(nid Poster)"; run view.zoomSelection
select_layer "$(nid Poster/Body)"
click "${TYPE_DOTS_X:-1412}" "${TYPE_DOTS_Y:-835}"   # Type settings, the … button at the end of the Typography section
shot guide-text-type-settings keep
escape
