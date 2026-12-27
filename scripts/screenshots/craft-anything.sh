#!/usr/bin/env bash
# Takes the screenshots of Craft Anything's task guides: scripts/screenshots/craft-anything.sh
#
# Craft Anything 0.7.0 has no control channel, so the script clicks and types on the private Xvfb
# display through XTEST (a small Python helper, no extra packages) and grabs the pictures with
# ffmpeg. Also needs: python3, ffmpeg, cc and objcopy (to build the sample program).
#
# What the app may see: one invented sample program, built here and copied to /tmp/sample inside
# the sandbox. The app runs with no network, no personal folder, no access to programs on this
# computer, and a home folder of its own in the sandbox's /tmp, so no picture can show a real
# file, program, user name or path. No step opens a file dialog, starts a build, signs in to
# anything or adds an AI.
source "$(dirname "$0")/lib.sh"
for tool in python3 ffmpeg cc objcopy; do
  command -v "$tool" >/dev/null || { echo "error: $tool is not installed" >&2; exit 1; }
done
SHOTS_SIZE=1440x900
shots_init craft-anything ai.storyteller.craft-anything

# --- the sample program: an invented thermostat, with no library and no compiler note in it ------
cat >"$SHOTS_WORK/thermostat.c" <<'C'
static const char banner[] = "Thermostat 2.1";
static const char too_hot[] = "Too hot: fan on";
static const char too_cold[] = "Too cold: heater on";
static const char steady[] = "Temperature is steady";
static const char report_to[] = "https://status.example.com/report";
static int target = 21;

static long sys_write(const char *text, long length) {
    long result;
    __asm__ volatile("syscall" : "=a"(result) : "a"(1L), "D"(1L), "S"(text), "d"(length) : "rcx", "r11", "memory");
    return result;
}
static long text_length(const char *text) { long n = 0; while (text[n]) n++; return n; }
__attribute__((noinline)) void show_message(const char *text) { sys_write(text, text_length(text)); sys_write("\n", 1); }
__attribute__((noinline)) int read_sensor(int tick) { return 18 + (tick * 7) % 9; }
__attribute__((noinline)) int to_fahrenheit(int celsius) { return celsius * 9 / 5 + 32; }
__attribute__((noinline)) void set_target(int celsius) { if (celsius >= 5 && celsius <= 30) target = celsius; }
__attribute__((noinline)) int choose_action(int celsius) {
    if (celsius > target + 1) return 1;
    if (celsius < target - 1) return -1;
    return 0;
}
__attribute__((noinline)) void send_report(int celsius) { if (to_fahrenheit(celsius) > 80) show_message(report_to); }
__attribute__((noinline)) int run_thermostat(void) {
    show_message(banner);
    set_target(22);
    for (int tick = 0; tick < 6; tick++) {
        int now = read_sensor(tick);
        int action = choose_action(now);
        show_message(action > 0 ? too_hot : action < 0 ? too_cold : steady);
        send_report(now);
    }
    return 0;
}
void _start(void) {
    long code = run_thermostat();
    __asm__ volatile("syscall" : : "a"(60L), "D"(code) : "rcx", "r11", "memory");
    for (;;) {}
}
C
cc -O1 -static -nostdlib -ffreestanding -fno-pic -no-pie -fno-asynchronous-unwind-tables -fno-ident \
  -fcf-protection=none -Wl,--build-id=none -o "$SHOTS_WORK/thermostat" "$SHOTS_WORK/thermostat.c"
objcopy -R .comment -R .note.gnu.property "$SHOTS_WORK/thermostat"   # keeps the function names

# --- settings for the fresh profile: no welcome screens, dark theme, English ---------------------
cat >"$SHOTS_WORK/config.toml" <<'TOML'
version = 3
mode = "experienced"
deep_mode = false
theme = "studio"
language = "en"
first_run_done = true
projects_dir = "/tmp/projects"
TOML

# --- the start program: a home folder in the sandbox's own /tmp, then the app --------------------
cat >"$SHOTS_WORK/start.sh" <<SH
#!/bin/sh
rm -rf /tmp/home /tmp/sample /tmp/projects
mkdir -p /tmp/home/.config/craft-anything /tmp/home/.local/share /tmp/home/.local/state /tmp/home/.cache /tmp/sample /tmp/projects
cp '$SHOTS_WORK/config.toml' /tmp/home/.config/craft-anything/config.toml
cp '$SHOTS_WORK/thermostat' /tmp/sample/thermostat
cd /tmp/sample
# A clean environment: nothing set in the shell that runs this script (an API key, say) reaches the app.
exec env -i HOME=/tmp/home USER=user LOGNAME=user LANG=C.UTF-8 PATH="\$PATH" DISPLAY="\$DISPLAY" XDG_RUNTIME_DIR="\$XDG_RUNTIME_DIR" \\
  XDG_CONFIG_HOME=/tmp/home/.config XDG_DATA_HOME=/tmp/home/.local/share XDG_STATE_HOME=/tmp/home/.local/state XDG_CACHE_HOME=/tmp/home/.cache \\
  craft-anything "\$@"
SH
chmod +x "$SHOTS_WORK/start.sh"

# --- the X helper: pointer and keys through XTEST on the private display ------------------------
cat >"$SHOTS_WORK/x.py" <<'PY'
import ctypes, sys, time
X = ctypes.CDLL("libX11.so.6"); T = ctypes.CDLL("libXtst.so.6")
X.XOpenDisplay.restype = ctypes.c_void_p
X.XStringToKeysym.restype = ctypes.c_ulong
X.XKeycodeToKeysym.restype = ctypes.c_ulong
X.XDefaultRootWindow.restype = ctypes.c_ulong
d = ctypes.c_void_p(X.XOpenDisplay(None))
if not d: sys.exit("no display")
# A window that is not shown yet refuses the focus; that is not a reason to stop.
quiet = ctypes.CFUNCTYPE(ctypes.c_int, ctypes.c_void_p, ctypes.c_void_p)(lambda *_: 0)
X.XSetErrorHandler(quiet)
NAMES = {" ": "space", "\n": "Return", ".": "period", ",": "comma", "/": "slash", "-": "minus", ":": "colon", "?": "question",
         "_": "underscore", "'": "apostrophe", "%": "percent", "=": "equal", "+": "plus", "!": "exclam", "\"": "quotedbl",
         "(": "parenleft", ")": "parenright", ";": "semicolon"}
def code(name):
    sym = X.XStringToKeysym(name.encode())
    kc = X.XKeysymToKeycode(d, ctypes.c_ulong(sym))
    if not sym or not kc: sys.exit(f"no key for {name}")
    return kc, X.XKeycodeToKeysym(d, ctypes.c_ubyte(kc), 0) != sym
def press(kc, down): T.XTestFakeKeyEvent(d, kc, down, 0); X.XFlush(d); time.sleep(0.012)
def key(combo):
    *mods, last = combo.split("+")
    mods = [code({"ctrl": "Control_L", "shift": "Shift_L", "alt": "Alt_L"}[m])[0] for m in mods]
    kc, shifted = code(last)
    if shifted: mods.append(code("Shift_L")[0])
    for m in mods: press(m, 1)
    press(kc, 1); press(kc, 0)
    for m in reversed(mods): press(m, 0)
def windows():
    root = X.XDefaultRootWindow(d); r = ctypes.c_ulong(); p = ctypes.c_ulong(); kids = ctypes.POINTER(ctypes.c_ulong)(); n = ctypes.c_uint()
    X.XQueryTree(d, ctypes.c_ulong(root), ctypes.byref(r), ctypes.byref(p), ctypes.byref(kids), ctypes.byref(n))
    return [kids[i] for i in range(n.value)]
cmd, args = sys.argv[1], sys.argv[2:]
if cmd == "move": T.XTestFakeMotionEvent(d, 0, int(args[0]), int(args[1]), 0)
elif cmd == "click":
    button = int(args[2]) if len(args) > 2 else 1
    T.XTestFakeMotionEvent(d, 0, int(args[0]), int(args[1]), 0); X.XFlush(d); time.sleep(0.15)
    T.XTestFakeButtonEvent(d, button, 1, 0); X.XFlush(d); time.sleep(0.08); T.XTestFakeButtonEvent(d, button, 0, 0)
elif cmd == "scroll":   # scroll <x> <y> <clicks>: positive scrolls down
    T.XTestFakeMotionEvent(d, 0, int(args[0]), int(args[1]), 0); X.XFlush(d); time.sleep(0.1)
    for _ in range(abs(int(args[2]))):
        b = 5 if int(args[2]) > 0 else 4
        T.XTestFakeButtonEvent(d, b, 1, 0); T.XTestFakeButtonEvent(d, b, 0, 0); X.XFlush(d); time.sleep(0.03)
elif cmd == "key":
    for k in args: key(k)
elif cmd == "type":
    for ch in " ".join(args): key(NAMES.get(ch, ch))
elif cmd == "fit":      # the app window: to the top left, at the screen's size, with keyboard focus
    for w in windows():
        X.XMoveResizeWindow(d, ctypes.c_ulong(w), 0, 0, int(args[0]), int(args[1]))
        X.XSetInputFocus(d, ctypes.c_ulong(w), 1, 0)
elif cmd == "count": print(len(windows()))
X.XSync(d, 0); X.XCloseDisplay(d)
PY
x() { DISPLAY="$SHOTS_DISPLAY" python3 "$SHOTS_WORK/x.py" "$@"; sleep "${X_WAIT:-0.5}"; }
# shot <name>: the private display, to public/assets/uploads/craft-anything/<name>.webp
grab() { sleep 0.8; ffmpeg -loglevel error -y -f x11grab -draw_mouse 0 -video_size "$SHOTS_SIZE" -i "$SHOTS_DISPLAY" -frames:v 1 "$SHOTS_WORK/$1.png"; }
shot() { grab "$1"; shots_webp "$1"; }

# --- start the app ------------------------------------------------------------------------------
# lib.sh waits for a control port; this release has none, so a listener of our own answers.
# DISPLAY: lib.sh accepts a listener on the port only from a process of this run's private display.
DISPLAY="$SHOTS_DISPLAY" node -e 'require("net").createServer((s) => s.end()).listen(Number(process.argv[1]), "127.0.0.1")' "$SHOTS_PORT" &
SHOTS_PIDS+=($!)
SHOTS_COMMAND="$SHOTS_WORK/start.sh"
# No network, and none of the folders the Flatpak is granted beyond lib.sh's list.
SHOTS_FLATPAK_ARGS=(--unshare=network "--nofilesystem=xdg-documents/Craft Anything" --nofilesystem=xdg-data/ArtCraft/versions)
shots_launch   # no file on the command line: Clean room would not open it
for _ in $(seq 100); do [[ "$(x count)" -ge 1 ]] && break; sleep 0.3; done
# No window means the app did not start: stop before any picture is replaced.
[[ "$(x count)" -ge 1 ]] || { echo "error: Craft Anything opened no window; see $SHOTS_WORK/app.log" >&2; exit 1; }
sleep 3
x fit 1440 900
sleep 2

if [[ -n "${SHOTS_HOLD:-}" ]]; then   # for working on this script: keep the app open until the stop file appears
  echo "$SHOTS_DISPLAY" >"$SHOTS_WORK/display"
  until [[ -e "$SHOTS_WORK/stop" ]]; do sleep 1; done
  exit 0
fi

x click 700 500   # a first click on empty space: the window takes the pointer

# --- Switch between Clean room and Deep ----------------------------------------------------------
x click 810 20                       # the switch in the title bar: Clean room -> Deep
sleep 1
shot mode-deep-ghidra-prompt         # "Get Ghidra for Deep mode"
x click 890 575                      # Not now. Never "Download and use Ghidra" or "I have Ghidra".

# --- Find and run a tool: open the sample by its path, with no file dialog -----------------------
x key ctrl+k
x type core_target_open
x key Return
sleep 1
x click 745 285                      # the path field
x type /tmp/sample/thermostat
shot palette-tool-form
x click 524 758                      # Run
sleep 2.5

# --- Look inside a program -----------------------------------------------------------------------
x click 402 56                       # Pseudo-C
x click 190 404                      # run_thermostat in Functions
sleep 2
x click 381 241                      # fold the note about Ghidra, so the code shows
shot workbench-pseudo-c
x click 497 56                       # Disassembly
sleep 1.5
shot workbench-disassembly
x click 24 148                       # Strings
sleep 1.5
x click 190 152                      # the first string
x click 586 56                       # Hex
sleep 1.5
shot workbench-strings-hex

x key ctrl+k
x type strings
shot palette-search
x key Escape

# --- Read the evidence behind a finding ----------------------------------------------------------
x key ctrl+k
x type core_unknown_add
x key Return
sleep 1
x click 776 250                      # the question field
x type "When does the program send a report?"
x click 524 572                      # Run
sleep 1.5
x click 1260 66                      # Evidence
x click 1270 160                     # the newest record
sleep 1
x click 443 183                      # Show me the proof
shot evidence-ledger-proof
x click 1356 66                      # Unknowns
x click 24 400                       # Saved findings
x click 465 636                      # Jobs
sleep 1
shot evidence-open-questions
x click 392 636                      # back to Agent

# --- Settings ------------------------------------------------------------------------------------
x click 1235 20                      # the gear
sleep 1
shot settings-general
x click 346 339                      # Builds
sleep 1
shot settings-builds
x click 1134 160                     # close Settings

# --- Clean room refuses to look inside -----------------------------------------------------------
x click 1174 66                      # Inspector
x click 24 106                       # Functions
x click 810 20                       # Deep -> Clean room
sleep 1
x click 316 62                       # reload the list
x click 657 56                       # Graph: a view not loaded yet
sleep 1.5
shot mode-clean-room
