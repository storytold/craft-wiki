#!/usr/bin/env bash
# Takes the screenshots of the LoopCraft task guides from the installed Developer Build:
#   bash scripts/screenshots/loopcraft.sh
# Everything pictured is the app's own content: a new project and the built-in First Light demo song.
# The Browser panel is hidden for every picture, no file dialog is opened (never click export.go:
# it opens the system's file chooser) and the app gets no audio or MIDI device.
# Needs ffmpeg besides lib.sh's tools: instrument windows are windows of their own, which the app's
# ui.screenshot leaves out, so those pictures are grabbed from the private virtual display.
source "$(dirname "$0")/lib.sh"
command -v ffmpeg >/dev/null || { echo "error: ffmpeg is not installed" >&2; exit 1; }
SHOTS_SIZE=1440x900
shots_init loopcraft ai.storyteller.loopcraft.nightly

# The control channel wants a token of 64 hexadecimal characters, in a file only its owner can read.
(umask 077; od -An -N32 -tx1 /dev/urandom | tr -d ' \n' >"$SHOTS_TOKEN")
# No sound server, no printers, and no way to start programs outside the sandbox.
SHOTS_FLATPAK_ARGS=(--nosocket=pulseaudio --nosocket=cups --no-talk-name=org.freedesktop.Flatpak)
shots_launch --demo --control "$SHOTS_PORT" --control-token-file "$SHOTS_TOKEN"

# ctl <<EOF … EOF: one request per line, in a short form:
#   x <command> <json>     engine.execute        <method> <json>   any control method
#   sleep <ms>             wait                  shot <name>       ui.screenshot to $SHOTS_WORK/<name>.png
ctl() {
  awk -v work="$SHOTS_WORK" '
    /^[[:space:]]*(#|$)/ { next }
    { sub(/^[[:space:]]+/, "") }
    $1 == "sleep" { printf "{\"sleep\":%s}\n", $2; next }
    $1 == "shot"  { printf "{\"method\":\"ui.screenshot\",\"params\":{\"path\":\"%s/%s.png\"}}\n", work, $2; next }
    $1 == "x"     { cmd = $2; sub(/^x[[:space:]]+[^[:space:]]+[[:space:]]*/, ""); printf "{\"method\":\"engine.execute\",\"params\":{\"command\":\"%s\",\"params\":%s}}\n", cmd, ($0 == "" ? "{}" : $0); next }
    { m = $1; sub(/^[^[:space:]]+[[:space:]]*/, ""); printf "{\"method\":\"%s\",\"params\":%s}\n", m, ($0 == "" ? "{}" : $0) }
  ' >"$SHOTS_WORK/steps.jsonl"
  shots_ctl --script "$SHOTS_WORK/steps.jsonl" >/dev/null
}

# webp <name> [x y w h]: $SHOTS_WORK/<name>.png to public/assets/uploads/loopcraft/<name>.webp, cropped.
webp() {
  local name="$1"; shift
  [[ -s "$SHOTS_WORK/$name.png" ]] || { echo "error: $name.png was not written" >&2; exit 1; }
  cwebp -quiet -q 85 ${1:+-crop "$@"} "$SHOTS_WORK/$name.png" -o "$SHOTS_OUT/$name.webp"
  echo "wrote public/assets/uploads/$SHOTS_APP/$name.webp"
}

# grab <name>: the whole private display, with the windows the app opens beside its main one.
grab() {
  ffmpeg -loglevel error -y -f x11grab -draw_mouse 0 -video_size "$SHOTS_SIZE" -i "$SHOTS_DISPLAY" -frames:v 1 "$SHOTS_WORK/$1.png"
}

# Hide the Browser. The virtual display has no sound card, and the app says so in the hint bar
# until a command runs from the keyboard: F9 twice (the mixer off and on) clears it.
ctl <<'EOF'
x view.browser {"open":false}
ui.key {"key":"F9"}
sleep 400
ui.key {"key":"F9"}
sleep 400
EOF

# --- Program drums: a new project with a beat, the graph editor and the row menu -----------------
ctl <<'EOF'
x file.new
x view.playlist {"open":false}
x view.mixer {"open":false}
x channel.step {"channel":0,"step":0,"on":true}
x channel.step {"channel":0,"step":4,"on":true}
x channel.step {"channel":0,"step":8,"on":true}
x channel.step {"channel":0,"step":12,"on":true}
x channel.step {"channel":0,"step":14,"on":true}
x channel.step {"channel":1,"step":4,"on":true}
x channel.step {"channel":1,"step":12,"on":true}
x channel.step {"channel":3,"step":7,"on":true}
x channel.step {"channel":3,"step":15,"on":true}
x channel.fillSteps {"channel":2,"every":2}
x note.set {"channel":2,"index":1,"vel":0.4}
x note.set {"channel":2,"index":3,"vel":0.5}
x note.set {"channel":2,"index":5,"vel":0.4}
x note.set {"channel":2,"index":7,"vel":0.6}
x channel.select {"channel":2}
ui.click {"id":"rack.graph"}
ui.move {"x":900,"y":700}
sleep 500
shot program-drums-rack
ui.click {"id":"rack.2.name","button":"secondary"}
sleep 500
shot program-drums-row-menu
ui.key {"key":"Escape"}
ui.click {"id":"rack.graph"}
EOF
webp program-drums-rack 0 0 760 360
webp program-drums-row-menu 0 0 760 900

# --- The demo song: channel settings, an instrument window, the Add menu ------------------------
ctl <<'EOF'
x file.openDemo
x view.playlist {"open":false}
x view.mixer {"open":false}
x pattern.select {"pattern":0}
x channel.settings {"channel":2,"cut":1}
x channel.settings {"channel":3,"cut_by":1}
x view.channelSettings {"open":true}
sleep 300
ui.click {"id":"rack.3.name"}
ui.move {"x":300,"y":700}
sleep 1200
EOF
grab program-drums-channel-settings
webp program-drums-channel-settings 0 90 1010 760
ctl <<'EOF'
x view.closePlugins
x view.channelSettings {"open":false}
x pattern.select {"pattern":4}
sleep 400
ui.click {"id":"rack.7.name"}
ui.move {"x":300,"y":700}
sleep 1200
EOF
grab use-instruments-window
webp use-instruments-window 0 90 1280 580
ctl <<'EOF'
x view.closePlugins
EOF

# --- Write melodies: the Lead pattern in the piano roll, with A minor tinted ---------------------
ctl <<'EOF'
x view.channelRack {"open":false}
x channel.select {"channel":7}
x view.pianoRoll {"open":true}
x piano.scale {"scale":"minor","root":9}
ui.move {"x":700,"y":620}
sleep 500
shot write-melodies-piano-roll
ui.click {"id":"piano.tools"}
sleep 500
shot write-melodies-tools-menu
ui.key {"key":"Escape"}
x view.pianoRoll {"open":false}
EOF
webp write-melodies-piano-roll
webp write-melodies-tools-menu

# --- Arrange: the playlist with markers, a loop region and a clip's menu -------------------------
ctl <<'EOF'
x view.playlist {"open":true}
x marker.add {"tick":0,"name":"Intro"}
x marker.add {"tick":1536,"name":"Build"}
x marker.add {"tick":3072,"name":"Drop"}
x transport.loop {"start":1536,"end":3072}
sleep 300
ui.click {"id":"playlist.zoom.fit"}
ui.move {"x":800,"y":700}
sleep 500
shot arrange-patterns-playlist
ui.click {"id":"playlist.clip.13.menu"}
sleep 500
shot arrange-patterns-clip-menu
ui.key {"key":"Escape"}
x transport.clearLoop
EOF
webp arrange-patterns-playlist
webp arrange-patterns-clip-menu

# --- Automate: the fader's menu, the clip in the playlist, the automation editor -----------------
ctl <<'EOF'
x view.playlist {"open":false}
x view.mixer {"open":true}
x mixer.layout {"layout":"wide"}
x mixer.select {"insert":6}
sleep 400
ui.click {"id":"mixer.6.volume","button":"secondary"}
sleep 500
shot automate-fader-menu
ui.key {"key":"Escape"}
x view.mixer {"open":false}
x view.playlist {"open":true}
x automation.add {"target":{"type":"insert-volume","insert":6}}
x automation.points {"automation":0,"points":[[0,0.0],[1536,0.5],[3072,0.8],[4608,0.8],[6144,0.4]]}
x playlist.addClip {"track":5,"start":0,"automation":0,"len":6144}
x playlist.track {"track":5,"height":"large","name":"Lead volume"}
ui.move {"x":800,"y":700}
sleep 500
shot automate-clip
x automation.edit {"automation":0,"open":true}
sleep 500
shot automate-editor
x automation.edit {"open":false}
EOF
webp automate-fader-menu 0 0 760 520
webp automate-clip
webp automate-editor

# --- Mix: the mixer while the song plays, and the list of effects --------------------------------
# harness.advance plays the song into nothing, so the meters move without a sound card.
ctl <<'EOF'
x view.playlist {"open":false}
x view.mixer {"open":true}
x mixer.set {"insert":8,"name":"Space"}
x mixer.addEffect {"insert":8,"kind":"reverb"}
x mixer.send {"insert":6,"to":8,"level":0.5}
x mixer.select {"insert":6}
x transport.seek {"tick":3072}
x transport.play
harness.advance {"seconds":3}
ui.move {"x":1300,"y":700}
sleep 300
shot mix-mixer
x transport.stop
ui.click {"id":"mixer.slot2"}
sleep 500
shot mix-effect-list
ui.key {"key":"Escape"}
x view.mixer {"open":false}
EOF
webp mix-mixer
webp mix-effect-list 680 0 760 900

# --- Perform: the performance window with one scene playing -------------------
ctl <<'EOF'
x view.playlist {"open":true}
x tools.performanceMode
sleep 400
x perform.scene {"slot":1}
harness.advance {"seconds":5}
ui.move {"x":800,"y":760}
sleep 300
shot perform-window
x perform.toggle {"on":false}
x transport.stop
EOF
webp perform-window 0 90 1440 500

# --- Export: the options dialog set to one file per mixer track ----------------------------------
# Ctrl+R opens the options only. Its Export… button would open the system's file chooser.
ctl <<'EOF'
ui.key {"key":"R","ctrl":true}
sleep 600
ui.click {"id":"export.split.tracks"}
ui.move {"x":200,"y":820}
sleep 400
shot export-dialog
ui.click {"id":"export.cancel"}
EOF
webp export-dialog 406 126 628 600

# --- Instruments: the Add menu. Last, because the menu bar keeps a focus ring afterwards ---------
ctl <<'EOF'
x view.playlist {"open":false}
x view.channelRack {"open":true}
sleep 300
ui.click {"id":"menu.add"}
sleep 500
shot use-instruments-add-menu
ui.key {"key":"Escape"}
EOF
webp use-instruments-add-menu 0 0 760 620
