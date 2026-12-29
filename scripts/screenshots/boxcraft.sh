#!/usr/bin/env bash
# Takes the screenshots of BoxCraft's task guides: scripts/screenshots/boxcraft.sh [step-file]
#
# BoxCraft has no control channel, so the window is driven with synthetic X input (XTEST) and
# grabbed with ffmpeg, both only on lib.sh's private Xvfb display. Safety rules of this script:
#   - It only ever opens a new, empty library file under $SHOTS_WORK, never the default library.
#   - The sandbox gets no /dev/kvm and no network, so no guest can boot and nothing is downloaded.
#   - The sample machines are definitions without disks, made by boxcraft-cli in the same sandbox.
#     This nightly Flatpak carries no QEMU, so no disk can be created and no guest can start anyway.
#   - No step opens a file dialog (Choose ISO, Add existing, Export… > Choose file, Add folder).
# Needs, besides lib.sh's tools: ffmpeg, python3 and the host's libX11 and libXtst.
SHOTS_SIZE=1440x900
source "$(dirname "$0")/lib.sh"
for tool in ffmpeg python3; do command -v "$tool" >/dev/null || { echo "error: $tool is not installed" >&2; exit 1; }; done
shots_init boxcraft ai.storyteller.boxcraft.nightly

LIBRARY="$SHOTS_WORK/lab/library.json"   # a new, empty library; the default one is never opened
mkdir -p "$SHOTS_WORK/lab"
# No KVM device, no network: on top of lib.sh's own list, which takes away every personal folder.
# TZ=UTC: a machine's page shows when it was created, and must not show this computer's time zone.
SHOTS_FLATPAK_ARGS=(--nodevice=kvm --unshare=network --env=TZ=UTC)
PRIVATE=(--nofilesystem=host:reset --nofilesystem=host --nofilesystem=home --nofilesystem=xdg-documents --nofilesystem=xdg-pictures
  --nofilesystem=xdg-download --nofilesystem=xdg-music --nofilesystem=xdg-videos --nofilesystem=xdg-desktop
  --nofilesystem=xdg-public-share --nofilesystem=xdg-templates
  --nofilesystem=/media --nofilesystem=/run/media --nofilesystem=/mnt --no-talk-name=org.freedesktop.Flatpak)
# The CLI in the same sandbox and with the same fresh profile as the app; always on the scratch library.
cli() {
  flatpak run "${PRIVATE[@]}" "${SHOTS_FLATPAK_ARGS[@]}" --command=sh "$SHOTS_FLATPAK" -c \
    'p=$1 lib=$2; shift 2; export XDG_CONFIG_HOME="$p/config" XDG_DATA_HOME="$p/data" XDG_STATE_HOME="$p/state" XDG_CACHE_HOME="$p/cache"; exec boxcraft-cli --library "$lib" "$@"' sh "$SHOTS_WORK/profile" "$LIBRARY" "$@"
}
uuid() { node -e 'let s="";process.stdin.on("data",d=>s+=d).on("end",()=>{const j=JSON.parse(s);console.log(j.id||j.uuid||(j.machine&&(j.machine.id||j.machine.uuid)))})'; }

# --- the sample library: must be empty before anything is added -----------------------------------
mkdir -p "$SHOTS_WORK/profile"/{config,data,state,cache}
count="$(cli list | node -e 'let s="";process.stdin.on("data",d=>s+=d).on("end",()=>{const j=JSON.parse(s);console.log((Array.isArray(j)?j:j.machines).length)})')"
[[ "$count" == 0 ]] || { echo "error: the scratch library is not empty ($count machines)" >&2; exit 1; }
WEB="$(cli create "Web server" --guest Debian --cpus 2 --memory-mib 2048 --disk-gib 20 --group Lab --favorite true \
  --notes "Test site. Snapshot before each upgrade." | uuid)"
cli create "Build box" --guest "Ubuntu" --cpus 4 --memory-mib 4096 --disk-gib 40 --group Lab >/dev/null
cli create "Retro DOS" --guest FreeDOS --cpus 1 --memory-mib 64 --disk-gib 1 --architecture x86 --firmware bios >/dev/null
cli forward "$WEB" --rule tcp:2222:22 --rule tcp:8080:80 >/dev/null

# --- input and pictures, on the private display only ---------------------------------------------
cat >"$SHOTS_WORK/xin.py" <<'PY'
# xin.py DISPLAY op…   ops: check W H | fit W H | click X Y | rclick X Y | move X Y | scroll N | key [mod+]Keysym | type TEXT | wait S
import ctypes, sys, time
display = sys.argv[1].encode()
assert display.startswith(b":") and display[1:].isdigit(), "a local display number, as lib.sh's Xvfb reports it"
X = ctypes.CDLL("libX11.so.6"); T = ctypes.CDLL("libXtst.so.6")
X.XOpenDisplay.restype = ctypes.c_void_p; X.XStringToKeysym.restype = ctypes.c_ulong
X.XDefaultRootWindow.restype = ctypes.c_ulong
d = ctypes.c_void_p(X.XOpenDisplay(display)); assert d, "cannot open display"
def top():
    root = X.XDefaultRootWindow(d); r = ctypes.c_ulong(); p = ctypes.c_ulong()
    kids = ctypes.POINTER(ctypes.c_ulong)(); n = ctypes.c_uint()
    X.XQueryTree(d, ctypes.c_ulong(root), ctypes.byref(r), ctypes.byref(p), ctypes.byref(kids), ctypes.byref(n))
    return ctypes.c_ulong(kids[n.value - 1]) if n.value else None
def focus():
    w = top()
    if w: X.XSetInputFocus(d, w, 1, 0)   # no window manager gives the window keyboard focus
def code(name): return X.XKeysymToKeycode(d, ctypes.c_ulong(X.XStringToKeysym(name.encode())))
def press(combo):
    keys = [code({"ctrl": "Control_L", "shift": "Shift_L", "alt": "Alt_L"}.get(k, k)) for k in combo.split("+")]
    for k in keys: T.XTestFakeKeyEvent(d, k, 1, 0)
    for k in reversed(keys): T.XTestFakeKeyEvent(d, k, 0, 0)
def button(b):
    T.XTestFakeButtonEvent(d, b, 1, 0); X.XFlush(d); time.sleep(0.08); T.XTestFakeButtonEvent(d, b, 0, 0)
NAMES = {" ": "space", ".": "period", "-": "minus", ",": "comma", "/": "slash", ":": "shift+semicolon", "_": "shift+minus"}
a = sys.argv[2:]; i = 0
focus()
while i < len(a):
    op = a[i]; i += 1
    if op == "check":   # the app's window must be there, at the expected size, before a picture is taken
        w = top(); assert w, "no window on the display: the app is not running"
        root = ctypes.c_ulong(); x = ctypes.c_int(); y = ctypes.c_int(); bw = ctypes.c_uint(); dp = ctypes.c_uint()
        ww = ctypes.c_uint(); wh = ctypes.c_uint()
        X.XGetGeometry(d, w, ctypes.byref(root), ctypes.byref(x), ctypes.byref(y), ctypes.byref(ww), ctypes.byref(wh), ctypes.byref(bw), ctypes.byref(dp))
        assert (ww.value, wh.value) == (int(a[i]), int(a[i + 1])), "the window is %dx%d" % (ww.value, wh.value); i += 2
    elif op == "fit":
        w = top(); X.XMoveResizeWindow(d, w, 0, 0, int(a[i]), int(a[i + 1])); i += 2
    elif op in ("click", "rclick", "move"):
        T.XTestFakeMotionEvent(d, 0, int(a[i]), int(a[i + 1]), 0); i += 2; X.XFlush(d); time.sleep(0.15)
        if op != "move": button(1 if op == "click" else 3)
    elif op == "scroll":
        n = int(a[i]); i += 1
        for _ in range(abs(n)): button(5 if n > 0 else 4); X.XFlush(d); time.sleep(0.03)
    elif op == "key": press(a[i]); i += 1
    elif op == "type":
        for ch in a[i]:
            press(NAMES.get(ch, "shift+" + ch.lower() if ch.isupper() else ch)); X.XFlush(d); time.sleep(0.02)
        i += 1
    elif op == "wait": time.sleep(float(a[i])); i += 1
    else: raise SystemExit("unknown op " + op)
    X.XFlush(d); time.sleep(0.35)
X.XSync(d, 0); X.XCloseDisplay(d)
PY
xin() { python3 -I "$SHOTS_WORK/xin.py" "$SHOTS_DISPLAY" "$@"; }
# shot <name>: the private display to public/assets/uploads/boxcraft/<name>.webp.
# The "This computer" panel (bottom left) reports the sandbox of this script, which has no KVM, so
# it is painted over with the sidebar's colour instead of showing a misleading error.
shot() {
  kill -0 "$APP_PID" 2>/dev/null || { echo "error: BoxCraft exited; see $SHOTS_WORK/app.log" >&2; exit 1; }
  xin move 1380 880 check 1440 900
  sleep 0.8
  ffmpeg -loglevel error -y -f x11grab -draw_mouse 0 -video_size "$SHOTS_SIZE" -i "$SHOTS_DISPLAY" -frames:v 1 \
    -vf "drawbox=x=0:y=712:w=260:h=188:color=0x535353:t=fill" "$SHOTS_WORK/$1.png"
  shots_webp "$1"
}

# --- start the app ---------------------------------------------------------------------------------
SHOTS_NO_CONTROL=1   # BoxCraft has no control port
SHOTS_SETTLE=6
shots_launch --library "$LIBRARY"
APP_PID="${SHOTS_PIDS[-1]}"
xin fit 1440 900 wait 2

# Positions below are window pixels at 1440 x 900. Each group ends back in the manager.
ROW=(click 130 277)   # the "Web server" row in the machine list

# --- Organize the library ---------------------------------------------------------------------------
xin "${ROW[@]}"
shot library
xin rclick 130 277
shot library-menu
xin key Escape
xin click 140 159 type box
shot library-search
xin key ctrl+a key BackSpace "${ROW[@]}"

# --- Create a machine -------------------------------------------------------------------------------
xin click 30 21 click 62 59          # File > Get started
shot get-started
xin "${ROW[@]}" key ctrl+n type "Mail server"
shot new-machine
xin click 486 877                    # Cancel: nothing is created

# --- Download an installer (the list is built in; the sandbox has no network) -----------------------
xin click 180 64 wait 1
shot catalog
xin click 328 189                    # Back

# --- Change a machine's settings ---------------------------------------------------------------------
# The Display, Sound and Devices categories list this computer's own hardware: never pictured.
xin "${ROW[@]}" key ctrl+s
shot settings-general
xin click 311 219
shot settings-system
xin click 314 339
shot settings-network
xin click 476 877                    # Cancel

# --- Forward ports to a guest ------------------------------------------------------------------------
xin "${ROW[@]}" click 804 179
shot port-forwarding
xin key Escape

# --- Keyboard shortcuts (Use the console) ------------------------------------------------------------
xin click 152 21 click 207 89
shot keyboard-shortcuts
xin click 328 153                    # Back

# --- Configuration (last: the page is left open when the script ends) --------------------------------
xin "${ROW[@]}" click 90 21 click 120 709
shot configuration

# --- Pictures that need a running guest ---------------------------------------------------------------
# This script never starts a guest. The console, snapshot tree and shared folder pictures are the
# BoxCraft project's own (docs/*.png in its repository, taken with its test guests under /var/tmp/demo).
# With BOXCRAFT_REPO set to a checkout they are converted again; otherwise the committed copies stay.
if [[ -n "${BOXCRAFT_REPO:-}" && -d "$BOXCRAFT_REPO/docs" ]]; then
  for pair in guest-ubuntu:console-menu paused:console-paused snapshot-tree:snapshot-tree shared-folders:shared-folders; do
    cwebp -quiet -q 85 "$BOXCRAFT_REPO/docs/${pair%%:*}.png" -o "$SHOTS_OUT/${pair##*:}.webp"
    echo "wrote public/assets/uploads/$SHOTS_APP/${pair##*:}.webp (the project's ${pair%%:*}.png)"
  done
fi
