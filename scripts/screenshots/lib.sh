#!/usr/bin/env bash
# Shared helpers for the per-app screenshot scripts in this folder. Source it:
#
#   source "$(dirname "$0")/lib.sh"
#   shots_init photocraft ai.storyteller.photocraft     # app slug, Flatpak id
#   shots_launch --control "$SHOTS_PORT" --control-token-file "$SHOTS_TOKEN"
#   shots_ctl '{"method":"ui.screenshot","params":{"path":"'"$SHOTS_WORK"'/hero.png"}}'
#   shots_webp hero                                      # -> public/assets/uploads/photocraft/hero.webp
#
# The app is the installed Flatpak, run on a private virtual display (Xvfb), so nothing opens on
# your desktop and the pictures do not depend on your theme, window size or monitor.
# The app gets a fresh profile and no access to your folders, so no picture can show your files.
# Never take a picture of a file dialog, a file browser or a recent-files list, and never open a
# native file chooser: it would appear on the real desktop.
# Needs: flatpak, Xvfb, cwebp, node. Only processes this script started are stopped at exit.
set -euo pipefail

SHOTS_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
SHOTS_SIZE="${SHOTS_SIZE:-1600x1000}"   # the virtual screen; apps open maximised on it or at their own size
SHOTS_PIDS=()

shots_init() {
  SHOTS_APP="$1"; SHOTS_FLATPAK="$2"
  for tool in flatpak Xvfb cwebp node; do
    command -v "$tool" >/dev/null || { echo "error: $tool is not installed" >&2; exit 1; }
  done
  flatpak info "$SHOTS_FLATPAK" >/dev/null 2>&1 || { echo "error: install $SHOTS_FLATPAK first (ArtCraft Launcher)" >&2; exit 1; }
  # A folder the sandbox can read and write: the Flatpak's own data folder.
  # Each run gets its own folder there, so two runs of one app never touch each other's files.
  # It is removed when the run succeeds; SHOTS_KEEP_WORK=1 keeps it, and a failed run keeps its logs.
  local base="$HOME/.var/app/$SHOTS_FLATPAK/data/wiki-screenshots"
  SHOTS_OUT="$SHOTS_ROOT/public/assets/uploads/$SHOTS_APP"
  mkdir -p "$base" "$SHOTS_OUT"
  SHOTS_WORK="$(mktemp -d "$base/run.XXXXXX")"
  SHOTS_TOKEN="$SHOTS_WORK/control.token"
  # Xvfb picks a free display number itself (-displayfd), so two scripts started together never share one.
  SHOTS_PORT="$(node -e 'const s=require("net").createServer().listen(0,"127.0.0.1",()=>{console.log(s.address().port);s.close()})')"
  local fifo="$SHOTS_WORK/display.fifo" n
  mkfifo "$fifo"
  Xvfb -displayfd 3 -screen 0 "${SHOTS_SIZE}x24" -nolisten tcp 3>"$fifo" >"$SHOTS_WORK/xvfb.log" 2>&1 &
  SHOTS_PIDS+=($!)
  trap shots_cleanup EXIT
  read -r -t 10 n <"$fifo" || { echo "error: Xvfb did not start; see $SHOTS_WORK/xvfb.log" >&2; exit 1; }
  rm -f "$fifo"
  SHOTS_DISPLAY=":$n"
}

# shots_launch [app arguments…]: starts the Flatpak on the virtual display and waits for its control port.
# SHOTS_COMMAND picks another program of the Flatpak; SHOTS_FLATPAK_ARGS adds flatpak options (an array),
# such as --env=NAME=value for a variable the app needs; SHOTS_NO_CONTROL=1 skips the wait for a control port.
shots_launch() {
  local extra=("${SHOTS_FLATPAK_ARGS[@]:-}")
  [[ -z "${extra[0]:-}" ]] && extra=()
  # A script may take permissions away or set variables, never hand folders or host access back.
  local option
  for option in "${extra[@]}"; do
    case "$option" in
      --filesystem=*|--talk-name=org.freedesktop.Flatpak|--device=all|--share=*|--socket=wayland)
        echo "error: SHOTS_FLATPAK_ARGS may not grant access ($option)" >&2; exit 1 ;;
    esac
  done
  # A fresh profile under $SHOTS_WORK: the pictures never show your recent files or settings, and
  # the run never changes them. SHOTS_KEEP_PROFILE=1 uses your own profile instead. Flatpak resets
  # the XDG variables itself, so they are set by a shell inside the sandbox.
  local command="${SHOTS_COMMAND:-$(flatpak info --show-metadata "$SHOTS_FLATPAK" | sed -n 's/^command=//p' | head -1)}"
  local setup=':'
  if [[ -z "${SHOTS_KEEP_PROFILE:-}" ]]; then
    mkdir -p "$SHOTS_WORK/profile"/{config,data,state,cache}
    # %q quotes the paths for the sandbox's shell, whatever characters the home folder's name holds.
    setup="$(printf 'export XDG_CONFIG_HOME=%q XDG_DATA_HOME=%q XDG_STATE_HOME=%q XDG_CACHE_HOME=%q' \
      "$SHOTS_WORK/profile/config" "$SHOTS_WORK/profile/data" "$SHOTS_WORK/profile/state" "$SHOTS_WORK/profile/cache")"
  fi
  # The app must never see, list or show the person's own files: take away every folder the Flatpak
  # was granted. Its own data folder, where $SHOTS_WORK lives, stays. Do not remove this.
  # host:reset also drops grants added by `flatpak override`, which a plain parent-folder denial keeps.
  local private=(--nofilesystem=host:reset --nofilesystem=host --nofilesystem=home --nofilesystem=xdg-documents --nofilesystem=xdg-pictures
    --nofilesystem=xdg-download --nofilesystem=xdg-music --nofilesystem=xdg-videos --nofilesystem=xdg-desktop
    --nofilesystem=xdg-public-share --nofilesystem=xdg-templates
    --nofilesystem=/media --nofilesystem=/run/media --nofilesystem=/mnt
    --no-talk-name=org.freedesktop.Flatpak)   # the app may not start programs on the host either
  # Also every folder this Flatpak's own metadata grants, such as a sub-folder of Documents.
  local granted
  while IFS= read -r granted; do
    [[ -n "$granted" ]] && private+=(--nofilesystem="${granted%%:*}")
  done < <(flatpak info --show-metadata "$SHOTS_FLATPAK" | sed -n 's/^filesystems=//p' | tr ';' '\n')
  # TZ=UTC: a clock or a date in a picture must not show this computer's time zone.
  # A clean environment: nothing from your shell (API keys, tokens, your user name) reaches the app.
  # XDG_DATA_HOME and FLATPAK_USER_DIR stay, since flatpak itself finds a user installation through them.
  env -i HOME="$HOME" PATH="$PATH" XDG_RUNTIME_DIR="${XDG_RUNTIME_DIR:-/run/user/$(id -u)}" \
    ${XDG_DATA_HOME:+XDG_DATA_HOME="$XDG_DATA_HOME"} ${FLATPAK_USER_DIR:+FLATPAK_USER_DIR="$FLATPAK_USER_DIR"} \
    DBUS_SESSION_BUS_ADDRESS="${DBUS_SESSION_BUS_ADDRESS:-unix:path=/run/user/$(id -u)/bus}" DISPLAY="$SHOTS_DISPLAY" WAYLAND_DISPLAY='' \
    flatpak run --nosocket=wayland --env=DISPLAY="$SHOTS_DISPLAY" --env=TZ=UTC \
    "${private[@]}" "${extra[@]}" --command=sh "$SHOTS_FLATPAK" -c "$setup"'; exec "$0" "$@"' "$command" "$@" >"$SHOTS_WORK/app.log" 2>&1 &
  local launcher=$!
  SHOTS_PIDS+=("$launcher")
  # SHOTS_NO_CONTROL=1: the app has no control port (the script grabs the display itself); let it settle,
  # then make sure it is still running.
  if [[ -n "${SHOTS_NO_CONTROL:-}" ]]; then
    sleep "${SHOTS_SETTLE:-5}"
    kill -0 "$launcher" 2>/dev/null && return 0
    echo "error: $SHOTS_FLATPAK exited during start; see $SHOTS_WORK/app.log" >&2; exit 1
  fi
  local i; for i in $(seq 300); do
    if (exec 3<>"/dev/tcp/127.0.0.1/$SHOTS_PORT") 2>/dev/null; then
      shots_own_listener || { echo "error: port $SHOTS_PORT is held by another program, not $SHOTS_FLATPAK; nothing was sent to it" >&2; exit 1; }
      sleep "${SHOTS_SETTLE:-2}"; return 0
    fi
    sleep 0.2
  done
  echo "error: $SHOTS_FLATPAK did not open control port $SHOTS_PORT; see $SHOTS_WORK/app.log" >&2; exit 1
}

# The port was chosen before the app started, so another program could have taken it since. The token
# is only sent once the listener is known to be a process on this run's private display.
shots_own_listener() {
  command -v ss >/dev/null || return 0   # without ss the check cannot run; the port was free a moment ago
  local pid
  for pid in $(ss -Hltnp "sport = :$SHOTS_PORT" 2>/dev/null | grep -o 'pid=[0-9]*' | cut -d= -f2); do
    grep -qzx "DISPLAY=$SHOTS_DISPLAY" "/proc/$pid/environ" 2>/dev/null && return 0
  done
  return 1
}

# shots_ctl <request json…> | shots_ctl --script file.jsonl: sends control requests, prints the replies.
# Set SHOTS_TOKEN='' for an app whose control channel takes no token.
shots_ctl() {
  node "$SHOTS_ROOT/scripts/screenshots/craftctl.mjs" --port "$SHOTS_PORT" ${SHOTS_TOKEN:+--token-file "$SHOTS_TOKEN"} "$@"
}

# shots_webp <name> [width]: converts $SHOTS_WORK/<name>.png to <name>.webp, scaled down to at most
# <width> pixels wide (default 1600). The pictures are staged in a private folder and moved to
# public/assets/uploads/<app>/ together when the script ends without an error, so a run that fails
# half way never leaves a mix of new and old pictures.
shots_webp() {
  local name="$1" width="${2:-1600}"
  [[ "$name" != */* && "$name" != .* && -n "$name" ]] || { echo "error: shots_webp takes a plain name, not a path ($name)" >&2; exit 1; }
  # The app can write to $SHOTS_WORK, so its PNG is untrusted: open it once without following a link,
  # take a private copy outside the sandbox's reach and convert only that copy. A link planted there
  # can then never make the host read, and publish, some other picture of yours.
  [[ -n "${SHOTS_STAGE:-}" ]] || SHOTS_STAGE="$(mktemp -d)"
  local copy="$SHOTS_STAGE/$name.png" actual
  actual="$(node -e '
    const fs = require("fs");
    const fd = fs.openSync(process.argv[1], fs.constants.O_RDONLY | fs.constants.O_NOFOLLOW);
    if (!fs.fstatSync(fd).isFile()) throw new Error("not a regular file");
    const data = fs.readFileSync(fd);
    if (data.length < 24 || data.readUInt32BE(0) !== 0x89504e47) throw new Error("not a PNG");
    fs.writeFileSync(process.argv[2], data, { mode: 0o600 });
    console.log(data.readUInt32BE(16));
  ' "$SHOTS_WORK/$name.png" "$copy" 2>/dev/null)" || { echo "error: $SHOTS_WORK/$name.png is missing or is not a plain PNG file" >&2; exit 1; }
  mkdir -p "$SHOTS_STAGE/publish"
  if (( actual > width )); then cwebp -quiet -q 85 -resize "$width" 0 "$copy" -o "$SHOTS_STAGE/publish/$name.webp"
  else cwebp -quiet -q 85 "$copy" -o "$SHOTS_STAGE/publish/$name.webp"; fi
}

shots_cleanup() {
  local status=$?
  # `flatpak run` leaves the sandboxed app behind when its launcher is killed, so stop every process
  # on this script's private display. A window the person has open is on another display.
  local pid
  if [[ -n "${SHOTS_DISPLAY:-}" ]]; then   # unset when Xvfb never reported a display
    for pid in $(pgrep -u "$(id -u)"); do
      grep -qzx "DISPLAY=$SHOTS_DISPLAY" "/proc/$pid/environ" 2>/dev/null && kill "$pid" 2>/dev/null || true
    done
  fi
  for pid in "${SHOTS_PIDS[@]:-}"; do [[ -n "$pid" ]] && kill "$pid" 2>/dev/null || true; done
  if [[ $status -eq 0 && -d "${SHOTS_STAGE:-}/publish" ]]; then
    local picture
    for picture in "$SHOTS_STAGE"/publish/*.webp; do
      [[ -e "$picture" ]] && mv -f -- "$picture" "$SHOTS_OUT/" && echo "wrote public/assets/uploads/$SHOTS_APP/${picture##*/}"
    done
  fi
  [[ -n "${SHOTS_STAGE:-}" && "$SHOTS_STAGE" == /tmp/* ]] && rm -rf -- "$SHOTS_STAGE"
  if [[ $status -eq 0 && -z "${SHOTS_KEEP_WORK:-}" && "${SHOTS_WORK:-}" == */wiki-screenshots/run.* ]]; then
    rm -rf -- "$SHOTS_WORK"
  fi
}
