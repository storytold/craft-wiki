#!/usr/bin/env bash
# Takes the screenshots of DeckCraft's task guides (src/content/docs/apps/deckcraft/) from the
# installed Flatpak. Run it from a clean state: scripts/screenshots/deckcraft.sh
# It uses the app's own sample deck (--sample) and opens no file and no file dialog.
# Also needs ffmpeg: Presenter View is a second window, which ui.screenshot cannot reach on a
# display without a window manager, so that one picture is cut from the private display.
SHOTS_SIZE=1440x900
source "$(dirname "$0")/lib.sh"
command -v ffmpeg >/dev/null || { echo "error: ffmpeg is not installed" >&2; exit 1; }
shots_init deckcraft ai.storyteller.deckcraft

# DeckCraft wants a 64-character hexadecimal token, in a file only the owner can read.
(umask 077; od -An -N32 -tx1 /dev/urandom | tr -d ' \n' >"$SHOTS_TOKEN")
# No printers and no sound devices of the host.
SHOTS_FLATPAK_ARGS=(--nosocket=cups --nosocket=pulseaudio)
shots_launch --control "$SHOTS_PORT" --control-token-file "$SHOTS_TOKEN" --sample

STEPS="$SHOTS_WORK/steps.jsonl"
NAMES=()
cmd()   { echo '{"method":"engine.execute","params":{"command":"'"$1"'","params":'"${2:-{\}}"'}}' >>"$STEPS"; }
tab()   { echo '{"method":"ui.set","params":{"tab":"'"$1"'"}}' >>"$STEPS"; echo '{"sleep":300}' >>"$STEPS"; }
click() { echo '{"method":"ui.click","params":{"label":"'"$1"'"}}' >>"$STEPS"; }
esc()   { echo '{"method":"ui.key","params":{"key":"Escape"}}' >>"$STEPS"; }
shot()  { echo '{"sleep":700}' >>"$STEPS"; echo '{"method":"ui.screenshot","params":{"path":"'"$SHOTS_WORK/$1"'.png"}}' >>"$STEPS"; NAMES+=("$1"); }
run()   { shots_ctl --script "$STEPS" >/dev/null; : >"$STEPS"; }
: >"$STEPS"

# The sample deck, unchanged: slide indexes are 0-based, shape ids are the sample's own.
# Layouts: the Layout gallery over slide 2.
cmd slide.go '{"index":1}'; tab Home; click Layout; shot layouts-gallery; esc

# Slide master: the master selected, then the Insert Placeholder menu on a layout.
cmd view.slideMaster '{"master":0}'; tab "Slide Master"; shot slide-master
cmd view.slideMaster '{"layout":1}'; tab "Slide Master"; click "Insert Placeholder"; shot slide-master-placeholder; esc
cmd view.closeMaster

# Shapes: a selected shape with the Shape Format tab, then the Shapes gallery.
cmd slide.go '{"index":3}'; cmd edit.select '{"ids":[270]}'; tab "Shape Format"; shot shapes-format-tab
tab Insert; click Shapes; shot shapes-gallery; esc

# Animations: the Animation Pane for the same slide. Transitions: Effect Options of a Push.
tab Animations; cmd view.pane '{"pane":"animation"}'; shot animation-pane; cmd view.pane '{"pane":null}'
cmd slide.go '{"index":1}'; tab Transitions; click "Effect Options"; shot transition-options; esc

# Chart: the chart type menu, then the Chart Data dialog.
cmd slide.go '{"index":4}'; cmd edit.select '{"ids":[279]}'; tab "Chart Design"
click "Change Chart Type"; shot chart-type-menu; esc
click "Edit Data"; shot chart-data; click Cancel

# Speaker notes: Notes Page view of the chart slide.
cmd slide.notes '{"index":4,"text":"Point out that February and March have the most clear nights.\nAsk who has seen the aurora before moving on."}'
cmd edit.deselect; tab View; cmd view.notesPage; shot notes-page; cmd view.normal
run

# Presenter View: forced on, as the private display is a single screen. The clocks are held so the
# timer reads the same on every run. The window opens at the top left corner, 1100 x 700.
shots_ctl '{"method":"show.start","params":{"from":4,"presenter":true}}' '{"method":"ui.show.hold","params":{"t":75}}' '{"sleep":2000}' >/dev/null
ffmpeg -loglevel error -y -f x11grab -draw_mouse 0 -video_size 1100x700 -i "$SHOTS_DISPLAY+0,0" -frames:v 1 "$SHOTS_WORK/presenter-view.png"
NAMES+=(presenter-view)
shots_ctl '{"method":"ui.show.hold","params":{"t":null}}' '{"method":"show.end","params":{}}' '{"sleep":500}' >/dev/null

# Table: a new slide after the chart (slide 291, title 292, table 293 in a fresh sample deck).
cmd slide.new '{"layout":"titleOnly","title":"Aurora forecast"}'
cmd insert.table '{"rows":4,"cols":3,"rect":[80,160,800,240]}'
r=0
for row in "Place|Best months|Clear nights" "Iceland|October to March|12" "Fairbanks|September to March|15" "Yellowknife|December to April|18"; do
  c=0; IFS='|' read -ra cells <<<"$row"
  for text in "${cells[@]}"; do cmd text.set '{"id":293,"cell":['"$r,$c"'],"text":"'"$text"'"}'; c=$((c + 1)); done
  r=$((r + 1))
done
cmd edit.select '{"ids":[293]}'; tab "Table Design"; shot table-design-tab
cmd edit.deselect; tab Insert; click Table; shot table-insert-grid; esc

# Layouts again: a new Two Content slide with its empty placeholders.
cmd slide.new '{"layout":"twoContent"}'; tab Home; shot layouts-placeholders

# Export: the File tab's Export page, then the Export dialog set to an animated GIF. Neither shows a path.
cmd slide.go '{"index":0}'; cmd app.backstage '{"page":"export"}'; shot export-file-tab; cmd app.backstage '{"on":false}'
cmd app.exportDialog; echo '{"sleep":400}' >>"$STEPS"
echo '{"method":"ui.dialog.set","params":{"dialog":"top","fields":[{"field":"fmt","value":"gif"}]}}' >>"$STEPS"
shot export-dialog; click Cancel
run

for name in "${NAMES[@]}"; do shots_webp "$name"; done
