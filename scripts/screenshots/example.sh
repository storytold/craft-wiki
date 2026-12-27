#!/usr/bin/env bash
# A template for an app's screenshot script. Copy it to <app>.sh, replace the app slug, the
# Flatpak id and the steps, and run it: bash scripts/screenshots/<app>.sh
source "$(dirname "$0")/lib.sh"
shots_init photocraft ai.storyteller.photocraft

# PhotoCraft only writes inside its automation roots; most apps need just --control and a token.
shots_launch --control "$SHOTS_PORT" --control-token-file "$SHOTS_TOKEN" \
  --automation-read-root "$SHOTS_WORK" --automation-write-root "$SHOTS_WORK"

# One request per call, or put several in a .jsonl file and pass --script <file>.
shots_ctl '{"method":"ui.screenshot","params":{"path":"'"$SHOTS_WORK"'/example.png"}}'
shots_webp example
