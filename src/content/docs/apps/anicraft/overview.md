---
title: AniCraft
description: An open-source 2D vector animation studio written from scratch in pure Rust.
sidebar:
  order: 0
---

AniCraft is an open-source 2D vector animation studio built from scratch in pure Rust. Draw on the stage, key frames on the timeline, and tween them with custom easing curves in a native, familiar animation workflow. It runs on Windows, macOS, Linux, FreeBSD, and in modern web browsers via WebAssembly.

:::caution[Early alpha]
AniCraft is in active early development. It is fully functional for creating vector animations, tweens, symbols, and exports, but features and interfaces may change. Keep backups of your projects and share feedback on [GitHub](https://github.com/storytold/AniCraft/issues) or [Discord](https://discord.gg/artcraft).
:::

![AniCraft showing the sample animation on the timeline with classic tweens and easing curves](/assets/uploads/anicraft/hero.webp)

## Highlights

- **Familiar interface**: Stage, tools, timeline, layers, keyframes, Properties, and Library sit where animators expect them, with onion skinning for in-betweening.
- **Classic and shape tweens**: Eight easing presets, custom Bézier easing curves, and contour-morphing shape tweens.
- **Symbols and scenes**: Graphic symbols and movie clips with nested timelines, loop modes, mask and guide layers, and multiple scenes.
- **Real vector tools**: Pen, Pencil with curve fitting, geometric shapes, text, Paint Bucket, and Ink Bottle with full point-by-point Bézier editing.
- **Open file formats**: Opens `.fla` and `.xfl` documents, imports SVG artwork, and exports PNG sequences, GIF, SVG frames, sprite sheets, Lottie, and video via FFmpeg.
- **Agent and automation ready**: Full CLI automation, JSON-lines protocol, and Model Context Protocol (MCP) server support.

## Supported formats

- **Documents**: `.anicraft` native project files, Adobe `.fla` and `.xfl` archives.
- **Vector import**: Scalable Vector Graphics (`.svg`).
- **Export**: Animated GIF, PNG frame sequences, SVG frame bundles, sprite sheets, Lottie JSON, and MP4/WebM video through FFmpeg.

## Guides

- [Getting started](/apps/anicraft/getting-started/): create your first animation and export a GIF.
- [Install and update](/apps/anicraft/install-update/): download AniCraft for your system.
- [Workflows](/apps/anicraft/workflows/): tools, layers, symbols, tweens, and keyboard shortcuts.
- [AI agents](/apps/anicraft/ai-agents/): drive AniCraft through Claude Code, Cursor, or MCP.
- [Troubleshooting](/apps/anicraft/troubleshooting/): solve common issues and get help.

Task guides, one job per page:

- [Ease a tween](/apps/anicraft/ease-a-tween/): ease presets, custom curves and saved eases.
- [Morph shapes with a shape tween](/apps/anicraft/morph-shapes-with-a-shape-tween/): shape tweens and shape hints.
- [Animate along a motion path](/apps/anicraft/animate-along-a-motion-path/): motion tweens, motion paths and the Motion Editor.
- [Use mask and guide layers](/apps/anicraft/use-mask-and-guide-layers/): masks, soft masks, guide layers and motion guides.
- [Pan and zoom with the camera](/apps/anicraft/pan-and-zoom-with-the-camera/): the camera layer, layer depth and preview.
- [Rig a character with bones](/apps/anicraft/rig-a-character-with-bones/): armatures, poses, springs and bones inside a shape.
- [Add sound to an animation](/apps/anicraft/add-sound-to-an-animation/): import, sync, effects and the volume envelope.
- [Export and publish your animation](/apps/anicraft/export-and-publish/): every export format and Publish Settings.

[AniCraft on GitHub](https://github.com/storytold/AniCraft) · [Product page](https://getartcraft.com/apps/anicraft)
