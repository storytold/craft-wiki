#!/usr/bin/env bash
# Takes the screenshots of EffectCraft's task guides (src/content/docs/apps/effectcraft/).
# Run it: bash scripts/screenshots/effectcraft.sh
# Every composition is built here through engine commands; no file is opened or imported.
source "$(dirname "$0")/lib.sh"
SHOTS_SIZE=1440x900
shots_init effectcraft ai.storyteller.effectcraft
SHOTS_FLATPAK_ARGS=(--nosocket=pulseaudio)   # the app has no no-audio flag: keep it off the host's sound devices
# EffectCraft writes the launch's token itself, into the fresh profile's settings folder.
SHOTS_TOKEN="$SHOTS_WORK/profile/config/effectcraft/control/$SHOTS_PORT.token"
shots_launch --control "$SHOTS_PORT"

# ecq <command> [params json]: runs an engine command and prints the reply. ec: the same, silent.
ecq() { local p="${2:-}"; shots_ctl '{"method":"engine.execute","params":{"command":"'"$1"'","params":'"${p:-"{}"}"'}}'; }
ec() { ecq "$@" >/dev/null; }
# ui <method> [params json]: a control method that is not an engine command.
ui() { local p="${2:-}"; shots_ctl '{"method":"'"$1"'","params":'"${p:-"{}"}"'}' >/dev/null; }
# jget <js expression on r>: reads one value from a reply on standard input.
jget() { node -e 'const r=JSON.parse(require("fs").readFileSync(0,"utf8")).result;const v=('"$1"');if(v===undefined||v===null)process.exit(1);console.log(v)'; }
# lid <layer name>: selects the layer of the open composition and prints its id.
lid() { ecq layer.select '{"layers":["'"$1"'"]}' | jget 'r[0]'; }
# uid <layer name> <property path>: the uid of a property group, for the Timeline's open groups.
uid() {
  ecq layer.tree '{"layer":"'"$1"'","depth":8}' | WANT="$2" jget \
    '(function f(n){return n.path===process.env.WANT?n.uid:(n.children||[]).map(f).find(x=>x!==undefined)})(r.properties)'
}
# open_rows <layer id> <group uid…>: twirls the layer and these groups open in the Timeline.
open_rows() { local l="$1" g; shift; g="$(IFS=,; echo "$*")"; ui ui.set '{"timeline":{"openLayers":['"$l"'],"openGroups":['"$g"']}}'; }
# split <ratio>: the share of the window's height above the Timeline.
split() { ec window.dockAction '{"action":{"ResizeSplit":{"path":[false],"size":{"Ratio":'"$1"'}}}}'; }
# shot <name>: a picture of the whole window, as public/assets/uploads/effectcraft/<name>.webp.
shot() { sleep 1; ui ui.screenshot '{"path":"'"$SHOTS_WORK/$1"'.png"}'; shots_webp "$1"; }
key() { ec prop.addKey '{"layer":"'"$1"'","path":"'"$2"'","time":'"$3"',"value":'"$4"'}'; }
set_prop() { ec prop.set '{"layer":"'"$1"'","path":"'"$2"'","value":'"$3"'}'; }
new_comp() { ec comp.new '{"name":"'"$1"'","width":1920,"height":1080,"frameRate":30,"duration":5,"background":"'"$2"'"}'; }

ui ui.resize '{"width":1440,"height":900}'
split 0.52

# --- Create a composition and add layers ---
new_comp "Launch Title" "#000000"
ec layer.newSolid '{"name":"Background","color":"#14213d"}'
ec layer.newShape '{"kind":"ellipse","name":"Planet","size":[320,320],"fill":"#fca311","position":[1380,360]}'
ec layer.newText '{"text":"ORBIT","size":220,"fill":"#ffffff","position":[660,800]}'
ec layer.newNull '{"name":"Controller"}'
ec layer.newAdjustment '{"name":"Color Grade"}'
lid ORBIT >/dev/null
shot create-composition-layers
ui ui.menu.invoke '{"id":"comp.settings"}'
shot create-composition-settings
ui ui.click '{"id":"dialog.comp.cancel"}'

# --- Animate with keyframes and easing ---
key Planet transform/position 0 '[-200,360]'
key Planet transform/position 1.5 '[1380,360]'
key Planet transform/scale 1.5 '[100,100]'
key Planet transform/scale 2 '[130,130]'
key Planet transform/scale 2.5 '[100,100]'
lid Planet >/dev/null
ec anim.reveal
ec keys.selectAll '{"layers":["Planet"]}'
ec keys.easyEase
ec time.set '{"time":0.9}'
shot keyframes-timeline
ui ui.set '{"timeline":{"graphEditor":true}}'
shot keyframes-graph-editor
ui ui.set '{"timeline":{"graphEditor":false,"openLayers":[],"pps":null,"start":0}}'   # pps null: fit the whole composition again

# --- Apply and adjust effects ---
ec time.set '{"time":2}'
ec effect.apply '{"effect":"Glow","layers":["Planet"]}'
ec effect.apply '{"effect":"Drop Shadow","layers":["ORBIT"]}'
ec effect.apply '{"effect":"Hue/Saturation","layers":["Color Grade"]}'
set_prop Planet 'effects/#1/radius' 120
set_prop Planet 'effects/#1/threshold' 40
set_prop ORBIT 'effects/#1/distance' 18
set_prop ORBIT 'effects/#1/softness' 24
set_prop "Color Grade" 'effects/#1/hue' -25
lid Planet >/dev/null
ui ui.panel.show '{"panel":"EffectControls"}'
ui ui.panel.show '{"panel":"EffectsPresets"}'
shot effects-effect-controls
ui ui.panel.show '{"panel":"Project"}'
ui ui.panel.show '{"panel":"Properties"}'

# --- Parent and pre-compose layers ---
ec layer.setParent '{"layers":["ORBIT","Planet"],"parent":"Controller"}'
key Controller transform/rotation 0 -8
key Controller transform/rotation 4 8
lid Controller >/dev/null
ec timeline.reveal.rotation
shot parent-layers
ec layer.precompose '{"layers":["Controller","ORBIT","Planet"],"name":"Title Group","mode":"move"}'
shot precompose-layers

# --- Render a video ---
# Output paths are given when the items are queued, so the default (the home folder) is never shown.
# /tmp here is the sandbox's own temporary folder.
ec comp.workArea '{"start":0,"end":1}'
ec renderQueue.add '{"comp":"Launch Title","output":"/tmp/renders/Launch Title.mp4"}'
ec renderQueue.add '{"comp":"Launch Title","format":"prores","proresProfile":"4444","channels":"rgba","output":"/tmp/renders/Launch Title alpha.mov"}'
ec renderQueue.setRender '{"index":2,"render":false}'
shots_ctl --timeout 120000 '{"method":"engine.execute","params":{"command":"renderQueue.render","params":{"wait":true}}}' >/dev/null
ec renderQueue.setRender '{"index":2,"render":true}'
ui ui.panel.show '{"panel":"RenderQueue"}'
ui ui.click '{"id":"renderQueue.item.2.twirl"}'
ui ui.click '{"id":"renderQueue.item.1.twirl"}'
sleep 6   # the "Rendered 1 item(s)" notice goes away by itself
shot render-queue-items
ui ui.panel.show '{"panel":"Timeline"}'

# --- Draw and animate shape layers ---
new_comp "Shapes" "#101820"
ec shape.newShape '{"kind":"star","size":[360,360],"position":[480,540],"name":"Badge","fill":"#fca311","stroke":"#ffffff","strokeWidth":8}'
ec shape.newShape '{"layer":"Badge","kind":"ellipse","size":[120,120],"position":[480,540],"fill":"#14213d","stroke":false}'
ec layer.select '{"layers":[]}'
ec shape.newPath '{"vertices":[[800,700],[1100,400],[1400,700],[1700,400]],"closed":false,"fill":false,"stroke":"#4cc9f0","strokeWidth":14,"name":"Route"}'
ec layer.addShapeItem '{"layer":"Route","kind":"trim"}'
key Route contents/trim/end 0 0
key Route contents/trim/end 2 100
ec layer.select '{"layers":[]}'
ec shape.newShape '{"kind":"ellipse","size":[40,40],"position":[800,860],"name":"Dots","fill":"#e63946","stroke":false}'
ec layer.addShapeItem '{"layer":"Dots","kind":"repeater"}'
set_prop Dots contents/repeater/copies 10
set_prop Dots contents/repeater/transform/position '[100,0]'
set_prop Dots contents/repeater/transform/endOpacity 10
ec time.set '{"time":1.4}'
route="$(lid Route)"; contents="$(uid Route contents)"
open_rows "$route" "$contents" "$(uid Route contents/trim)"
shot shape-layers-trim-paths
open_rows "$route" "$contents"
sleep 0.5
ui ui.click '{"id":"timeline.group.'"$contents"'.add"}'
shot shape-layers-add-menu
ui ui.key '{"key":"Escape"}'

# --- Animate text ---
new_comp "Title Card" "#14213d"
ec layer.newText '{"text":"MOTION MADE SIMPLE","size":130,"fill":"#ffffff","position":[960,580]}'
T="MOTION MADE SIMPLE"; A=text/animators/animator
ec layer.addTextAnimator '{"layer":"'"$T"'","properties":["position","opacity"]}'
set_prop "$T" "$A/properties/position" '[0,90]'
set_prop "$T" "$A/properties/opacity" 0
key "$T" "$A/selectors/rangeSelector/start" 0 0
key "$T" "$A/selectors/rangeSelector/start" 2 100
ec time.set '{"time":1}'
title="$(lid "$T")"; text="$(uid "$T" text)"
split 0.45
open_rows "$title" "$text" "$(uid "$T" text/animators)" "$(uid "$T" "$A")" "$(uid "$T" "$A/selectors/rangeSelector")"
shot text-animator
split 0.52
open_rows "$title" "$text"
sleep 0.5
ui ui.click '{"id":"timeline.group.'"$text"'.animate"}'
shot text-animate-menu
ui ui.key '{"key":"Escape"}'

# --- Masks and track mattes ---
new_comp "Matte Demo" "#000000"
ec layer.newSolid '{"name":"Backdrop","color":"#1d3557"}'
mask="$(ecq layer.addMask '{"layer":"Backdrop","shape":"ellipse","rect":[260,90,1400,900]}' | jget r.mask)"
ec layer.mask.set '{"layer":"Backdrop","field":"feather","value":160}'
ec layer.newSolid '{"name":"Gradient Fill","color":"#e63946"}'
ec effect.apply '{"effect":"Gradient Ramp","layers":["Gradient Fill"]}'
set_prop "Gradient Fill" 'effects/#1/startColor' '[0.99,0.64,0.07,1]'
set_prop "Gradient Fill" 'effects/#1/endColor' '[0.9,0.22,0.27,1]'
set_prop "Gradient Fill" 'effects/#1/start' '[960,380]'
set_prop "Gradient Fill" 'effects/#1/end' '[960,700]'
ec layer.newText '{"text":"CUTOUT","size":300,"fill":"#ffffff","position":[960,640],"fauxBold":true}'
ec layer.setTrackMatte '{"layer":"Gradient Fill","matte":"CUTOUT","kind":"alpha"}'
backdrop="$(lid Backdrop)"
ui ui.set '{"timeline":{"showModes":true,"openLayers":['"$backdrop"'],"openGroups":['"$(uid Backdrop masks)"','"$mask"']}}'
shot masks-track-matte

ui app.quit '{"force":true}' || true   # the app may close the connection before it replies
echo "done: $(ls "$SHOTS_OUT" | wc -l) images in public/assets/uploads/effectcraft/"
