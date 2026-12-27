#!/usr/bin/env bash
# Takes the screenshots of SoundCraft's task guides (src/content/docs/apps/soundcraft/) from the
# demo session, Midnight Groove. Run it: scripts/screenshots/soundcraft.sh
#
# The click positions below are for a 1440 x 900 window with the default panel layout of a fresh
# profile. If a release moves a control, the picture shows it: look at every image after a run.
# No picture may show a file chooser or a path in a home folder: the Bounce Mix picture is taken
# only after its File field is overwritten, and Browse... is never clicked.
SHOTS_SIZE=1440x900
source "$(dirname "$0")/lib.sh"
shots_init soundcraft ai.storyteller.soundcraft
SHOTS_TOKEN=''   # SoundCraft's --control channel takes no token
# lib.sh hides the personal folders too; repeated here so this script is safe with an older lib.sh.
SHOTS_FLATPAK_ARGS=(--nofilesystem=host --nofilesystem=home --nofilesystem=xdg-documents --nofilesystem=xdg-pictures
  --nofilesystem=xdg-download --nofilesystem=xdg-music --nofilesystem=xdg-videos --nofilesystem=xdg-desktop)
# --no-audio: the pictures need no sound, and the app must not open the desktop's audio device.
shots_launch --demo --no-audio --control "$SHOTS_PORT"

ctl()   { shots_ctl "{\"method\":\"$1\",\"params\":${2:-{\}}}"; }                                        # a control method
run()   { shots_ctl "{\"method\":\"engine.execute\",\"params\":{\"command\":\"$1\",\"params\":${2:-{\}}}}"; }  # an app command
menu()  { ctl ui.menu.invoke "{\"path\":\"$1\"}" >/dev/null; }
click() { ctl ui.click "{\"x\":$1,\"y\":$2}" >/dev/null; }
esc()   { ctl ui.key '{"key":"Escape"}' >/dev/null; ctl ui.key '{"key":"Escape"}' >/dev/null; }
shot()  { ctl ui.screenshot "{\"path\":\"$SHOTS_WORK/$1.png\"}" >/dev/null; shots_webp "$1"; }
bass()  { run edit.select "{\"tracks\":[\"Bass\"],\"start\":\"bars_beats:$1\",\"end\":\"bars_beats:$2\"}" >/dev/null; }

size="$(ctl ui.inspect | node -e 'console.log(JSON.parse(require("fs").readFileSync(0)).result.window_size.join("x"))')"
[[ "$size" == 1440x900 ]] || { echo "error: the window is $size, not 1440x900; the click positions would miss" >&2; exit 1; }
zoom="$(ctl session.inspect | node -e 'console.log(JSON.parse(require("fs").readFileSync(0)).result.zoom.samples_per_px)')"

# --- Edit clips on the timeline -------------------------------------------------------------
run edit.tool '{"tool":"selector"}' >/dev/null
run edit.mode '{"mode":"grid"}' >/dev/null
bass '7|1|000' '9|1|000'
run edit.separate >/dev/null
shot edit-clips-separate
menu 'Edit > Repeat...'
shot edit-clips-repeat
esc

# --- Add fades and set clip gain ------------------------------------------------------------
bass '6|3|000' '7|3|000'            # across the new clip boundary at bar 7
menu 'Edit > Fades > Create...'
shot fades-dialog
click 636 461                        # OK: an Equal Power crossfade
bass '5|1|000' '5|2|000'
run edit.fades_create '{"shape":"s-curve"}' >/dev/null
run clip.gain '{"clips":[13],"db":-4}' >/dev/null     # 13: the first Bass clip of the demo session
bass '4|1|000' '9|1|000'
run view.zoom_to_selection >/dev/null
run edit.select '{"clips":[13]}' >/dev/null
shot fades-clip-gain
run view.zoom_set "{\"samples_per_px\":$zoom}" >/dev/null
run view.scroll '{"to":0}' >/dev/null

# --- Create and group tracks ----------------------------------------------------------------
run edit.select_none >/dev/null
menu 'Track > New...'
click 625 363                        # the track type list
shot tracks-new-dialog
esc
run edit.select '{"tracks":["Kick","Snare","Hats"]}' >/dev/null
menu 'Track > Group...'
shot tracks-group-dialog
click 585 525                        # Cancel; the command below names the group
run track.group '{"name":"Drums","tracks":["Kick","Snare","Hats"]}' >/dev/null

# --- Mix with faders, pan and sends ---------------------------------------------------------
ctl ui.set '{"window":"Mix"}' >/dev/null
click 220 156                        # Kick, send a
click 200 223                        # Verb: assigns the send and opens its window
run mix.send_level '{"track":"Kick","slot":0,"db":-14}' >/dev/null
shot mix-send-window
click 377 81                         # close the send window

# --- Add effects with plugin inserts --------------------------------------------------------
click 320 50                         # Snare, insert a
click 320 123                        # Dynamics
shot plugins-menu
click 640 123                        # Compressor/Limiter: inserts it and opens its window
shot plugins-window
click 1382 138                       # close the plugin window

# --- Automate volume, pan and plugin settings -----------------------------------------------
ctl ui.set '{"window":"Edit"}' >/dev/null
run track.view '{"tracks":["Pad"],"view":"volume"}' >/dev/null
run edit.tool '{"tool":"pencil"}' >/dev/null
click 760 570
click 900 620
click 258 615                        # the Pad track's automation mode menu
shot automation-volume
esc

# --- Write a MIDI part ----------------------------------------------------------------------
run edit.tool '{"tool":"grabber"}' >/dev/null
run track.new '{"kind":"instrument","format":"stereo","name":"Arp"}' >/dev/null
ctl ui.set '{"window":"Mix"}' >/dev/null
click 217 12                         # Track menu
click 244 63                         # Instrument
shot midi-instrument-menu
esc
ctl ui.set '{"window":"Edit"}' >/dev/null
clip="$(run midi.new_clip '{"track":"Arp","start":"bars_beats:5|1|000","end":"bars_beats:7|1|000"}' \
  | node -e 'console.log(JSON.parse(require("fs").readFileSync(0)).result.clip)')"
i=0
for pitch in 57 60 64 67 72 67 64 60 55 59 62 67 71 67 62 59; do
  echo "{\"method\":\"engine.execute\",\"params\":{\"command\":\"midi.note_add\",\"params\":{\"clip\":$clip,\"pitch\":$pitch,\"start_ticks\":$((i * 480)),\"length_ticks\":400,\"velocity\":$((70 + i % 4 * 12))}}}"
  i=$((i + 1))
done >"$SHOTS_WORK/notes.jsonl"
shots_ctl --script "$SHOTS_WORK/notes.jsonl" >/dev/null
run edit.select "{\"clips\":[$clip]}" >/dev/null
menu 'Window > MIDI Editor'
shot midi-editor
run ui.dock '{"operation":"close","panel":"midi"}' >/dev/null

# --- Bounce a mix ---------------------------------------------------------------------------
run edit.select '{"start":"bars_beats:5|1|000","end":"bars_beats:13|1|000"}' >/dev/null
menu 'File > Bounce Mix...'
click 700 311                        # the File field: replace the default path before any picture
ctl ui.key '{"key":"A","ctrl":true}' >/dev/null
ctl ui.text '{"text":"/tmp/Midnight Groove.wav"}' >/dev/null
shot bounce-dialog
esc

ctl app.quit >/dev/null || true
