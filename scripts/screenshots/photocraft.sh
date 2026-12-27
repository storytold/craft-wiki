#!/usr/bin/env bash
# Takes the screenshots of PhotoCraft's task guides (src/content/docs/apps/photocraft/).
# Run: scripts/screenshots/photocraft.sh   Every picture is drawn from a sample scene this script
# makes with app commands, so it needs no image file and opens no file dialog.
source "$(dirname "$0")/lib.sh"
SHOTS_SIZE=1440x900
shots_init photocraft ai.storyteller.photocraft

# The app must not see personal folders (lib.sh adds the same flags; kept here on purpose).
SHOTS_FLATPAK_ARGS=(--nofilesystem=host --nofilesystem=home --nofilesystem=xdg-documents
  --nofilesystem=xdg-pictures --nofilesystem=xdg-download --nofilesystem=xdg-music
  --nofilesystem=xdg-videos --nofilesystem=xdg-desktop)
# PhotoCraft only writes inside its automation roots.
shots_launch --control "$SHOTS_PORT" --control-token-file "$SHOTS_TOKEN" \
  --automation-read-root "$SHOTS_WORK" --automation-write-root "$SHOTS_WORK"

# run: reads steps from stdin and sends them. A line `x <command> <params json>` is an engine
# command, `sleep <ms>` waits, and any other line is a raw control request.
run() {
  awk '
    /^x /     { cmd = $2; $1 = ""; $2 = ""; sub(/^ +/, ""); if ($0 == "") $0 = "{}"
                print "{\"method\":\"engine.execute\",\"params\":{\"command\":\"" cmd "\",\"params\":" $0 "}}"; next }
    /^sleep / { print "{\"sleep\":" $2 "}"; next }
    { print }' >"$SHOTS_WORK/steps.jsonl"
  shots_ctl --script "$SHOTS_WORK/steps.jsonl" >/dev/null
}

# The id of the dialog that is open, or nothing. notice_count: how many notice cards are on screen.
dialog_id() {
  shots_ctl '{"method":"ui.inspect"}' |
    node -e 'const r=JSON.parse(require("fs").readFileSync(0)).result; console.log((r.dialogs[0]||{}).id||"")'
}
notice_count() {
  shots_ctl '{"method":"ui.inspect"}' |
    node -e 'const r=JSON.parse(require("fs").readFileSync(0)).result; console.log(r.notices.length)'
}

# shot <name>: checks that no dialog is open unless SHOT_DIALOG=1, then takes the picture.
shot() {
  if [[ -z "${SHOT_DIALOG:-}" && -n "$(dialog_id)" ]]; then echo "error: a dialog is open before $1" >&2; exit 1; fi
  # Notices such as "Display profile not used" close by themselves: wait until none is left.
  local i; for i in $(seq 60); do [[ "$(notice_count)" == 0 ]] && break; sleep 0.5; done
  [[ "$(notice_count)" == 0 ]] || { echo "error: a notice is still on screen before $1" >&2; exit 1; }
  shots_ctl '{"method":"ui.screenshot","params":{"path":"'"$SHOTS_WORK/$1.png"'"}}' >/dev/null
  shots_webp "$1"
}

# scene: a new 1600 x 1000 document with a dusk harbor on six layers, shown at 62%.
scene() {
  run <<'EOF'
x file.new {"width":1600,"height":1000,"name":"harbor"}
x paint.gradient {"from":[0,0],"to":[0,640],"stops":[[0,"#18244f"],[0.45,"#5b3f7a"],[0.75,"#d0607a"],[1,"#f9b266"]]}
x layer.new.layer {"name":"Clouds"}
x select.lasso {"points":[[120,250],[260,215],[420,225],[560,205],[700,235],[640,270],[470,262],[330,285],[180,280]],"feather":14}
x edit.fill {"color":"#f2a0a8"}
x select.lasso {"points":[[900,160],[1040,135],[1200,150],[1380,130],[1500,160],[1400,185],[1220,178],[1060,195],[950,188]],"feather":14}
x edit.fill {"color":"#e58aa0"}
x select.lasso {"points":[[620,380],[760,360],[900,372],[1010,355],[1090,385],[960,402],[800,396],[690,410]],"feather":12}
x edit.fill {"color":"#ffc48a"}
x select.deselect
x layer.setProps {"opacity":0.7}
x layer.new.layer {"name":"Sun"}
x select.rect {"x":1090,"y":470,"width":170,"height":170,"ellipse":true,"feather":2}
x edit.fill {"color":"#fff0c2"}
x select.deselect
x layer.new.layer {"name":"Hills"}
x select.lasso {"points":[[0,640],[0,520],[90,470],[190,500],[300,430],[420,490],[520,540],[640,575],[760,600],[900,640]],"feather":1}
x edit.fill {"color":"#2b2350"}
x select.lasso {"points":[[1600,640],[1600,540],[1520,560],[1430,590],[1340,620],[1280,640]],"feather":1}
x edit.fill {"color":"#3a2a5c"}
x select.deselect
x layer.new.layer {"name":"Water"}
x select.rect {"x":0,"y":640,"width":1600,"height":360}
x paint.gradient {"from":[0,640],"to":[0,1000],"stops":[[0,"#f2a068"],[0.3,"#a8527a"],[1,"#141d44"]]}
x select.lasso {"points":[[1095,640],[1255,640],[1330,1000],[1020,1000]],"feather":30}
x edit.fill {"color":"#ffe2a6","opacity":45}
x select.deselect
x layer.new.layer {"name":"Boat"}
x select.lasso {"points":[[470,760],[760,760],[720,815],[510,815]],"polygonal":true}
x edit.fill {"color":"#161a33"}
x select.lasso {"points":[[610,750],[610,500],[745,750]],"polygonal":true}
x edit.fill {"color":"#f4ead8"}
x select.lasso {"points":[[598,750],[598,560],[500,750]],"polygonal":true}
x edit.fill {"color":"#d8553f"}
x select.rect {"x":601,"y":480,"width":6,"height":280}
x edit.fill {"color":"#161a33"}
x select.deselect
{"method":"ui.set","params":{"tool":"Move","zoom":0.62}}
EOF
}

close_document() { run <<<'x file.close {"save":"discard"}'; }

# The virtual display has no graphics card: confirm the "Switched to CPU rendering" dialog.
id="$(dialog_id)"
[[ -n "$id" ]] && shots_ctl '{"method":"ui.dialog.confirm","params":{"dialog":"'"$id"'"}}' >/dev/null

# Work with layers and blend modes: a group, and a layer set to Screen at 80%.
scene
run <<'EOF'
x layer.select {"layer":"Sun"}
x layer.new.layer {"name":"Sun glow"}
x select.rect {"x":975,"y":355,"width":400,"height":400,"ellipse":true,"feather":60}
x edit.fill {"color":"#ff8a3d"}
x select.deselect
x layer.setProps {"blend":"Screen","opacity":0.8}
x layer.select {"layer":"Clouds"}
x layer.select {"layer":"Sun","mode":"add"}
x layer.select {"layer":"Sun glow","mode":"add"}
x layer.groupLayers {"name":"Sky"}
x layer.setExpanded {"expanded":true}
x layer.select {"layer":"Sun glow"}
EOF
shot guide-layers-blend-mode
close_document

# Make and refine a selection: both sails picked with the Magic Wand in Add mode.
scene
run <<'EOF'
{"method":"ui.set","params":{"tool":"MagicWand","selectionMode":1}}
x select.magicWand {"x":650,"y":700}
x select.magicWand {"x":570,"y":700,"mode":"add"}
EOF
shot guide-selection-magic-wand
run <<'EOF'
x select.modify.expand {"radius":12}
{"method":"ui.menu.invoke","params":{"id":"select.modify.feather"}}
sleep 700
EOF
SHOT_DIALOG=1 shot guide-selection-feather
shots_ctl '{"method":"ui.dialog.cancel","params":{"dialog":"'"$(dialog_id)"'"}}' >/dev/null
run <<<'{"method":"ui.set","params":{"selectionMode":0}}'
close_document

# Mask a layer: a Hue/Saturation layer whose gradient mask leaves the right half in color.
scene
run <<'EOF'
x layer.newAdjustmentLayer.hueSaturation {"saturation":-100}
x paint.gradient {"from":[450,0],"to":[1150,0],"colors":["#000000","#ffffff"],"target":"mask"}
EOF
shot guide-mask-gradient
close_document

# Retouch: three specks on a flattened image, then removed with the Spot Healing Brush.
scene
run <<'EOF'
x layer.flattenImage
x select.rect {"x":300,"y":880,"width":26,"height":26,"ellipse":true}
x edit.fill {"color":"#0c0f22"}
x select.rect {"x":930,"y":300,"width":22,"height":22,"ellipse":true}
x edit.fill {"color":"#0c0f22"}
x select.rect {"x":1450,"y":800,"width":24,"height":24,"ellipse":true}
x edit.fill {"color":"#0c0f22"}
x select.deselect
{"method":"ui.set","params":{"tool":"SpotHealing"}}
EOF
shot guide-retouch-before
run <<'EOF'
x paint.spotHealing {"points":[[313,893]],"size":60}
x paint.spotHealing {"points":[[941,311]],"size":60}
x paint.spotHealing {"points":[[1462,812]],"size":60}
sleep 1500
EOF
shot guide-retouch-after
close_document

# Crop and resize: the Crop tool's frame on a selection, then the Image Size dialog.
scene
run <<'EOF'
x select.rect {"x":260,"y":300,"width":1160,"height":640}
{"method":"ui.set","params":{"tool":"Crop"}}
sleep 500
EOF
shot guide-crop-frame
run <<'EOF'
{"method":"ui.set","params":{"tool":"Move"}}
x select.deselect
{"method":"ui.menu.invoke","params":{"id":"image.imageSize"}}
sleep 700
EOF
SHOT_DIALOG=1 shot guide-image-size
shots_ctl '{"method":"ui.dialog.cancel","params":{"dialog":"'"$(dialog_id)"'"}}' >/dev/null
close_document

# Add and style text: a warped headline with a drop shadow.
scene
run <<'EOF'
x type.create {"x":800,"y":230,"text":"HARBOR LIGHTS","align":"center","size":120,"color":"#fff0c2"}
x type.warpText {"style":"arc","bend":25}
x layer.layerStyle.dropShadow {"color":"#18244f","opacity":70,"distance":8,"size":10}
{"method":"ui.set","params":{"tool":"Type"}}
EOF
shot guide-text-warp
close_document

# Correct tone and color: a Curves layer, and a Hue/Saturation layer clipped to the boat.
scene
run <<'EOF'
x layer.newAdjustmentLayer.curves {"points":[[0,0],[64,44],[192,214],[255,255]]}
x layer.select {"layer":"Boat"}
x layer.newAdjustmentLayer.hueSaturation {"hue":-150,"clipToPrevious":true}
EOF
shot guide-adjustments-clipped
close_document

# The Curves dialog (Image > Adjustments > Curves) with an S-curve, previewed on the Water layer.
scene
run <<'EOF'
x layer.select {"layer":"Water"}
{"method":"ui.menu.invoke","params":{"id":"image.adjustments.curves"}}
sleep 700
EOF
shots_ctl '{"method":"ui.dialog.set","params":{"dialog":"'"$(dialog_id)"'","field":"points","value":[[0,0],[64,44],[192,214],[255,255]]}}' >/dev/null
sleep 1
SHOT_DIALOG=1 shot guide-adjustments-curves
shots_ctl '{"method":"ui.dialog.cancel","params":{"dialog":"'"$(dialog_id)"'"}}' >/dev/null
close_document
