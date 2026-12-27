#!/usr/bin/env bash
# Takes the screenshots of TextureCraft's task guides: scripts/screenshots/texturecraft.sh
# Everything is built from the built-in crate mesh through engine commands, so no file is opened
# and no file dialog is shown.
source "$(dirname "$0")/lib.sh"
SHOTS_SIZE=1440x900
shots_init texturecraft ai.storyteller.texturecraft

# The app writes its control token to $TMPDIR/texturecraft-control-<port>.token, so TMPDIR is the
# work folder. NO_PREFS keeps it off any saved layout. It may not start programs on the host.
SHOTS_TOKEN="$SHOTS_WORK/texturecraft-control-$SHOTS_PORT.token"
SHOTS_FLATPAK_ARGS=(--env=TMPDIR="$SHOTS_WORK" --env=TEXTURECRAFT_NO_PREFS=1 --no-talk-name=org.freedesktop.Flatpak)
shots_launch --control "$SHOTS_PORT" --read-root "$SHOTS_WORK" --write-root "$SHOTS_WORK"

# run <command id> [params json]: one engine command; prints the reply.
run() {
  local reply
  reply="$(shots_ctl --timeout 600000 '{"method":"command.run","params":{"id":"'"$1"'","params":'"${2:-{\}}"'}}')" || { echo "$1: $reply" >&2; exit 1; }
  echo "$reply"
}
# field <key…>: reads one value of a reply's result from stdin.
field() { node -e 'let v=JSON.parse(require("fs").readFileSync(0,"utf8")).result;for(const k of process.argv.slice(1))v=v[k];console.log(v)' "$@"; }
# ui <fields json>: sets fields of the UI state.
ui() { shots_ctl '{"method":"ui.set","params":'"$1"'}' >/dev/null; }
# settle: waits until the layers are composited (the virtual display renders in software).
settle() {
  local i; for i in $(seq 120); do
    [[ "$(shots_ctl '{"method":"session.inspect"}' | field pendingTiles)" == 0 ]] && break; sleep 0.5
  done
  sleep 3
}
# shot <name>: the whole window as public/assets/uploads/texturecraft/<name>.webp.
shot() {
  settle
  shots_ctl '{"method":"ui.screenshot"}' | node -e 'const r=JSON.parse(require("fs").readFileSync(0,"utf8"));require("fs").writeFileSync(process.argv[1],Buffer.from(r.result.png,"base64"))' "$SHOTS_WORK/$1.png"
  shots_webp "$1"
}
# windows [name]: closes every window, then opens the named one.
windows() {
  local w list=''
  for w in about export export_mesh new_project settings shortcuts; do list+="\"$w\":$([[ "$w" == "${1:-}" ]] && echo true || echo false),"; done
  ui '{"windows":{'"${list%,}"'}}'
}
# export_window <tab>: opens the export window on a tab. ui.set takes the whole export state, and
# its output directory defaults to a folder in the home directory: replace it before any picture.
export_window() {
  local state; state="$(shots_ctl '{"method":"ui.inspect"}' | node -e 'const e=JSON.parse(require("fs").readFileSync(0,"utf8")).result.state.export;e.dir="/tmp/crate-textures";e.tab=Number(process.argv[1]);console.log(JSON.stringify(e))' "$1")"
  ui '{"export":'"$state"'}'; windows export
}
camera() { run camera.set '{"distance":'"$1"',"yaw":32,"pitch":16}' >/dev/null; }

# Start a project: the New Project window, then the built-in crate with its three texture sets.
windows new_project; shot new-project; windows
run project.new '{"mesh":"crate","resolution":1024,"name":"Crate"}' >/dev/null
camera 10.5; shot texture-sets

# Bake mesh maps the way the Bake button does. The rays stay on the CPU, so the status bar does not
# name this machine's graphics card, and the bake runs in the background: a bake.run command on the
# CPU can pass the control channel's own time limit.
prefs="$(shots_ctl '{"method":"ui.inspect"}' | node -e 'const p=JSON.parse(require("fs").readFileSync(0,"utf8")).result.state.prefs;p.gpu_raytracing=false;console.log(JSON.stringify(p))')"
ui '{"prefs":'"$prefs"'}'
shots_ctl '{"method":"ui.bake.start","params":{"ts":[0,1,2]}}' >/dev/null
for i in $(seq 600); do
  sleep 2
  [[ "$(shots_ctl '{"method":"ui.inspect"}' | node -e 'const r=JSON.parse(require("fs").readFileSync(0,"utf8")).result;console.log(r.baking===null&&r.toasts.length===0?"idle":"busy")')" == idle ]] && break
done
camera 9; shot bake-mode
shots_ctl '{"method":"ui.menu.invoke","params":{"id":"ui.mode.paint"}}' >/dev/null

# Materials: oak on the crate, brass on the handle, a smart material on the lid.
oak="$(run material.apply '{"material":"wood_oak"}' | field layer)"
run textureSet.select '{"ts":2}' >/dev/null; run material.apply '{"material":"brass"}' >/dev/null
run textureSet.select '{"ts":1}' >/dev/null; run material.apply '{"material":"steel_painted_worn"}' >/dev/null
ui '{"layout":"Only3D","shelf_tab":1}'; camera 7.5; shot smart-material

# Masks: a blue fill over the oak, shown everywhere but on the worn edges.
run textureSet.select '{"ts":0}' >/dev/null
run layer.select '{"layer":'"$oak"'}' >/dev/null
blue="$(run layer.add.fill '{"name":"Blue paint","color":"#2f5d8a","roughness":0.45,"metallic":0}' | field layer)"
run mask.add.white >/dev/null
run effect.add.generator '{"generator":"edgeWear","name":"Edge wear"}' >/dev/null
run mask.invert >/dev/null
ui '{"shelf_tab":2}'; shot mask-generator
ui '{"layout":"Split"}'; run viewport.view '{"mode":"mask","layer":'"$blue"'}' >/dev/null; camera 10.5; shot mask-view
run viewport.view '{"mode":"material"}' >/dev/null

# Painting: a paint layer on top, with two strokes.
ui '{"layout":"Only3D","shelf_tab":4}'; camera 7.5
run layer.add.paint '{"name":"Markings"}' >/dev/null
run tool.select '{"tool":"paint"}' >/dev/null
run tool.material '{"channel":"baseColor","color":"#f2efe6"}' >/dev/null
run tool.brush '{"size":6,"hardness":80}' >/dev/null
run tool.stroke '{"points":[[300,480],[340,470],[380,465],[420,468],[460,476],[500,490]],"viewport":[822,797]}' >/dev/null
run tool.stroke '{"points":[[300,540],[340,530],[380,525],[420,528],[460,536],[500,550]],"viewport":[822,797]}' >/dev/null
shot paint-strokes

# Layers: the paint and the wood in a folder, the folder selected.
folder="$(run layer.group '{"layers":['"$blue"','"$oak"']}' | field layer)"
run layer.rename '{"layer":'"$folder"',"name":"Painted wood"}' >/dev/null
run layer.select '{"layer":'"$folder"'}' >/dev/null
ui '{"shelf_tab":0}'; shot layer-stack

# Export textures: the three tabs of the export window.
export_window 0; shot export-settings
export_window 1; shot export-templates
export_window 2; shot export-list
