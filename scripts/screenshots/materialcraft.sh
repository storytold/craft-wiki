#!/usr/bin/env bash
# Takes the screenshots of the MaterialCraft task guides (src/content/docs/apps/materialcraft/).
# Run: bash scripts/screenshots/materialcraft.sh
# It builds a small "Glazed_tiles" material with engine commands, so it opens no file and no file dialog.
source "$(dirname "$0")/lib.sh"
SHOTS_SIZE=1440x900
shots_init materialcraft ai.storyteller.materialcraft

# MaterialCraft takes its control token from the environment (64 hexadecimal characters), not from a flag.
token="$(openssl rand -hex 32)"
(umask 077; printf '%s' "$token" > "$SHOTS_TOKEN")
# It is handed over on a file descriptor, so it never shows in a process's arguments.
exec 9< <(printf 'MATERIALCRAFT_CONTROL_TOKEN=%s\0' "$token")
SHOTS_FLATPAK_ARGS=(--env-fd=9)
shots_launch --control "$SHOTS_PORT"
exec 9<&-

json() { node -pe 'const r=JSON.parse(require("fs").readFileSync(0)).result;'"$1"; }
ui() { shots_ctl "{\"method\":\"$1\",\"params\":${2:-{\}}}" >/dev/null; }
run() { # prints the reply; a refused command prints its error and stops the script
  local out; out="$(shots_ctl "{\"method\":\"command.run\",\"params\":{\"id\":\"$1\",\"params\":$2}}")" || { echo "$out" >&2; exit 1; }
  echo "$out"
}
add() { run "$@" | json 'r.result?.id ?? r.id'; }                 # prints the new node's id
connect() { run graph.connect "{\"from\":$1,\"to\":$2,\"toPort\":\"$3\"}" >/dev/null; }
place() { run graph.select "{\"ids\":[$1]}" >/dev/null; run graph.node.move "{\"ids\":[$1],\"to\":[$2,$3]}" >/dev/null; }
click() { ui ui.click "{\"x\":$1,\"y\":$2}"; sleep 0.8; }
key() { ui ui.key "{\"key\":\"$1\"}"; sleep 0.4; }
park() { ui ui.move '{"x":700,"y":50}'; }                          # the pointer, away from anything with a tooltip
click_node() { local at; at="$(shots_ctl '{"method":"ui.inspect","params":{"limit":1}}' | json "(n=>Math.round(n.rect[0]+n.rect[2]/2)+' '+Math.round(n.rect[1]+n.rect[3]/2))(r.nodes.find(n=>n.id==$1))")"; click ${at% *} ${at#* }; }
settle() { # waits until the graph has finished computing; stops the script if it never does
  local i cooking
  for i in $(seq 240); do
    cooking="$(shots_ctl '{"method":"ui.inspect","params":{"limit":1}}' | json 'r.cooking')" || { echo "error: could not inspect the app" >&2; exit 1; }
    [[ "$cooking" == false ]] && { sleep "${1:-1.5}"; return 0; }
    sleep 0.5
  done
  echo "error: the graph was still computing after two minutes" >&2; exit 1
}
# layout <left column> <Explorer share of it> <middle share of the rest> <Graph share of the middle>; the defaults are 0.15 0.36 0.8 0.52
layout() { ui ui.set "{\"dock\":{\"layout\":{\"root\":{\"Split\":{\"size\":{\"Ratio\":$1},\"first\":{\"Split\":{\"size\":{\"Ratio\":$2}}},\"second\":{\"Split\":{\"size\":{\"Ratio\":$3},\"first\":{\"Split\":{\"size\":{\"Ratio\":$4}}}}}}}}}}"; sleep 1; }
# Properties keeps showing a graph picked in the Explorer until the graph panel is clicked with a real pointer;
# opening the graph again does the same from a script.
show_node_properties() { run graph.open '{"graph":"Glazed_tiles"}' >/dev/null; sleep 0.5; frame_all; }
frame_all() { ui ui.click '{"label":"Frame all (F)"}'; sleep 0.8; }
shot() { # shot <name> [keep]: the whole window; "keep" leaves the pointer where it is (an open menu)
  [[ "${2:-}" == keep ]] || park
  settle
  shots_ctl '{"method":"ui.screenshot"}' | node -e 'const r=JSON.parse(require("fs").readFileSync(0)).result;require("fs").writeFileSync(process.argv[1],Buffer.from(r.base64,"base64"))' "$SHOTS_WORK/$1.full.png"
  # Without the status bar (the bottom 22 pixels), which names this computer's processor thread count.
  ffmpeg -loglevel error -y -i "$SHOTS_WORK/$1.full.png" -vf crop=iw:ih-22:0:0 "$SHOTS_WORK/$1.png"
  shots_webp "$1"
}

# --- Build the material: a new graph from the Material outputs template, then nodes and wires -----------------
ui ui.set '{"windows":{"home":false}}'
run file.new '{"template":"pbr","name":"Glazed_tiles","size":1024}' >/dev/null
# The template is six Uniform color nodes (1, 3, 5, 7, 9, 11) feeding six Output nodes (2, 4, …, 12).
run graph.select '{"ids":[3,5,9]}' >/dev/null; run edit.delete '{"ids":[3,5,9]}' >/dev/null
place 1 200 140; run graph.node.param '{"id":1,"param":"color","value":"#3a3632"}' >/dev/null
place 2 600 0; place 4 600 140; place 6 600 280; place 10 600 420
place 7 800 0; place 8 1000 0; place 11 800 140; place 12 1000 140
clouds="$(add library.add '{"entry":"sbs://noise_clouds_2_v2.sbs#clouds_2","at":[0,0]}')"
tiles="$(add library.add '{"entry":"sbs://pattern_tile_generator.sbs#tile_generator","at":[0,280]}')"
for p in '"x_amount","value":4' '"y_amount","value":4' '"interstice","value":[0.04,0.04,0.04,0.04]'; do
  run graph.node.param "{\"id\":$tiles,\"param\":$p}" >/dev/null
done
ramp="$(add graph.node.add '{"def":"gradient_map","at":[200,0],"params":{"gradient":[[0,"#0e4a52"],[0.6,"#1f8a8c"],[1,"#7fd6c8"]]}}')"
color="$(add graph.node.add '{"def":"blend","at":[400,0]}')"
relief="$(add graph.node.add '{"def":"blend","at":[200,420],"params":{"mode":3,"opacity":0.3}}')"
normal="$(add graph.node.add '{"def":"normal","at":[400,140],"params":{"intensity":4}}')"
levels="$(add graph.node.add '{"def":"levels","at":[400,280],"params":{"out_low":0.85,"out_high":0.2}}')"
connect "$clouds" "$ramp" input
connect "$ramp" "$color" foreground; connect 1 "$color" background; connect "$tiles" "$color" mask; connect "$color" 2 input
connect "$clouds" "$relief" foreground; connect "$tiles" "$relief" background
connect "$relief" "$normal" input; connect "$normal" 4 input; connect "$relief" 10 input
connect "$tiles" "$levels" input; connect "$levels" 6 input
run edit.selectNone '{}' >/dev/null
settle 3
frame_all

# --- Build your first material graph ---------------------------------------------------------------------
run view.2d "{\"node\":$color}" >/dev/null
ui ui.explorer.select '{"target":{"kind":"graph","document":0,"index":1}}'   # Properties shows the graph
shot first-graph-finished
click 900 440; ui ui.move '{"x":900,"y":400}'; key Space; ui ui.type '{"text":"bl"}'; sleep 0.8
shot first-graph-node-search keep
key Escape; key Escape

# --- Blend nodes with a mask ------------------------------------------------------------------------------
show_node_properties
click_node "$color"
click 1216 184                      # fold Base parameters, so the node's own parameters show
click 1317 341                      # open the Blending mode list
shot blend-mask-modes keep
key Escape

# --- Add noises and patterns from the Library ----------------------------------------------------------------
layout 0.34 0.12 0.8 0.52
ui ui.set '{"libraryCategory":"Texture generators/Noises","libraryExpanded":["Texture generators"]}'
frame_all; click_node "$clouds"; run view.2d "{\"node\":$clouds}" >/dev/null
sleep 45                            # the Library computes its previews one after another
shot library-noises
ui ui.set '{"libraryCategory":"","libraryExpanded":[]}'
layout 0.15 0.36 0.8 0.52; frame_all

# --- Make height, normal and roughness maps -----------------------------------------------------------------
click_node "$normal"; run view.2d "{\"node\":$normal}" >/dev/null
shot height-normal

# --- Expose parameters and save presets ------------------------------------------------------------------------
click_node "$color"
ui ui.properties.expose "{\"id\":$color,\"param\":\"opacity\",\"identifier\":\"glaze_amount\",\"label\":\"Glaze amount\"}"; sleep 1
shot expose-parameter-dialog keep
ui ui.click '{"label":"OK"}'; sleep 1
run graph.exposed.add "{\"id\":\"relief_strength\",\"label\":\"Relief strength\",\"min\":0,\"max\":8,\"bind\":{\"node\":$normal,\"param\":\"intensity\"}}" >/dev/null
run graph.preset.save '{"name":"Full glaze"}' >/dev/null
run graph.exposed.set '{"id":"glaze_amount","value":0.6}' >/dev/null
run graph.exposed.set '{"id":"relief_strength","value":7}' >/dev/null
run graph.preset.save '{"name":"Worn glaze"}' >/dev/null
layout 0.15 0.36 0.72 0.52; frame_all
ui ui.explorer.select '{"target":{"kind":"graph","document":0,"index":1}}'
run view.2d "{\"node\":$color}" >/dev/null
shot expose-input-parameters
show_node_properties
layout 0.15 0.36 0.8 0.52

# --- Preview a material in the 3D View --------------------------------------------------------------------------
layout 0.15 0.36 0.8 0.25; frame_all
run view.3d '{"scene":"sphere","tiling":2}' >/dev/null
ui ui.set '{"view3d":{"inspected":"material"}}'; settle 3
click 242 "$(shots_ctl '{"method":"ui.inspect","params":{"limit":500}}' | json 'Math.round((w=>(w.rect[1]+w.rect[3])/2)(r.widgets.find(w=>w.role=="MenuItem"&&w.label=="Scene")))')"
shot preview-3d-scene-menu keep
key Escape
run view.3d '{"scene":"torus","environment":"sunset","background":"environment"}' >/dev/null
ui ui.set '{"view3d":{"inspected":"environment"}}'
shot preview-3d-environment
run view.3d '{"scene":"rounded_cube","environment":"studio","background":"studio","tiling":1}' >/dev/null
ui ui.set '{"view3d":{"inspected":null}}'
layout 0.15 0.36 0.8 0.52; frame_all

# --- Export texture maps -----------------------------------------------------------------------------------------
# The Destination field is typed in here, so the picture shows a neutral path and no folder dialog opens.
ui ui.set '{"export":{"destination":"/tmp/glazed_tiles"}}'
ui ui.menu.invoke '{"id":"ui.export"}'; sleep 1.5
shot export-outputs
ui ui.set '{"windows":{"export":false}}'

# --- Reuse nodes as a graph instance ---------------------------------------------------------------------------
run graph.select "{\"ids\":[$relief,$normal]}" >/dev/null
instance="$(run graph.createFromSelection '{"name":"Tile_relief"}' | json 'r.instance')"
layout 0.15 0.5 0.8 0.52; settle 2; frame_all
click_node "$instance"; run view.2d "{\"node\":$instance}" >/dev/null
shot graph-instance
run graph.open '{"graph":"Tile_relief"}' >/dev/null; settle 2; frame_all
shot graph-instance-inside
