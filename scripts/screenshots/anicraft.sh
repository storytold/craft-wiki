#!/usr/bin/env bash
# Takes the pictures of AniCraft's task guides (src/content/docs/apps/anicraft/).
#
#   bash scripts/screenshots/anicraft.sh            # all of them
#   bash scripts/screenshots/anicraft.sh camera     # only the ones whose name contains "camera"
#
# AniCraft's control port edits the document but takes no pictures. The app has its own route:
# `anicraft --open <state> --screenshot <png>` builds a demo state from its sample animation, saves
# the window and exits. Each picture is one run of the app, started through lib.sh, so it has the
# private display, the fresh profile and no access to your folders.
# Never add the states files, start, drop, droplibrary, recovery, explorer, templates or
# videoimport here: they show file lists or file dialogs.
source "$(dirname "$0")/lib.sh"
SHOTS_SETTLE=0
shots_init anicraft ai.storyteller.anicraft

# shots_launch waits for a control port, and a --screenshot run opens none: a listener of our own
# answers on that port. It is stopped at exit with the other processes this script started.
# DISPLAY: lib.sh accepts a listener on the port only from a process of this run's private display.
DISPLAY="$SHOTS_DISPLAY" node -e 'require("net").createServer(s=>s.destroy()).listen(+process.argv[1],"127.0.0.1")' "$SHOTS_PORT" &
SHOTS_PIDS+=($!)
sleep 0.5

# picture name, then the --open state
SHOTS=(
  "ease-menu easepreset"
  "custom-ease ease"
  "shape-hints hints"
  "shape-hints-end hintsend"
  "motion-path motionpath"
  "motion-path-points motionpoints"
  "motion-editor motion"
  "soft-mask softmask"
  "camera camera"
  "camera-preview cameraview"
  "layer-depth layerdepth"
  "bones bones"
  "shape-bones shapebones"
  "sound sound"
  "sound-envelope envelope"
  "publish-settings publish"
)

ONLY="${1:-}"
for row in "${SHOTS[@]}"; do
  read -r name state <<<"$row"
  [[ -z "$ONLY" || "$name" == *"$ONLY"* ]] || continue
  shots_launch --lang en --open "$state" --screenshot "$SHOTS_WORK/$name.png" --shot-width 1440
  pid="${SHOTS_PIDS[-1]}"
  for _ in $(seq 240); do kill -0 "$pid" 2>/dev/null || break; sleep 0.5; done
  kill "$pid" 2>/dev/null || true   # only if it did not exit by itself within two minutes
  shots_webp "$name" 1440
done
