---
title: Troubleshooting
description: Fix common issues with AniCraft, locate log files, and get help.
sidebar:
  order: 5
---

## AniCraft doesn't start

If AniCraft fails to launch, it usually means your graphics drivers need an update or your GPU lacks modern API support (Vulkan, Metal, or DirectX 12). When the application can initialize, an error dialog displays the reason, and details are written to `errors.log`:

| Operating System | Log Directory                               |
|------------------|---------------------------------------------|
| Windows          | `%APPDATA%\AniCraft\data\`                  |
| macOS            | `~/Library/Application Support/AniCraft/`   |
| Linux / FreeBSD  | `~/.local/share/anicraft/`                  |

### Failures before launch (Linux / macOS)

If launch fails before the application process starts, the system will prevent execution without writing an `errors.log` or displaying an application dialog:

- **Check terminal output**: Launch the executable directly from a terminal (`./anicraft` or `./anicraft-cli`) to see the system error.
- **Check execute permissions**: If you get a `Permission denied` error on Linux (especially with AppImages or extracted tarball binaries), mark the file executable using `chmod +x <file>`.
- **macOS Gatekeeper**: If macOS reports that the app cannot be opened because the developer cannot be verified, right-click (or Control-click) `AniCraft.app` in Finder, choose **Open**, and confirm the prompt.

Try updating your graphics drivers to the latest version if hardware initialization fails.

## It uses the integrated GPU instead of the dedicated card

On laptops or dual-GPU systems, AniCraft automatically prefers high-performance dedicated graphics. To manually specify your GPU, pass a filter string or power preference from the command line:

```bash
# Prefer high performance
anicraft --power-pref high

# Force a specific GPU by name
anicraft --gpu nvidia
```

## Video export fails (MP4 / WebM)

AniCraft does not include a video encoder, so MP4 and WebM export use **ffmpeg**, a free program you install once on your own computer. Animated GIF, PNG sequences, SVG frame bundles, sprite sheets, and Lottie JSON export natively and need none of this.

Why isn't ffmpeg included? The encoder behind MP4 video (H.264, usually with AAC audio) is covered by patent pools, so the project chooses not to bundle patent-pool encoders. That is a project policy, not a claim that bundling is legally impossible in all circumstances; an ffmpeg you install yourself provides the encoder instead. WebM (VP9 video with Opus audio) is royalty-free, and evaluating a bundled royalty-free encoder is tracked in [AniCraft issue #1064](https://github.com/storytold/anicraft/issues/1064), but for now both formats use your ffmpeg.

Follow the steps for your system, then verify the install before exporting.

### Windows

1. Open PowerShell or Windows Terminal and run `winget install Gyan.FFmpeg`. This installs a full ffmpeg build, including the H.264 encoder MP4 needs.
2. Close and reopen AniCraft, so it picks up the updated `PATH`.
3. Verify the encoders, not just the program: open a new terminal and run `ffmpeg -encoders`, and look for `libx264` (MP4, plus `aac` if your animation has sound), `libvpx-vp9` and `libopus` (WebM). `ffmpeg -version` only proves an ffmpeg binary runs; it says nothing about which encoders that build includes. Note also that a terminal finding ffmpeg does not guarantee AniCraft launched from the desktop sees the same `PATH`: fully quit and reopen AniCraft after installing, and if it still cannot find ffmpeg, set `ANICRAFT_FFMPEG` to the full path instead: that avoids relying on `PATH`, though the variable itself still has to be set in the environment AniCraft is launched with, so restart AniCraft after setting it.

If you would rather install manually, download a release build from [ffmpeg.org](https://ffmpeg.org/download.html) (it links to gyan.dev builds), unzip it somewhere permanent such as `C:\ffmpeg`. The archive normally unpacks into a versioned subfolder, so the program ends up at a path like `C:\ffmpeg\ffmpeg-<version>-full_build\bin\ffmpeg.exe` rather than directly under `C:\ffmpeg\bin` — check the actual folder name on your disk and use that. Then either add that `bin` folder to your `PATH` (Settings, search for "environment variables", choose **Path**, then **Edit**, then **New**), or skip `PATH` entirely and set the environment variable `ANICRAFT_FFMPEG` to the full path of `ffmpeg.exe` inside that versioned subfolder. Restart AniCraft after changing either variable; already-running programs do not see the change.

### macOS

1. If you use Homebrew, run `brew install ffmpeg` in Terminal.
2. Otherwise, download a static build from [ffmpeg.org](https://ffmpeg.org/download.html), put the `ffmpeg` program somewhere permanent, and set `ANICRAFT_FFMPEG` to its full path, for example by launching AniCraft from Terminal with `ANICRAFT_FFMPEG=/path/to/ffmpeg` in front of the launch command. That setting only applies to that Terminal launch: AniCraft opened from the Dock or Finder does not inherit environment variables set in a Terminal window, so either launch from Terminal each time, or run `launchctl setenv ANICRAFT_FFMPEG /path/to/ffmpeg` and then reopen AniCraft from the Dock (this lasts until you log out). If macOS blocks a downloaded build as unverified, only allow it if you downloaded it from a source you trust.
3. Verify the encoders: run `ffmpeg -encoders` in Terminal (or the full path you set in `ANICRAFT_FFMPEG`, followed by `-encoders`) and look for `libx264` (MP4, plus `aac` if your animation has sound), `libvpx-vp9` and `libopus` (WebM); `-version` alone only proves the binary runs. Restart AniCraft afterwards, remembering that a Dock or Finder launch does not see Terminal-set variables (see above).

### Linux and FreeBSD

Install your distribution's ffmpeg package, for example `sudo apt install ffmpeg` (Debian/Ubuntu), `sudo dnf install ffmpeg` (Fedora), `sudo pacman -S ffmpeg` (Arch), or `pkg install ffmpeg` (FreeBSD). Then verify the encoders with `ffmpeg -encoders` in a terminal, looking for `libx264` (MP4, plus `aac` if your animation has sound), `libvpx-vp9` and `libopus` (WebM) — `ffmpeg -version` only proves the binary runs, not which encoders it includes. A terminal finding ffmpeg also does not guarantee AniCraft launched from your desktop session sees the same `PATH`, so fully quit and reopen AniCraft, or set `ANICRAFT_FFMPEG` to the full path: that avoids relying on `PATH`, provided the variable itself is set in the environment AniCraft is launched with.

One caution: video export from the Flatpak build is still being verified. Flatpak runs AniCraft in a sandbox, which may prevent it from running an ffmpeg installed on the host system, so do not rely on MP4 or WebM export from Flatpak yet. Use another package format (AppImage, deb, rpm, or tarball) for video export, or export a GIF or PNG sequence from Flatpak meanwhile.

### Exporting, and choosing WebM or MP4

Once the encoder check passes, choose **File > Export > Export Video...** and end the file name in `.webm` or `.mp4`. Note that the check passing in a terminal does not by itself guarantee AniCraft launched from the desktop (or the macOS Dock/Finder) sees the same `PATH` or finds the same ffmpeg; if export still cannot find ffmpeg, fully quit and reopen AniCraft, or set `ANICRAFT_FFMPEG` to the full path as described for your system above:

- `.webm` needs an ffmpeg build with the VP9 encoder (`libvpx-vp9`), plus the Opus encoder (`libopus`) if your animation has sound. It plays in browsers and on most video sites. Do not assume a given build includes these encoders; confirm them with `ffmpeg -encoders` as described above.
- `.mp4` needs an ffmpeg build with the H.264 encoder (`libx264`), plus the AAC encoder (`aac`) if your animation has sound. Do not assume a given build includes these encoders either; confirm them with `ffmpeg -encoders`. If one format exports while the other fails, a missing encoder for the failing format is the usual cause: install a build that includes it, as described for your system.

### Still failing?

- ffmpeg works in a terminal but AniCraft still complains: AniCraft was probably started before the install, or launched from a desktop session (or the macOS Dock/Finder) whose `PATH` and environment differ from your terminal's. Fully quit and reopen AniCraft; if it persists, set `ANICRAFT_FFMPEG` to the full path of the `ffmpeg` program — on macOS via `launchctl setenv` for Dock/Finder launches — and restart AniCraft.
- `ffmpeg` is not recognised in a terminal: the install did not finish, or its folder is not on `PATH`. Re-run the install step for your system, open a **new** terminal, and check `ffmpeg -encoders` again.
- WebM works but MP4 does not: your ffmpeg most likely lacks an encoder MP4 needs. Confirm with `ffmpeg -encoders` (look for `libx264`, and `aac` if your animation has sound) and install a build that includes them if either is missing; see the MP4 note above.

## Opening `.fla` or `.xfl` files

AniCraft supports reading Adobe Flash/Animate `.fla` archives and uncompressed `.xfl` directories, importing vector paths, shapes, symbols, layers, and classic tweens.

- **ActionScript**: AniCraft is an animation studio and does not execute ActionScript 2 or 3 scripts. Scripts attached to frames or buttons are skipped.
- **Unsupported filters**: Complex proprietary effects (such as certain bevels or glows) are either rendered with compatible approximations or flattened.
- **Legacy binary `.fla`**: Very old Flash files (prior to Flash CS5 / XFL format) should be saved as CS5+ or `.xfl` in Animate before importing into AniCraft.

## Playback lags on complex scenes

If preview playback drops frames on scenes with thousands of vector paths:

1. Enable **Frame Dropping** in the playback controls so audio and timing remain synchronized at the target frame rate.
2. In **Edit › Settings...**, adjust the stage preview quality from High to Medium or Low during editing; final exports always render at full quality.
3. Group static background elements into Symbols so their geometry can be cached efficiently.

## Recovering lost work

AniCraft automatically saves recovery snapshots of your open documents at regular intervals:

- Autosave snapshots are stored in the `autosave` subfolder within your AniCraft user data directory.
- Open the latest backup copy with **File › Open...**.
- You can adjust the autosave interval or disable it under **Edit › Settings... › General › Autosave**.

## View the application log

To inspect runtime warnings, export logs, or error stack traces:

- Choose **Help › Show log...** from the menu bar to open the active session log.
- Include the log output when opening an issue.

## Still stuck?

- Join the [ArtCraft Discord](https://discord.gg/artcraft) to get help from the community and core team.
- [Report an issue on GitHub](https://github.com/storytold/AniCraft/issues). Include your operating system, GPU model, AniCraft version (**Help › About AniCraft...**), and any relevant log entries.
